extends EditorInputLineEdit

 tmp_value: String



 _on_button_path_pressed ():
 (False)
 dialog = Global.create_save_file_dialog (Global.get_extensions_for_dialog (input_data.filetypes), '', _get_value ())
 ! dialog:
  
 dialog is FileDialog:
  .file_mode = input_data.mode
  .get_line_edit ().text = _get_value ().get_file ()
  input_data and input_data.force_not_native:
   .use_native_dialog = False
 .connect ('dir_selected', Callable (self, '_on_file_dialog_file_selected'))
 .connect ('file_selected', Callable (self, '_on_file_dialog_file_selected'))

 _sync_input ():
 ._sync_input ()
 input_data:
  _get_value () is String:
   .text = _get_value ().get_base_dir ().get_file ().path_join (_get_value ().get_file ())
   .tooltip_text = _get_value ()

 _on_line_edit_text_changed (new_text):
 ext: String = new_text.get_extension ()
 ext == '':
  input_data.mode != FileDialog.FILE_MODE_OPEN_DIR:
   = '.' + _get_value ().get_extension ()
   ext == '.':
    = '.' + input_data.last_extension
 :
  ! ext in input_data.get_file_types ():
   = new_text.split ('.') [0]
   input_data.mode == FileDialog.FILE_MODE_OPEN_DIR:
    = ''
   :
    = '.' + input_data.last_extension
  :
   .last_extension = ext
   = ''
 = _get_value ().get_base_dir ().path_join (new_text + ext)

 _on_line_edit_focus_entered ():
 input_data:
  .is_editing = True
  .text = _get_value ().get_file ()
  = _get_value ()
 ._on_line_edit_focus_entered ()

 _on_line_edit_focus_exited (dialogs = input_data.dialog_warn):
 valid: = True
 tmp_value != '':
  input_data.mode == FileDialog.FILE_MODE_SAVE_FILE:
   FileAccess.file_exists (tmp_value):
    dialogs:
     tmp = Global.create_confirmation_dialog (tr ('file_exist_dialog') % tmp_value.get_file ())
     .tree_exited.connect (_sync_input)
     .text = _get_value ().get_file ()
     = False
     tmp.confirmed
     = True
  valid:
   (tmp_value)
  = ''
 .deselect ()
 ()
 .is_editing = False

 _on_file_dialog_file_selected (path):
 (path)

 _metadata_updated ():
 ._metadata_updated ()
 input_data:
  '%button_path'.visible = ! input_data.disabled
  '%button_download'.text = input_data.button_download_text
  '%button_download'.tooltip_text = input_data.button_download_path
  '%button_download'.visible = ! input_data.disabled and input_data.button_download_text != '' and input_data.button_download_path != ''


 _on_button_download_pressed ():
 input_data and input_data.button_download_path != '':
  .shell_open (input_data.button_download_path)