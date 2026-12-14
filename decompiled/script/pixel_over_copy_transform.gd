class_name PixelOverCopyTransform







 UI_REFRESH_META: = 'copy_transform_ui_refresh_pending'

 MIN_SCALE: = 0.001




 func is_valid_target (follower, target) -> bool:
 ! is_instance_valid (follower) or ! is_instance_valid (target):
  False
 ! target is PixelOverNodeManager or target.is_deleted ():
  False
 visited: = {}
 queue: = [target]
 ! queue.is_empty ():
  t = queue.pop_back ()
  ! is_instance_valid (t) or visited.has (t):
   
  [t] = True
  t == follower or t.is_child_of (follower):
   False
  k in [t] + get_manager_ancestors (t):
   k.has_method ('is_constraint_copy_transform') and k.is_constraint_copy_transform () and k.get_copy_target ():
    .push_back (k.get_copy_target ())
 k in [follower, target]:
  ! k.is_2d () and ! k.get_camera_3d ():
   False
 True

 func get_manager_ancestors (m: Node) -> Array:
 res: = []
 parent = m.get_parent ()
 parent is PixelOverNodeManager:
  .push_back (parent)
  = parent.get_parent ()
 res

 func is_active_follower (m) -> bool:
 is_instance_valid (m) and m.has_method ('is_copy_transform_active') and m.is_copy_transform_active ()



 func get_dependency_priority (m) -> int:
 ! is_instance_valid (m):
  0
 res: = 0
 k in [m] + get_manager_ancestors (m):
  is_active_follower (k):
   = max (res, k.process_priority)
 res


 func solve_dependencies (m):
 ! is_instance_valid (m):
  
 chain: = get_manager_ancestors (m)
 .reverse ()
 .push_back (m)
 k in chain:
  is_active_follower (k):
   ._apply_copy_transform ()



 func solve_for_2d (target, follower = None) -> Dictionary:
 res: = {}
 ! is_instance_valid (target):
  res
 target.is_2d ():
  ['position'] = target.get_global_position ()
  ['rotation'] = target.get_global_rotation ()
  ['scale'] = target.get_global_scale ()
  ['skew'] = target.get_global_skew ()
  res
 gt: Transform3D = target.get_global_transform ()
 pos = to_canvas (target, gt.origin, follower)
 pos != None:
  ['position'] = pos


 axes: = get_2d_axes (target, True)
 x = get_projected_axis (target, gt.origin, axes [0], follower)
 y = get_projected_axis (target, gt.origin, axes [1], follower)
 x == None or y == None or (x.length () < MIN_SCALE and y.length () < MIN_SCALE):
  res

 x.length () < MIN_SCALE:
  = y.rotated (- PI / 2).normalized () * MIN_SCALE
 y.length () < MIN_SCALE:
  = x.rotated (PI / 2).normalized () * MIN_SCALE
 t2d: = Transform2D (x, y, Vector2.ZERO)
 ['rotation'] = rad_to_deg (t2d.get_rotation ())
 ['skew'] = rad_to_deg (t2d.get_skew ())
 ['scale'] = t2d.get_scale ()
 res



 func is_screen_link (follower: PixelOverNodeManager, target) -> bool:
 ! is_instance_valid (target):
  False
 target.is_2d () or target.get_layer () != follower.get_layer ()



 func solve_for_3d (follower: PixelOverNodeManager, target, own_global: Transform3D) -> Dictionary:
 res: = {}
 ! is_instance_valid (target):
  res
 own_rotation: = own_global.basis.orthonormalized ()
 own_scale: = own_global.basis.get_scale ()
 target.is_2d ():
  origin = from_canvas (follower, target.get_global_position (), own_global.origin, follower)
  origin != None:
   ['origin'] = origin
  ['rotation'] = roll_around_view (follower, own_rotation, target.get_global_rotation (), follower)
  s2: Vector2 = target.get_global_scale ()
  ['scale'] = Vector3 (s2.x, s2.y, own_scale.z)
  res
 gt: Transform3D = target.get_global_transform ()
 ! is_screen_link (follower, target):
  ['origin'] = gt.origin
  ['rotation'] = gt.basis.orthonormalized ()
  ['scale'] = gt.basis.get_scale ()
  res
 canvas_pos = to_canvas (target, gt.origin, follower)
 canvas_pos != None:

  depth_point: = get_point_at_depth (follower, get_depth (target, gt.origin, follower), follower)
  origin = from_canvas (follower, canvas_pos, depth_point, follower)
  origin != None:
   ['origin'] = origin
   ['scale'] = gt.basis.get_scale () * perspective_factor (target, gt.origin, follower) / perspective_factor (follower, origin, follower)
 ['rotation'] = camera_basis (follower, follower) * camera_basis (target, follower).inverse () * gt.basis.orthonormalized ()
 res



 func update_sources (follower: PixelOverNodeManager, old_sources: Array) -> Array:
 sources: = []
 target = follower.get_copy_target () if follower.is_constraint_copy_transform () else None
 target and is_valid_target (follower, target):
  .push_back (target)

  k in get_manager_ancestors (target):
   k.has_method ('is_constraint_copy_transform') and k.is_constraint_copy_transform ():
    .push_back (k)
  k in [follower, target]:
   layer = k.get_layer ()
   layer and layer.has_signal ('camera_updated') and ! layer in sources:
    .push_back (layer)
 callable: = Callable (follower, '_copy_target_changed')
 s in old_sources:
  is_instance_valid (s) and ! s in sources:
   sig: String = 'camera_updated' if s.has_signal ('camera_updated') else 'direct_transform_changed'
   s.is_connected (sig, callable):
    .disconnect (sig, callable)
 s in sources:
  sig: String = 'camera_updated' if s.has_signal ('camera_updated') else 'direct_transform_changed'
  ! s.is_connected (sig, callable):
   .connect (sig, callable)
 sources


 func get_follow_priority (follower: PixelOverNodeManager, active: bool) -> int:
 ! active:
  0
 1 + get_dependency_priority (follower.get_copy_target ())



 func request_ui_refresh (project: Node):
 ! is_instance_valid (project) or project.has_meta (UI_REFRESH_META):
  
 .set_meta (UI_REFRESH_META, True)
 .call_deferred (project)

 func _refresh_ui (project: Node):
 ! is_instance_valid (project):
  
 .remove_meta (UI_REFRESH_META)
 k in project.get_po_children_recursive ():
  k.has_method ('_update_copy_transform_ui') and ! k.is_deleted ():
   ._update_copy_transform_ui ()

 func to_canvas (m: PixelOverNodeManager, p: Vector3, follower = None) -> Variant:
 camera: = _get_camera (m, follower)
 ! camera or camera.is_position_behind (p):
  None
 camera.unproject_position (p) + _get_canvas_offset (m)


 func from_canvas (m: PixelOverNodeManager, canvas_pos: Vector2, depth_point: Vector3, follower = None) -> Variant:
 camera: = _get_camera (m, follower)
 ! camera:
  None
 pos: = canvas_pos - _get_canvas_offset (m)
 plane: = Plane (view_axis (m, follower), depth_point)
 plane.intersects_ray (PixelOverGeometry3D.project_ray_origin (camera, pos), PixelOverGeometry3D.project_ray_normal (camera, pos))


 func perspective_factor (m: PixelOverNodeManager, p: Vector3, follower = None) -> float:
 camera: = _get_camera (m, follower)
 ! camera or camera.projection == Camera3D.PROJECTION_ORTHOGONAL:
  1.0
 depth: float = - (camera.global_transform.affine_inverse () * p).z
 depth <= 0:
  1.0
 camera.position.z / depth



 func get_2d_axes (m: PixelOverNodeManager, scaled: = False) -> Array:
 basis: Basis = m.get_global_transform ().basis
 axes: = [basis.y, basis.x] if m is PixelOverBone3DManager else [basis.x, - basis.y]
 ! scaled:
  i in axes.size ():
   [i] = axes [i].normalized ()
 axes


 func get_pixels_per_unit (m: PixelOverNodeManager, follower = None) -> float:
 camera: = _get_camera (m, follower)
 ! camera:
  1.0
 pivot: Vector3 = camera.global_transform.origin + view_axis (m, follower) * camera.position.z
 res: float = (camera.unproject_position (pivot + camera.global_transform.basis.x.normalized ()) - camera.unproject_position (pivot)).length ()
 res if res > 0.0 else 1.0



 func get_projected_axis (m: PixelOverNodeManager, origin: Vector3, axis: Vector3, follower = None) -> Variant:

 STEP: = 0.1
 camera: = _get_camera (m, follower)
 a: Vector3 = origin - axis * STEP
 b: Vector3 = origin + axis * STEP
 ! camera or camera.is_position_behind (a) or camera.is_position_behind (b):
  None
 (camera.unproject_position (b) - camera.unproject_position (a)) / (2.0 * STEP) / get_pixels_per_unit (m, follower)

 func get_main_axis (m: PixelOverNodeManager) -> Vector3:
 get_2d_axes (m) [0]


 func screen_angle (m: PixelOverNodeManager, origin: Vector3, axis: Vector3) -> Variant:
 a = to_canvas (m, origin)
 b = to_canvas (m, origin + axis)
 a == None or b == None:
  None
 dir: Vector2 = b - a
 dir.length () < 0.001:
  None
 rad_to_deg (dir.angle ())


 func get_depth (m: PixelOverNodeManager, p: Vector3, follower = None) -> float:
 camera: = _get_camera (m, follower)
 ! camera:
  0.0
 - (camera.global_transform.affine_inverse () * p).z

 func get_point_at_depth (m: PixelOverNodeManager, depth: float, follower = None) -> Vector3:
 camera: = _get_camera (m, follower)
 ! camera:
  Vector3.ZERO
 camera.global_transform.origin + view_axis (m, follower) * depth

 func view_axis (m: PixelOverNodeManager, follower = None) -> Vector3:
 camera: = _get_camera (m, follower)
 ! camera:
  Vector3.FORWARD
 - camera.global_transform.basis.z.normalized ()


 func roll_around_view (m: PixelOverNodeManager, b: Basis, degrees: float, follower = None) -> Basis:
 Basis (view_axis (m, follower), deg_to_rad (degrees)) * b

 func camera_basis (m: PixelOverNodeManager, follower = None) -> Basis:
 camera: = _get_camera (m, follower)
 ! camera:
  Basis.IDENTITY
 camera.global_transform.basis.orthonormalized ()







 func _get_camera (m: PixelOverNodeManager, follower = None) -> Camera3D:
 ! is_instance_valid (m):
  None
 layer = m.get_layer ()
 is_instance_valid (follower) and layer is PixelOverShader3DLayerManager and is_instance_valid (layer.po_node):
  cam = layer.active_camera
  is_instance_valid (cam) and (cam == follower or follower.is_ancestor_of (cam)):
   layer.po_node.get_layer_view_camera ()
 m.get_camera_3d ()

 func _get_canvas_offset (m: PixelOverNodeManager) -> Vector2:
 layer = m.get_layer ()
 layer and layer.po_node:
  layer.po_node.get_canvas_position ()
 Vector2.ZERO