class_name PixelOverShader3DLayer extends PixelOverShaderLayer

 camera_updated
 settings_updated
 depth_changed

 var layer_3dposition: = get_node ('viewport/root')
 var camera: Camera3D = $viewport / camera_cont / camera
 var camera_depth_buffer: Camera3D = $viewport_depth_buffer / camera
 var cache_depth_buffer: = $viewport_depth_buffer / camera / cache
 cameras: Array
 var directional_light: = $viewport / camera_cont / directional_light
 edges_3d: PackedVector3Array
 pixel_size: = 1.0 / 32.0: set = set_pixel_size

 buffer_auto: = True
 buffer_min: = -10.0
 buffer_max: = 10.0

 need_update_depth: = False



 view_camera3d = None

 layer_camera_projection: = Camera3D.PROJECTION_PERSPECTIVE
 layer_camera_fov: = 75.0
 layer_camera_rotation: = Vector3.ZERO
 layer_camera_size: = 100.0
 _cam_pos_pending: = False

 _layer_view_camera: Camera3D

 set_main_layer (new_main_layer: PixelOverShaderLayer):
 = new_main_layer
 main_layer and main_layer != self:
  .camera_updated.connect (_main_layer_camera_updated)
  .settings_updated.connect (_main_layer_settings_updated)
  .depth_changed.connect (_main_layer_depth_changed)
  .call_deferred ()
  .call_deferred ()

 _main_layer_depth_changed ():
 ! main_layer or main_layer == self:
  
 ()

 _main_layer_settings_updated ():
 ! main_layer or main_layer == self:
  
 = main_layer.buffer_auto
 = main_layer.buffer_min
 = main_layer.buffer_max
 .visible = main_layer.directional_light.visible
 .light_color = main_layer.directional_light.light_color
 .light_energy = main_layer.directional_light.light_energy
 .rotation_degrees = main_layer.directional_light.rotation_degrees
 .world_3d.environment.ambient_light_color = main_layer.viewport.world_3d.environment.ambient_light_color
 .world_3d.environment.background_color = main_layer.viewport.world_3d.environment.background_color
 .world_3d.environment.ambient_light_energy = main_layer.viewport.world_3d.environment.ambient_light_energy
 .world_3d.environment.background_energy_multiplier = main_layer.viewport.world_3d.environment.background_energy_multiplier
 .msaa_3d = main_layer.viewport.msaa_3d
 ('update_all_viewports')


 _main_layer_camera_updated ():
 ! main_layer or main_layer == self:
  
 = main_layer.view_camera3d
 = main_layer.pixel_size
 camera:

  .get_parent ().transform = main_layer.camera.get_parent ().transform
 ()
 ()



 _copy_main_layer_camera_settings ():
 i in cameras.size ():
  c: Camera3D = cameras [i]
  from: Camera3D = main_layer.cameras [i] if i < main_layer.cameras.size () else main_layer.camera
  c and from:
   .projection = from.projection
   .fov = from.fov
   .size = from.size
   .keep_aspect = from.keep_aspect
   .h_offset = from.h_offset
   .v_offset = from.v_offset
   .frustum_offset = from.frustum_offset

 set_pixel_size (value: float):
 = value
 ()


 get_unprojected (pos: Vector3) -> Vector2:
 camera.unproject_position (pos)

 debug_line (from: Vector3, to: Vector3, clear = True, a: = 1.0):
 geo = $viewport / immediate_geometry
 clear:
  .clear ()
 .begin (Mesh.PRIMITIVE_LINES)
 c: = Color.PURPLE
 .a = a
 .set_color (c)
 .add_vertex (from)
 .add_vertex (to)
 .end ()

 debug_basis (b: Basis, clear: = True, a: = 1.0):
 t = Transform3D (b, Vector3.ZERO)
 (t, clear, a)

 debug_transform (t: Transform3D, clear: = True, a: = 1.0):
 o = t.origin
 x = t * (Vector3.RIGHT)
 z = t * (Vector3.FORWARD)
 y = t * (Vector3.UP)
 geo = $viewport / immediate_geometry
 clear:
  .clear ()
 .begin (Mesh.PRIMITIVE_LINES)
 c = Color.RED
 .a = a
 .set_color (c)
 .add_vertex (o)
 .add_vertex (x)
 = Color.GREEN
 .a = a
 .set_color (c)
 .add_vertex (o)
 .add_vertex (y)
 = Color.BLUE
 .a = a
 .set_color (c)
 .add_vertex (o)
 .add_vertex (z)
 .end ()

 debug_clear ():
 geo = $viewport / immediate_geometry
 .clear ()

 debug_plane (plane: Plane, origin: Vector3, clear: = True):
 geo = $viewport / immediate_geometry
 clear:
  .clear ()
 .begin (Mesh.PRIMITIVE_TRIANGLES)
 y: = plane.normal
 x: = Vector3 (y.y, - y.x, 0).normalized ()
 z: = y.cross (x).normalized ()

 t = Transform3D (x, y, z, plane.project (origin))
 a = t * (Vector3 (-1, 0, 1))
 b = t * (Vector3 (-1, 0, -1))
 c = t * (Vector3 (1, 0, 1))
 d = t * (Vector3 (1, 0, -1))
 .set_color (Color.PALE_VIOLET_RED)
 .set_normal (plane.normal)
 .add_vertex (a)
 .set_normal (plane.normal)
 .add_vertex (b)
 .set_normal (plane.normal)
 .add_vertex (c)

 .set_color (Color.ROSY_BROWN)
 .set_normal (plane.normal)
 .add_vertex (c)
 .set_normal (plane.normal)
 .add_vertex (b)
 .set_normal (plane.normal)
 .add_vertex (d)


 .end ()

 .begin (Mesh.PRIMITIVE_LINES)
 .set_color (Color.WHITE)
 .add_vertex (origin)
 .add_vertex (origin + plane.normal)
 .end ()


 set_position (new_pos: Vector2):
 ()

 .set_position (new_pos)

 set_canvas_max_size (new_size: Vector2):
 .set_canvas_max_size (new_size)
 c in cameras:
  new_size.x > new_size.y:
   .keep_aspect = Camera3D.KEEP_WIDTH
  :
   .keep_aspect = Camera3D.KEEP_HEIGHT
 ()


 update_fov (new_value: float):
 = new_value
 c in cameras:
  c:
   .fov = new_value
 ()

 set_camera_projection (new_value: int):
 = new_value
 c in cameras:
  c:
   .projection = new_value
 ()

 set_camera_rotation (new_value: Vector3):
 = new_value
 camera:
  .get_parent ().rotation_degrees = new_value
  ()



 set_view_camera3d (data) -> void:
 data == view_camera3d:
  
 view_camera3d == None and camera:

  = camera.size
 = data
 data == None:
  ()

 is_inside_tree ():
  ()
 :
  = True

 _notification (what):
 what == NOTIFICATION_POST_ENTER_TREE and _cam_pos_pending:
  = False
  ()

 _restore_layer_camera ():
 ! camera:
  
 cont: Node3D = camera.get_parent ()
 .transform = Transform3D.IDENTITY
 .rotation_degrees = layer_camera_rotation
 c in cameras:
  c:
   .projection = layer_camera_projection
   .fov = layer_camera_fov
   .size = layer_camera_size
   .keep_aspect = _get_canvas_keep_aspect ()
   .h_offset = 0.0
   .v_offset = 0.0
   .frustum_offset = Vector2.ZERO


 _get_canvas_keep_aspect () -> Camera3D.KeepAspect:
 Camera3D.KEEP_WIDTH if viewport.size.x > viewport.size.y else Camera3D.KEEP_HEIGHT

 update_camera_transform (c: Camera3D):
 .projection = camera.projection
 .fov = camera.fov
 .size = camera.size
 .global_transform = camera.global_transform

 _update_cam_pos ():
 camera and view_camera3d != None:
  ()
  
 camera:
  camera.projection == Camera3D.PROJECTION_PERSPECTIVE:
   angle: = deg_to_rad (camera.fov / 2)
   .position.z = max (viewport.size.x, viewport.size.y) / 2 / tan (angle) * pixel_size
  :
   c in cameras:
    c:
     .size = max (0.1, max (viewport.size.x, viewport.size.y) * pixel_size)
   .position.z = camera.size
  c in cameras:
   c:
    .global_transform = camera.global_transform

  new_pos: = layer_3dposition.get_viewport ().get_camera_3d ().project_position (- get_canvas_position (), camera.position.z)
  ! is_nan (new_pos.x):
   .position = new_pos

  ()
  .emit ()



 _update_cam_from_view ():
 main_layer and main_layer != self:

  .get_parent ().transform = main_layer.camera.get_parent ().transform
  .transform = main_layer.camera.transform
  ()
 :
  (view_camera3d)
  ()

 c in cameras:
  c and c != camera:
   .transform = camera.get_parent ().transform * camera.transform
 ()
 .emit ()



 get_layer_view_camera () -> Camera3D:
 view_camera3d == None:
  camera
 ! is_instance_valid (_layer_view_camera):
  ()
 _layer_view_camera if is_instance_valid (_layer_view_camera) else camera



 _update_layer_view_camera ():
 main_layer != self or ! is_inside_tree ():
  
 ! is_instance_valid (_layer_view_camera):

  = Camera3D.new ()
  new_cont: = Node3D.new ()
  .add_child (_layer_view_camera)
  .add_child (new_cont)
 c: = _layer_view_camera
 cont: Node3D = c.get_parent ()
 .transform = Transform3D.IDENTITY
 .rotation_degrees = layer_camera_rotation
 .keep_aspect = _get_canvas_keep_aspect ()
 .projection = layer_camera_projection
 .fov = layer_camera_fov

 c.projection == Camera3D.PROJECTION_PERSPECTIVE:
  angle: = deg_to_rad (c.fov / 2)
  .position = Vector3 (0, 0, max (viewport.size.x, viewport.size.y) / 2 / tan (angle) * pixel_size)
 :
  .size = max (0.1, max (viewport.size.x, viewport.size.y) * pixel_size)
  .position = Vector3 (0, 0, c.size)
 root_pos: = c.project_position (- get_canvas_position (), c.position.z)
 ! is_nan (root_pos.x):
  .position = layer_3dposition.position - root_pos





 _place_cameras_from_view (data: Dictionary):
 vp_size: = Vector2 (viewport.size)
 long_side: = maxf (vp_size.x, vp_size.y)

 ortho: bool = data.projection == Camera3D.PROJECTION_ORTHOGONAL
 fov: float = clampf (data.fov, 1.0, 179.0)
 half_fov: = deg_to_rad (fov) / 2.0
 size: = maxf (0.1, long_side * pixel_size) / maxf (data.zoom, 0.01)
 distance: = size if ortho else long_side / 2.0 / tan (half_fov) * pixel_size
 target: Vector2 = data.frame_rect.get_center ()
 ortho and data.pixel_snap:
  = (target + Vector2 (0.5, 0.5)).floor ()

 shift: = Vector2 (target.x - vp_size.x / 2.0, vp_size.y / 2.0 - target.y)
 eye: Transform3D = (layer_3dposition.transform * data.transform).orthonormalized ()
 .get_parent ().transform = eye * Transform3D (Basis.IDENTITY, Vector3 (0, 0, - distance))
 .transform = Transform3D (Basis.IDENTITY, Vector3 (0, 0, distance))
 c in cameras:
  ! c:
   
  .fov = fov
  offset: = Vector2.ZERO
  ortho:

   .keep_aspect = _get_canvas_keep_aspect ()
   .projection = Camera3D.PROJECTION_ORTHOGONAL
   .size = size
   .frustum_offset = Vector2.ZERO
   = - shift * size / long_side
  shift.is_zero_approx ():
   .keep_aspect = _get_canvas_keep_aspect ()
   .projection = Camera3D.PROJECTION_PERSPECTIVE
   .frustum_offset = Vector2.ZERO
  :


   near_per_px: float = 2.0 * c.near * tan (half_fov) / long_side
   .keep_aspect = Camera3D.KEEP_HEIGHT
   .set_frustum (near_per_px * vp_size.y, - shift * near_per_px, c.near, c.far)
  .h_offset = offset.x
  .v_offset = offset.y

 _update_cam_far ():
 new_far: = 0.0
 k in edges_3d:
  p: = camera.to_global (Vector3 (0, 0, camera.to_local (k).z))
  d: float = p.distance_to (camera.global_transform.origin)
  d > new_far:
   = d

 = max (0.1, new_far + 0.001)
 c in cameras:
  c:
   .far = new_far

 set_render_msaa (value: Viewport.MSAA):
 .msaa_3d = value
 .emit ()
 ('update_all_viewports')

 set_ambient_color (value: Color):
 .world_3d.environment.ambient_light_color = value
 .world_3d.environment.background_color = value
 .emit ()
 ('update_all_viewports')
 set_ambient_intensity (value: float):
 .world_3d.environment.ambient_light_energy = value
 .world_3d.environment.background_energy_multiplier = value
 .emit ()
 ('update_all_viewports')
 set_light (value: bool):
 .visible = value
 .emit ()
 ('update_all_viewports')
 set_light_color (value: Color):
 .light_color = value
 .emit ()
 ('update_all_viewports')
 set_light_intensity (value: float):
 .light_energy = value
 .emit ()
 ('update_all_viewports')
 set_light_rotation (value: Vector3):
 .rotation_degrees = value
 .emit ()
 ('update_all_viewports')


 update_buffer (bauto, bmin, bmax):
 = bauto
 = bmin
 = bmax
 ()
 .emit ()
 ('update_all_viewports')


 get_children_recursive (nodes = layer_3dposition.get_children ()):
 all_children: = []
 n in nodes:
  n is Node3D:
   .push_back (n)
   n.get_child_count () > 0:
    += get_children_recursive (n.get_children ())
 all_children

 _layer_position ():
 layer_3dposition

 _ready ():
 ._ready ()
 .world_3d.environment = viewport.world_3d.environment.duplicate ()
 = [$viewport / camera_cont / camera, $viewport_buffer / camera, camera_depth_buffer]

 _process (delta):
 need_update_depth:
  ()
 (delta)

 _update_depth ():
 = []
 i: = 0
 node in get_children_recursive (main_layer.layer_3dposition.get_children ()):
  (node is PixelOverVisual3D or node is PixelOverScene3D) and node.is_visible_in_tree ():
   ! node is PixelOverMesh or node.get_mesh ():
    += node.get_global_edges_3d (node.get_aabb_draw ())
 ()
 changed: bool = cache_depth_buffer.update_depth (edges_3d, buffer_auto, buffer_min, buffer_max)
 changed:
  .emit ()



 update_all_viewports ():
 = True
 ()