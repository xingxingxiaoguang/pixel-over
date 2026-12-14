class_name PixelOverImage3DManager extends PixelOverVisual3DManager

 input_image: = InputResImgData.new ('image')

 input_normal_image: = InputResImgData.new ('normal_image')


 input_image_flip_h: = InputBoolData.new ('image_flip_h')
 input_image_flip_v: = InputBoolData.new ('image_flip_v')
 input_material_billboard: = InputSelectData.new ('material_billboard')
 input_material_lighting: = InputSelectData.new ('material_lighting')

 input_material_vertex_displacement: = InputBoolData.new ('material_vertex_displacement')
 input_material_vertex_displacement_image: InputResData = InputResImgData.new ('material_vertex_displacement_image')
 input_material_vertex_displacement_scale: = InputNumberData.new ('material_vertex_displacement_scale')
 input_material_vertex_displacement_offset: = InputNumberData.new ('material_vertex_displacement_offset')
 input_material_vertex_displacement_back: = InputSelectData.new ('material_vertex_displacement_back')
 input_material_vertex_displacement_back_image: InputResData = InputResImgData.new ('material_vertex_displacement_back_image')
 input_material_vertex_displacement_back_depth_image: InputResData = InputResImgData.new ('material_vertex_displacement_back_depth_image')
 input_material_vertex_displacement_back_scale: = InputNumberData.new ('material_vertex_displacement_back_scale')
 input_material_vertex_displacement_back_offset: = InputNumberData.new ('material_vertex_displacement_back_offset')
 input_material_vertex_displacement_back_normal_image: InputResData = InputResImgData.new ('material_vertex_displacement_back_normal_image')

 input_filter: = InputBoolData.new ('filter')
 input_mipmaps: = InputBoolData.new ('mipmaps')
 input_sharp_bilinear: = InputBoolData.new ('sharp_bilinear')
 input_pixel_scale: = InputSelectData.new ('pixel_scale')

 input_object_opacity: = InputNumberData.new ('object_opacity')
 input_fill: = InputSelectData.new ('fill')
 input_fill_color: = InputColorData.new ('fill_color')
 input_fill_interpolation: = InputNumberData.new ('fill_interpolation')

 pixel_size: = 1.0 / 32.0

 get_related_dimension_type (po_node_manager):
 is_same_dimension (po_node_manager):
  type
 'sprite'

 set_material_billboard (value):
 mat in get_materials ():
  mat is ShaderMaterial:
   .set_shader_parameter ('billboard_mode', value)
   .set_shader_parameter ('billboard_keep_scale', True)
  mat is StandardMaterial3D:
   .params_billboard_mode = value
   .params_billboard_keep_scale = True
 ()

 set_material_lighting (value):
 ()
 ()

 set_material_vertex_displacement (value):
 .visible = value
 .visible = value
 .visible = value
 .visible = value
 ()
 mat in get_materials ():
  mat is ShaderMaterial:
   .set_shader_parameter ('displacement', value)
 ()

 set_material_vertex_displacement_scale (value):
 mat in get_materials ():
  mat is ShaderMaterial:
   .set_shader_parameter ('displacement_scale', value / 100.0)
 ()

 _get_depth_clamp_with_offset (back: = False) -> Vector2:
 d_clamp = depth_clamp
 back:
  = back_depth_clamp
  .x += input_material_vertex_displacement_back_offset.get_value () / 100.0
 :
  .x += input_material_vertex_displacement_offset.get_value () / 100.0
 .x = min (d_clamp.x, d_clamp.y)
 d_clamp

 set_material_vertex_displacement_offset (_value = None):
 mat in get_materials ():
  mat is ShaderMaterial:
   .set_shader_parameter ('displacement_min', _get_depth_clamp_with_offset (False).x)
 ()

 set_material_vertex_displacement_back_offset (_value = None):
 mat in get_materials ():
  mat is ShaderMaterial:
   .set_shader_parameter ('back_displacement_min', _get_depth_clamp_with_offset (True).x)
 ()

 set_material_vertex_displacement_back_scale (value):
 mat in get_materials ():
  mat is ShaderMaterial:
   .set_shader_parameter ('displacement_back_scale', value / 100.0)
 ()

 set_material_vertex_displacement_back (value):
 ()
 mode = input_material_vertex_displacement_back.get_value ()
 mat in get_materials ():
  mat is ShaderMaterial:
   .set_shader_parameter ('displacement_mode', 4 if mode != 0 else 2)
   .set_shader_parameter ('displacement_back_mode', mode)
 .resync ()
 ()

 _update_displacement_back_visibility ():
 mode = input_material_vertex_displacement_back.get_value ()
 v = input_material_vertex_displacement_back.visible and mode == 2
 .visible = v
 .visible = v
 .visible = v
 .visible = v
 .visible = v

 set_material_vertex_displacement_back_image (_value):
 mat in get_materials ():
  mat is ShaderMaterial:
   .set_shader_parameter ('texture_back', input_material_vertex_displacement_back_image.get_texture () if input_material_vertex_displacement_back_image.get_texture () else PixelOverImages.create_empty_image_texture ())
 ()

 set_material_vertex_displacement_back_normal_image (_value = None):
 mat in get_materials ():
  mat is ShaderMaterial:
   .set_shader_parameter ('texture_normal_back', input_material_vertex_displacement_back_normal_image.get_texture ())

 ()

 set_material_vertex_displacement_back_depth_image (_value = None):
 (input_material_vertex_displacement_back_depth_image.get_texture (), True)

 ()


 set_trail ():
 m in get_all_multimeshes ():
  .multimesh.instance_count = 0
  .multimesh.use_custom_data = input_material_vertex_displacement_back.get_value () and input_material_vertex_displacement_image.get_value () and po_node
 .set_trail ()
 ! input_material_vertex_displacement_back.get_value ():
  
 ! input_material_vertex_displacement_image.get_value ():
  
 ! po_node:
  
 trail = po_node.meshes
 count: int = trail.multimesh.instance_count / 2
 m in get_all_multimeshes ():
  k in count:
   m.multimesh.instance_count <= k:
    
   t = m.multimesh.get_instance_transform (k)
   .basis = t.basis.rotated (Vector3.UP, PI)

   .multimesh.set_instance_transform (count + k, t)
   custom_data = m.multimesh.get_instance_custom_data (k)
   ! custom_data is Color:
    = Color (0, 0, 0, 0)
   .b = 1
   .multimesh.set_instance_custom_data (count + k, custom_data)
 ()

 _get_particle_count (trail_values: Array):
 ! input_material_vertex_displacement_back.get_value ():
  super._get_particle_count (trail_values)
 super._get_particle_count (trail_values) * 2


 set_material_vertex_displacement_image (value):
 ! input_material_vertex_displacement_image is InputResImgData:
  
 (input_material_vertex_displacement_image.get_texture (), True)

 back_depth_clamp = Vector2.ZERO
 _set_displacement_back_image (tex: Texture2D, init: = False):
 init:
  = _init_displacement_image (tex, False)

 mat in get_materials ():
  mat is ShaderMaterial:
   .set_shader_parameter ('texture_depth_back', tex if tex else ImageTexture.new ())
 ()


 depth_clamp: = Vector2.ZERO
 _set_displacement_image (tex: Texture2D, init: = False):
 init:
  = _init_displacement_image (tex, True)

 mat in get_materials ():
  ! mat is ShaderMaterial:
   
  .set_shader_parameter ('texture_depth', tex if tex else ImageTexture.new ())
 ()

 _init_displacement_image (tex: Texture2D, subdivide: bool):
 dclamp = Vector2 (1, 0)
 tex:
  img: Image = tex.get_image ()
  img:
   .resize_img_under_max (img, 500)
   subdivide:
    mesh in get_meshes ():
     mesh is PlaneMesh:
      .subdivide_width = img.get_width () - 1
      .subdivide_depth = img.get_height () - 1
   x in img.get_width ():
    y in img.get_height ():
     v = img.get_pixel (x, y).r
     v > 0:
      v < dclamp.x:
       .x = v
      v > dclamp.y:
       .y = v
  :
   = Vector2.ZERO
 :
  = Vector2.ZERO
 dclamp

 set_mipmaps (_value: bool):
 ()

 set_filter (_value: bool):
 ()

 set_image_flip_h (value: bool):
 ()
 ()

 set_image_flip_v (value: bool):
 ()
 ()


 set_object_opacity (value):
 mat = get_material ()
 mat is ShaderMaterial:
  .set_shader_parameter ('opacity', value / 100.0)
  ()

 set_fill (new_value):
 .visible = new_value == 1

 .visible = new_value != 0
 mat = get_material ()
 mat is ShaderMaterial:
  .set_shader_parameter ('fill', new_value)





  ()

 set_fill_color (new_value: Color):
 mat = get_material ()
 mat is ShaderMaterial:
  .set_shader_parameter ('fill_color', new_value)
  ()

 set_fill_interpolation (value):
 mat = get_material ()
 ! mat is ShaderMaterial:
  
 .set_shader_parameter ('fill_interpolation', value / 100.0)
 ()

 set_sharp_bilinear (_new_value: bool):
 ()

 set_pixel_scale (_new_value: int):
 ()

 _update_transform ():
 mat = get_material ()
 mat is ShaderMaterial:
  transformed = is_transformed () or ! input_material_billboard.get_value ()
  .set_shader_parameter ('sharp_bilinear', input_sharp_bilinear.value and transformed and ! input_material_vertex_displacement.get_value ())
  .set_shader_parameter ('pixel_scaling', 0 if ! is_transformed () else input_pixel_scale.get_value ())
 ._update_transform ()

 set_image (resource: PixelOverResource):
 (input_image.get_texture ())
 input_image.get_texture () != None:
  .emit ()





 set_normal_scale (value):
 mat in get_materials ():
  mat is ShaderMaterial:
   .set_shader_parameter ('normal_scale', value)
 ()

 set_normal_image (resource: PixelOverResource):
 (input_normal_image.get_texture ())


 set_normal_texture (value):
 mat in get_materials ():
  mat is ShaderMaterial:
   .set_shader_parameter ('texture_normal', value)
 ()

 set_texture (value):
 mat in get_materials ():
  mat is StandardMaterial3D:
   .albedo_texture = value
  mat is ShaderMaterial:
   .set_shader_parameter ('texture_albedo', value)
 ()
 ()


 get_image () -> Image:
 text: Texture2D = get_texture ()
 text:
  text.get_image ()
 None

 get_normal_image () -> Image:
 text: Texture2D = get_normal_texture ()
 text:
  text.get_image ()
 None



 _init ():
 ()
 

 _before_ready ():
 = tr ('Image')
 = 'image3d'
 = Global.img_icon

 _ready ():
 ._ready ()
 ('pixel_over_image3d_manager')
 tmp = input_fill.items.duplicate ()
 .pop_back ()
 .set_items (tmp)
 ()
 ().po_project_settings_manager.input_3d_meter_scale.connect ('value_changed', Callable (self, '_meter_scale_value_changed'))
 ()


 _meter_scale_value_changed (_v = None):
 = 1.0 / get_project_node ().po_project_settings_manager.input_3d_meter_scale.get_value ()

 ()
 ()
 ()

 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_image3d.tscn').instantiate ()
 po_node

 _update_mesh_size ():
 ! get_texture ():
  
 k in get_meshes ():
  k is QuadMesh or k is PlaneMesh:
   new_size: Vector2 = get_texture ().get_size () * pixel_size
   new_size != k.size:
    .size = new_size
    m in get_materials ():
     m is ShaderMaterial:
      .set_shader_parameter ('plan_size', new_size)

 _update_flip ():
 k in get_materials ():
  k is ShaderMaterial:
   .set_shader_parameter ('uv1_scale', Vector3 (-1 if input_image_flip_h.get_value () else 1, -1 if input_image_flip_v.get_value () else 1, 1))
   .set_shader_parameter ('uv1_offset', Vector3 (1 if input_image_flip_h.get_value () else 0, 1 if input_image_flip_v.get_value () else 0, 0))

 _calc_flags ():
 filters: = Global.po_image.compute_filter (input_filter, input_mipmaps)
 k in inputs:
  k is InputResImgData or k is InputResImgFramesData:
   .flags = filters.canvas_texture_filter




 ()
 ()

 _calc_shader_code ():
 mat = get_material ()
 ! mat is ShaderMaterial:
  
 shader = preload ('res://shader/adjustment_3d.gdshader').duplicate ()
 .code = Global.po_shader.load_shader_with_includes ('res://shader/adjustment_3d.gdshader')
 input_material_lighting.get_value () != -1:
  .code = shader.code.replace (',unshaded', '')
  input_material_lighting.get_value ():
   .DIFFUSE_LAMBERT:
    .code = shader.code.replace (',diffuse_burley', ',diffuse_lambert')
   .DIFFUSE_TOON:
    .code = shader.code.replace (',diffuse_burley', ',diffuse_toon')
    .code = shader.code.replace (',specular_schlick_ggx', ',specular_toon')
 .code = shader.code.replace ('filter_linear_mipmap', Global.po_image.compute_filter (input_filter, input_mipmaps).filter_shader)
 .shader = shader

 _input_custom_signal (key, data, input):
 from_img = None
 key:
  :
   = input_image.get_value ()
  :
   = input_material_vertex_displacement_back_image.get_value ()
 mode = 0
 input:
  , input_material_vertex_displacement_back_depth_image:
   = 1
 from_img:
  res = PixelOverResources.add_and_get_resource (PixelOverResourceImageMap.new (), {'imagemap_from_image': from_img, 'imagemap_mode': mode}, get_project_node ())
  .request_set_value (res)


 _update_aabb ():
 ._update_aabb ()
 ! input_material_vertex_displacement.get_value ():
  
 ! get_texture ():
  
 min_s = min (get_texture ().get_size ().x, get_texture ().get_size ().y) * pixel_size
 .aabb.size.z += input_material_vertex_displacement_scale.get_value () / 100 * (_get_depth_clamp_with_offset ().y - _get_depth_clamp_with_offset ().x) * min_s

 mode = input_material_vertex_displacement_back.get_value ()
 mode > 0:
  input_scale = input_material_vertex_displacement_scale if mode == 1 else input_material_vertex_displacement_back_scale
  d_clamp = _get_depth_clamp_with_offset (mode == 2)
  back_tex = _get_texture (input_material_vertex_displacement_back_image)
  ! back_tex and mode == 2:
   
  = min (back_tex.get_size ().x, back_tex.get_size ().y) * pixel_size if mode == 2 else min_s
  .aabb.position.z -= input_scale.get_value () / 100 * (d_clamp.y - d_clamp.x) * min_s
  .aabb.size.z += input_scale.get_value () / 100 * (d_clamp.y - d_clamp.x) * min_s

 _get_texture (input: InputData, position: int = 0) -> Texture2D:
 ! input is InputResImgData:
  None
 input.get_texture ()