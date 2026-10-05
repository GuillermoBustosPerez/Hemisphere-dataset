import pandas as pd
import trimesh
import numpy as np
from scipy.spatial import Delaunay

def get_landmark_points(surfacelandmarks: pd.DataFrame, target_squid: str, target_landmarks: list) -> np.ndarray:
    landmarks = surfacelandmarks[surfacelandmarks['squid__squid'] == target_squid]
    landmarks = landmarks[
        landmarks["Landmark"].isin(target_landmarks)
    ]

    return np.array(landmarks[['x', 'y', 'z']].values)


def pca_rotate_points_onto_xy(points: np.ndarray) -> np.ndarray:
    """
    PCA-based axis alignment:
    - principal axis (largest variance) -> +Y
    - second axis -> +X
    Returns rotated (centered + aligned) points.
    """
    points = np.asarray(points, dtype=float)

    if points.ndim != 2 or points.shape[1] != 3:
        raise ValueError("points must have shape (n, 3).")
    if points.shape[0] < 3:
        raise ValueError("At least 3 points are required for PCA axis alignment.")

    # Center points
    centroid = points.mean(axis=0)
    centered = points - centroid

    # PCA via covariance eigendecomposition
    cov = np.cov(centered, rowvar=False)
    eigvals, eigvecs = np.linalg.eigh(cov)  # columns are eigenvectors

    # Sort by descending eigenvalue
    order = np.argsort(eigvals)[::-1]
    eigvecs = eigvecs[:, order]

    principal_axis = eigvecs[:, 0]
    second_axis = eigvecs[:, 1]

    # Build a right-handed orthonormal frame:
    # X <- second axis, Y <- principal axis, Z <- X x Y
    x_axis = second_axis / np.linalg.norm(second_axis)
    y_axis = principal_axis / np.linalg.norm(principal_axis)
    z_axis = np.cross(x_axis, y_axis)
    z_norm = np.linalg.norm(z_axis)
    if z_norm < 1e-12:
        raise ValueError("Degenerate PCA axes; points may be collinear.")
    z_axis /= z_norm

    # Re-orthogonalize Y to avoid numerical drift
    y_axis = np.cross(z_axis, x_axis)
    y_axis /= np.linalg.norm(y_axis)

    # Columns are new frame axes expressed in original coordinates
    R = np.column_stack([x_axis, y_axis, z_axis])

    # Transform to aligned coordinates
    rotated_points = centered @ R
    return rotated_points


def build_interior_surface_mesh(points: np.ndarray, max_angle_from_up_deg: float = 50.0) -> trimesh.Trimesh:
    """
    Build a triangulated mesh from PCA-rotated points and keep only faces
    whose normals are within `max_angle_from_up_deg` of +Z.
    """
    points = np.asarray(points, dtype=float)
    if points.ndim != 2 or points.shape[1] != 3:
        raise ValueError("points must have shape (n, 3).")
    if points.shape[0] < 3:
        raise ValueError("At least 3 points are required to build a mesh.")

    # Triangulate in 2D (XY), using all input points as 3D vertices
    tri = Delaunay(points[:, :2])
    mesh = trimesh.Trimesh(vertices=points, faces=tri.simplices, process=False)

    # Keep only faces oriented toward +Z
    up = np.array([0.0, 0.0, 1.0])
    cos_threshold = np.cos(np.deg2rad(max_angle_from_up_deg))
    keep_mask = (mesh.face_normals @ up) >= cos_threshold

    if not np.any(keep_mask):
        raise ValueError("No triangles meet the +Z normal threshold.")

    keep_faces = np.nonzero(keep_mask)[0]
    mesh = mesh.submesh([keep_faces], append=True, repair=True)
    mesh.remove_unreferenced_vertices()
    return mesh


def build_landmark_spheres(points: np.ndarray) -> trimesh.Trimesh:
    """
    Build a sphere mesh at each landmark point and return the combined mesh.
    """
    points = np.asarray(points, dtype=float)
    if points.ndim != 2 or points.shape[1] != 3:
        raise ValueError("points must have shape (n, 3).")
    if points.shape[0] == 0:
        raise ValueError("No points available to convert to spheres.")

    # Choose a radius relative to point spread
    bbox_min = points.min(axis=0)
    bbox_max = points.max(axis=0)
    diag = np.linalg.norm(bbox_max - bbox_min)
    sphere_radius = max(diag * 0.01, 1e-3)

    base_sphere = trimesh.creation.icosphere(subdivisions=2, radius=sphere_radius)

    sphere_meshes = []
    for p in points:
        s = base_sphere.copy()
        s.apply_translation(p)
        sphere_meshes.append(s)

    return trimesh.util.concatenate(sphere_meshes)


def save_mesh(mesh: trimesh.Trimesh, filename: str):
    """
    Save the mesh to a PLY file.
    """
    mesh.export(filename)


faces = {
    "interior": [
        "Left Interior Platform Outline",
        "Right Interior Platform Outline",
        "Flake Edge Landmarks",
        "Ventral Surface",
        "Point of percussion",
        "Left platform side",
        "Right platform side",
        "Rigth platform side",
    ],
    "exterior": [
        "Exterior Platform Outline",
        "Flake Edge Landmarks",
        "Dorsal Surface",
        "Left platform side",
        "Right platform side",
        "Rigth platform side",
    ],
    "platform": [
        "Exterior Platform Outline",
        "Left Interior Platform Outline",
        "Right Interior Platform Outline",
        "Point of percussion",
        "Left platform side",
        "Right platform side",
        "Rigth platform side",
        "Platform Surface",
    ],
}

surfacelandmarks = pd.read_csv("E:/00 Current Research/Hemisphere-EPAPD scans/Flake Scans/Flake Landmarks/csv-surface-landmarks/Hemisphere-flakes-surface-landmarks.csv", sep = " ")

target_faces = ['interior', 'exterior', 'platform']
all_squids = sorted(surfacelandmarks['squid__squid'].dropna().unique())

rows = []
for target_squid in all_squids:
    for face in target_faces:
        try:
            points = get_landmark_points(surfacelandmarks, target_squid, faces[face])
            points = pca_rotate_points_onto_xy(points)
            mesh = build_interior_surface_mesh(points)
            area = float(mesh.area)
            rows.append({
                'squid': target_squid,
                'face': face,
                'area': area,
                'n_points': int(points.shape[0]),
                'status': 'ok',
                'error': None,
            })
        except Exception as e:
            rows.append({
                'squid': target_squid,
                'face': face,
                'area': np.nan,
                'n_points': 0,
                'status': 'error',
                'error': str(e),
            })
areas_df = pd.DataFrame(rows)
output_csv = 'E:/00 Current Research/Hemisphere-EPAPD/Data-Raw/surface_face_areas_by_squid2.csv'
areas_df.to_csv(output_csv, index=False)

print(f"Saved area summary to {output_csv}")
print(areas_df.head())
# End of script.

