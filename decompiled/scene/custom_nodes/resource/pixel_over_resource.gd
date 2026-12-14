extends RefCounted

 PixelOverResource

 start_loading ()
 finish_loading (err)
 render_changed ()
 request_add_key (po_manager, input, sub_idx, create_track)
 request_add_track (po_manager, input, sub_idx)
 register_dependencies (paths, resource)

 var local_undo_redo: bool = False
 var animatable: = True

 thread = Thread.new ()
 mutex = Mutex.new ()

 thread_export = Thread.new ()

 refresh_recent: = True

 use_loader_thread: = False
 use_custom_thread: = False

 type: String = 'resource'

 inputs: Array
 collapses: Array

 db: = DbResource.new ()

 input_object_name: = InputTextData.new ('object_name')
 input_path: = InputPathData.new ('path', db)
 input_saving_mode: = InputSelectData.new ('save', db)
 modified_time: int = 0

 icon = Global.shape_icon
 selected: = True
 resource: Resource: set = _set_resource
 dependencies: = []

 queue_import
 loading_resource_path: String
 loading_resource_path_over: String
 ref_count: = 1
 _backup_folders: = []

 SAVE {
 ,
 




 get_preview_texture () -> Texture2D:
 None

 is_editable () -> bool:
 False

 get_resource () -> Resource:
 is_resource_ready () and is_instance_valid (resource):
  resource
 :
  None

 update_ref_count ():
 = 0
 p in Global.get_all_projects ():
  r in p.get_all_resources (p.get_po_children_recursive (), p.get_all_animations (), True, False):
   r == self:
    += 1
 ()
 ref_count

 get_ref_count_cached ():
 ref_count

 set_object_name (_v):
 ()

 get_object_name ():
 input_object_name.get_value ()

 get_project_node ():
 Global.get_active_project ()

 get_input (input_id: String):
 input in inputs:
  input.id == input_id:
   input
 None

 get_hud_inputs (tab: = '', any_tab: = False, uncollapse_all: = False) -> VBoxContainer:
 PixelOverInputGenerator.create_hud_inputs (self, tab, any_tab, uncollapse_all)

 export_resource (path: String):
 thread_export.is_alive () or thread_export.is_started ():
  
 .emit ()
 .start (Callable (self, '_thread_export_resource').bind (path))

 get_export_ext () -> Array:
 res: = []
 ext: String = get_synchronized_file_path ('').get_extension ()
 ext in get_external_ext () or (get_external_ext ().is_empty () and ext in get_internal_ext ()):
  .push_back (ext)
 res

 func get_type () -> String:
 ''

 func get_external_ext () -> Array:
 []

 func get_internal_ext () -> Array:
 []


 func get_exclude_ext () -> Array:
 []

 is_native_synchronized () -> bool:
 get_path () == '' or ! input_path.is_path_valid (get_path ()):
  False
 FileAccess.get_modified_time (get_path ()) == modified_time

 get_synchronized_file_path (extension: String = get_path ().get_extension (), allow_excluded: = False) -> String:
 is_native_synchronized () and dependencies.is_empty ():
  extension == '':
   ! allow_excluded and get_path ().get_extension ().to_lower () in get_exclude_ext ():
    
   get_path ().get_extension ().to_lower () in get_external_ext ():
    get_path ()
   get_path ().get_extension ().to_lower () in get_internal_ext ():
    get_path ()
  extension.to_lower () == get_path ().get_extension ().to_lower ():
   get_path ()
 _get_best_res_path (extension, allow_excluded)

 get_synchronized_file_data (path: String = get_synchronized_file_path ()) -> PackedByteArray:
 buffer: = PackedByteArray ()
 path == '':
  buffer
 file: = FileAccess.open (path, FileAccess.READ)
 file.get_open_error () == OK:
  = file.get_buffer (file.get_length ())
 .close ()
 buffer

 is_same (r: PixelOverResource) -> bool:
 get_script () != r.get_script ():
  False
 input_path.is_values_equal_approx (get_path (), r.get_path ())

 set_path (value: String):
 .set_value_no_signal (input_path.get_value ().get_basename ().get_file ())

 get_path () -> String:
 input_path.get_value ()

 _request_set_path (value):
 input_path.prevent_copy:
  
 .set_value (value)
 = (FileAccess.get_modified_time (get_path ()))




 get_resource_for_export (from_project: Node = None) -> Dictionary:
 res: = {}
 input in inputs:
  [input.id] = input.get_value_for_export (from_project)

 input_saving_mode.get_value () == SAVE.path_data:
  best_res_path: String = get_synchronized_file_path ('')
  best_res_path == '':
   ()
   = get_synchronized_file_path ('')
  best_res_path != '':
   ['modified_time'] = modified_time
   buffer = get_synchronized_file_data (best_res_path)
   ! buffer.is_empty ():
    [best_res_path.get_file ()] = buffer
 res

 set_resource_from_path (new_path: String):
 new_path == '':
  
 thread.is_alive () or thread.is_started ():
  = new_path
  
 ()
 use_custom_thread:
  .start (Callable (self, '_thread_set_resource_from_path').bind (new_path))
 :
  (new_path)

 set_resource_from_clipboard ():
 thread.is_alive () or thread.is_started ():
  = 'clipboard'
  
 ()
 use_custom_thread:
  .start (Callable (self, '_thread_set_resource_from_clipboard'))
 :
  ()

 set_resource_from_resource (po_resource: PixelOverResource):
 po_resource == self:
  
 (po_resource.resource)
 = po_resource.modified_time
 (po_resource)

 set_resource_from_import (data: Dictionary):


 thread.is_alive () or thread.is_started ():
  = data
  
 ()
 use_custom_thread:
  .start (Callable (self, '_thread_set_resource_from_import').bind (data))
 :
  (data)


 is_resource_ready () -> bool:
 use_custom_thread:
  ! thread.is_alive () and ! thread.is_started ()
 use_loader_thread and loading_resource_path != '':
  ResourceLoader.load_threaded_get_status (loading_resource_path) != ResourceLoader.THREAD_LOAD_IN_PROGRESS
 True

 delete ():
 ()
 (True)
 ()
 resource:
  .take_over_path ('')


 get_resources_for_export () -> Array:
 res: = dependencies.duplicate ()
 k in inputs:
  = k.get_resources_for_export () + res
 .push_back (self)
 res

 synchronize_path (path: String) -> String:
 ()
 sync_path: = _get_backup_path (path)
 path != sync_path:
  .copy_absolute (path, sync_path)
 sync_path

 synchronize_res (res = get_resource ()):
 ()
 ! res:
  ERR_FILE_CORRUPT
 exts = ResourceSaver.get_recognized_extensions (res)
 ext = ''
 k in exts:
  k in get_internal_ext ():
   = k
   
 ext == '':
  ERR_FILE_CORRUPT
 ResourceSaver.save (res, _get_backup_path ('', ext), ResourceSaver.FLAG_BUNDLE_RESOURCES)

 create_backup_file_from_data (data: Dictionary):
 k in data:
  ! k is String:
   
  ! data [k] is PackedByteArray:
   
  p: = ''
  k.get_extension () != '':
   = _get_backup_path (k.get_basename ().get_file (), k.get_extension ())
  :
   = _get_backup_path (data.get ('path', ''), data.get ('extension', ''))
  ()
  file: = FileAccess.open (p, FileAccess.WRITE)
  file.get_open_error () == OK:
   .store_buffer (data [k])
  .close ()

 copy_inputs_value (copied_node, exclude: = []):
 input in inputs:
  ! input.id in exclude:
   (copied_node, input.id)

 copy_input_value (copied_node, input_id: String):
 input = get_input (input_id)
 input == None:
  
 copied_input = copied_node.get_input (input.id)
 id in input.can_copy_from:
  copied_input != None:
   
  = copied_node.get_input (id)
 copied_input == None:
  
 valid = ! input is InputObjectData
 valid and ! input.prevent_copy and ! input.prevent_save:
  .copy_from (copied_input)

 resync_to_inputs ():
 input in inputs:
  ! input.prevent_save:
   .resync ()





 _notification (what):
 what == NOTIFICATION_PREDELETE:
  thread.is_started ():
   .wait_to_finish ()
  folder in _backup_folders:
   .delete_dir_rec (folder)

 _exit_tree ():
 thread.is_alive () or thread.is_started ():
  .wait_to_finish ()

 _set_resource (new_resource):
 resource == new_resource:
  
 resource:
  .take_over_path ('')
 = new_resource

 _init ():
 = [_get_backup_folder (), _get_backup_folder (True)]
 tmp = PixelOverInputGenerator.new ()
 .fill_inputs (self)
 = None
 .visible = False
 .set_value_no_signal (tr (get_type ().capitalize ()))
 is_editable ():
  .visible = False
  .visible = False
  .set_value (SAVE.path_data)

 _thread_export_resource (export_path: String):
 err: int = _copy_synchronized_path (export_path)
 ('_finalize_export', err)

 _copy_synchronized_path (to_path: String) -> int:
 sync_path = get_synchronized_file_path (to_path.get_extension ())
 sync_path != '' and to_path != sync_path:
  err = DirAccess.copy_absolute (sync_path, to_path)
  err
 ERR_FILE_NOT_FOUND

 _get_backup_folder (temp: = False) -> String:

 res_path: String = Global.resources_path
 folder_name = '~$' if temp else ''
 += str (get_instance_id ())
 res_path.path_join (folder_name)

 _get_backup_path (path: String, extension: String = '', temp: = False) -> String:
 res_path: = _get_backup_folder (temp)
 filename: = str (get_instance_id ()) if path == '' else path.get_file ().get_basename ()
 extension != '':
  += '.' + extension
 path.get_extension () != '':
  += '.' + path.get_extension ()
 res_path.path_join (filename)

 _set_res_folder_as_temp ():
 (True)
 DirAccess.dir_exists_absolute (_get_backup_folder ()):
  .rename_absolute (_get_backup_folder (), _get_backup_folder (True))
 ()

 _restore_res_folder ():
 ()
 DirAccess.dir_exists_absolute (_get_backup_folder (True)):
  .rename_absolute (_get_backup_folder (True), _get_backup_folder ())

 _get_res_paths (temp: = False) -> Array:
 paths: = []
 res_path: = _get_backup_folder (temp)
 k in Global.list_files_in_directory (res_path):
  .push_back (k)
 paths

 _get_best_res_path (extension: = '', allow_excluded: = False) -> String:

 paths: = []
 res_path: = _get_backup_folder ()
 best_path: = ''
 k in Global.list_files_in_directory (res_path):
  extension == '':
   ! allow_excluded and k.get_extension ().to_lower () in get_exclude_ext ():
    
   k.get_extension ().to_lower () in get_external_ext () and dependencies.is_empty ():
    k
   k.get_extension ().to_lower () in get_internal_ext ():
    = k
  k.get_extension ().to_lower () == extension.to_lower ():
   k
 best_path

 _delete_res_folder (temp: = False):
 .delete_dir_rec (_get_backup_folder (temp))

 _create_res_folder (temp: = False):
 ! DirAccess.dir_exists_absolute (_get_backup_folder (temp)):
  .make_dir_recursive_absolute (_get_backup_folder (temp))

 _await_for_sub_resources ():
 


 _thread_set_resource_from_import (data: Dictionary):
 .set_value (SAVE.path_only)
 err = _default_set_resource_from_data (data)
 err != OK:
  (data, err)
 k in data:
  input = get_input (k)
  ! input:
   
  .set_value_from_imported (data [k], True, data.get ('from_project', None))
 = data.get ('modified_time', 0)
 input_saving_mode.get_value () == SAVE.path_only and get_path () != '':
  (get_path ())
 get_path () == '' or is_editable ():
  .set_value (SAVE.path_data)
 use_custom_thread:
  ('_finalize_set_resource_from_import', OK)
 :
  (OK)

 _thread_set_resource_from_path (new_path: String):
 err = _default_set_resource_from_path (new_path)
 use_custom_thread:
  ('_finalize_set_resource_from_path', err)
 ! use_loader_thread or err != OK:
  (err)

 _handle_set_resource_from_data_err (data: Dictionary, err: int):
 

 _default_set_resource_from_data (data: Dictionary) -> int:
 invalid = True
 has_extension = False
 new_path: String = data.get ('path', '')
 k in data:
  data [k] is Resource:
   .set_value (SAVE.path_data)
  ! data [k] is PackedByteArray:
   
  .set_value (SAVE.path_data)
  = False
  k.get_extension () != '' and k.get_extension () in get_external_ext () + get_internal_ext ():
   = True
 ! has_extension:
  ! data.has ('extension') or data ['extension'] == '':
   ['extension'] = new_path.get_extension ()
  data ['extension'] == '':
   get_external_ext ().is_empty ():
    ERR_FILE_CORRUPT
   ['extension'] = get_external_ext ().front ()
 invalid:
  ERR_FILE_CORRUPT
 ()
 (data)
 Settings.resource_auto_reload.get_value ():


  FileAccess.get_modified_time (new_path) >= data.get ('modified_time', 0):
   (new_path)
 err = _load_resource_from_path (get_synchronized_file_path ('', True), new_path)
 err != OK:
  ()
  err
 .set_value (SAVE.path_data)
 (True)
 err

 _default_set_resource_from_path (new_path: String) -> int:
 ()
 tmp_path: = new_path
 err: = _load_resource_from_path (new_path)

 dependencies.is_empty () and ! new_path.get_extension ().to_lower () in get_exclude_ext ():
  = synchronize_path (new_path)
 err != OK:
  ()
  err
 (new_path)
 (True)
 err

 _delete_import_file (path):
 .remove_absolute (path + '.import')

 config_dict = {

 : 0,










 : True



 _load_resource_from_path (path: String, path_over: String = '') -> int:
 importer: = POImporter.new ()
 ()
 path.get_extension ().to_lower () in get_internal_ext ():
  path != _get_backup_path (path):
   .copy_absolute (path, _get_backup_path (path))
 :
  err = importer.import (path, _get_backup_path (path.get_basename ()), config_dict)
  err != OK:
   (path)
   err
 (None)
 ! use_loader_thread:
  new_res: Resource = ResourceLoader.load (path, '', ResourceLoader.CACHE_MODE_IGNORE_DEEP)
  _finalize_load_resource (new_res, path, path_over)
 :
  = ''
  = ''
  err: = ResourceLoader.load_threaded_request (path, '', False, ResourceLoader.CACHE_MODE_IGNORE_DEEP)
  err == OK:
   = path
   = path_over
   .add_resource_loading (self)
  err

 _finalize_load_resource (new_res: Resource, path: String, path_over: String) -> Error:
 _is_valid_resource_type (new_res):
  = []
  .emit (ResourceLoader.get_dependencies (path), self)
  k in ResourceLoader.get_dependencies (path):
   (k)
  path_over != '':
   .take_over_path (path_over)
  (path)
 :
  ERR_INVALID_DATA
 (new_res)
 OK

 update_loading_resource () -> bool:
 loading_resource_path == '':
  False
 err: = OK
 progress: Array
 ResourceLoader.load_threaded_get_status (loading_resource_path, progress):
  .THREAD_LOAD_IN_PROGRESS:
   True
  .THREAD_LOAD_INVALID_RESOURCE, ResourceLoader.THREAD_LOAD_FAILED:
   = ''
   = ''
   = ERR_INVALID_DATA
  .THREAD_LOAD_LOADED:
   new_res: = ResourceLoader.load_threaded_get (loading_resource_path)
   = _finalize_load_resource (new_res, loading_resource_path, loading_resource_path_over)
   (err)
 err != OK:
  ()
  (err)
 False

 _is_valid_resource_type (new_res: Variant):
 new_res is Resource

 _thread_set_resource_from_clipboard ():
 use_custom_thread:
  ('_finalize_set_resource_from_path', OK)
 :
  (OK)

 _finalize_set_resource_from_import (err):
 ()
 (err)

 _finalize_set_resource_from_path (err):
 ()
 refresh_recent:
  err == OK:
   .add_path_recents ('files', get_path ())
   .save_recent_files ()
 :
  = True
 (err)

 _stop_thread ():
 thread.is_alive () or thread.is_started ():
  .wait_to_finish ()

 _finalize_export (err):
 thread_export.is_alive () or thread_export.is_started ():
  .wait_to_finish ()
 .emit (err)


 _start_loading ():
 .emit ()

 _finish_loading (err):
 .emit (err)
 queue_import != None:
  queue_import is Dictionary:
   (queue_import)
  queue_import is String:
   queue_import == 'clipboard':
    ()
   :
    (queue_import)
  = None

 _get_valid_inputs_basis (input) -> Array:
 [input]

 _get_valid_input_for_animation (input: InputData) -> InputData:
 input

 _add_key (input, sub_idx: = -1, create_track = True):
 .emit (self, _get_valid_input_for_animation (input), sub_idx, create_track)

 _add_track (input, sub_idx: = -1):
 .emit (self, _get_valid_input_for_animation (input), sub_idx)

 _updated_animation (animation):
 

 _render_changed ():

 .po_global.defer_call_unique (self, '__render_changed')

 __render_changed ():
 .emit ()

 _process_deferred ():
 