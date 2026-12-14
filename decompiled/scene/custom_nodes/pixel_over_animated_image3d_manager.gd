class_name PixelOverAnimatedImage3DManager extends PixelOverImage3DManager

 input_image_frames: = InputResImgFramesData.new ('image_frames')
 input_normal_image_frames: = InputResImgFramesData.new ('normal_image_frames')
 input_frames: = InputNumberData.new ('frames')
 db2 = DbParticle.new ()
 input_particle_frames_enabled: = InputBoolData.new ('particle_frames_enabled', db2)
 input_particle_frames_fps: = InputNumberData.new ('particle_frames_fps', db2)
 input_particle_frames_loop: = InputBoolData.new ('particle_frames_loop', db2)

 spritesheets: = []

 SpriteSheetData:
 for_input: InputResData
 need_resync: = True
 spritesheet_texture: Texture2D

 _init (new_for_input: InputResData):
  = new_for_input

 _get_texture (input, position: int = input_frames.value - 1) -> Texture2D:
 ! input is InputResImgFramesData:
  None
 input.get_array_textures ().is_empty ():
  None
 = int (posmod (position, input.get_array_textures ().size ()))
 input.get_texture (position)

 _get_spritesheet_texture (input: InputResData) -> Texture2D:
 k in spritesheets:
  k.for_input == input:
   k.spritesheet_texture
 None

 get_related_dimension_type (po_node_manager):
 is_same_dimension (po_node_manager):
  type
 'animatedsprite'

 set_normal_image_frames (resource):
 (resource, input_normal_image_frames)

 set_image_frames (resource):
 (resource, input_image_frames)
 _get_texture (input_image_frames) != None:
  .emit ()

 _need_resync_spritesheet (input: InputResData):
 k in spritesheets:
  .spritesheet_texture = None
  .need_resync = True

 _set_image_frames (_resource, input: InputData, init: = False):
 ! input is InputResImgFramesData:
  
 init:
  (input)
 .set_max_value (input_image_frames.get_array_textures ().size ())
 use_spritesheet = _use_spritesheet () and _get_spritesheet_texture (input_image)
 mat in get_materials ():
  ! mat:
   
  .set_shader_parameter ('use_spritesheet', use_spritesheet)
 tex: = _get_texture (input)
 sp_tex: = _get_spritesheet_texture (input)
 shader_tex = sp_tex if use_spritesheet else tex
 input == input_image_frames:
  (shader_tex)
 input == input_normal_image_frames:
  (shader_tex)
 input == input_material_vertex_displacement_image:
  (shader_tex, init)
 input == input_material_vertex_displacement_back_image:
  mat in get_materials ():
   mat is ShaderMaterial:
    .set_shader_parameter ('texture_back', shader_tex if shader_tex else PixelOverImages.create_empty_image_texture ())
  ()
 input == input_material_vertex_displacement_back_depth_image:
  (shader_tex, init)
 input == input_material_vertex_displacement_back_normal_image:
  mat in get_materials ():
   mat is ShaderMaterial:
    .set_shader_parameter ('texture_normal_back', shader_tex)
  ()
 .update_icon (tex)
 .disabled = (input_image_frames.get_array_textures ().size () <= 1)


 set_material_vertex_displacement_image_frames (_value):
 (None, input_material_vertex_displacement_image, True)

 set_material_vertex_displacement_back_image_frames (_value):
 (None, input_material_vertex_displacement_back_image, True)

 set_material_vertex_displacement_back_depth_image_frames (_value):
 (None, input_material_vertex_displacement_back_depth_image, True)

 set_material_vertex_displacement_back_normal_image_frames (_value):
 (None, input_material_vertex_displacement_back_normal_image, True)

 set_frames (_value: float = 0):
 k in spritesheets:
  (None, k.for_input)



 _use_spritesheet ():
 particles_manager and ! particles_manager.particles.is_empty () and input_effect_trail.get_value () and input_particle_frames_enabled.get_value ()

 _get_spritesheet_count (sp_arr: Array) -> int:
 int (ceil (sqrt (sp_arr.size ())))

 _get_spritesheet_frame_position (sp_arr: Array, index: int) -> Vector2i:
 sp_arr.size () <= index:
  Vector2i.ZERO
 sh_size = _get_spritesheet_count (sp_arr)
 Vector2i ((index % sh_size), floor (index / sh_size)) / sh_size

 set_trail ():
 _use_spritesheet ():
  k in spritesheets:
   k.need_resync:
    .spritesheet_texture = _create_spritesheet (k.for_input)
    .need_resync = False
  ()
 .set_trail ()

 _create_spritesheet (input):
 max_tex_size: Vector2
 tex in input.get_array_textures ():


  tex.get_width () > max_tex_size.x:
   .x = tex.get_width ()
  tex.get_height () > max_tex_size.y:
   .y = tex.get_height ()
 sh_size = _get_spritesheet_count (input_image_frames.get_array_textures ())
 sh_size > 1 and max_tex_size != Vector2.ZERO:
  += Vector2.ONE * 2
  sh_img: Image = Image.create_empty (sh_size * max_tex_size.x, sh_size * max_tex_size.y, False, Image.FORMAT_RGBA8)
  i in input_image_frames.get_array_textures ().size ():
   t = _get_texture (input, i)
   t:
    .blit_rect (t.get_image (), Rect2 (Vector2.ZERO, t.get_size ()), Vector2i ((max_tex_size - t.get_size ()) / 2) + _get_spritesheet_frame_position (input_image_frames.get_array_textures (), i) * sh_img.get_size ())
  sh: ImageTexture = ImageTexture.create_from_image (sh_img)
  mat in get_materials ():
   mat and input == input_image_frames:
    .set_shader_parameter ('texture_subsize', max_tex_size / sh.get_size ())
  sh
 None

 _set_curr_particle (trail_values, k, lt):
 ._set_curr_particle (trail_values, k, lt)
 m in get_all_multimeshes ():
  pos = _get_spritesheet_frame_position (input_image_frames.get_array_textures (), trail_values [k].curr_frame)
  .multimesh.set_instance_custom_data (k, Color (pos.x, pos.y, 0, 0))
  trail_values.size () < m.multimesh.get_instance_count ():
   = _get_spritesheet_frame_position (input_image_frames.get_array_textures (), input_frames.get_value () - 1)
   .multimesh.set_instance_custom_data (m.multimesh.get_instance_count () - 1, Color (pos.x, pos.y, 0, 0))


 _init ():
 ()
 

 init_inputs ():
 = None
 = None
 = InputResImgFramesData.new ('material_vertex_displacement_image_frames')
 = InputResImgFramesData.new ('material_vertex_displacement_back_depth_image_frames')
 = InputResImgFramesData.new ('material_vertex_displacement_back_image_frames')
 = InputResImgFramesData.new ('material_vertex_displacement_back_normal_image_frames')
 .init_inputs ()
 = []
 k in inputs:
  k is InputResData:
   .push_back (SpriteSheetData.new (k))

 _before_ready ():
 = tr ('Image Frames')
 = Global.aimg_icon
 = 'animatedimage3d'

 _ready ():
 ._ready ()
 ('pixel_over_animated_image3d_manager')




 set_particle_frames_enabled (_v):
 ()

 set_particle_frames_fps (_v):
 ()

 _input_custom_signal (key, data, input):
 from_img = None
 key:
  :
   = input_image_frames.get_value ()
  :
   = input_material_vertex_displacement_back_image.get_value ()
 mode = 0
 input:
  , input_material_vertex_displacement_back_depth_image:
   = 1
 from_img:
  res = PixelOverResources.add_and_get_resource (PixelOverResourceImageFramesMap.new (), {'imagemap_from_image_frames': from_img, 'imagemap_mode': mode}, get_project_node ())
  .request_set_value (res)