class_name ScrollViewContainer extends Container

 zoom_changed

 var center_container = $'%center_container'
 var canvas_cont = $'%texture_rect'

 var h_scroll: HScrollBar = $'%h_scroll_bar'
 var v_scroll: VScrollBar = $'%v_scroll_bar'

 var texture: Texture2D
 var manage_input_externally: = False

 next_scroll_percent: Vector2 = Vector2.ZERO
 next_scroll_offset: Vector2 = Vector2.ZERO

 zoom: = 1.0
 zoom_min: = 0.01
 zoom_max: = 100.0

 update_mouse (type: = CURSOR_ARROW):
 = type
 margin_container.mouse_default_cursor_shape = type
 .mouse_default_cursor_shape = type
 .mouse_default_cursor_shape = type

 update_texture ():
 ! canvas_cont is TextureRect:
  
 .texture = texture
 .po_global.defer_call_unique (self, '_init_scroll')

 get_scrollbars_minimum_size () -> Vector2:
 value: = Vector2.ZERO
 h_scroll:
  .y = h_scroll.get_combined_minimum_size ().y
 v_scroll:
  .x = v_scroll.get_combined_minimum_size ().x
 value

 get_scroll_percent () -> Vector2:
 get_scrollbars_size () == Vector2.ZERO:
  Vector2.ZERO
 get_scrollbars_value () / get_scrollbars_size ()

 get_scrollbars_value () -> Vector2:
 value: = Vector2.ZERO
 h_scroll:
  .x = h_scroll.value
 v_scroll:
  .y = v_scroll.value
 value

 get_scrollbars_page () -> Vector2:
 page: = Vector2.ZERO
 h_scroll:
  .x = h_scroll.page
 v_scroll:
  .y = v_scroll.page
 page

 get_scrollbars_size ():
 size: = Vector2.ZERO
 h_scroll:
  .x = h_scroll.max_value - h_scroll.page
 v_scroll:
  .y = v_scroll.max_value - v_scroll.page
 size

 prepare_scrolling (on_mouse = False):
 on_mouse:
  = _get_global_pos_to_local_canvas_container_percent (get_global_mouse_position ())
  = _get_global_pos_offset_view (get_global_mouse_position ())
 :
  middle: Vector2 = get_viewport_rect ().size / 2
  = _get_global_pos_to_local_canvas_container_percent (middle)
  = _get_global_pos_offset_view (middle)

 add_scroll (new_scroll: Vector2):
 .value = h_scroll.value + new_scroll.x
 .value = v_scroll.value + new_scroll.y

 scroll_to_percent (scroll_percent: Vector2):
 scroll_pos = scroll_percent * get_scrollbars_size ()
 .value = scroll_pos.x
 .value = scroll_pos.y

 scroll_to_pos_percent (pos_percent: Vector2 = next_scroll_percent, offset: Vector2 = next_scroll_offset):
 new_pos: = _get_local_canvas_container_percent_to_container_pos (pos_percent)
 .value = new_pos.x - offset.x
 .value = new_pos.y - offset.y
 ()

 last_zoom_frame: = 0
 set_zoom (value: float, on_mouse: = True) -> bool:
 get_tree ().get_frame () == last_zoom_frame:
  False
 = clamp (value, zoom_min, zoom_max)
 is_equal_approx (value, zoom):
  False
 = value
 = get_tree ().get_frame ()
 (on_mouse)
 .emit ()
 True

 update_zoom (on_mouse = False):
 ! canvas_cont is TextureRect or ! canvas_cont.texture:
  
 (on_mouse)
 .custom_minimum_size = canvas_cont.texture.get_size () * zoom
 .size = canvas_cont.texture.get_size () * zoom
 ()
 ()

 ('scroll_to_pos_percent')



 _ready ():
 .value_changed.connect (_scroll_moved.unbind (1))
 .value_changed.connect (_scroll_moved.unbind (1))

 ()

 _scroll_moved ():

 ()
 ()


 _update_child_position ():

 size = get_scrollbars_size ()
 ofs = Vector2.ZERO







 i in range (get_child_count ()):
  c = get_child (i)
  not is_instance_valid (c):
   
  c.is_set_as_top_level ():
   
  c == h_scroll || c == v_scroll:
   
  minsize = c.get_combined_minimum_size ()
  r = Rect2 (- get_scrollbars_value (), minsize)












  .position += ofs
  (c, r)
 ()
 _update_scrollbars ():
 scrollbars_min_size = get_scrollbars_minimum_size ()
 m = center_container.get_parent ().get_combined_minimum_size ()

 .set_max (m.y)
 .set_page (size.y)


 .set_max (m.x)
 .set_page (size.x)



 .set_anchor_and_offset (SIDE_RIGHT, ANCHOR_END, - scrollbars_min_size.x)
 .set_anchor_and_offset (SIDE_BOTTOM, ANCHOR_END, - scrollbars_min_size.y)


 _margin_resize ():
 center_container != None and canvas_cont != None:
  .custom_minimum_size = 2 * size - canvas_cont.size
  .custom_minimum_size.x = max (center_container.custom_minimum_size.x, size.x + canvas_cont.size.x)
  .custom_minimum_size.y = max (center_container.custom_minimum_size.y, size.y + canvas_cont.size.y)
  .size = center_container.custom_minimum_size

 _update_scrollbar_position ():
 hmin = h_scroll.get_combined_minimum_size ()
 vmin = v_scroll.get_combined_minimum_size ()

 .anchor_top = 1
 .anchor_left = 1

 .set_anchor_and_offset (SIDE_LEFT, ANCHOR_BEGIN, 0)
 .set_anchor_and_offset (SIDE_RIGHT, ANCHOR_END, 0)
 .set_anchor_and_offset (SIDE_TOP, ANCHOR_END, - hmin.y)
 .set_anchor_and_offset (SIDE_BOTTOM, ANCHOR_END, 0)

 .set_anchor_and_offset (SIDE_LEFT, ANCHOR_END, - vmin.x)
 .set_anchor_and_offset (SIDE_RIGHT, ANCHOR_END, 0)
 .set_anchor_and_offset (SIDE_TOP, ANCHOR_BEGIN, 0)
 .set_anchor_and_offset (SIDE_BOTTOM, ANCHOR_END, 0)

 .move_to_front ()
 .move_to_front ()

 _init_scroll ():
 ()
 (False)
 ('scroll_to_percent', Vector2.ONE / 2)


 _get_local_canvas_container_percent_to_container_pos (pos: Vector2) -> Vector2:
 new_pos = _get_local_canvas_container_percent_to_global_pos (pos)
 ! center_container:
  new_pos
 new_pos - center_container.global_position

 _get_local_canvas_container_percent_to_global_pos (pos: Vector2) -> Vector2:
 ! canvas_cont:
  pos
 *= canvas_cont.size
 canvas_cont.global_position + pos

 _get_global_pos_offset_view (pos: Vector2, limit_length = True) -> Vector2:
 limit_length and canvas_cont:
  canvas_cont_size = canvas_cont.size
  canvas_cont_pos = canvas_cont.global_position
  .x = clamp (pos.x, canvas_cont_pos.x, canvas_cont_pos.x + canvas_cont_size.x)
  .y = clamp (pos.y, canvas_cont_pos.y, canvas_cont_pos.y + canvas_cont_size.y)
 pos - global_position

 _get_global_pos_to_local_canvas_container_percent (pos: Vector2, limit_length = True) -> Vector2:
 ! canvas_cont:
  Vector2.ZERO
 = pos - canvas_cont.global_position
 canvas_cont.size == Vector2.ZERO:
  Vector2.ZERO
 percent = pos / canvas_cont.size
 limit_length:
  .x = clamp (percent.x, 0, 1)
  .y = clamp (percent.y, 0, 1)
 percent

 grab_scroll: bool = False
 _gui_input (event: InputEvent):
 manage_input_externally:
  
 Settings.keybinding_editor_zoomout.is_match (event) and event.is_pressed ():
  new_zoom = Global.stepify_custom (zoom, 0.5, Global.STEPTYPE.flooring)
  is_equal_approx (new_zoom, zoom):
   = max (new_zoom - 0.5, 0.01)
  (new_zoom)
 Settings.keybinding_editor_zoomin.is_match (event) and event.is_pressed ():
  new_zoom = Global.stepify_custom (zoom, 0.5, Global.STEPTYPE.ceiling)
  is_equal_approx (new_zoom, zoom):
   = min (new_zoom + 0.5, 10)
  (new_zoom)
 event.get ('position') != None:
  tmp = clamp (zoom / 10, 0.01, 10.0)
  event.is_action_pressed ('scroll_up'):
   (zoom + tmp)
  event.is_action_pressed ('scroll_down'):
   (zoom - tmp)
  event is InputEventMagnifyGesture:
   f = (1.0 - event.factor)
   s = -1 if f > 0 else 1
   = clamp (zoom * abs (f), 0.01, 10.0)
   (zoom + tmp * s)
 event is InputEventMouseButton:
  event.button_index == MOUSE_BUTTON_MIDDLE or event.button_index == MOUSE_BUTTON_RIGHT:
   event.pressed:
    = True
   event.is_action_released ('ui_click'):
    = False

 event is InputEventMouseMotion and (Input.is_mouse_button_pressed (MOUSE_BUTTON_MIDDLE) or Input.is_mouse_button_pressed (MOUSE_BUTTON_RIGHT)):
  grab_scroll:
   (- event.get_relative ())
 event is InputEventPanGesture:
  (event.delta * get_scrollbars_page () / 16)

 _clips_input ():
 True

 _notification (what):
 what == NOTIFICATION_DRAW:
  ()
 what == NOTIFICATION_SORT_CHILDREN:
  ()
  ()