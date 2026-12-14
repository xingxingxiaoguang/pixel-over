extends EditorInput

 EditorInputDropDownButton

 selected (value)

 var button_dropdown = $v_cont / cont / right_cont / button / h_box_container / button_dropdown
 var icon: = $v_cont / cont / right_cont / button / h_box_container / margin_container / icon
 var manage_cont: = $v_cont / manage_cont
 var rounded_corner: = $v_cont / cont / right_cont / button / h_box_container / margin_container / rounded_corner

 var external_manage: = False
 var always_opened: = False
 var use_button_icon: = False

 Items {
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 


 update_icon (new_icon = None):
 ! is_instance_valid (input):
  
 use_button_icon:
  .icon = new_icon
  
 ! icon:
  
 .texture = None
 .texture = new_icon

 is_selected ():
 ! input:
  False
 input.button_pressed




 _ready ():
 ._ready ()
 .set ('theme_override_colors/icon_pressed_color', Color ('#FFFFFF'))
 .set ('theme_override_colors/icon_hover_color', Color ('#FFFFFF'))
 .set ('theme_override_colors/icon_normal_color', Color ('#FFFFFF'))

 .visible = always_opened

 _init_input_data ():
 ._init_input_data ()
 input_data and (input_data.collapse != '' or input_data.has_meta ('input')):
  ('theme_override_styles/panel', preload ('res://editor-theme/panel/panel_darkest_round_semi_transparent.tres'))


 _on_button_toggled (button_pressed):
 button_pressed:
  _get_value () == None or ! input_data.get ('is_manageable'):
   input:
    .button_pressed = False
   .show_popup ()
   
  :
   .emit (True)
   .visible = ! external_manage
 :
  .emit (False)
  .hide ()

 ()



 _on_button_dropdown_about_to_show ():
 input:
  .grab_focus ()
 ()

 _set_dropdown_items (clear: = True):
 ! button_dropdown:
  
 popup: PopupMenu = button_dropdown.get_popup ()
 clear:
  ()
 input_data.get ('can_be_deleted'):
  popup.get_item_count () > 0:
   .add_separator ()
  .add_icon_item (Global.remove_icon, 'Delete', Items.DELETE)
  .set_item_disabled (popup.get_item_count () - 1, _get_value () == None)
 ! always_opened and input_data.get ('is_manageable'):
  popup.get_item_count () > 0:
   .add_separator ()
  .add_icon_item (Global.settings_icon, 'Close' if input.button_pressed else 'Manage', Items.MANAGE)
  .set_item_tooltip (popup.get_item_count () - 1, 'Manage the resource' if ! input.button_pressed else 'Close resource management')
  .set_item_disabled (popup.get_item_count () - 1, _get_value () == None)
 ! popup.is_connected ('id_pressed', Callable (self, '_on_dropdown_item_pressed')):
  .connect ('id_pressed', Callable (self, '_on_dropdown_item_pressed'))

 _set_additional_items ():
 ! button_dropdown or ! input_data:
  
 popup: PopupMenu = button_dropdown.get_popup ()
 .clear ()
 input_data.get ('additional_items') is Array:
  item in input_data.get ('additional_items'):
   ! item is Dictionary:
    
   .add_icon_item (item.get ('icon', None), item.get ('text', ''), Items.CUSTOM)
   .set_item_tooltip (popup.get_item_count () - 1, '')
   .set_item_metadata (popup.get_item_count () - 1, item.get ('metadata', None))
 popup.get_item_count () > 0:
  .add_separator ()

 _on_dropdown_item_pressed (id: int):
 id:
  .MANAGE:
   _get_value () != None:
    .button_pressed = ! input.button_pressed
  .DELETE:
   (None)
  .CUSTOM:
   popup = button_dropdown.get_popup ()
   k in button_dropdown.get_popup ().get_item_count ():
    popup.get_item_id (k) == id:
     .custom_signal.emit (popup.get_item_metadata (k), {})
     _get_value () != None:
      .button_pressed = True

 _sync_input ():
 ._sync_input ()
 input:
  input_data:
   .icon = None
   .alignment = HORIZONTAL_ALIGNMENT_CENTER
   .text = '' if _get_value () != None else 'Empty'
   input.button_pressed and _get_value () == None:
    .button_pressed = False
   _get_value () == None:
    (None)
    .tooltip_text = ''

 _po_theme_changed ():
 ()
 ()


 _on_button_mouse_entered ():
 (1)

 _on_button_mouse_exited ():
 (-1)

 _update_rounded_corner (force_inside = 0):
 ! rounded_corner:
  
 col: Color = Settings.theme_color_normal.get_value ()
 input.button_pressed:
  = Settings.theme_color_light.get_value ()
 (Global.is_mouse_inside (input) or force_inside == 1) and force_inside != -1:
  .v += 0.1
 :
  .v += 0.05
 .material.set_shader_parameter ('fill_color', col)

 _input_focus_exited ():
 button_dropdown.button_pressed:
  
 ._input_focus_exited ()