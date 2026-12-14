class_name PixelOverMultiSelectManager extends PixelOverMultiManager

 input_group_position: = InputVec2Data.new ('group_position')
 input_group_size: = InputVec2Data.new ('group_size')
 input_group_rotation: = InputNumberData.new ('group_rotation')
 input_group_pivot_preset: = InputSelectData.new ('group_pivot_preset')
 input_group_pivot: = InputVec2Data.new ('group_pivot')
 input_group_skew: = InputNumberData.new ('group_skew')
 updating_transform: bool = False

 base_group_size: Vector2

 group_min_size: Vector2

 selected_po_managers_init_size: Dictionary

 true_pivot: Vector2 = Vector2.ZERO

 pivot_percent: Vector2

 get_transform_inputs () -> Array:
 [input_group_position, input_group_rotation, input_group_skew, input_group_size]

 get_global_transform_inputs () -> Array:
 [input_group_position, input_group_rotation, input_group_skew, input_group_size]

 _ready ():
 ._ready ()
 ('pixel_over_multi_select_manager')
 input_group_pivot_preset:
  .metadata_updated.connect (func (): input_group_pivot.set_lock (input_group_pivot_preset.lock))
  .metadata_updated.connect (func (): input_group_pivot_preset.set_lock (input_group_pivot.lock))

 get_global_rect () -> Rect2:
 po_node:
  po_node.get_rect ()
 Rect2 (0, 0, 0, 0)

 get_global_rotation () -> float:
 input_group_rotation.get_value ()

 get_global_skew () -> float:
 input_group_skew.get_value ()

 get_max_size ():
 base_group_size

 set_global_position (new_pos: Vector2):
 .request_set_value (new_pos)

 set_global_skew (value: float):
 .request_set_value (value)

 set_group_size (_value):
 ! is_instance_valid (po_node):
  
 .scale = get_group_scale ()
 ()
 selected_po_manager in remove_children_from_selected (selected_po_managers):
  po_node.po_node_remote.has (selected_po_manager):
   .set_global_position (po_node.po_node_remote [selected_po_manager].global_position)
   tmp_scale = po_node.po_node_remote [selected_po_manager].global_scale
   .set_global_scale (tmp_scale * 100)
   .set_global_rotation (po_node.po_node_remote [selected_po_manager].global_rotation_degrees)
   .set_global_skew (rad_to_deg (po_node.po_node_remote [selected_po_manager].get_global_transform ().get_skew ()))
 .prepare_redraw ()







 set_group_position (value):
 ! is_instance_valid (po_node):
  
 .position = value
 .prepare_redraw ()


 _group_position_input_value_changed (_input, _v):
 ! is_instance_valid (po_node):
  
 selected_po_manager in remove_children_from_selected (selected_po_managers):
  po_node.po_node_remote.has (selected_po_manager):
   .set_global_position (po_node.po_node_remote [selected_po_manager].global_position)

 set_group_rotation (value):
 ! is_instance_valid (po_node):
  
 .rotation_degrees = value

 .prepare_redraw ()



 _group_rotation_input_value_changed (_input, _v):
 ! is_instance_valid (po_node):
  
 selected_po_manager in remove_children_from_selected (selected_po_managers):
  po_node.po_node_remote.has (selected_po_manager):
   .set_global_position (po_node.po_node_remote [selected_po_manager].global_position)
   .set_global_rotation (po_node.po_node_remote [selected_po_manager].global_rotation_degrees)

 set_group_skew (value: float):
 ! is_instance_valid (po_node):
  
 .skew = deg_to_rad (value)

 .prepare_redraw ()






 _group_skew_input_value_changed (_input, _v):
 ! is_instance_valid (po_node):
  
 selected_po_manager in remove_children_from_selected (selected_po_managers):
  po_node.po_node_remote.has (selected_po_manager):
   .set_global_position (po_node.po_node_remote [selected_po_manager].global_position)
   .set_global_rotation (po_node.po_node_remote [selected_po_manager].global_rotation_degrees)
   .set_global_skew (rad_to_deg (po_node.po_node_remote [selected_po_manager].get_global_transform ().get_skew ()))
   .set_global_scale (po_node.po_node_remote [selected_po_manager].global_scale * 100)

 set_group_pivot (new_pivot: Vector2 = Vector2.ZERO):
 (new_pivot)

 set_group_pivot_preset (new_pivot):
 valid: = new_pivot is Vector2
 valid:
  (new_pivot * base_group_size)
 .visible = ! valid

 _update_pivot ():
 new_pivot = pivot_percent * input_group_size.get_value ()
 ! input_group_pivot_preset.is_values_equal_approx (input_group_pivot_preset.get_value (), 0):
  = (new_pivot).round ()
 .set_value_no_signal (new_pivot)
 ! is_instance_valid (po_node):
  
 .pivot_node.position = - new_pivot / get_group_scale ()
 .prepare_redraw ()
 (new_pivot, input_group_pivot)

 _group_pivot_input_value_changed (_input, _v):
 ! is_instance_valid (po_node):
  
 selected_po_manager in remove_children_from_selected (selected_po_managers):
  po_node.po_node_remote.has (selected_po_manager):
   .set_global_position (po_node.po_node_remote [selected_po_manager].global_position)

 reset_init_size ():
 min_pos
 max_pos
 k in selected_po_managers:
  k.get ('input_object_size'):
   [k] = k.input_object_size.get_value ()
  pos = k.get_global_position ()
  min_pos == None:
   = pos
  max_pos == None:
   = pos
  min_pos.x > pos.x:
   .x = pos.x
  min_pos.y > pos.y:
   .y = pos.y
  max_pos.x < pos.x:
   .x = pos.x
  max_pos.y < pos.y:
   .y = pos.y
 = max_pos - min_pos
 = Vector2.ZERO

 get_group_scale () -> Vector2:
 (input_group_size.get_value () - group_min_size) / (base_group_size - group_min_size)


 init_inputs ():
 ! has_transform_in_selected_po_manager_inputs ():
  = None
  = None
  = None
  = None
  = None
  = None
 .init_inputs ()


 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_multi_select.tscn').instantiate ()
 po_node


 get_global_position () -> Vector2:
 input_group_position.get_value ()

 get_global_scale () -> Vector2:
 input_group_size.get_value () / base_group_size

 create_transform_tool (main_node: Node, selected: = False) -> TransformTool:
 has_transform_in_selected_po_manager_inputs ():
  = super.create_transform_tool (main_node, selected)
  transform_tooltip:
   .linked_pos_input = input_group_position
   .linked_global_pos_input = input_group_position
   .linked_size_input = input_group_size
   .linked_rotation_input = input_group_rotation
   .linked_pivot_input = input_group_pivot
   .linked_pivot_preset_input = input_group_pivot_preset
   .linked_skew_input = input_group_skew
  transform_tooltip
 :
  None

 init_po_node ():
 tmp = Node2D.new ()

 .add_child (tmp)
 .owner = po_node
 .pivot_node = tmp











 is_same_skew: = True
 is_same_rot: = True
 po_node:
  selected_po_manager in selected_po_managers:
   is_ik: bool = selected_po_manager.is_in_group ('pixel_over_bone2d_manager') and selected_po_manager.is_ik_active ()
   is_copied: bool = selected_po_manager.has_method ('is_copy_transform_active') and selected_po_manager.is_copy_transform_active ()
   is_ik or is_copied:
    .set_disabled (True)
    .set_disabled (True)
    .set_disabled (True)
    .set_disabled (True)
    .set_disabled (True)
   ! selected_po_manager.is_in_group ('pixel_over_shader_layer_manager'):
    s_po_node = selected_po_manager.po_node
    s_po_node is Node2D and s_po_node.has_method ('get_edges'):
     new_remote = Node2D.new ()



     .po_node_remote [selected_po_manager] = new_remote
     .add_child (new_remote)
     ! is_equal_approx (selected_po_manager.get_global_skew (), get_last_selected_po_manager ().get_global_skew ()):
      = False
     ! is_equal_approx (selected_po_manager.get_global_rotation (), get_last_selected_po_manager ().get_global_rotation ()):
      = False


 is_same_skew and input_group_skew:
  .set_value_no_signal (get_last_selected_po_manager ().get_global_skew ())
  .skew = deg_to_rad (input_group_skew.value)
 is_same_rot and input_group_rotation:
  .set_value_no_signal (get_last_selected_po_manager ().get_global_rotation ())
  .rotation_degrees = input_group_rotation.value

 = Settings.canvas_pivot.get_value ()

 (True)

 _init ():
 ()
 

 _calc_rect () -> Rect2:
 new_rect = Rect2 (Vector2.ZERO, Vector2.ZERO)
 .draw_edges = []
 po_geo = POGeometry.new ()
 k in selected_po_managers.size ():
  s_po_node = selected_po_managers [k].po_node
  s_po_node is Node2D and s_po_node.has_method ('get_edges') and s_po_node.is_visible_in_tree ():
   edges = s_po_node.get_edges ()
   local_edges = []
   e in edges:
    .push_back (po_node.to_local (e))
   k == 0:
    = po_geo.bounding_rect (local_edges)
   :
    = new_rect.merge (po_geo.bounding_rect (local_edges))
 new_rect

 _update_transform (default = False):
 transform_tooltip and po_node:
  .scale = Vector2.ONE
  .pivot_node.scale = Vector2.ONE

  rect = _calc_rect ()

  .update_draw ()

  size: Vector2 = rect.size
  size_with_ratio: = Vector3 (size.x, size.y, 0)
  input_group_size.is_ratio_locked () or default:
   size.y > 0:
    .z = size.x / size.y

  .set_default (size_with_ratio)
  .set_value_no_signal (size_with_ratio)
  = input_group_size.get_value ()
  .size = size

  (pivot_percent * size)
  .position = po_node.to_global (rect.position + po_node.pivot)
  .set_value_no_signal (po_node.position)
  default:
   .set_default (po_node.position)
  selected_po_manager in selected_po_managers:
   po_node.po_node_remote.has (selected_po_manager):
    .po_node_remote [selected_po_manager].global_transform = Transform2D (selected_po_manager.get_global_transform ())

  ()

  .prepare_redraw ()

 _set_pivot_percent (new_pivot: Vector2):
 = new_pivot / base_group_size
 ! input_group_pivot_preset.is_values_equal_approx (input_group_pivot_preset.get_value (), 0):
  = (new_pivot).round ()
 .pivot = new_pivot
 ()

 set_object_pivot_percent_keep_rect_pos (value: Vector2 = Vector2 (0.5, 0.5)):
 po_node:
  old_left_edge = po_node.get_edges () [0]
  .request_set_value (value)
  (0, old_left_edge)


 init ():
 .init ()
 s in remove_children_from_selected (selected_po_managers):
  s.is_in_group ('pixel_over_node2d_manager'):

   input in s.inputs:
    .value_changed.connect (_selected_input_value_changed.bind (input))

 input_group_position:
  .request_to_set_value.connect (_group_position_input_value_changed, CONNECT_DEFERRED)
 input_group_rotation:
  .request_to_set_value.connect (_group_rotation_input_value_changed, CONNECT_DEFERRED)
 input_group_skew:
  .request_to_set_value.connect (_group_skew_input_value_changed, CONNECT_DEFERRED)
 input_group_pivot:
  .request_to_set_value.connect (_group_pivot_input_value_changed, CONNECT_DEFERRED)


 get_linked_inputs_id (input, global: bool = (get_last_selected_po_manager ().get ('input_object_basis') and get_last_selected_po_manager ().input_object_basis.value == 1)) -> Array:
 inputs_id: = []
 input == input_group_position:
  = ['object_global_position' if global else 'object_position']
 input == input_group_size:
  = ['object_global_scale' if global else 'object_scale', 'object_global_position' if global else 'object_position', 'object_global_rotation' if global else 'object_rotation', 'object_global_skew' if global else 'object_skew']
 input == input_group_rotation:
  = ['object_global_rotation' if global else 'object_rotation', 'object_global_position' if global else 'object_position']
 input == input_group_pivot:
  = ['object_global_position' if global else 'object_position']
 input == input_group_skew:
  = ['object_global_skew' if global else 'object_skew', 'object_global_position' if global else 'object_position', 'object_global_rotation' if global else 'object_rotation', 'object_global_scale' if global else 'object_scale']
 inputs_id