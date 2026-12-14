extends PixelOverResourceMesh

 PixelOverResourceObj

 func get_type () -> String:
 'obj'

 func get_external_ext () -> Array:
 ['obj']



 _init ():
 ._init ()

 _thread_set_resource_from_import (data: Dictionary):
 data.get ('data', None) is String:
  ['data'] = data ['data'].to_utf8_buffer ()
 ._thread_set_resource_from_import (data)


 _load_resource_from_path (path, path_over: = ''):




 err = OK
 new_res = ObjParse.load_obj (path)
 ! _is_valid_resource_type (new_res):
  = ERR_INVALID_DATA
 err == OK:
  path_over != '':
   .take_over_path (path_over)
  (new_res)
  err
 super._load_resource_from_path (path, path_over)