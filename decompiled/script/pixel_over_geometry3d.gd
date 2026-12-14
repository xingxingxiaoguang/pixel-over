class_name PixelOverGeometry3D

 func get_camera_axis (camera: Camera3D) -> Vector3:
 camera.global_transform.basis.z.normalized ()

 func get_unprojected (camera: Camera3D, pos: Vector3) -> Vector2:
 camera:


  camera.projection != Camera3D.PROJECTION_ORTHOGONAL and (pos * camera.get_camera_transform ()).z == 0.0:
   Vector2 ()
  camera.unproject_position (pos)
 Vector2.ZERO




 func project_ray_origin (camera: Camera3D, pos: Vector2) -> Vector3:
 camera.projection != Camera3D.PROJECTION_FRUSTUM:
  camera.project_ray_origin (pos)
 ! _can_project (camera):
  Vector3 ()
 camera.get_camera_transform ().origin

 func project_ray_normal (camera: Camera3D, pos: Vector2) -> Vector3:
 camera.projection != Camera3D.PROJECTION_FRUSTUM:
  camera.project_ray_normal (pos)
 ! _can_project (camera):
  Vector3 ()
 (camera.get_camera_transform ().basis * get_near_plane_point (camera, pos)).normalized ()


 func project_position (camera: Camera3D, pos: Vector2, depth: float) -> Vector3:
 camera.projection != Camera3D.PROJECTION_FRUSTUM:
  camera.project_position (pos, depth)
 ! _can_project (camera):
  Vector3 ()
 p: = get_near_plane_point (camera, pos)
 camera.get_camera_transform () * (p * depth / - p.z)


 func get_near_plane_point (camera: Camera3D, pos: Vector2) -> Vector3:
 ! _can_project (camera):
  Vector3 ()
 vp_size: Vector2 = camera.get_viewport ().get_visible_rect ().size
 ndc: = Vector4 (pos.x / vp_size.x * 2.0 - 1.0, 1.0 - pos.y / vp_size.y * 2.0, -1.0, 1.0)
 p: Vector4 = camera.get_camera_projection ().inverse () * ndc
 Vector3 (p.x, p.y, p.z) / p.w


 func _can_project (camera: Camera3D) -> bool:
 ! camera.is_inside_tree ():
  False
 vp_size: Vector2 = camera.get_viewport ().get_visible_rect ().size
 vp_size.x > 0.0 and vp_size.y > 0.0

 func get_projected (camera: Camera3D, pos: Vector2, plane = None) -> Vector3:
 ! camera:
  Vector3.ZERO
 res: = Vector3.ZERO
 plane is Plane:
  from = project_ray_origin (camera, pos)
  dir = project_ray_normal (camera, pos)
  plane.intersects_ray (from, dir):
   = plane.intersects_ray (from, dir)
 :
  = project_position (camera, pos, camera.position.z)
 res == None:
  Vector3.ZERO
 ! is_nan (res.x) and ! is_nan (res.y) and ! is_nan (res.y):
  res
 :
  Vector3.ZERO

 func get_projected_on_axes (camera: Camera3D, pos: Vector2, global_transform: Transform3D, axes: = Vector3.ONE) -> Vector3:
 plane = _get_plane_from_axes (camera, global_transform, axes)

 get_projected (camera, pos, plane)

 func _get_plane_from_axes (camera: Camera3D, global_transform: Transform3D, axes: Vector3):
 debug: = False
 normal: = _get_normal_from_axes (axes)
 normal2: = _get_normal_from_axes (axes, True)
 global_normal: Vector3 = global_transform.basis * (normal.normalized ()).normalized ()
 global_normal2: Vector3 = global_transform.basis * (normal2.normalized ()).normalized ()
 unp_o: Vector2 = get_unprojected (camera, global_transform.origin)
 global_normal2 != None and global_normal != None:
  d2: = unp_o.distance_to (get_unprojected (camera, global_transform.origin + global_normal2))
  d: = unp_o.distance_to (get_unprojected (camera, global_transform.origin + global_normal))
  d2 < d:
   = global_normal2
 global_normal == None:
  = global_normal2
 plane = None
 global_normal != Vector3.ZERO:
  d: float = global_transform.origin.dot (global_normal)
  = Plane (global_normal, d)
 plane

 func _get_normal_from_axes (axes3d: Vector3, variant = False) -> Vector3:
 normal: Vector3 = Vector3.ZERO
 axes3d.length_squared () == 1:
  axes3d.y == 1:
   variant:
    = Vector3 (0, 0, 1)
   :
    = Vector3 (1, 0, 0)
  axes3d.z == 1:
   variant:
    = Vector3 (0, 1, 0)
   :
    = Vector3 (1, 0, 0)
  axes3d.x == 1:
   variant:
    = Vector3 (0, 0, 1)
   :
    = Vector3 (0, 1, 0)
 axes3d.length_squared () == 2:
  = Vector3.ONE - axes3d
 normal



 func set_basis_euler_yxz (basis: Basis, p_euler: Vector3) -> Basis:
 Basis.from_euler (p_euler, EULER_ORDER_YXZ)

 func set_basis_scale (basis: Basis, scale: Vector3) -> Basis:
 .x = basis.x.normalized () * scale.x
 .y = basis.y.normalized () * scale.y
 .z = basis.z.normalized () * scale.z
 basis

 func set_basis_rotation_euler (basis: Basis, euler: Vector3) -> Basis:
 scale: = basis.get_scale ()
 = set_basis_euler_yxz (basis, euler)
 = set_basis_scale (basis, scale)
 basis







 func get_euler_closest (basis: Basis, reference_deg: Vector3) -> Vector3:
 e: Vector3 = basis.get_rotation_quaternion ().get_euler ()
 = Vector3 (rad_to_deg (e.x), rad_to_deg (e.y), rad_to_deg (e.z))
 candidates: Array [Vector3] = []
 is_equal_approx (absf (e.x), 90.0) and is_zero_approx (e.z):


  z: = reference_deg.z
  y: = (e.y + e.z - z) if e.x < 0.0 else (e.y - e.z + z)
  .push_back (Vector3 (e.x, y, z))
 :
  .push_back (e)
  .push_back (Vector3 (180.0 - e.x, e.y + 180.0, e.z + 180.0))
 best: = reference_deg
 best_dist: = INF
 c in candidates:
  = Vector3 (_get_closest_angle (c.x, reference_deg.x), _get_closest_angle (c.y, reference_deg.y), _get_closest_angle (c.z, reference_deg.z))
  dist: = c.distance_squared_to (reference_deg)
  dist < best_dist:
   = dist
   = c
 best


 func _get_closest_angle (angle: float, reference: float) -> float:
 reference + wrapf (angle - reference, -180.0, 180.0)