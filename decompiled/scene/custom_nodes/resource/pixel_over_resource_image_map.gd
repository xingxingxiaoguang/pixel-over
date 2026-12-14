extends PixelOverResourceImage


 PixelOverResourceImageMap

 input_imagemap_from_image: = InputResImgData.new ('imagemap_from_image', 'db_resource')
 input_imagemap_mode: = InputSelectData.new ('imagemap_mode', 'db_resource')
 input_imagemap_invertx: = InputBoolData.new ('imagemap_invertx', 'db_resource')
 input_imagemap_inverty: = InputBoolData.new ('imagemap_inverty', 'db_resource')
 input_imagemap_invert: = InputBoolData.new ('imagemap_invert', 'db_resource')
 input_imagemap_blur: = InputNumberData.new ('imagemap_blur', 'db_resource')
 input_imagemap_transparency: = InputBoolData.new ('imagemap_transparency', 'db_resource')

 input_imagemap_emboss_height: = InputNumberData.new ('imagemap_emboss_height', 'db_resource')

 input_imagemap_bump_height: = InputNumberData.new ('imagemap_bump_height', 'db_resource')
 input_imagemap_bump_distance: = InputNumberData.new ('imagemap_bump_distance', 'db_resource')


 normalmap_mat: = ShaderMaterial.new ()
 distance_mat: = ShaderMaterial.new ()
 distance_texture: ImageTexture = ImageTexture.new ()

 func get_type () -> String:
 'image_map'

 func get_external_ext () -> Array:
 []

 func get_internal_ext () -> Array:
 ['stex']

 set_imagemap_transparency (value):
 .set_shader_parameter ('transparency', value)
 ()

 set_imagemap_bump_distance (value):
 input_imagemap_bump_distance.is_editing:
  
 .set_shader_parameter ('bump_distance', value)
 ()

 set_imagemap_bump_height (value):
 input_imagemap_bump_height.is_editing:
  
 .set_shader_parameter ('bump_height', value)
 ()

 set_imagemap_emboss_height (value):
 input_imagemap_emboss_height.is_editing:
  
 .set_shader_parameter ('emboss_height', value)
 ()

 set_imagemap_blur (value):
 input_imagemap_blur.is_editing:
  
 .set_shader_parameter ('blur', value)
 ()

 set_imagemap_mode (value):
 .set_shader_parameter ('mode_depth', value == 1)
 .visible = value == 1
 .visible = value == 0
 .visible = value == 0
 ()

 set_imagemap_invert (value):
 .set_shader_parameter ('invert', value)
 ()

 set_imagemap_invertx (value):
 .set_shader_parameter ('invertX', value)
 ()

 set_imagemap_inverty (value):
 .set_shader_parameter ('invertY', value)
 ()

 set_imagemap_from_image (value):
 ! value:
  
 .po_global.defer_call_unique (self, '_update_all')


 get_resource_for_export (from_project: Node = None) -> Dictionary:
 .set_value (SAVE.path_only)
 data: Dictionary = super.get_resource_for_export (from_project)
 data

 is_editable () -> bool:
 True



 _defer_update_normal_map ():
 .po_global.defer_call_unique (self, '_update_normal_map')

 _update_all ():
 _update_distance ()
 ()

 _update_normal_map ():
 ! input_imagemap_from_image.get_value ():
  
 normal_image = await Global.po_image.generate_image_with_shader (input_imagemap_from_image.get_value ().get_image (), normalmap_mat, 500)
 ({'image': normal_image})

 _update_distance ():
 ! input_imagemap_from_image.get_value ():
  
 distance_image = await Global.po_image.generate_image_with_shader (input_imagemap_from_image.get_value ().get_image (), distance_mat, 500)
 = ImageTexture.create_from_image (distance_image)
 .set_shader_parameter ('distance_texture', distance_texture)


 _thread_set_resource_from_clipboard ():
 use_custom_thread:
  ('_finalize_set_resource_from_path', OK)
 :
  (OK)


 _handle_set_resource_from_data_err (data: Dictionary, err: int):
 k in data:
  new_value = data [k]
  new_value is Image:
   (new_value)

 _init ():
 ._init ()
 .shader = preload ('res://shader/normalmap_generator.gdshader')
 .shader = preload ('res://shader/distance_generator.gdshader')