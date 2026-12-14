class_name PixelOverCamera2DManager extends PixelOverNode2DManager

 input_camera_zoom: = InputNumberData.new ('camera_zoom')
 input_camera_pixel_snap: = InputBoolData.new ('camera_pixel_snap')

 set_camera_zoom (_value):
 ()

 set_camera_pixel_snap (_value):
 ()

 get_zoom () -> float:
 max (input_camera_zoom.get_value (), 0.01)


 get_frame_size () -> Vector2:
 project_node == None:
  Vector2.ZERO
 project_node.get_camera_frame_rect ().size / get_zoom ()





 compute_view_transform (frame_rect: Rect2) -> Transform2D:
 g: = get_global_transform ()
 snap: bool = input_camera_pixel_snap.get_value ()
 c: = (g.origin + Vector2 (0.5, 0.5)).floor () if snap else g.origin
 z: = get_zoom ()
 view: = Transform2D (- g.get_rotation (), Vector2 (z, z), 0.0, frame_rect.get_center ()) * Transform2D (0.0, - c)
 snap:

  .origin = (view.origin + Vector2 (0.5, 0.5)).floor ()
 view

 _refresh_frame_size ():
 po_node is PixelOverCamera2D:
  .frame_size = get_frame_size ()
  .frame_rect = get_local_frame_rect ()






 get_local_frame_rect () -> Rect2:
 project_node == None:
  Rect2 ()
 frame: Rect2 = project_node.get_camera_frame_rect ()
 to_local: Transform2D = (compute_view_transform (frame) * get_global_transform ()).affine_inverse ()
 res: = Rect2 (to_local * frame.position, Vector2.ZERO)
 corner in [Vector2 (frame.end.x, frame.position.y), frame.end, Vector2 (frame.position.x, frame.end.y)]:
  = res.expand (to_local * corner)
 res



 _update_transform ():
 ()
 ()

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
 'camera3d'

 set_object_basis (value: int):
 (value)
 ()

 _hide_unused_inputs ():
 input in [input_object_scale, input_object_global_scale, input_object_skew, input_object_global_skew, input_shader_manager]:
  input:
   .visible = False

 create_transform_tool (main_node: Node, selected: = False) -> TransformTool:
 selected:
  None
 = preload ('res://scene/editor/tool/transform_tool_camera_2d.tscn').instantiate ()
 .main_node = main_node
 .linked_po_node = self
 transform_tooltip

 _init ():
 ()

 _before_ready ():
 = tr ('Camera 2D')
 = 'camera2d'
 = Global.camera_icon

 _ready ():
 ._ready ()
 ('pixel_over_camera2d_manager')
 ()

 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_camera2d.tscn').instantiate ()
 ()
 po_node