extends EditorInput

 EditorInputColorPicker



 _metadata_updated ():
 ._metadata_updated ()
 input_data and input:
  .edit_alpha = input_data.edit_alpha


 _sync_input ():
 ._sync_input ()
 input:
  _get_value () is Color:
   .color = _get_value ()

 _on_color_picker_button_color_changed (color):
 input_data:
  .is_editing = True
 (color)

 _on_color_picker_button_popup_closed ():
 input_data:
  .is_editing = False
 ()

 

 is_editing () -> bool:
 input_data.is_editing