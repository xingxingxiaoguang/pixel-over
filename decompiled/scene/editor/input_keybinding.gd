extends EditorInput



 _sync_input ():
 ._sync_input ()
 input_data and input:
  .text = input_data.get_as_text ()
 :
  .text = ''

 _metadata_updated ():
 ._metadata_updated ()
 input_data and input_data.action != '':
  label:
   .set_text (tr (input_data.input_name) + ' (' + tr (input_data.action) + ')')

 _input (event):
 input and has_input_focused () and input.button_pressed and input_data:
  event is InputEventKey:
   ()
   event.pressed:
    .text = input_data._create_shortcut_from_events ([event]).get_as_text ()
   :
    (event)
    .button_pressed = False
    ()


 _input_focus_exited ():
 ._input_focus_exited ()
 .button_pressed = False
 ('_on_button_keybinding_pressed')


 _on_button_keybinding_pressed ():
 ! $'%button_delete'.button_pressed:
  '%button_delete'.visible = input.button_pressed


 _on_button_delete_pressed ():
 (None)
 .button_pressed = False


 _on_button_delete_button_up ():
 ()