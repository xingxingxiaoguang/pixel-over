class_name TransformToolVisual2D extends TransformTool2D

 select_tool (tool_id)

 var linked_pivot_preset_input: InputData

 var resize_cont: = $resize_cont
 var rotation_cont: = $rotation_cont

 var grab_left: = resize_cont.get_node ('grabber_left')
 var grab_right: = resize_cont.get_node ('grabber_right')
 var grab_up: = resize_cont.get_node ('grabber_top')
 var grab_up_left: = resize_cont.get_node ('grabber_top_left')
 var grab_up_right: = resize_cont.get_node ('grabber_top_right')
 var grab_down: = resize_cont.get_node ('grabber_bottom')
 var grab_down_left: = resize_cont.get_node ('grabber_bottom_left')
 var grab_down_right: = resize_cont.get_node ('grabber_bottom_right')

 var grabs_resize: = [grab_left, grab_right, grab_up, grab_down, grab_up_left, grab_up_right, grab_down_left, grab_down_right]
 var grabs_resize_left: = [grab_left, grab_up_left, grab_down_left]
 var grabs_resize_right: = [grab_right, grab_up_right, grab_down_right]
 var grabs_resize_up: = [grab_up, grab_up_left, grab_up_right]
 var grabs_resize_down: = [grab_down, grab_down_right, grab_down_left]
 var grabs_resize_diagonal: = [grab_up_left, grab_up_right, grab_down_right, grab_down_left]
 var grabs_resize_unpositionable: = [grab_up, grab_up_left, grab_up_right, grab_left, grab_down_left]

 var grab_pivot: = get_node ('rotation_cont/grab_pivot_cont/grab_pivot')
 var grab_skew: = $rotation_cont / grabber_skew
 var update_zoom: = False

 var default_modulate: = 0.0

 var drawing_selection: = False

 var mask_image: Image

 resizing: bool = False

 _get_show_settings_input () -> InputData:
 None

 _get_select_settings_input ():
 ! main_node:
  None
 linked_po_node is PixelOverCanvasManager:
  main_node.po_project_settings_manager.input_select_canvas
 main_node.po_project_settings_manager.input_select_visual2d








 _ready ():
 ._ready ()
 .a = default_modulate
 = % grabber_rotate
 = grabs_resize + [grab_pivot, grab_rotate, grab_skew]
 linked_po_node:

  linked_size_input == None:
   linked_po_node.get ('input_object_size'):
    = linked_po_node.input_object_size

  linked_pivot_input == None:
   linked_po_node.get ('input_object_pivot'):
    = linked_po_node.input_object_pivot

  linked_pivot_preset_input == None:
   linked_po_node.get ('input_object_pivot_preset'):
    = linked_po_node.input_object_pivot_preset

 grab in grabs_resize:
  grab is Grabber:
   drawing_selection:
    .corner_radius = 0.7
   .grabber.connect ('gui_input', Callable (self, '_on_grab_resize_gui_input').bind (grab), CONNECT_DEFERRED)
  :
   .connect ('gui_input', Callable (self, '_on_grab_resize_gui_input').bind (grab), CONNECT_DEFERRED)
 .grabber.connect ('gui_input', Callable (self, '_on_grab_skew_gui_input').bind (), CONNECT_DEFERRED)
 .grabber.gui_input.connect (_on_grab_rotate_gui_input, CONNECT_DEFERRED)
 ()
 ()
 get_po_node_size () -> Vector2:
 linked_size_input.get_value () if linked_size_input else get_po_rect ().size

 get_po_node_edges () -> Array:
 linked_po_node.po_node.get_edges () if linked_po_node and linked_po_node.po_node and linked_po_node.po_node.has_method ('get_edges') else [get_po_node_global_position (), get_po_node_global_position (), get_po_node_global_position (), get_po_node_global_position ()]

 get_po_node_pivot_percent () -> Vector2:
 linked_po_node.input_object_pivot_percent.get_value () if linked_po_node.get ('input_object_pivot_percent') and linked_pos_input else (linked_po_node.pivot_percent if linked_po_node.get ('pivot_percent') else Vector2.ZERO)

 _draw () -> void:
 ._draw ()
 selected and ! multi_selected and _can_grab ():
  c = selected_color
  box_c = _get_box_color (True)
  drawing_selection:
   .a = 0.5
   .a = 0.5
  (Rect2 (Vector2.ZERO, size), box_c, False)
  .visible = linked_rotation_input != None and ! linked_rotation_input.get_lock () and ! linked_rotation_input.disabled
  .visible = linked_skew_input != None and ! linked_skew_input.get_lock () and ! linked_skew_input.disabled
  resize_cont:
   .visible = _resize_allowed and ! (linked_size_input and linked_size_input.disabled)
  grab_rotate.visible:
   (rotation_cont.position + grab_pivot.get_parent ().position, rotation_cont.position + grab_rotate.position, c)
  grab_skew.visible:
   (rotation_cont.position + grab_pivot.get_parent ().position, rotation_cont.position + grab_skew.position, c)

 :
  (Rect2 (Vector2.ZERO, size), _get_box_color (selected and ! multi_selected), False)


 _get_box_color (is_selected: bool) -> Color:
 selected_color if is_selected else unselected_color


 _resize_allowed: = False
 display (new_selected = True, new_multi_selected = False):
 = new_selected
 = new_multi_selected
 value = new_selected and _can_grab () and ! new_multi_selected
 selected:
  .a = 1
  (False)
 :
  is_inside_tree ():
   ()
  .a = default_modulate if ! prepare_selection else min (default_modulate + 0.5, 1)
 position_cont.visible = (linked_pos_input or (! value and is_selectionable () and _can_grab ()))
 position_cont.mouse_filter = Control.MOUSE_FILTER_IGNORE if ! _can_grab () else Control.MOUSE_FILTER_STOP
 position_cont.mouse_default_cursor_shape = Control.CURSOR_MOVE if value else Control.CURSOR_POINTING_HAND
 ! resize_cont:
  None

 = (linked_size_input or get_po_rect ().size != Vector2.ZERO) and value

 .visible = _resize_allowed and ! (linked_size_input and linked_size_input.disabled)
 grab in grabs_resize_unpositionable:
  .visible = linked_pos_input and value
 .visible = value

 k in grabs_resize:
  k is Grabber:
   .grabber.material.set_shader_parameter ('time', 0)
  :
   .material.set_shader_parameter ('time', 0)
 ()
 ()

 _redraw ():

 ratio: = Vector2.ONE * _get_tool_zoom ()
 = deg_to_rad (get_po_node_skew ())
 = get_po_node_rotation () + _get_view_rotation_degrees ()
 = get_tool_pos_from_po_pos (get_po_rect ().position)
 = get_po_rect ().size
 *= ratio

 .global_position = get_tool_pos_from_po_pos (get_po_node_global_position ())
 k in grabs_all:
  k is Grabber:
   k.grabber_scale != 0.2:
    .set_control_global_skew (k, 0)
   .set_control_global_scale (k, Vector2.ONE)
  :
   .set_control_global_skew (k.get_parent (), 0)
   .set_control_global_scale (k.get_parent (), Vector2.ONE)
 ! rotating:
  ()
 ! skewing:
  ()
 ()



 old_edges: Array
 old_size: Vector2
 old_global_pos: Vector2

 _on_grab_resize_gui_input (event, grab: Control):
 ! linked_size_input and get_po_rect ().size == Vector2.ZERO:
  False
 ! _can_grab ():
  False
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
  event.pressed:
   = True
   = get_po_node_global_position ()
   = get_po_node_edges ()
   = get_po_node_size ()
   ! multi_selected:
    ()
  resizing:
   = False
 event is InputEventMouseMotion and resizing and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  min_size: Vector2 = linked_size_input.get_min_value () if linked_size_input else Vector2.ZERO
  max_size: Vector2 = linked_size_input.get_max_value () if linked_size_input else get_po_rect ().size
  out_range: = False
  mouse: Vector2 = get_target_local_mouse_pos ().round ()
  size: Vector2 = get_po_node_size ()
  = _snap_new_size (mouse)
  = get_po_node_given_child_position (mouse)
  center: bool = ! Settings.keybinding_transform_center.is_shortcut_pressed ()
  new_size: = Vector3 (size.x, size.y, 0)
  pivot_percent = get_po_node_pivot_percent ()
  grab in grabs_resize_right:
   = (1 - pivot_percent.x) != 0 and center
   .x = mouse.x - (get_po_node_given_child_position (old_edges [0]).x if ! center else 0.0)
   center:
    .x /= (1 - pivot_percent.x)
   .x *= get_po_node_scale ().x
  grab in grabs_resize_left:
   = (pivot_percent.x) != 0 and center
   .x = (get_po_node_given_child_position (old_edges [2]).x if ! center else 0.0) - mouse.x
   center:
    .x /= (pivot_percent.x)
   .x *= get_po_node_scale ().x
  grab in grabs_resize_down:
   = (1 - pivot_percent.y) != 0 and center
   .y = mouse.y - (get_po_node_given_child_position (old_edges [0]).y if ! center else 0.0)
   center:
    .y /= (1 - pivot_percent.y)
   .y *= get_po_node_scale ().y
  grab in grabs_resize_up:
   = (pivot_percent.y) != 0 and center
   .y = (get_po_node_given_child_position (old_edges [2]).y if ! center else 0.0) - mouse.y
   center:
    .y /= (pivot_percent.y)
   .y *= get_po_node_scale ().y

  .x = round (new_size.x)
  .y = round (new_size.y)
  linked_size_input:
   = linked_size_input._clamp_value (new_size)
  (grab in grabs_resize_diagonal and ! Settings.keybinding_transform_lock.is_shortcut_pressed ()):
   ratio: = old_size.x / old_size.y
   new_size_ratio: = Vector2 (ratio * new_size.y, 1 / ratio * new_size.x)
   new_size_ratio.y < new_size.y:
    .y = 1 / ratio * new_size.x
   :
    .x = ratio * new_size.y
   .x = round (new_size.x)
   .y = round (new_size.y)
   linked_size_input:
    = linked_size_input._clamp_value (new_size)
   .z = ratio
  (! (grab in grabs_resize_diagonal) and Settings.keybinding_transform_lock.is_shortcut_pressed ()):
   ratio: = old_size.x / old_size.y
   grab in [grab_left, grab_right]:
    .y = 1 / ratio * new_size.x
   :
    .x = ratio * new_size.y
   .x = round (new_size.x)
   .y = round (new_size.y)
   = linked_size_input._clamp_value (new_size)
   .z = ratio
  linked_size_input and ! linked_size_input.allow_greater:
   = new_size.x > max_size.x + 1 or new_size.y > max_size.y + 1
  linked_size_input and ! out_range and ! linked_size_input.allow_lower:
   = new_size.x < min_size.x - 1 or new_size.y < min_size.y - 1
  out_range:
   grab is Grabber:
    .grabber.mouse_default_cursor_shape = Control.CURSOR_FORBIDDEN
   :
    .mouse_default_cursor_shape = Control.CURSOR_FORBIDDEN
  :
   grab is Grabber:
    tmp = (grab.global_position - get_global_transform () * (size / 2)) / get_global_transform ().basis_xform (size).abs ()
    .grabber.mouse_default_cursor_shape = get_scale_icon_from_vector (tmp)
   :
    tmp = (grab.get_parent ().global_position - get_global_transform () * (size / 2)) / get_global_transform ().basis_xform (size).abs ()
    .mouse_default_cursor_shape = get_scale_icon_from_vector (tmp)
  (new_size)
  ! center:
   global_pos: Vector2 = get_po_node_global_position ()
   edges: Array = get_po_node_edges ()
   grab in grabs_resize_right:
    grab in grabs_resize_down:
     .x += (old_edges [0].x - edges [0].x)
     .y += (old_edges [0].y - edges [0].y)
    grab in grabs_resize_up:
     .x += (old_edges [3].x - edges [3].x)
     .y += (old_edges [3].y - edges [3].y)
    :
     old_pivot_edge: Vector2 = ((old_edges [3] * (pivot_percent) + old_edges [0] * (Vector2.ONE - pivot_percent)))
     pivot_edge: Vector2 = ((edges [3] * (pivot_percent) + edges [0] * (Vector2.ONE - pivot_percent)))
     .x += (old_pivot_edge.x - pivot_edge.x)
     .y += (old_pivot_edge.y - pivot_edge.y)
   grab in grabs_resize_left:
    grab in grabs_resize_down:
     .x += (old_edges [1].x - edges [1].x)
     .y += (old_edges [1].y - edges [1].y)
    grab in grabs_resize_up:
     .x += (old_edges [2].x - edges [2].x)
     .y += (old_edges [2].y - edges [2].y)
    :
     old_pivot_edge: Vector2 = (old_edges [2] * (pivot_percent) + old_edges [1] * (Vector2.ONE - pivot_percent))
     pivot_edge: Vector2 = (edges [2] * (pivot_percent) + edges [1] * (Vector2.ONE - pivot_percent))
     .x += (old_pivot_edge.x - pivot_edge.x)
     .y += (old_pivot_edge.y - pivot_edge.y)
   grab in grabs_resize_down:
    old_pivot_edge: Vector2 = (old_edges [1] * (pivot_percent) + old_edges [0] * (Vector2.ONE - pivot_percent))
    pivot_edge: Vector2 = (edges [1] * (pivot_percent) + edges [0] * (Vector2.ONE - pivot_percent))
    .x += (old_pivot_edge.x - pivot_edge.x)
    .y += (old_pivot_edge.y - pivot_edge.y)
   grab in grabs_resize_up:
    old_pivot_edge: Vector2 = (old_edges [2] * (pivot_percent) + old_edges [3] * (Vector2.ONE - pivot_percent))
    pivot_edge: Vector2 = (edges [2] * (pivot_percent) + edges [3] * (Vector2.ONE - pivot_percent))
    .x += (old_pivot_edge.x - pivot_edge.x)
    .y += (old_pivot_edge.y - pivot_edge.y)
   (global_pos)
 :
  grab is Grabber:
   tmp = (grab.global_position - get_global_transform () * (size / 2)) / get_global_transform ().basis_xform (size).abs ()
   .grabber.mouse_default_cursor_shape = get_scale_icon_from_vector (tmp)
  :
   tmp = (grab.get_parent ().global_position - get_global_transform () * (size / 2)) / get_global_transform ().basis_xform (size).abs ()
   .mouse_default_cursor_shape = get_scale_icon_from_vector (tmp)

 _snap_new_size (new_pos: Vector2) -> Vector2:
 abs (fmod (_get_po_rotation_on_tool (), 360)) < 0.001:
  = _snap_new_pos (new_pos)
 new_pos


 set_po_node_size (new_size: Vector3 = Vector3.ZERO):
 linked_size_input is InputVec2Data:
  .request_set_value (new_size)
 get_po_rect ().size != Vector2.ZERO and linked_scale_input:
  .request_set_value (Global.get_vector2 (new_size) / get_po_rect ().size)




 _on_grab_rotate_gui_input (event, snap = True):
 ! _can_grab ():
  False
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
  ! event.pressed:
   ()

 event is InputEventMouseMotion and rotating and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  target: = get_target_local_mouse_pos ()

  .global_position = get_tool_pos_from_po_pos (_snap_new_pos (target))
  .position.y = 0
  ()

 ._on_grab_rotate_gui_input (event, snap)

 _update_grab_rotate_position ():
 .position.x = 32 + max (0, size.x - rotation_cont.position.x)
 .position.y = 0
 ()

 _on_grab_skew_gui_input (event):
 ! _can_grab ():
  False
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
  event.pressed:
   = True
   ! multi_selected:
    ()
  skewing:
   = False
   ()
 event is InputEventMouseMotion and skewing and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  target: = get_target_local_mouse_pos ()













  = _snap_new_pos (target)

  new_rot: = Vector2.UP.angle_to (target - get_po_node_global_position ()) / PI * 180
  -= _get_po_rotation_on_tool ()
  = fmod (new_rot, 360)
  new_rot > 180:
   -= 360
  new_rot < 90 and new_rot > -90:
   .global_position = get_tool_pos_from_po_pos (target)
  = clamp (new_rot, -90, 90)


  (new_rot)
  ()

 _update_grab_skew_position ():
 .position.x = 0
 .position.y = -32 - max (0, rotation_cont.position.y)
 ()



 moving_pivot: bool
 origin_offset: Vector2
 pos_offset: Vector2
 left_edge_offset: Vector2


 _on_grab_pivot_gui_input (event):
 ! _can_grab ():
  False
 rect_global_size: = size * scale
 under_min_size: = rect_global_size.x < 20 or rect_global_size.y < 20
 ! under_min_size:
  .mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
 under_min_size:
  (event, grab_pivot)
  
 linked_pivot_input:
  event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
   event.pressed:
    = True
    = get_po_node_global_position ()
    = linked_pivot_input.get_value ()
    = get_po_node_edges ().front ()
    ! multi_selected:
     ()
   moving_pivot:
    = False


  event is InputEventMouseMotion and moving_pivot and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
   old_pos: Vector2 = get_po_node_position ()
   new_pos: Vector2 = (get_target_local_mouse_pos ()).round ()
   = _snap_new_pos (new_pos)
   new_pos - old_pos:


    (new_pos)
    pivot_new_pos = - get_po_node_given_child_position (pos_offset) * get_po_node_scale ()
    += origin_offset

    (pivot_new_pos)






 _update_target_node_global_pos_from_pivot (new_pos: Vector2 = Vector2.ZERO):
 linked_pivot_input:
  ! linked_pivot_input.get_lock ():
   .set_global_position (new_pos)
  :
   ! linked_pivot_input.get_lock (0):
    .set_global_position (Vector2 (new_pos.x, linked_po_node.get_global_position ().y))
   ! linked_pivot_input.get_lock (1):
    .set_global_position (Vector2 (linked_po_node.get_global_position ().x, new_pos.y))

 _update_target_node_pivot (new_pos: Vector2 = Vector2.ZERO):
 linked_pivot_preset_input is InputData:
  .request_set_value (0)
 linked_pivot_input is InputData:
  ! linked_pivot_input.get_lock ():
   .request_set_value (new_pos)
  ! linked_pivot_input.get_lock (0):
   .request_set_value ({'x': new_pos.x})
  ! linked_pivot_input.get_lock (1):
   .request_set_value ({'y': new_pos.y})



 _input (event):
 (event)
 Settings.keybinding_transform_hide_pivot.is_match (event):
  ()

 _on_transform_tooltip_item_rect_changed ():
 min_size: = Vector2.ONE * 64
 min_size2: = Vector2.ONE * 48
 rect_global_size: = size * scale
 grab_pivot:
  hide = rect_global_size.y <= min_size.y or rect_global_size.x <= min_size.x or Settings.keybinding_transform_hide_pivot.is_shortcut_pressed () or (linked_pivot_input and linked_pivot_input.get_lock (0) and linked_pivot_input.get_lock (1))
  get_po_rect ().size == Vector2.ZERO:
   = False
  hide:
   grab_pivot is Grabber:
    .grabber.material.set_shader_parameter ('time', 0)
   :
    .material.set_shader_parameter ('time', 0)



  hide:
   .mouse_filter = MOUSE_FILTER_IGNORE
  :
   .mouse_filter = MOUSE_FILTER_STOP
 grabs_resize != None:
  grab in grabs_resize:
   hide = False
   grab == grab_left or grab == grab_right:
    = rect_global_size.y <= min_size2.y
    ! drawing_selection:
     .grabber.custom_minimum_size.y = size.y + 31
    :
     .grabber.custom_minimum_size.y = min_size.y
    ._on_grabber_minimum_size_changed ()
   grab == grab_up or grab == grab_down:
    = rect_global_size.x <= min_size.x
    ! drawing_selection:
     .grabber.custom_minimum_size.x = size.x + 31
    :
     .grabber.custom_minimum_size.x = min_size.x
    ._on_grabber_minimum_size_changed ()
   grab in grabs_resize_diagonal:
    = rect_global_size.x <= min_size2.x and rect_global_size.y <= min_size2.y
   :
    = rect_global_size.x <= min_size.x and rect_global_size.y <= min_size.y
   hide:
    grab is Grabber:
     .grabber.material.set_shader_parameter ('time', 0)
    :
     .material.set_shader_parameter ('time', 0)
   .modulate.a = 1 if ! hide else 0
   ! Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
    valid: = linked_pos_input if grab in grabs_resize_unpositionable else True
    scale_or_size_input = linked_scale_input if linked_scale_input else linked_size_input
    valid and scale_or_size_input:
     scale_or_size_input.get_lock ():
      scale_or_size_input.get_lock (0):
       ! grab in [grab_up, grab_down]:
        = False
      scale_or_size_input.get_lock (1):
       ! grab in [grab_left, grab_right]:
        = False
    :
     = False
    .visible = ! hide and valid


 _on_position_cont_gui_input (event: InputEvent, grab = None):
 (event, $position_cont if grab == None else grab)
 grab == None:
  value = selected and _can_grab () and ! multi_selected
  ! value:
   position_cont.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND

 _on_position_cont_mouse_entered ():
 ! selected and is_selectionable ():
  .a = min (default_modulate + 0.5, 1)
  (True)


 _on_position_cont_mouse_exited ():
 ! selected and is_selectionable ():
  .a = default_modulate
  (False)