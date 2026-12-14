extends PixelOverVisual2DManager


 PixelOverImageManager


 input_image: = InputResImgData.new ('image')
 input_normal_image: = InputResImgData.new ('normal_image')
 input_image_flip_h: = InputBoolData.new ('image_flip_h')
 input_image_flip_v: = InputBoolData.new ('image_flip_v')

 input_fill_interpolation: = InputNumberData.new ('fill_interpolation')

 get_related_dimension_type (po_node_manager):
 is_same_dimension (po_node_manager):
  type
 'image3d'



 set_fill (value):
 .visible = value != 0
 .set_fill (value)

 set_fill_interpolation (value):
 ! sprite:
  
 .material.set_shader_parameter ('fill_interpolation', value / 100.0)
 ()

 set_mesh2d (value):
 .set_mesh2d (value)
 value:
  .resync ()
  .resync ()

 set_image_flip_h (value: bool):
 sprite is Sprite2D:
  .flip_h = value
  polygon and _get_texture ():
   .texture_offset.x = 0.0 if ! value else - _get_texture ().get_size ().x
   .texture_scale.x = 1 if ! value else -1
  ()

 set_image_flip_v (value: bool):
 sprite is Sprite2D:
  .flip_v = value
  polygon and _get_texture ():
   .texture_offset.y = 0.0 if ! value else - _get_texture ().get_size ().y
   .texture_scale.y = 1 if ! value else -1
  ()

 set_sharp_bilinear (_new_value: bool):
 ()

 is_transformed () -> bool:
 super.is_transformed ():
  True
 input_mesh2d.get_value ():
  ! input_mesh2d_default_points.is_values_equal_approx (input_mesh2d_default_points.get_value (), input_mesh2d_points.get_value ()):
   True
  k in input_mesh2d_bones.get_value ().keys ():
   ! k.is_rest ():
    True
 False

 _init ():
 ()
 

 _before_ready ():
 = tr ('Image')
 = 'sprite'
 = Global.img_icon

 _ready ():
 ._ready ()
 ('pixel_over_sprite_manager')

 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_sprite.tscn').instantiate ()
 = po_node.get_node ('sprite')
 po_node









 _get_texture (input: InputData = input_image, position: int = 0) -> Texture2D:
 ! input is InputResImgData:
  None
 input.get_texture ()

 set_shape_corner_radius (new_value: float):
 sprite:
  .material.set_shader_parameter ('corner_radius', new_value)
  ()

 set_image (resource: PixelOverResource):
 (_get_texture ())
 ()
 _get_texture () != None:
  .emit ()
 .resync ()

 set_normal_image (resource: PixelOverResource):
 (_get_texture (input_normal_image))

 _set_normal_texture (texture: Texture2D):
 ! is_instance_valid (sprite):
  
 sprite.texture is CanvasTexture:
  .texture.normal_texture = texture
  ()
 is_instance_valid (polygon):
  polygon.texture is CanvasTexture:
   .texture.normal_texture = texture

 set_object_path (new_path: String):
 tree_item:
  .set_tooltip_text (0, new_path)

 _set_texture (resource_texture: Texture2D):
 ! is_instance_valid (sprite):
  
 sprite.texture is CanvasTexture:
  .texture.diffuse_texture = resource_texture
 :
  .texture = resource_texture
 is_instance_valid (polygon):
  polygon.texture is CanvasTexture:
   .texture.diffuse_texture = resource_texture
  :
   .texture = resource_texture




 ()
 ()

 _update_size_and_pivot ():
 ._update_size_and_pivot ()
 ! po_node:
  
 is_instance_valid (sprite) and sprite is Sprite2D:
  .offset = - po_node.offset

 _update_sprite_display ():
 ._update_sprite_display ()
 input_mesh2d.get_value () and is_selected () and polygon_mode == 0 and get_project_node () and get_project_node ().tool_selected == Global.TOOL.deform:
  .modulate.a = 0.5

 _input_custom_signal (key, data, input):
 from_img = None
 key:
  :
   = input_image.get_value ()
 mode = 0
 from_img:
  res = PixelOverResources.add_and_get_resource (PixelOverResourceImageMap.new (), {'imagemap_from_image': from_img, 'imagemap_mode': mode}, get_project_node ())
  .request_set_value (res)