class_name PixelOverCamera3DManager extends PixelOverNode3DManager

 input_camera3d_projection: = InputSelectData.new ('camera3d_projection')
 input_camera3d_fov: = InputNumberData.new ('camera3d_fov')
 input_camera_zoom: = InputNumberData.new ('camera_zoom')
 input_camera_pixel_snap: = InputBoolData.new ('camera_pixel_snap')

 set_camera3d_projection (_value):
 ()
 ()

 set_camera3d_fov (_value):
 ()

 set_camera_zoom (_value):
 ()

 set_camera_pixel_snap (_value):
 ()


 is_orthogonal () -> bool:
 input_camera3d_projection.get_value () == Camera3D.PROJECTION_ORTHOGONAL

 get_zoom () -> float:
 max (input_camera_zoom.get_value (), 0.01)


 init_from_layer_view ():
 layer = get_layer ()
 layer == None or ! layer.po_node or ! po_node:
  
 layer_camera: Camera3D = layer.po_node.camera
 layer_camera == None or ! layer_camera.is_inside_tree ():
  
 xf: Transform3D = layer_camera.global_transform
 source = layer.active_camera
 source is PixelOverCamera3DManager:

  .set_value (source.input_camera3d_projection.get_value ())
  .set_value (source.input_camera3d_fov.get_value ())
  .set_value (source.input_camera_zoom.get_value ())
  .set_value (source.input_camera_pixel_snap.get_value ())
 :
  .set_value (layer.input_camera_projection.get_value ())
  .set_value (layer.input_camera_fov.get_value ())
  .set_value (1.0)
  is_orthogonal () and project_node:


   vp_size: = Vector2 (layer_camera.get_viewport ().get_visible_rect ().size)
   px_size: = layer_camera.size / maxf (vp_size.x, vp_size.y)
   shift: Vector2 = (project_node.get_camera_frame_rect ().get_center () - vp_size / 2.0) * px_size
   b: = xf.basis.orthonormalized ()
   .origin += b.x * shift.x - b.y * shift.y
 (xf, False)
 ()

 _get_layer_root () -> Node3D:
 layer = get_layer ()
 layer and layer.po_node:
  layer.po_node.layer_3dposition
 None


 get_view_data () -> Dictionary:
 xf: = Transform3D.IDENTITY
 po_node and po_node.is_inside_tree ():
  = po_node.global_transform
  root: = _get_layer_root ()
  root:
   = root.global_transform.affine_inverse () * xf
 layer = get_layer ()
 input_camera_pixel_snap.get_value () and is_orthogonal () and layer and layer.po_node:
  .origin = snap_view_origin (xf, layer.po_node.pixel_size / get_zoom ())
 {
  : xf,
  : input_camera3d_projection.get_value (),
  : input_camera3d_fov.get_value (),
  : input_camera_zoom.get_value (),
  : input_camera_pixel_snap.get_value (),
 





 func snap_view_origin (xf: Transform3D, step: float) -> Vector3:
 TIE_TOLERANCE: = 0.001
 b: = xf.basis.orthonormalized ()
 o: = xf.origin
 x: = floorf (o.dot (b.x) / step + 0.5 + TIE_TOLERANCE) * step
 y: = - floorf (- o.dot (b.y) / step + 0.5 + TIE_TOLERANCE) * step
 b.x * x + b.y * y + b.z * o.dot (b.z)


 get_frustum_corners_3d (distance_px: float) -> PackedVector3Array:
 res: = PackedVector3Array ()
 layer = get_layer ()
 ! po_node or ! layer or ! layer.po_node or project_node == None:
  res
 ps: float = layer.po_node.pixel_size
 frame: Vector2 = project_node.get_camera_frame_rect ().size
 frame.x <= 0.0 or frame.y <= 0.0:
  = Vector2.ONE
 distance: = distance_px * ps
 half: Vector2
 is_orthogonal ():
  = frame * ps / get_zoom () / 2.0
 :

  canvas: Vector2 = project_node.get_canvas_max_size ()
  long_side: = maxf (canvas.x, canvas.y) if canvas.x > 0.0 and canvas.y > 0.0 else maxf (frame.x, frame.y)
  = frame / long_side * distance * tan (deg_to_rad (input_camera3d_fov.get_value ()) / 2.0)
 xf: Transform3D = po_node.global_transform if po_node.is_inside_tree () else Transform3D.IDENTITY
 c in [Vector2 (-1, 1), Vector2 (1, 1), Vector2 (1, -1), Vector2 (-1, -1)]:
  .push_back (xf * Vector3 (c.x * half.x, c.y * half.y, - distance))
 res



 orbit_to_basis (view_basis: Basis, pivot_depth: float, request: = True):
 ! po_node or ! po_node.is_inside_tree ():
  
 xf: Transform3D = po_node.global_transform
 b: = xf.basis.orthonormalized ()
 pivot: = xf.origin - b.z * pivot_depth
 r: = view_basis.orthonormalized () * b.inverse ()
 (Transform3D (r * xf.basis, pivot + r * (xf.origin - pivot)), request)

 is_in_use () -> bool:
 project_node == None or is_deleted () or ! is_inside_tree ():
  False
 k in get_tree ().get_nodes_in_group ('pixel_over_shader_layer_manager'):
  k.project_node == project_node and ! k.is_deleted () and k.active_camera == self:
   True
 False


 is_assigned () -> bool:
 project_node == None or is_deleted () or ! is_inside_tree ():
  False
 k in get_tree ().get_nodes_in_group ('pixel_over_shader_layer_manager'):
  k.project_node == project_node and ! k.is_deleted () and k.get_assigned_camera () == self:
   True
 False


 is_transform_tool_hidden () -> bool:
 project_node != None and project_node.is_camera_result () and is_in_use ()

 can_have_children () -> bool:
 False

 get_related_dimension_type (po_node_manager):
 is_same_dimension (po_node_manager):
  type
 'camera2d'

 set_object_basis_3d (value: int):
 (value)
 ()

 _hide_unused_inputs ():
 input in [input_object_scale_3d, input_object_global_scale_3d, input_shader_manager]:
  input:
   .visible = False
 .visible = ! is_orthogonal ()
 .visible = is_orthogonal ()

 create_transform_tool (main_node: Node, selected: = False) -> TransformTool:
 selected:
  None
 = preload ('res://scene/editor/tool/transform_tool_camera_3d.tscn').instantiate ()
 .main_node = main_node
 .linked_po_node = self
 .linked_position_input = input_object_position_3d
 .linked_rotation_input = input_object_rotation_3d
 .linked_scale_input = input_object_scale_3d
 transform_tooltip

 _init ():
 ()

 _before_ready ():
 = tr ('Camera 3D')
 = 'camera3d'
 = Global.camera_icon

 _ready ():
 ._ready ()
 ('pixel_over_camera3d_manager')
 ()

 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_camera3d.tscn').instantiate ()
 po_node