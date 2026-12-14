class_name EditorInputObject extends EditorInputDropDownButton

 request_creation (type)
 request_pick_dialog ()



 _sync_input (_v = None):

 ._sync_input ()
 input:
  input_data:
   is_instance_valid (input_data.value):
    tmp = input_data.value.get_tooltip_texture ()
    tmp:
     (tmp)
    :
     .alignment = HORIZONTAL_ALIGNMENT_LEFT
     .icon = input_data.value.icon
     .text = input_data.value.get_object_name ()
    .tooltip_text = input_data.value.get_object_name ()
   :
    (None)
    .tooltip_text = ''


 _on_button_pressed ():
 input_data:
  input_data.select_object_on_click and input_data.value != None:
   .value.request_selection (True, True)
  :
   .show_popup ()


 _set_dropdown_items (clear: = True):
 button_dropdown:
  popup: PopupMenu = button_dropdown.get_popup ()
  clear:
   ()
  input_data and input_data.allow_create_new:
   .add_icon_item (Global.add_icon, 'New', 0)
  .add_icon_item (Global.mouse_icon, 'Pick', 1)
  .add_separator ()
  .add_icon_item (Global.close_icon, 'Remove', 2)
  ! popup.is_connected ('id_pressed', Callable (self, '_on_dropdown_item_pressed')):
   .connect ('id_pressed', Callable (self, '_on_dropdown_item_pressed'))

 _on_dropdown_item_pressed (id: int):
 input_data:
  ._on_dropdown_item_pressed (id)