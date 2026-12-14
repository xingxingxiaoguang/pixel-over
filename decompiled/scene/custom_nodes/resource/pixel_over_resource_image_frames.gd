extends PixelOverResource

 PixelOverResourceImageFrames

 image_frames: ImageFrames
 textures: Array [Texture2D]
 input_image_frames_default_frame: = InputNumberData.new ('image_frames_default_frame', 'db_resource')

 set_image_frames_default_frame (_value):
 input_image_frames_default_frame.is_editing:
  
 ()

 func get_type () -> String:
 'image_frames'

 func get_external_ext () -> Array:
 Global.aimg_ext

 func get_internal_ext () -> Array:
 []

 get_preview_texture () -> Texture2D:
 get_texture ()

 get_export_ext () -> Array:
 res: Array = super.get_export_ext ()
 ! 'png' in res:
  .push_back ('png')
 ! 'gif' in res:
  .push_back ('gif')
 res

 get_array_images () -> Array:
 ! is_resource_ready ():
  []
 res: = []
 k in image_frames.get_frame_count ():
  .push_back (get_image (k))
 res

 get_array_textures () -> Array:
 ! is_resource_ready ():
  []
 textures

 get_image (frame: int = input_image_frames_default_frame.get_value () - 1, loop: = True) -> Image:
 ! is_resource_ready ():
  None
 image_frames.get_frame_count () == 0:
  None
 loop:
  = int (posmod (frame, image_frames.get_frame_count ()))
 frame >= 0 and frame < image_frames.get_frame_count ():
  image_frames.get_frame_image (frame)
 None


 get_texture (frame: int = input_image_frames_default_frame.get_value () - 1, loop: = True) -> Texture2D:
 ! is_resource_ready ():
  None
 textures.is_empty ():
  None
 loop:
  = int (posmod (frame, textures.size ()))
 frame >= 0 and frame < textures.size ():
  textures [frame]
 None

 is_same (r: PixelOverResource) -> bool:
 image_frames.get_frame_count () == r.image_frames.get_frame_count ():
  k in image_frames.get_frame_count ():
   image_frames.get_frame_image (k) != r.mage_frames.get_frame_image (k):
    False
 :
  False
 super.is_same (r)

 get_image_frames () -> ImageFrames:
 is_resource_ready ():
  image_frames
 :
  None



 _set_resource (new_resource):
 ._set_resource (new_resource)
 = resource
 = []
 image_frames:
  idx: int in image_frames.get_frame_count ():
   .push_back (ImageTexture.create_from_image (image_frames.get_frame_image (idx)))
 ()

 _image_frames_updated ():
 image_frames:
  .set_max_value (image_frames.get_frame_count () + 1)
  .disabled = (image_frames.get_frame_count () <= 1)
 :
  .set_max_value (0)
  .disabled = True

 _thread_export_resource (export_path: String):
 err: int = _copy_synchronized_path (export_path)
 err != OK:
  Global.is_image (export_path):
   tmp: ImageFrames = get_image_frames ()
   tmp:
    k in tmp.get_frame_count ():
     = get_image (k).save_png (export_path.split ('.') [0] + '_' + str (k + 1).pad_zeros (str (tmp.get_frame_count ()).length ()) + '.' + export_path.get_extension ())
 ('_finalize_export', err)

 _handle_set_resource_from_data_err (data: Dictionary, err: int):
 k in data:
  new_value = data [k]
  new_value is ImageFrames:
   (new_value)
   ()
   ()


 _load_resource_from_path (path, path_over: String = ''):
 new_img_frames: = ImageFrames.new ()
 err = new_img_frames.load (path)
 err != OK or ! _is_valid_resource_type (new_img_frames):
  err
 path_over != '':
  .take_over_path (path_over)
 (new_img_frames)
 OK

 _is_valid_resource_type (new_res: Variant):
 new_res is ImageFrames

 synchronize_res (res: Resource = get_resource ()):
 ()
 image_frames.save_gif (_get_backup_path ('', 'gif'))

 _init ():
 ._init ()
 = True