extends Button

 ColorContainer

 move (id, dir)
 add_below (color)
 delete ()
 copy ()
 selected (node, value)
 changed (node, log_action)
 start_drag ()
 update_picker_data (node)



 var color_container: = $color_container
 var picker_color: = $color_container / cont / picker_color
 var label_id: = $color_container / label_id
 var popup: = $popup_menu
 var drag_icon: = $color_container / drag_icon

 id: = 0: set = set_id
 color: = Color (0): set = set_color
 color_mode: ColorPicker.ColorModeType
 presets: PackedColorArray

 OVER {
 ,
 ,
 


 MENU {
 ,
 ,
 ,
 


 over: int = OVER.no
 press_button: = False
 drag_colors: = False
 popup_open: = False

 init (new_id, new_color):
 = new_id
 = new_color
 (new_id)
 (new_color)

 set_color (value):
 = value
 picker_color:
  .color = value

 set_id (value):
 = value
 label_id:
  .set_text (str (value + 1))

 _update_menu ():
 k in popup.get_item_count ():
  popup.get_item_id (k):
   .add:
    .set_item_shortcut (k, Settings.keybinding_color_add.get_value (), False)
   .copy:
    .set_item_shortcut (k, Settings.keybinding_color_copy.get_value (), False)
   .paste:
    .set_item_shortcut (k, Settings.keybinding_color_paste.get_value (), False)
   .delete:
    .set_item_shortcut (k, Settings.keybinding_color_delete.get_value (), False)
 _ready ():
 .color = color
 .set_text (str (id + 1))




 .add_icon_item (Global.add_icon, 'Add color below', MENU.add)
 .add_separator ()
 .add_icon_item (Global.copy_icon, 'Copy', MENU.copy)
 .set_item_tooltip (popup.get_item_count () - 1, 'Copy color.')
 .add_icon_item (Global.paste_icon, 'Paste', MENU.paste)
 .set_item_tooltip (popup.get_item_count () - 1, 'Create color below with copied value.')
 .add_separator ()
 .add_icon_item (Global.remove_icon, 'Delete', MENU.delete)
 .connect ('id_pressed', Callable (self, '_id_pressed'))
 ()
 .connect ('changed', Callable (self, '_update_menu'))
 _id_pressed (menu_id: int):
 menu_id:




  .add:
   .emit (None)
  .copy:
   .emit ()
  .paste:
   .emit (DisplayServer.clipboard_get ())
  .delete:
   .emit ()

 _selection (value: bool):
 button_pressed != value:
  value:
   ()
  :
   ()
  .emit (self, value)
  = value


 deselect ():

 = False

 select ():
 = True
 ()

 toggle_select ():
 button_pressed:
  ()
 :
  ()

 is_popup_open ():
 popup_open



 _on_picker_color_color_changed (new_color):
 color != new_color:
  = new_color
  .emit (self)
  .emit (self, False)



 _on_button_color_focus_entered ():
 ! button_pressed and ! popup_open and ! Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  (True)
 

 _on_picker_color_popup_closed ():
 picker_color:
  = picker_color.get_picker ().color_mode
  = picker_color.get_picker ().get_presets ()
 .emit (self)
 .emit (self, True)
 = False



 _on_color_container_mouse_entered ():
 ! drag_colors:
  .self_modulate.a = 0.5


 _on_color_container_mouse_exited ():
 .self_modulate.a = 0






 start_position = Vector2 ()
 _on_color_container_gui_input (event):
 event is InputEventMouseButton:
  (event.button_index == MOUSE_BUTTON_LEFT):
   .mouse_default_cursor_shape = Control.CURSOR_ARROW
   ! event.pressed:
    ! button_pressed:
     (True)
    ! drag_colors:
     (False)
    = False
   :
    = event.position
  event.button_index == MOUSE_BUTTON_RIGHT:
   event.pressed:
    (True)
    .position = get_screen_transform () * event.position
    .popup ()


 event is InputEventMouseMotion:
  .mouse_default_cursor_shape = Control.CURSOR_ARROW
  ! drag_colors and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
   button_pressed:
    start_position.distance_to (event.position) > 16:
     = True
     .mouse_default_cursor_shape = Control.CURSOR_ARROW
     .emit ()
    .mouse_default_cursor_shape = Control.CURSOR_MOVE
   :
    = True



 start_over ():
 get_global_mouse_position ().x < size.x / 2 + get_global_rect ().position.x:
  = OVER.left
  over_left.show ()
  over_right.hide ()
 :
  = OVER.right
  over_right.show ()
  over_left.hide ()

 stop_over ():
 = OVER.no
 over_right.hide ()
 over_left.hide ()

 dragging (value = True):
 = value
 value:
  .mouse_filter = Control.MOUSE_FILTER_IGNORE
 :
  button_pressed:
   .mouse_filter = Control.MOUSE_FILTER_STOP
  over_right.hide ()
  over_left.hide ()




 _on_popup_menu_about_to_show ():
 .set_item_disabled (3, fix_clipboard ().is_empty ())
 = True

 func fix_clipboard (clip: = DisplayServer.clipboard_get ()) -> Array:
 ! clip is String or clip == '':
  []
 clip.is_valid_html_color ():
  [Color (clip)]
 array
 test_json_conv = JSON.new ()
 error = test_json_conv.parse (clip)
 error == OK:
  = test_json_conv.get_data ()
 res: = []
 ! array is Array:
  = clip.split ('#', False)
  array.is_empty ():
   = clip.split (',', False)
  ! array.is_empty ():
   regex = RegEx.new ()
   .compile ('[^A-Za-z0-9]')
   k in array.size ():
    [k] = regex.sub (array [k], '')
    [k] = array [k].replace ('\n', '')
 array is Array and ! array.is_empty ():
  k in array:
   k is int:
    = str (k)
   ! k is String or ! k.is_valid_html_color ():
    []
   :
    .push_back (Color (k))
 res

 _on_popup_menu_popup_hide ():
 = False


 _on_picker_color_picker_created ():
 picker_color:
  .get_picker ().color_mode = color_mode
  k in picker_color.get_picker ().get_presets ():
   .get_picker ().erase_preset (k)
  k in presets:
   .get_picker ().add_preset (k)
 = True


 _on_toggled (toggled_on: bool) -> void:
 .mouse_filter = Control.MOUSE_FILTER_IGNORE if ! toggled_on else MOUSE_FILTER_STOP