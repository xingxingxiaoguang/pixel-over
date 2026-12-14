extends EditorInput

 EditorInputTextEdit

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

 _on_text_edit_text_changed () -> void:
 (input.text)

 _on_text_edit_focus_exited () -> void:
 .deselect ()

 _metadata_updated ():
 ._metadata_updated ()
 disabled = input_data == None or input_data.disabled
 input:
  .set_editable (! disabled)
  .focus_mode = Control.FOCUS_ALL if ! disabled else Control.FOCUS_NONE
  .selecting_enabled = ! disabled