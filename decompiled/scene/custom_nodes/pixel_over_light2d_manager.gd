class_name PixelOverLight2DManager extends PixelOverNode2DManager

 light_2d_type: = InputSelectData.new ('light_2d_type', 'db_light')
 light_2d_from_image: = InputBoolData.new ('light_2d_from_image', 'db_light')
 light_2d_range: = InputNumberData.new ('light_2d_range', 'db_light')
 light_2d_attenuation: = InputNumberData.new ('light_2d_attenuation', 'db_light')
 light_2d_image: = InputResImgData.new ('light_2d_image', 'db_light')

 light_2d_color: = InputColorData.new ('light_2d_color', 'db_light')
 light_2d_intensity: = InputNumberData.new ('light_2d_intensity', 'db_light')
 light_2d_height: = InputNumberData.new ('light_2d_height', 'db_light')
 light_2d_shadow: = InputBoolData.new ('light_2d_shadow', 'db_light')
 light_2d_shadow_color: = InputColorData.new ('light_2d_shadow_color', 'db_light')

 light_blending_mode: = InputSelectData.new ('light_blending_mode', 'db_light')
 light_zlayer_min: = InputNumberData.new ('light_zlayer_min', 'db_light')
 light_zlayer_max: = InputNumberData.new ('light_zlayer_max', 'db_light')

 input_filter: = InputBoolData.new ('filter')
 input_mipmaps: = InputBoolData.new ('mipmaps')
 input_sharp_bilinear: = InputBoolData.new ('sharp_bilinear')
 input_pixel_scale: = InputSelectData.new ('pixel_scale')

 light_node: Light2D

 simple_light_mat: = ShaderMaterial.new ()



 set_light_2d_height (value):
 ! light_node:
  
 .height = value
 ()

 set_light_blending_mode (value: int):
 ! light_node:
  
 .blend_mode = value
 ()

 set_light_zlayer_min (value):
 ! light_node:
  
 .range_z_min = value
 ()

 set_light_zlayer_max (value):
 ! light_node:
  
 .range_z_max = value
 ()

 create_transform_tool (main_node: Node, selected: = False) -> TransformTool:
 selected:
  None
 = preload ('res://scene/editor/tool/transform_tool_light_2d.tscn').instantiate ()
 .main_node = main_node
 .linked_po_node = self
 transform_tooltip

 set_mipmaps (_value: bool):
 ()

 set_filter (_value: bool):
 ()

 set_pixel_scale (_new_value: int):
 ()

 _calc_flags ():
 filters: = Global.po_image.compute_filter (input_filter, input_mipmaps)
 texture_filter: CanvasItem.TextureFilter = filters.canvas_texture_filter
 po_node:
  k in inputs:
   k is InputResImgData or k is InputResImgFramesData:
    .flags = texture_filter
  .texture_filter = texture_filter
  ()

 set_light_2d_from_image (value):
 .visible = value
 .visible = ! value
 .visible = ! value
 ()
 .resync ()

 set_light_2d_range (value):
 ()




 set_light_2d_attenuation (value):
 ()

 _generate_simple_light_texture ():
 ! light_node is PointLight2D:
  
 light_2d_from_image.get_value ():
  
 ()
 .set_shader_parameter ('attenuation', light_2d_attenuation.get_value ())
 img = Image.create_empty (light_2d_range.get_value () * 2, light_2d_range.get_value () * 2, True, Image.FORMAT_RGBA8)
 .fill (Color.WHITE)
 .texture = ImageTexture.create_from_image (await Global.po_image.generate_image_with_shader (img, simple_light_mat))
 ()

 set_light_2d_image (resource: PixelOverResource):
 ! light_node is PointLight2D:
  
 ! light_2d_from_image.get_value ():
  
 ()
 .texture = light_2d_image.get_texture ()
 light_2d_image.get_texture () != None:
  .emit ()
 ()

 set_light_2d_color (value):
 ! light_node:
  
 .color = value
 ()

 set_light_2d_intensity (value):
 ! light_node:
  
 .energy = value
 ()

 set_light_2d_shadow (value):
 ! light_node:
  
 .shadow_enabled = value
 ()

 set_light_2d_shadow_color (value):
 ! light_node:
  
 .shadow_color = value
 ()

 set_light_2d_type (value):
 ! po_node:
  
 light_node is Light2D:
  .remove_child (light_node)
  .queue_free ()
  = None
 value:
  :
   = PointLight2D.new ()
  :
   = DirectionalLight2D.new ()
 i in 20:
  .set_visibility_layer_bit (i, True)
 .add_child (light_node)
 .owner = po_node
 (value)
 ()

 _update_light_inputs (value):
 input in inputs:
  input.has_meta ('light'):
   valid = input.get_meta ('light', -1) == -1 or value == input.get_meta ('light', -1)
   .visible = valid
   input.visible:
    input == light_2d_image:
     .visible = light_2d_from_image.get_value ()
    input in [light_2d_attenuation, light_2d_range]:
     .visible = ! light_2d_from_image.get_value ()
   valid:
    .resync ()

 _init ():
 ()
 

 _before_ready ():
 = tr ('Light')
 = 'light2d'
 = Global.light_icon
 .shader = load ('res://shader/simple_light_texture.gdshader')

 _ready ():
 ._ready ()
 ('pixel_over_light2d_manager')

 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_node2d.tscn').instantiate ()
 .call_deferred ('resync')
 po_node

 _delete_rec ():
 ()
 = None