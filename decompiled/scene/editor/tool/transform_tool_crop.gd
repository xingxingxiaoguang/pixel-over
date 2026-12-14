extends TransformTool

 var hide_outside_canvas: bool = False

 input_offset: InputVec2Data
 input_size: InputVec2Data

 display (new_selected = True, new_multi_selected = False):
 .display (new_selected, new_multi_selected)
 = Control.MOUSE_FILTER_IGNORE if ! selected else Control.MOUSE_FILTER_STOP

 _update_visibility ():
 

 get_po_transform () -> Transform2D:
 t = Transform2D.IDENTITY
 linked_po_node and linked_po_node.is_in_group ('pixel_over_node2d_manager'):
  = linked_po_node.get_global_transform ()


 t

 get_po_rect () -> Rect2:
 input_offset and input_size:
  rect = Rect2 (input_offset.get_value (), input_size.get_value ())
  main_node.drawer:
   n = main_node.drawer._get_node_to_draw (linked_po_node)
   n and n.get ('offset') != None:
    .position += n.offset
  rect
 Rect2 (Vector2.ZERO, Vector2.ZERO)

 _redraw ():
 ._redraw ()

 _draw () -> void:
 ! main_node:
  
 = - size / 2
 cont_size = size
 vp_node_container:
  = vp_node_container.get_parent ().size
  = vp_node_container.get_parent ().global_position
  = cont_size
 ._draw ()
 t = get_global_transform ().affine_inverse () * get_tool_transform_from_po_transform (get_po_transform ())
 (t)


 corners = [t.affine_inverse () * (Vector2.ZERO), t.affine_inverse () * (Vector2 (0, cont_size.y)), t.affine_inverse () * (cont_size), t.affine_inverse () * (Vector2 (cont_size.x, 0))]
 min_y = corners [0].y
 min_x = corners [0].x
 max_y = corners [0].y
 max_x = corners [0].x
 c in corners:
  = min (min_y, c.y)
  = min (min_x, c.x)
  = max (max_y, c.y)
  = max (min_x, c.x)
 hide_color: Color = Color (0, 0, 0, 0.25)
 max_rect: Rect2 = Rect2 (Vector2 (min_x, min_y), Vector2 (max_x - min_x, max_y - min_y))




 canvas_rect: Rect2 = Rect2 (Vector2.ZERO, main_node.get_canvas_max_size ())
 hide_rect = get_po_rect ()
 hide_outside_canvas:
  = hide_rect.intersection (canvas_rect)
 r in Global.po_geometry.xor_rects (hide_rect, max_rect):
  (r, hide_color)
 selected:
  (Vector2 (get_po_rect ().position.x, min_y), Vector2 (get_po_rect ().position.x, max_y), selected_color)
  (Vector2 (get_po_rect ().end.x, min_y), Vector2 (get_po_rect ().end.x, max_y), selected_color)
  (Vector2 (min_x, get_po_rect ().position.y), Vector2 (max_x, get_po_rect ().position.y), selected_color)
  (Vector2 (min_x, get_po_rect ().end.y), Vector2 (max_x, get_po_rect ().end.y), selected_color)
 _ready ():
 ._ready ()
 ()
 ()

 _init_inputs ():
 i in [input_offset, input_size]:
  i and ! i.is_connected ('value_changed', Callable (self, '_input_value_changed')):
   .connect ('value_changed', Callable (self, '_input_value_changed'))

 _input_value_changed (_v):
 ()

 _get_dir () -> Vector2:
 pos = get_po_transform ().affine_inverse () * get_target_local_mouse_pos ()
 rect = get_po_rect ()
 dir: = Vector2.ZERO
 rect.has_point (pos):
  dir
 :
  pos.x < rect.position.x:
   .x = 1
  pos.x > rect.end.x:
   .x = -1
  pos.y < rect.position.y:
   .y = 1
  pos.y > rect.end.y:
   .y = -1
 dir

 start_mouse: Vector2
 mouse_offset: Vector2
 mouse_size: Vector2
 start_offset: Vector2
 start_end: Vector2
 start_dir: Vector2
 start_size: Vector2
 _on_transform_tool_crop_gui_input (event):
 ! input_offset:
  
 ! input_size:
  
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
  event.pressed:
   local_mouse = get_po_transform ().affine_inverse () * get_target_local_mouse_pos ()
   = local_mouse

   = local_mouse - input_offset.get_value ()
   = local_mouse - input_size.get_value ()
   = input_offset.get_value ()
   = input_size.get_value ()
   = start_offset + start_size
   = _get_dir ()
  :
   = - Vector2.ONE
 event is InputEventMouseMotion:
  dir: = start_dir if Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT) else _get_dir ()
  dir == Vector2.ZERO:
   = Control.CURSOR_MOVE
  :
   = get_scale_icon_from_vector (get_po_transform ().basis_xform (dir))
  ! Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
   
  local_mouse = get_po_transform ().affine_inverse () * get_target_local_mouse_pos ()

  new_pos: Vector2 = (local_mouse - mouse_offset).round ()
  new_size: Vector2 = (local_mouse - mouse_size).round ()
  start_dir == Vector2.ZERO:
   .request_set_value (new_pos)
  start_dir.x == 0 or start_dir.y == 0:
   new_v: Vector2
   start_dir.x > 0 or start_dir.y > 0:
    = input_offset.get_value ()
    start_dir.x == 0:
     .y = new_pos.y
    :
     .x = new_pos.x
    .request_set_value (new_v)
    _is_shift_pressed ():
     .request_set_value (start_size - 2 * (new_v - start_offset))
    :
     .request_set_value (start_end - new_v)
   :
    = input_size.get_value ()
    start_dir.x == 0:
     .y = new_size.y
    :
     .x = new_size.x
    .request_set_value (new_v)
    _is_shift_pressed ():
     .request_set_value (start_offset - (new_v - start_size))
     .request_set_value (start_size - 2 * (input_offset.get_value () - start_offset))
  :
   new_v: Vector2 = input_offset.get_value ()
   start_dir == - Vector2.ONE:
    .request_set_value (new_size)
    _is_shift_pressed ():
     .request_set_value (start_offset - (new_size - start_size))
     .request_set_value (start_size - 2 * (input_offset.get_value () - start_offset))
   start_dir == Vector2.ONE:
    = new_pos
    .request_set_value (new_v)
    = start_end - new_v
    _is_shift_pressed ():
     = start_size - 2 * (new_v - start_offset)
    .request_set_value (new_size)
   start_dir.x == 1:
    .x = new_pos.x
    .x = start_end.x - new_v.x
    _is_shift_pressed ():
     .y = (start_offset - (new_size - start_size)).y
     = (start_size - 2 * (new_v - start_offset))
    .request_set_value (new_v)
    .request_set_value (new_size)
   :
    .y = new_pos.y
    .y = start_end.y - new_v.y
    _is_shift_pressed ():
     .x = (start_offset - (new_size - start_size)).x
     = (start_size - 2 * (new_v - start_offset))
    .request_set_value (new_v)
    .request_set_value (new_size)

 _is_shift_pressed ():
 Input.is_key_pressed (KEY_SHIFT)