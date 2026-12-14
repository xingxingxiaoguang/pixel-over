extends InputData

 InputPathData

 var filetypes: PackedStringArray
 var mode: FileDialog.FileMode
 var allow_invalid_path: bool = False
 var path_validity_execute_commands: = []
 var path_validity_execute_result: = ''
 var force_not_native: = False

 var button_download_text: = ''
 var button_download_path: = ''

 last_extension: = ''

 dialog_warn: = True



 get_dictionary_data (with_metadata: = False) -> Dictionary:
 data: Dictionary = super.get_dictionary_data (with_metadata)
 with_metadata:
  .filetypes = filetypes
  .mode = mode
  .last_extension = last_extension
  .dialog_warn = dialog_warn
 data

 set_data_from_dictionary (data: Dictionary):
 data.has ('filetypes'):
  = data.filetypes
 data.has ('mode'):
  = data.mode
 data.has ('last_extension'):
  = data.last_extension
 data.has ('dialog_warn'):
  = data.dialog_warn
 .set_data_from_dictionary (data)


 get_invalid_characters_regex () -> RegEx:
 regex = RegEx.new ()
 .compile ('[\\/:"*?<>|]+')
 regex

 is_path_valid (new_value: String):
 err: = OK
 new_value != '' and ! path_validity_execute_commands.is_empty () and path_validity_execute_result != '':
  output: = []
  res = OS.execute (new_value, path_validity_execute_commands, output, True)
  res != 0 or output.is_empty () or ! path_validity_execute_result in output [0].to_lower ():
   = ERR_FILE_CORRUPT
 mode == FileDialog.FILE_MODE_SAVE_FILE:
  ! PixelOverFile.can_write_file (new_value):
   = ERR_FILE_CANT_WRITE
 mode == FileDialog.FILE_MODE_OPEN_FILE:
  ! PixelOverFile.can_read_file (new_value):
   = ERR_FILE_CANT_READ
 ! PixelOverFile.is_path_accessible (new_value):
  = ERR_FILE_CANT_READ
 err != OK and dialog_warn and visible:
  ! get_signal_connection_list ('update').is_empty ():
   .display_error (err)
 err == OK

 get_extension () -> String:
 value is String:
  value.get_extension ()
 ''

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 load ('res://scene/editor/input_path.tscn')

 is_values_equal_approx (v1, v2) -> bool:
 super.is_values_equal_approx (v1, v2):
  True
 v1 is String and v2 is String:
  = v1.replace ('\\', '/')
  = v2.replace ('\\', '/')
  v1 == v2
 False



 _init (new_id: String = '', from_db = None):
 (new_id, from_db)
 = True

 _load_from_database (from_db) -> Dictionary:
 data: Dictionary = super._load_from_database (from_db)
 ! filetypes.is_empty ():
  = filetypes [0]
 data

 _get_a_valid_value ():
 ''

 _fix_new_value (new_value):
 new_value is String:
  ! path_validity_execute_commands.is_empty () and path_validity_execute_result != '':
   Global.is_macos ():
    = PixelOverFile.find_macos_app_content_path (new_value)
  ! allow_invalid_path:
   ! is_path_valid (new_value):
    '' if value == None else None
  = new_value.replace ('\\', '/')
  new_value
 :
  None

 _set_value (new_value) -> bool:
 changed: bool = super._set_value (new_value)
 changed:
  invalid = ! value is String or value == ''
  allow_invalid_path:
   = ! is_path_valid (value)
  invalid != toggle_alert:
   = invalid
   .emit ()
 changed