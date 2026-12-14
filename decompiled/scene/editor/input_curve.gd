class_name EditorInputCurve extends EditorInputDropDownButton

 var keys_background: = $'%keys_background'
 var input_curve_width: = $'%input_curve_width'
 var bg_rounded_corner: = keys_background.get_node ('rounded_corner')

 input_key_value
 var input_key_position: = $v_cont / manage_cont / input_key_position
 var input_key_transition: = $v_cont / manage_cont / input_key_transition
 var input_key_easing: = $v_cont / manage_cont / input_key_easing

 var keys_menu: PopupMenu = keys_background.get_node ('keys_menu').get_popup ()


 key_selected: int = -1
 is_curve_editing: = False
 is_input_editing: = False

 is_editing () -> bool:
 is_curve_editing or is_input_editing



 _ready ():
 ._ready ()
 input_data:
  .set_input_data (input_data.input_key_position)
  .set_input_data (input_data.input_curve_width)

  .set_input_data (InputSelectData.new ('curve_key_transition'))
  .set_input_data (InputSelectData.new ('curve_key_easing'))
 ()
 input_key_value:
  .add_sibling (input_key_value)
  .connect ('value_changed', Callable (self, '_on_input_key_value_value_changed'))
 ()
 tmp = input_key_transition.input_data.items
 .pop_back ()
 .pop_back ()
 .input_data.set_items (tmp)

 .input_curve_width.connect ('value_changed', Callable (self, '_on_input_curve_width_value_changed'))
 .input_key_position.connect ('value_changed', Callable (self, '_on_input_key_position_value_changed'))

 _init_key_value ():
 = load ('res://scene/editor/input_slider_edit.tscn').instantiate ()
 .set_input_data (InputNumberData.new ('curve_key_value'))

 _sync_input ():
 ._sync_input ()
 input_data is InputCurveData and input_key_value and input_key_value.input_data is InputNumberData:
  .input_data.set_min_value (input_data.curve_min_value)
  .input_data.set_max_value (input_data.curve_max_value)
 ()
 ()

 _update_icons ():
 input_data and keys_background:
  ! input_data.icon_texture:
   ._generate_texture ()
  (input_data.icon_texture)
  .texture = input_data.icon_texture

 _update_keys ():
 ! keys_background:
  
 k in keys_background.get_children ():
  k is KeyCurve:
   .queue_free ()
 _get_value ():
  k in _get_value ().get_point_count ():
   tmp: = preload ('res://scene/editor/input/key_curve.tscn').instantiate ()
   .add_child (tmp)
   .idx = k

   k == key_selected:
    .selected = True
   (tmp, k)
 ()

 _update_key_pos (key, idx):
 ! _get_value ():
  
 .position.x = _get_value ().get_point_position (idx) * keys_background.size.x

 _set_dropdown_items (clear: = True):
 ! button_dropdown:
  
 popup: PopupMenu = button_dropdown.get_popup ()
 clear:
  ()
 .add_icon_item (Global.add_icon, 'Create', Items.CREATE)
 .add_separator ()
 .add_icon_item (Global.copy_icon, 'Copy', Items.COPY)
 .set_item_disabled (popup.get_item_count () - 1, _get_value () == None)
 .add_icon_item (Global.paste_icon, 'Paste', Items.PASTE)
 .set_item_disabled (popup.get_item_count () - 1, DisplayServer.clipboard_get ().is_empty ())

 ._set_dropdown_items (False)

 _on_dropdown_item_pressed (id: int):
 ._on_dropdown_item_pressed (id)
 ! input_data:
  
 id:
  .CREATE:
   val = PointsInterpolator.new ()
   .add_point (0.0, 1.0)
   .add_point (1.0, 1.0)
   (val)

  .COPY:
   _get_value () is PointsInterpolator:
    .clipboard_set (JSON.stringify ({'width': input_data.input_curve_width.value, 'data': _get_value ().get_for_export ()}))

  .PASTE:
   DisplayServer.clipboard_get ().is_empty ():
    
   array
   test_json_conv = JSON.new ()
   err: = test_json_conv.parse (DisplayServer.clipboard_get ())
   err == OK:
    = test_json_conv.get_data ()
   (array is Array or array is Dictionary):
    (array)




 _on_keys_background_resized ():
 ()

 starting_pos: Vector2
 selected_key_pos: float

 _on_keys_background_gui_input (event):
 ! keys_background or ! _get_value ():
  
 event is InputEventMouseButton:
  s_k = None

  k in keys_background.get_children ():
   k is KeyCurve:
    abs (event.position.x - k.position.x) < 16:
     s_k == None or abs (event.position.x - s_k.position.x) > abs (event.position.x - k.position.x):
      = k
  event.button_index == MOUSE_BUTTON_LEFT:
   event.double_click and Settings.keybinding_animation_key_add_dclick.get_value ():
    s_k == None:
     curr_pos: float = event.position.x / keys_background.size.x
     input_data:
      (curr_pos, _get_value ().sample (curr_pos))

   event.pressed:
    ()
    s_k != None:
     (s_k, True)
    input_data:
     is_key_selected_valid ():
      = _get_value ().get_point_position (key_selected)
      = event.position
      = True
   :
    = False
    ()
    .mouse_default_cursor_shape = CURSOR_ARROW
  event.button_index == MOUSE_BUTTON_RIGHT:
   event.pressed:
    s_k != None:
     (s_k, True)

    (s_k)
 event is InputEventMouseMotion and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  input_data:
   ! is_key_selected_valid ():
    .mouse_default_cursor_shape = CURSOR_ARROW
   :
    offset: Vector2 = event.position - starting_pos
    .y = event.position.y
    can_move: = _move_key (offset)
    .mouse_default_cursor_shape = CURSOR_MOVE if can_move else CURSOR_FORBIDDEN
   ! is_key_selected_valid ():
    ('_update_hud_selected')

 _move_key (offset: Vector2) -> bool:
 ! _get_value ():
  False
 new_value: float = selected_key_pos + offset.x / keys_background.size.x
 _get_value ().get_exact_index (new_value) != -1:
  False
 .input_data.request_set_value (new_value * 100)
 new_value <= 1 and new_value >= 0


 _select_key (key_hud: KeyCurve, value: bool):
 key_hud.selected != value:
  .set_selected (value)
  input_data:
   = _get_value ().get_index (key_hud.position.x / keys_background.size.x)
 .po_global.defer_call_unique (self, '_update_hud_selected')

 _unselect_all_keys ():
 k in keys_background.get_children ():
  k is KeyCurve:
   (k, False)
 input_data:
  = -1
 .po_global.defer_call_unique (self, '_update_hud_selected')

 get_selected () -> KeyCurve:
 k in keys_background.get_children ():
  k is KeyCurve and k.selected:
   k
 None

 _update_hud_selected ():
 ! input_key_value:
  

 ! input_data:
  
 .get_node ('label_no_key').visible = ! is_key_selected_valid ()
 .get_node ('label_key_transition').visible = is_key_selected_valid ()
 .visible = is_key_selected_valid ()
 .input_data.visible = is_key_selected_valid ()
 .input_data.visible = is_key_selected_valid ()
 .input_data.visible = is_key_selected_valid ()
 is_key_selected_valid ():

  val = _get_value ().get_point_value (key_selected)
  pos: float = _get_value ().get_point_position (key_selected)
  .input_data.set_value_no_signal (val)
  .input_data.set_default (val)
  .input_data.set_value_no_signal (pos * 100)
  .input_data.set_default (pos * 100)
  .input_data.set_value_no_signal (_get_value ().get_point_transition (key_selected))
  .input_data.set_default (_get_value ().get_point_transition (key_selected))
  .input_data.set_value_no_signal (_get_value ().get_point_easing (key_selected))
  .input_data.set_default (_get_value ().get_point_easing (key_selected))

 _create_new_key (pos, val):
 input_data:
  _get_value ():
   tmp = _get_value ().duplicate ()
   .add_point (pos, val)
   (tmp)

 _delete_key (pos):
 input_data:
  _get_value ():
   tmp = _get_value ().duplicate ()
   .delete_point (pos)
   (tmp)


 _on_input_key_value_value_changed (val):
 ! input_data:
  
 ! is_key_selected_valid ():
  
 tmp = _get_value ().duplicate ()
 .set_point_value (key_selected, val)

 (tmp)



 _on_input_key_transition_value_changed (v):
 ! input_data:
  
 ! is_key_selected_valid ():
  
 tmp = _get_value ().duplicate ()
 .set_point_transition (key_selected, v)
 (tmp)


 _on_input_key_easing_value_changed (v):
 ! input_data:
  
 ! is_key_selected_valid ():
  
 tmp = _get_value ().duplicate ()
 .set_point_easing (key_selected, v)
 (tmp)

 _init_menu_keys ():
 .add_icon_item (Global.add_icon, 'Add Key', 0)
 .add_separator ()
 .add_icon_item (Global.remove_icon, 'Delete Key', 1)
 .connect ('id_pressed', Callable (self, '_on_menu_keys_item_pressed').bind (), CONNECT_DEFERRED)

 _on_menu_keys_item_pressed (id: int):
 id:
  :
   curr_pos: float = keys_menu.get_item_metadata (0)
   input_data:

    (curr_pos, _get_value ().sample (curr_pos))

  :
   key = get_selected ()
   key:
    (key.position.x / keys_background.size.x)

 _show_menu_keys (selected):
 .set_item_disabled (0, selected != None)
 curr_pos: float = keys_background.get_local_mouse_position ().x / keys_background.size.x
 .set_item_metadata (0, curr_pos)
 .popup (Rect2 (get_screen_transform () * get_local_mouse_position (), Vector2.ONE * 100))


 _po_theme_changed ():
 ()
 bg_rounded_corner != None:
  .material.set_shader_parameter ('fill_color', Settings.theme_color_darker.get_value ())









 _on_input_key_position_value_changed (pos):
 ! input_data:
  
 ! is_key_selected_valid ():
  
 = input_data.input_key_position.is_editing
 tmp = _get_value ().duplicate ()
 res = tmp.set_point_position (key_selected, pos / 100)
 res:
  = tmp.get_index (pos / 100)
  (tmp)
 :
  .input_key_position.set_value_no_signal (tmp.get_point_position (key_selected) * 100)

 _on_input_curve_width_value_changed (_v):
 = input_data.input_curve_width.is_editing
 ! _get_value ():
  
 tmp = input_data.value.duplicate ()
 (tmp)


 is_key_selected_valid () -> bool:
 _get_value () and _get_value ().get_point_count () > key_selected and key_selected >= 0:
  True
 False