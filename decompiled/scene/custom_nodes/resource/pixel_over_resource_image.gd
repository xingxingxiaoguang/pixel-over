extends PixelOverResource


 PixelOverResourceImage

 image: Image
 texture: Texture2D


 _offloaded: Dictionary
 _offload_task: = -1
 _offload_canceled: = False

 func get_type () -> String:
 'image'

 func get_external_ext () -> Array:
 Global.img_ext

 func get_internal_ext () -> Array:
 ['stex']

 get_preview_texture () -> Texture2D:
 get_texture ()

 get_export_ext () -> Array:
 res: Array = super.get_export_ext ()
 ! 'png' in res:
  .push_back ('png')
 res

 get_image () -> Image:
 is_resource_ready ():
  ()
  image
 :
  None

 get_texture () -> Texture2D:
 is_resource_ready ():
  ()
  texture
 :
  None

 get_resource () -> Resource:
 is_resource_ready ():
  ()
 super.get_resource ()


 can_offload () -> bool:
 get_script () == PixelOverResourceImage and image != None and resource is Image and is_resource_ready ()


 offload () -> bool:
 ! can_offload () or _offload_task != -1:
  False
 (image, _pack_image (image))
 True


 offload_async () -> bool:
 ! can_offload () or _offload_task != -1:
  False
 = False
 img: = image
 = WorkerThreadPool.add_task (func ():
  packed: = _pack_image (img)
  .call_deferred (img, packed))
 True

 is_offloaded () -> bool:
 ! _offloaded.is_empty ()


 update_image ():
 ! image:
  
 texture is ImageTexture and Vector2i (texture.get_size ()) == image.get_size () and texture.get_format () == image.get_format ():
  .update (image)
 :
  = ImageTexture.create_from_image (image)
 ()

 is_same (r: PixelOverResource) -> bool:
 ! super.is_same (r):
  False
 r.has_method ('get_image'):
  rimg = r.get_image ()
  img = get_image ()
  rimg and img and rimg.get_data () == img.get_data ()
 False

 get_resource_for_export (from_project: Node = None) -> Dictionary:
 data: Dictionary = super.get_resource_for_export (from_project)
 input_saving_mode.get_value () == SAVE.path_data and get_image ():
  k in data:
   data [k] is PackedByteArray:
    data
  ['data'] = get_image ().save_png_to_buffer ()
 data















 func _pack_image (img: Image) -> Dictionary:
 data: = img.get_data ()
 {
  : img.get_format (),
  : img.get_size (),
  : img.has_mipmaps (),
  : data.size (),
  : data.compress (FileAccess.COMPRESSION_ZSTD),
 

 _apply_offload (img: Image, packed: Dictionary):
 image != img:
  
 = packed
 (None)
 = None
 = None

 _finish_offload_async (img: Image, packed: Dictionary):
 .wait_for_task_completion (_offload_task)
 = -1

 _offload_canceled:
  .request_offload (self)
  
 (img, packed)

 _ensure_loaded ():
 _offload_task != -1:
  = True
 ()

 _reload_offloaded ():
 _offloaded.is_empty ():
  
 o: = _offloaded
 = {}
 data: PackedByteArray = o.data.decompress (o.length, FileAccess.COMPRESSION_ZSTD)
 (Image.create_from_data (o.size.x, o.size.y, o.mipmaps, o.format, data))

 .request_offload (self)

 _set_resource (new_resource):
 new_resource:
  = {}
 ._set_resource (new_resource)
 resource is Texture2D:
  = resource
  = resource.get_image ()
 resource is Image:
  = resource
  = ImageTexture.create_from_image (image)

 _thread_export_resource (export_path: String):
 err: int = _copy_synchronized_path (export_path)
 err != OK:
  img = get_image ()
  img is Image and export_path.get_extension ().to_lower () == 'png':
   = img.save_png (export_path)
 ('_finalize_export', err)

 _thread_set_resource_from_clipboard ():
 img: = DisplayServer.clipboard_get_image ()
 err: = OK
 img:
  ()
  = img
  = image
  synchronize_res () == OK:
   (True)
  :
   ()
 :
  = FAILED
 use_custom_thread:
  ('_finalize_set_resource_from_path', err)
 :
  (err)

 _handle_set_resource_from_data_err (data: Dictionary, err: int):
 k in data:
  new_value = data [k]
  new_value is Texture2D:
   (new_value)
  new_value is Image:
   (new_value)
   ()



 _load_resource_from_path (path, path_over: = ''):
 err = OK
 new_res: = Image.load_from_file (path)
 ! new_res:
  = ERR_INVALID_DATA
 err == OK:
  .generate_mipmaps ()
  path_over != '':
   .take_over_path (path_over)
  (new_res)
  err
 super._load_resource_from_path (path, path_over)

 synchronize_res (res: Resource = get_resource ()):
 ()
 ()
 ! image:
  ERR_FILE_CANT_WRITE
 image.save_png (_get_backup_path ('', 'png'))

 _is_valid_resource_type (new_res: Variant):
 new_res is Texture2D

 _init ():
 ._init ()
 = False


 _notification (what):
 what == NOTIFICATION_PREDELETE and _offload_task != -1:
  .wait_for_task_completion (_offload_task)