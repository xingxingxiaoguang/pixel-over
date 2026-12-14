extends PixelOverResource

 PixelOverResourceMtl

 textures: Dictionary
 input_textures: = InputResImgFramesData.new ('mtl_textures')

 materials: Dictionary = {}
 mtl_data: String


 func get_type () -> String:
 'mtl'

 func get_external_ext () -> Array:
 ['mtl']

 get_materials () -> Dictionary:
 is_resource_ready ():
  materials
 :
  {}

 get_arr_materials () -> Array:
 materials.values ()




 set_resource_from_resource (po_resource: PixelOverResource):
 = po_resource.materials
 = po_resource.textures
 .set_resource_from_resource (po_resource)

 get_resource_for_export (from_project: Node = None) -> Dictionary:
 data: Dictionary = super.get_resource_for_export (from_project)
 input_saving_mode.get_value () == SAVE.path_data:
  .textures = textures
 data




 _init ():
 ._init ()
 .value_changed.connect (_input_textures_value_changed)

 _thread_set_resource_from_import (data: Dictionary):
 .set_value (SAVE.path_only)
 data.get ('data', None) is String:
  ['data'] = data ['data'].to_utf8_buffer ()
 ._thread_set_resource_from_import (data)

 k in data:
  new_data = data [k]
  ! new_data is PackedByteArray:
   
  .set_value (SAVE.path_data)
  ()
  (data)
  new_mtl_data = new_data.get_string_from_utf8 ()
  new_textures = data.get ('textures', {})
  new_textures is Dictionary:
   = new_textures
  new_mtl_data is String:
   = new_mtl_data
   = ObjParse.load_mtl_from_buffer (new_mtl_data, get_mtl_textures ())
   (True)
  :
   ()

 get_mtl_textures () -> Dictionary:
 ! input_textures.value is Array:
  textures
 res: Dictionary = {}
 idx in input_textures.value.size ():
  resource = input_textures.value [idx]
  ! resource is PixelOverResourceImage:
   
  tex = resource.get_texture ()
  tex is Texture2D:
   ! textures [str (idx)] is String:
    
   [textures [str (idx)]] = tex
 res

 _input_textures_value_changed (value):
 = ObjParse.load_mtl_from_buffer (mtl_data, get_mtl_textures ())
 (OK)

 _thread_set_resource_from_path (new_path: String):

 ()
 err = OK
 new_mtl_data: = ObjParse.get_data (new_path)
 new_mtl_images_path: = ObjParse.get_mtl_tex_paths (new_path, True)
 new_mtl_images_local_path: = ObjParse.get_mtl_tex_paths (new_path)
 new_mtl_data != '':
  = {}
  idx in new_mtl_images_local_path.size ():
   [str (idx)] = new_mtl_images_local_path [idx]
  = new_mtl_data
  .request_set_value (PackedStringArray (new_mtl_images_path))
  = ObjParse.load_mtl_from_buffer (new_mtl_data, get_mtl_textures ())
  (new_path)
  (new_path)
  (True)
 :
  ()
  = ERR_FILE_CORRUPT
 use_custom_thread:
  ('_finalize_set_resource_from_path', err)
 :
  (err)

 _load_resource_from_path (path: String, path_over: String = '') -> int:

 OK