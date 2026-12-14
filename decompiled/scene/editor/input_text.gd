extends EditorInput


 EditorInputLineEdit

 is_editing ():
 input.has_focus ()

 _sync_input ():
 ._sync_input ()
 input:
  new_text = _get_value ()
  ! new_text is String:
   = ''
  new_text != input.text:
   .text = new_text

 _on_line_edit_text_changed (new_text):
 (new_text)


 _on_line_edit_focus_exited ():
 .deselect ()


 _on_line_edit_text_entered (_new_text):
 .release_focus ()


 _on_line_edit_focus_entered ():
 get_tree ().process_frame
 .select_all ()

 _metadata_updated ():
 ._metadata_updated ()
 disabled = input_data == None or input_data.disabled
 input:
  .set_editable (! disabled)
  .focus_mode = Control.FOCUS_ALL if ! disabled else Control.FOCUS_NONE
  .selecting_enabled = ! disabled

 _input_focus_exited ():
 ()
 ()