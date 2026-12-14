extends TransformTool

 TransformTool2D

 var linked_basis_input: InputData
 var linked_pos_input: InputData
 var linked_global_pos_input: InputData
 var linked_pivot_input: InputData
 var linked_skew_input: InputData
 var linked_size_input: InputData
 var linked_rotation_input: InputData
 var linked_scale_input: InputData
 var linked_global_scale_input: InputData

 grab_rotate: Control




 get_po_node_basis () -> int:
 linked_basis_input.get_value () if linked_basis_input else 0

 get_po_node_position () -> Vector2:
 (linked_pos_input.get_value () if linked_pos_input else Vector2.ZERO)

 get_po_node_global_position () -> Vector2:
 (linked_po_node.get_global_position () if is_instance_valid (linked_po_node) else Vector2.ZERO)


 get_po_node_given_child_position (global_pos: Vector2) -> Vector2:
 linked_po_node.is_in_group ('pixel_over_canvas_manager'):
  linked_po_node.po_node.cont.to_local (global_pos) - linked_po_node.po_node.get_position ()

 linked_po_node.po_node.to_local (global_pos) if linked_po_node and linked_po_node.po_node and (linked_po_node.po_node is Node2D) else global_pos


 get_global_given_position (local_pos: Vector2) -> Vector2:
 get_tool_pos_from_po_pos (get_po_node_global_given_position (local_pos))

 get_po_node_global_given_position (local_pos: Vector2) -> Vector2:
 linked_po_node.is_in_group ('pixel_over_canvas_manager'):
  linked_po_node.po_node.cont.to_global (local_pos) + linked_po_node.po_node.get_position ()

 (linked_po_node.po_node.to_global (local_pos) if linked_po_node and linked_po_node.po_node and (linked_po_node.po_node is Node2D) else local_pos)


 get_po_node_rotation () -> float:
 linked_po_node.get_global_rotation () if is_instance_valid (linked_po_node) and linked_rotation_input else 0

 get_po_node_skew () -> float:
 linked_po_node.get_global_skew () if is_instance_valid (linked_po_node) and linked_skew_input else 0

 get_po_node_scale () -> Vector2:
 linked_po_node.get_global_scale () if linked_po_node.po_node is Node2D else Vector2.ONE

 get_po_rect () -> Rect2:
 linked_po_node.get_global_rect () if is_instance_valid (linked_po_node) else Rect2 (Vector2.ZERO, Vector2.ZERO)

 get_scale_input_by_basis ():
 linked_scale_input if linked_basis_input.value == 0 else linked_global_scale_input


 get_po_node_given_position (global_pos: Vector2) -> Vector2:
 linked_po_node.get_parent ().is_in_group ('pixel_over_canvas_manager'):
  linked_po_node.get_parent ().po_node.cont.to_local (global_pos)
 linked_po_node.get_parent ().is_in_group ('pixel_over_layer_manager'):
  global_pos
 linked_po_node.get_parent ().po_node.to_local (global_pos) if linked_pos_input and linked_po_node and linked_po_node.get_parent ().is_in_group ('pixel_over_node_manager') and (linked_po_node.get_parent ().po_node is Node2D) else global_pos



 _redraw ():
 = get_tool_pos_from_po_pos (get_po_node_global_position ())

 = get_po_node_rotation () + _get_view_rotation_degrees ()
 ._redraw ()


 _get_po_rotation_on_tool () -> float:
 rotation_degrees - _get_view_rotation_degrees ()





 _finish_ready ():
 ._finish_ready ()

 linked_po_node:
  linked_basis_input == None:
   linked_po_node.get ('input_object_basis'):
    = linked_po_node.input_object_basis
  linked_global_pos_input == None and linked_po_node.get ('input_object_global_position'):
   = linked_po_node.input_object_global_position
  linked_pos_input == None:
   linked_po_node.get ('input_object_position'):
    = linked_po_node.input_object_position
    linked_global_pos_input == None:
     = linked_pos_input
  linked_rotation_input == None:
   linked_po_node.get ('input_object_rotation'):
    = linked_po_node.input_object_rotation
  linked_skew_input == None:
   linked_po_node.get ('input_object_global_skew'):
    = linked_po_node.input_object_global_skew
  linked_scale_input == None:
   linked_po_node.get ('input_object_scale'):
    = linked_po_node.input_object_scale
  linked_global_scale_input == None:
   linked_po_node.get ('input_object_global_scale'):
    = linked_po_node.input_object_global_scale

  t_inputs: Array = linked_po_node.get_transform_inputs ()
  gt_inputs: Array = linked_po_node.get_global_transform_inputs ()
  idx in t_inputs.size ():
   [idx].metadata_updated.connect (queue_redraw)
   [idx].metadata_updated.connect (queue_redraw)

 _snap_new_pos_with_box (new_pos: Vector2):
 = _snap_new_pos (new_pos)
 ratio: = 1.0 / _get_tool_zoom ()
 _must_snap_to_axes () and ! linked_po_node.is_in_group ('pixel_over_canvas_manager'):
  abs (fmod (_get_po_rotation_on_tool (), 360)) < 0.001 and linked_pivot_input != None and linked_size_input != None:
   abs (new_pos.x - linked_pivot_input.get_value ().x) < 24 * ratio:
    .x = linked_pivot_input.get_value ().x
   abs (new_pos.x - linked_pivot_input.get_value ().x + linked_size_input.get_value ().x) < 24 * ratio:
    .x = linked_pivot_input.get_value ().x - linked_size_input.get_value ().x
   abs (new_pos.y - linked_pivot_input.get_value ().y) < 24 * ratio:
    .y = linked_pivot_input.get_value ().y
   abs (new_pos.y - linked_pivot_input.get_value ().y + linked_size_input.get_value ().y) < 24 * ratio:
    .y = linked_pivot_input.get_value ().y - linked_size_input.get_value ().y
 new_pos

 last_dir: Vector2


 _input (event):
 main_node and main_node.tool_selected == Global.TOOL.transform:
  event.is_action ('ui_left') or event.is_action ('ui_right') or event.is_action ('ui_up') or event.is_action ('ui_down'):
   event.is_action_released ('ui_left') or event.is_action_released ('ui_right') or event.is_action_released ('ui_up') or event.is_action_released ('ui_down'):
    last_dir != Vector2.ZERO:
     = Vector2.ZERO
   selected and ! multi_selected and main_node._is_mouse_inside (main_node.main_view_container):
    ()
    event.is_action_pressed ('ui_left'):
     last_dir != Vector2.LEFT:
      = Vector2.LEFT
    event.is_action_pressed ('ui_right'):
     last_dir != Vector2.RIGHT:
      = Vector2.RIGHT
    event.is_action_pressed ('ui_up'):
     last_dir != Vector2.UP:
      = Vector2.UP
    event.is_action_pressed ('ui_down'):
     last_dir != Vector2.DOWN:
      = Vector2.DOWN
    (last_dir)
   has_focus ():
    ()
  event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
   ! event.pressed:
    ! get_tree ().is_connected ('process_frame', Callable (self, '_on_transform_tooltip_item_rect_changed')):
     ().connect ('process_frame', Callable (self, '_on_transform_tooltip_item_rect_changed').bind (), CONNECT_ONE_SHOT)


 _on_transform_tooltip_item_rect_changed ():
 





 mouse_offset: = - Vector2.ONE
 _on_position_cont_gui_input (event: InputEvent, grab = None):
 (event)
 ! _can_grab ():
  False
 grab and linked_pos_input:
  linked_pos_input.disabled or (linked_pos_input.get_lock (0) and linked_pos_input.get_lock (1)):
   .mouse_default_cursor_shape = Control.CURSOR_FORBIDDEN
   False
  :
   linked_pos_input and linked_pos_input.get_lock (-1):
    linked_pos_input.get_lock (0):
     .mouse_default_cursor_shape = Control.CURSOR_VSIZE
    linked_pos_input.get_lock (1):
     .mouse_default_cursor_shape = Control.CURSOR_HSIZE
   .mouse_default_cursor_shape = Control.CURSOR_MOVE

 linked_pos_input and ! multi_selected:
  event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
   event.pressed:
    = get_target_local_mouse_pos () - get_po_node_global_position ()
    ! multi_selected:
     ()
   :
    = - Vector2.ONE

  selected and ! multi_selected and event is InputEventMouseMotion and mouse_offset != - Vector2.ONE and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
   old_pos: Vector2 = get_po_node_global_position ()
   new_pos: Vector2 = (get_target_local_mouse_pos () - mouse_offset).round ()

   = _snap_new_pos_with_box (new_pos)

   offset = new_pos - old_pos
   (offset != Vector2.ZERO):
    (new_pos)


 _update_target_node_global_pos (new_pos: Vector2 = Vector2.ZERO):
 linked_pos_input:
  linked_pos_input.disabled:
   
  ! linked_pos_input.get_lock ():
   .set_global_position (new_pos)
  :
   ! linked_pos_input.get_lock (0):
    .set_global_position (Vector2 (new_pos.x, linked_po_node.get_global_position ().y))
   ! linked_pos_input.get_lock (1):
    .set_global_position (Vector2 (linked_po_node.get_global_position ().x, new_pos.y))

 _update_target_node_global_pos_offset (new_offset: Vector2):
 linked_pos_input:
  linked_global_pos_input:
   (linked_global_pos_input.get_value () + new_offset)



 rotating: = False
 skewing: = False
 _on_grab_rotate_gui_input (event, snap = True):
 ! _can_grab ():
  False
 linked_rotation_input and ! linked_rotation_input.get_lock () and ! linked_rotation_input.disabled and ! multi_selected:
  event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
   event.pressed:
    = True
    ! multi_selected:
     ()
   rotating:
    = False
  event is InputEventMouseMotion and rotating and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
   target: = get_target_local_mouse_pos ()
   snap:
    = _snap_new_pos (target)
   local_target: = get_po_node_given_position (target)
   new_rot: = Vector2.RIGHT.angle_to (local_target - get_po_node_position ()) / PI * 180
   (fmod (new_rot, 360))


 _update_target_node_rotation (new_rotation: float):
 linked_rotation_input:
  .request_set_value (new_rotation)

 _update_target_node_skew (new_skew: float):
 linked_skew_input:
  .set_global_skew (new_skew)