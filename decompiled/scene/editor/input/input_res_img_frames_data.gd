extends InputResData

 InputResImgFramesData

 current_frame: = 0: set = set_current_frame

 set_current_frame (new_current_frape):
 = new_current_frape
 (get_texture (current_frame, True))

 get_texture (frame: int = current_frame, loop: = False) -> Texture2D:
 value is PixelOverResourceImageFrames:
  value.get_texture (frame, loop)
 value is Array:
  loop:
   = int (posmod (frame, value.size ()))
  frame >= 0 and value.size () > frame:
   value [frame] is PixelOverResourceImage:
    texture = value [frame].get_texture ()
    texture is Texture2D:
     texture
 None

 get_array_images () -> Array [Image]:
 res: Array [Image] = []
 k in get_frame_count ():
  .push_back (get_image (k))
 res

 get_array_textures () -> Array [Texture2D]:
 res: Array [Texture2D] = []
 k in get_frame_count ():
  .push_back (get_texture (k))
 res

 get_image (frame: int = current_frame, loop: = True) -> Image:
 value is PixelOverResourceImageFrames:
  value.get_image (frame, loop)
 value is Array:
  loop:
   = int (posmod (frame, value.size ()))
  frame >= 0 and value.size () > frame:
   value [frame] is PixelOverResourceImage:
    img = value [frame].get_image ()
    img is Image:
     img
 None


 get_delay_from_frame (frame: int) -> float:
 value is PixelOverResourceImageFrames:
  value.image_frames.get_frame_delay (frame)
 0.1

 get_frame_count () -> int:
 value is PixelOverResourceImageFrames:
  value.get_image_frames () == None:
   0
  value.get_image_frames ().get_frame_count ()
 value is Array:
  value.size ()
 :
  0

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 hud_input_path != '':
  load (hud_input_path) as PackedScene
 load ('res://scene/editor/input_image_frames.tscn')



 _set_value (new_value) -> bool:
 changed = super._set_value (new_value)
 changed:
  ()
 changed

 _update_save_ext_filters ():

 = ['png', 'gif']

 _generate_textures ():
 (get_texture (current_frame, True))

 __resource_finish_loading (err, was_importing: = False):
 ()
 .__resource_finish_loading (err, was_importing)

 _init (new_id: String = '', from_db = None):
 (new_id, from_db)
 = ['image_frames', 'image_frames_map', 'spritesheet_image_frames', 'aseprite_image_frames']
 = Global.img_ext + Global.aimg_ext

 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 new_value is String:
  = PackedStringArray ([new_value])
 new_value is PixelOverResourceImage:
  [new_value]

 new_value is PixelOverResourceImageFrames:
  new_value
 new_value is Array:
  idx in new_value.size ():
   new_img = new_value [idx]
   new_img is Image:
    [idx] = PixelOverResources.add_and_get_resource (PixelOverResourceImage.new (), {'data': new_img}, get_project_node ())
    = new_value [idx]
   ! new_img is PixelOverResourceImage:
    None
  new_value
 new_value is PackedStringArray:
  new_value.size () == 1 and Global.is_aimage (new_value [0]):
   tmp: PixelOverResourceImageFrames = PixelOverResources.add_and_get_resource (PixelOverResourceImageFrames.new (), new_value, get_project_node ())
   tmp:
    tmp

  ! new_value.is_empty ():
   resources: = []
   k in new_value:
    Global.is_image (k):
     new_resource = PixelOverResources.add_and_get_resource (PixelOverResourceImage.new (), k, get_project_node ())
     new_resource:
      .push_back (new_resource)
   resources
 None