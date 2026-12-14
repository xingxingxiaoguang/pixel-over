extends InputResData

 InputResImgData

 var auto_icon: = True

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 hud_input_path != '':
  load (hud_input_path) as PackedScene
 load ('res://scene/editor/input_image.tscn')

 get_image () -> Image:
 value is PixelOverResourceImage or value is PixelOverResourceImageFrames:
  value.get_image ()
 None

 get_texture () -> Texture2D:
 value is PixelOverResourceImage or value is PixelOverResourceImageFrames:
  value.get_texture ()
 None



 _set_value (new_value) -> bool:
 new_value is PixelOverResourceImageFrames:
  .input_image_frames_default_frame.visible = True
 changed = super._set_value (new_value)
 changed:
  ()

 changed

 _generate_texture ():
 (get_texture ())

 __resource_finish_loading (err, was_importing: = False):
 ()
 .__resource_finish_loading (err, was_importing)

 _resource_render_changed ():
 ()
 .emit (get_value ())
 ._resource_render_changed ()

 _init (new_id: String = '', from_db = None):
 (new_id, from_db)
 = ['image', 'image_map', 'image_frames', 'image_frames_map', 'spritesheet_image_frames', 'aseprite_image_frames']
 = Global.img_ext

 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 new_value is PackedStringArray:
  ! new_value.is_empty ():
   = new_value [0]
 new_value is Texture2D:
  = new_value.get_image ()


 new_value is Array and ! new_value.is_empty ():
  new_value.front () is PixelOverResourceImage:
   new_value.front ()
 new_value is PixelOverResourceImage:
  new_value
 new_value is PixelOverResourceImageFrames:
  new_value
 new_value is Dictionary or new_value is String:
  tmp: PixelOverResourceImage = PixelOverResources.add_and_get_resource (PixelOverResourceImage.new (), new_value, get_project_node ())
  tmp:
   (tmp)
 new_value is Image or new_value is PackedByteArray:
  tmp: PixelOverResourceImage = PixelOverResources.add_and_get_resource (PixelOverResourceImage.new (), {'data': new_value}, get_project_node ())
  tmp:
   (tmp)
 None