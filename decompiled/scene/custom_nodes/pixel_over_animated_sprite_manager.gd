extends PixelOverImageManager

 PixelOverAnimatedSpriteManager

 input_image_frames: = InputResImgFramesData.new ('image_frames')
 input_normal_image_frames: = InputResImgFramesData.new ('normal_image_frames')

 input_frames: = InputNumberData.new ('frames')

 db2 = DbParticle.new ()
 input_particle_frames_enabled: = InputBoolData.new ('particle_frames_enabled', db2)
 input_particle_frames_fps: = InputNumberData.new ('particle_frames_fps', db2)
 input_particle_frames_loop: = InputBoolData.new ('particle_frames_loop', db2)

 _get_texture (input: InputData = input_image_frames, position: int = input_frames.value - 1) -> Texture2D:
 ! input is InputResImgFramesData:
  None
 input.get_texture (position, True)

 get_related_dimension_type (po_node_manager):
 is_same_dimension (po_node_manager):
  type
 'animatedimage3d'

 set_image_frames (resource):
 = {}
 (resource, input_image_frames)
 _get_texture () != None:
  .emit ()

 set_normal_image_frames (resource):
 (resource, input_normal_image_frames)

 _set_image_frames (_resource, input: InputData):
 .set_max_value (input_image_frames.get_array_textures ().size ())
 tex: = _get_texture (input)
 input == input_image_frames:
  (tex)
 input == input_normal_image_frames:
  (tex)
 .disabled = (input_image_frames.get_array_textures ().size () <= 1)
 .update_icon (tex)
 .current_frame = input_frames.value - 1

 set_frames (_value: float):
 input in [input_image_frames, input_normal_image_frames]:
  (None, input)


 img_text: = {}
 set_trail ():
 ! particles_manager:
  
 k in particles_manager.particles:
  tex: = _get_texture (input_image_frames, k.curr_frame)
  input_normal_image_frames.get_value ():
   diffuse_tex: = tex
   normal_tex: = _get_texture (input_normal_image_frames, k.curr_frame)
   = CanvasTexture.new ()
   .diffuse_texture = diffuse_tex
   .normal_texture = normal_tex
  .frame_texture = tex
 .set_trail ()



 _init ():
 ()
 

 init_inputs ():
 = None
 = None
 .init_inputs ()

 _before_ready ():
 = tr ('Image Frames')
 = Global.aimg_icon
 = 'animatedsprite'

 _ready ():
 ._ready ()
 ('pixel_over_animated_sprite_manager')

 _input_custom_signal (key, data, input):
 from_img = None
 key:
  :
   = input_image_frames.get_value ()
 mode = 0
 from_img:
  res = PixelOverResources.add_and_get_resource (PixelOverResourceImageFramesMap.new (), {'imagemap_from_image_frames': from_img, 'imagemap_mode': mode}, get_project_node ())
  .request_set_value (res)




 set_particle_frames_enabled (_v):
 ()

 set_particle_frames_fps (_v):
 ()