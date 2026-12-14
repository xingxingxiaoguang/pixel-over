extends POFile

 PixelOverFile

 func get_files (dir_path: String, extensions: Array = []) -> Array:
 files: = []
 dir: = DirAccess.open (dir_path)
 ! dir:
  files
 .list_dir_begin ()

 file = dir.get_next ()
 file != '':
  extensions == [] or file.get_extension ().to_lower () in extensions:
   += [dir_path.path_join (file)]
  = dir.get_next ()

 files

 func find_macos_app_content_path (app_path: String) -> String:
 = app_path.trim_suffix ('/')
 app_path.get_extension () != 'app':
  app_path
 k in get_files (app_path.path_join ('Contents').path_join ('MacOS')):
  k.get_extension () == '':
   k
 app_path

 func find_macos_root_app_path (content_path: String) -> String:
 app_path = content_path.get_base_dir ().get_base_dir ().get_base_dir ()
 app_path.get_extension ().to_lower () == 'app':
  app_path
 content_path

 get_file_version (path: String):
 file_version: = ''
 (path)
 ()
 get_current_section_name () == 'pixelover':
  ()
  get_current_var_name () == 'version':
   = get_current_var_value ()
 ()
 file_version

 func is_paths_equal (v1: String, v2: String):
 = v1.replace ('\\', '/')
 = v2.replace ('\\', '/')
 v1 == v2

 func get_abs_path (path: String):
 path.is_relative_path ():
  = _get_app_folder ().path_join (path)
 path

 func get_fixed_abs_path (path: String, old_location: String, new_location: String = _get_app_folder ()):
 path == '':
  path
 FileAccess.file_exists (path) or DirAccess.dir_exists_absolute (path):
  path
 sep = '/'
 '\\' in path:
  = '\\'
  = path.replace ('/', sep)
 = old_location.replace ('/', sep).replace ('\\', sep)
 = new_location.replace ('/', sep).replace ('\\', sep)
 new_path = path.replace (old_location, new_location)
 FileAccess.file_exists (new_path) or DirAccess.dir_exists_absolute (new_path):
  new_path
 path

 func replace_tmp_file (path: String) -> int:
 = ProjectSettings.globalize_path (path)
 tmp_path: String = get_tmp_path (path)
 err: = ERR_FILE_NOT_FOUND
 ! FileAccess.file_exists (tmp_path):
  err
 = DirAccess.remove_absolute (path)
 = DirAccess.rename_absolute (tmp_path, path)
 err

 func get_tmp_path (path: String) -> String:
 path.get_base_dir ().path_join ('~$' + path.get_file ())

 func get_final_path (tmp_path: String) -> String:
 tmp_path.get_base_dir ().path_join (tmp_path.get_file ().trim_prefix ('~$'))


 func change_path_extension (path: String, new_extension: String) -> String:
 path.get_extension ():
  :
   path
  :
   path.get_basename () + '.' + new_extension

 func is_path_accessible (path: String) -> bool:
 path != '' and DirAccess.dir_exists_absolute (path.get_base_dir ())

 func can_read_file (path: String) -> bool:
 file_exist: = FileAccess.file_exists (path)
 err: = OK
 ! file_exist:
  False
 file = FileAccess.open (path, FileAccess.READ)
 ! file:
  False
 = file.get_open_error ()
 .close ()
 err == OK

 func can_write_file (path: String) -> bool:
 ! path.get_file ().is_valid_filename ():
  False
 file_exist: = FileAccess.file_exists (path)
 err: = OK
 ! file_exist:
  file = FileAccess.open (path, FileAccess.WRITE_READ)
  ! file:
   False
  = file.get_open_error ()
  .close ()
  .remove_absolute (path)
 :
  file = FileAccess.open (path, FileAccess.READ_WRITE)
  ! file:
   False
  = file.get_open_error ()
  .close ()
 err == OK

 func _get_app_folder () -> String:
 app_path: String = OS.get_executable_path ().get_base_dir () if OS.has_feature ('standalone') else ProjectSettings.globalize_path ('res://').get_base_dir ()
 Global.is_macos ():
  find_macos_root_app_path (app_path)
 app_path