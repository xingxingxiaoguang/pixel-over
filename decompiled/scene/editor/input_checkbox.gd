extends EditorInput

 EditorInputCheckBox

 _metadata_updated ():
 ._metadata_updated ()
 input:
  .text = input_data.checkbox_name
  TranslationServer.translate (input_data.checkbox_tooltip) != input_data.checkbox_tooltip:
   .set_tooltip_text (input_data.checkbox_tooltip)
  .disabled = input_data.disabled
  .modulate.a = 0.5 if input_data.disabled else 1

 _sync_input ():
 ._sync_input ()
 input:
  _get_value () is bool:
   .set_pressed_no_signal (_get_value ())


 _on_check_box_toggled (button_pressed):
 (button_pressed)