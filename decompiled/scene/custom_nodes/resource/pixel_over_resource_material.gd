class_name PixelOverResourceMaterial extends PixelOverResource

 db_mat = DbMaterial.new ()

 input_material_lighting: = InputSelectData.new ('material_lighting', db_mat)

 input_material_albedo_color: = InputColorData.new ('material_albedo_color', db_mat)
 input_material_albedo_texture: = InputResImgData.new ('material_albedo_texture', db_mat)

 input_material_vertex_color: = InputBoolData.new ('material_vertex_color', db_mat)

 input_material_transparency: = InputSelectData.new ('material_transparency', db_mat)
 input_material_transparency_threshold: = InputNumberData.new ('material_transparency_threshold', db_mat)
 input_material_cull_mode: = InputSelectData.new ('material_cull_mode', db_mat)


 input_filter: = InputBoolData.new ('filter')
 input_mipmaps: = InputBoolData.new ('mipmaps')
 input_repeat: = InputBoolData.new ('repeat')

 input_material_emission: = InputBoolData.new ('material_emission', db_mat)
 input_material_emission_color: = InputColorData.new ('material_emission_color', db_mat)
 input_material_emission_multiplier: = InputNumberData.new ('material_emission_multiplier', db_mat)
 input_material_emission_texture: = InputResImgData.new ('material_emission_texture', db_mat)

 input_material_uv_scale = InputVec2Data.new ('material_uv_scale', db_mat)
 input_material_uv_offset = InputVec2Data.new ('material_uv_offset', db_mat)

 input_material_shadows = InputBoolData.new ('material_shadows', db_mat)
 input_material_shadows_to_opacity: = InputBoolData.new ('material_shadows_to_opacity', db_mat)

 input_material_billboard: = InputSelectData.new ('material_billboard', db_mat)
 input_material_billboard_keep_scale: = InputBoolData.new ('material_billboard_keep_scale', db_mat)


 input_material_ambient_occlusion: = InputBoolData.new ('material_ambient_occlusion', db_mat)
 input_material_ambient_occlusion_strengh: = InputNumberData.new ('material_ambient_occlusion_strengh', db_mat)
 input_material_ambient_occlusion_texture: = InputResImgData.new ('material_ambient_occlusion_texture', db_mat)
 input_material_ambient_occlusion_texture_channel: = InputSelectData.new ('material_ambient_occlusion_texture_channel', db_mat)

 input_material_roughness: = InputNumberData.new ('material_roughness', db_mat)
 input_material_roughness_texture: = InputResImgData.new ('material_roughness_texture', db_mat)
 input_material_roughness_texture_channel: = InputSelectData.new ('material_roughness_texture_channel', db_mat)

 input_material_metallic: = InputNumberData.new ('material_metallic', db_mat)
 input_material_specular: = InputNumberData.new ('material_specular', db_mat)
 input_material_metallic_texture: = InputResImgData.new ('material_metallic_texture', db_mat)
 input_material_metallic_texture_channel: = InputSelectData.new ('material_metallic_texture_channel', db_mat)


 input_material_normal_map: = InputBoolData.new ('material_normal_map', db_mat)
 input_material_normal_map_scale: = InputNumberData.new ('material_normal_map_scale', db_mat)
 input_material_normal_map_texture: = InputResImgData.new ('material_normal_map_texture', db_mat)


 input_material_height: = InputBoolData.new ('material_height', db_mat)
 input_material_height_scale: = InputNumberData.new ('material_height_scale', db_mat)
 input_material_height_texture: = InputResImgData.new ('material_height_texture', db_mat)




 db_shader = DbShader.new ()
 input_shader_modulate_color: = InputColorData.new ('shader_modulate_color', db_shader)
 input_shader_hue_shift: = InputNumberData.new ('shader_hue_shift', db_shader)
 input_shader_brightness: = InputNumberData.new ('shader_brightness', db_shader)
 input_shader_contrast: = InputNumberData.new ('shader_contrast', db_shader)
 input_shader_saturation: = InputNumberData.new ('shader_saturation', db_shader)
 input_shader_gamma: = InputNumberData.new ('shader_gamma', db_shader)


 input_shader_indexed: = InputBoolData.new ('shader_indexed', db_shader)
 input_shader_palette: = InputPaletteData.new ('shader_palette', db_shader)

 input_shader_match: = InputBoolData.new ('shader_match', db_shader)
 input_shader_match_palette: = InputPaletteData.new ('shader_match_palette', db_shader)
 input_shader_match_shift: = InputNumberData.new ('shader_match_shift', db_shader)

 input_shader_dithering_enable: = InputBoolData.new ('shader_dithering_enable', db_shader)
 input_shader_dithering_amount: = InputNumberData.new ('shader_dithering_amount', db_shader)
 input_shader_dithering_invert: = InputBoolData.new ('shader_dithering_invert', db_shader)
 input_shader_dithering_center: = InputBoolData.new ('shader_dithering_center', db_shader)

 input_shader_dithering_pattern: = InputResDitheringData.new ('shader_dithering_pattern', db_shader)








































 material: Material

 preview_texture: Texture2D

 get_preview_texture () -> Texture2D:
 img = await generate_preview ()
 ImageTexture.create_from_image (img)





































































 set_shader_match (value: bool):
 ()
 input_shader_match_palette.get_value () == None and ! input_shader_match.is_importing:
  .set_value_from_imported (input_shader_palette.get_duplicated_value ())
 .visible = value
 .visible = value
 ('enable_match', value)


 set_shader_match_palette (value: Texture2D):
 ('palette_match', value.duplicate () if value else None)
 .set_max_value (input_shader_match_palette.get_palette_size ())

 set_shader_match_shift (value: float):
 input_shader_match_palette.get_value () != None:
  .set_color_shift (int (value))
 ('match_shift', value)

 set_shader_modulate_color (color: Color):
 ('modulate', color)

 set_shader_hue_shift (value: float):
 ('hue_amount', value)

 set_shader_brightness (value: float):
 ('bright_amount', value)

 set_shader_saturation (value: float):
 ('saturation_amount', value)

 set_shader_contrast (value: float):
 ('contrast_amount', value)

 set_shader_gamma (value: float):
 ('gamma_amount', value)

 set_material_uv_scale (value):
 ! material is StandardMaterial3D:
  
 .uv1_scale = Global.get_vector3 (value)
 ()
 ()

 set_material_uv_offset (value):
 ! material is StandardMaterial3D:
  
 .uv1_offset = Global.get_vector3 (value)
 ()
 ()

 set_material_emission (value):
 ! material is StandardMaterial3D:
  
 .emission_enabled = value
 .visible = value
 .visible = value
 .visible = value
 ()

 set_material_emission_color (value):
 ! material is StandardMaterial3D:
  
 .emission = value
 ()

 set_material_emission_multiplier (value):
 ! material is StandardMaterial3D:
  
 .emission_energy_multiplier = value
 ()

 set_material_emission_texture (value):
 ! material is StandardMaterial3D:
  
 .emission_texture = input_material_emission_texture.get_texture ()
 ()

 set_material_shadows (value):
 ! material is StandardMaterial3D:
  
 .disable_receive_shadows = ! value
 ()

 set_material_shadows_to_opacity (value):
 ! material is StandardMaterial3D:
  
 .shadow_to_opacity = value

 ()

 set_material_billboard (value):
 ! material is StandardMaterial3D:
  
 .billboard_mode = value
 ()
 ()

 set_material_billboard_keep_scale (value):
 ! material is StandardMaterial3D:
  
 .billboard_keep_scale = value
 ()
 ()

 set_mipmaps (_value: bool):
 ()

 set_filter (_value: bool):
 ()

 set_repeat (value: bool):
 ()

 _set_filters_from_material (material: StandardMaterial3D):
 .set_value (False)
 .set_value (False)
 material.texture_filter:
  .TEXTURE_FILTER_LINEAR_WITH_MIPMAPS, BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS, BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC:
   .set_value (True)
  .TEXTURE_FILTER_LINEAR_WITH_MIPMAPS, BaseMaterial3D.TEXTURE_FILTER_LINEAR:
   .set_value (True)
 .set_value (material.texture_repeat)

 _calc_flags ():
 ! material is StandardMaterial3D:
  
 filters: = Global.po_image.compute_filter (input_filter, input_mipmaps, input_repeat)
 texture_filter: BaseMaterial3D.TextureFilter = filters.material_texture_filter
 k in inputs:
  k is InputResImgData or k is InputResImgFramesData:
   .flags = texture_filter
 .texture_filter = texture_filter
 .texture_repeat = filters.repeat
 ()

 palette_set_layer_vp (vp: SubViewport):
 k in inputs:
  k is InputPaletteData:
   .layer_viewport = vp

 set_material_normal_map (value):
 ! material is StandardMaterial3D:
  
 .normal_enabled = value
 .visible = value
 .visible = value
 ()

 set_material_normal_map_scale (value):
 ! material is StandardMaterial3D:
  
 .normal_scale = value
 ()

 set_material_normal_map_texture (value):
 ! material is StandardMaterial3D:
  
 .normal_texture = input_material_normal_map_texture.get_texture ()
 material.next_pass is ShaderMaterial:
  ('texture_normal', input_material_normal_map_texture.get_texture ())
 ()

 set_material_transparency (value):
 ! material is StandardMaterial3D:
  
 value == 2:
  .transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
 value == 1:
  material.next_pass:
   .transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
  :
   .transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
 :
  .transparency = BaseMaterial3D.TRANSPARENCY_DISABLED
 .visible = material.transparency == BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
 ()
 ()

 set_material_transparency_threshold (value):
 ! material is StandardMaterial3D:
  
 .alpha_scissor_threshold = value
 ()
 ()
 set_material_cull_mode (value):
 ! material is StandardMaterial3D:
  
 .cull_mode = value
 ()
 ()


 set_material_height_texture (_value):
 ! material is StandardMaterial3D:
  
 .heightmap_texture = input_material_height_texture.get_texture ()
 ()

 set_material_height_scale (value):
 ! material is StandardMaterial3D:
  
 .heightmap_scale = value
 ()

 set_material_height (value):
 ! material is StandardMaterial3D:
  
 .heightmap_enabled = value
 .visible = value
 .visible = value
 value:
  .depth_deep_parallax = True
  .depth_min_layers = 64
  .depth_max_layers = 64
 ()

 set_material_ambient_occlusion_texture_channel (value):
 ! material is StandardMaterial3D:
  
 .ao_texture_channel = value
 ()

 set_material_ambient_occlusion_texture (_value):
 ! material is StandardMaterial3D:
  
 .ao_texture = input_material_ambient_occlusion_texture.get_texture ()
 ()

 set_material_ambient_occlusion_strengh (value):
 ! material is StandardMaterial3D:
  
 .ao_light_affect = value
 ()

 set_material_ambient_occlusion (value):
 ! material is StandardMaterial3D:
  
 .ao_enabled = value
 ()

 set_material_roughness_texture_channel (value):
 ! material is StandardMaterial3D:
  
 .roughness_texture_channel = value
 ()

 set_material_roughness_texture (_value):
 ! material is StandardMaterial3D:
  
 .roughness_texture = input_material_roughness_texture.get_texture ()
 ()

 set_material_roughness (value):
 ! material is StandardMaterial3D:
  
 .roughness = value
 ()

 set_material_metallic_texture_channel (value):
 ! material is StandardMaterial3D:
  
 .metallic_texture_channel = value
 ()

 set_material_metallic_texture (_value):
 ! material is StandardMaterial3D:
  
 .metallic_texture = input_material_metallic_texture.get_texture ()
 ()

 set_material_specular (value):
 ! material is StandardMaterial3D:
  
 .metallic_specular = value
 ()

 set_material_metallic (value):
 ! material is StandardMaterial3D:
  
 .metallic = value
 ()

 set_material_lighting (value):
 ! material is StandardMaterial3D:
  
 .shading_mode = BaseMaterial3D.ShadingMode.SHADING_MODE_UNSHADED if value == -1 else BaseMaterial3D.ShadingMode.SHADING_MODE_PER_PIXEL
 .diffuse_mode = value
 value:
  .DIFFUSE_TOON:
   .specular_mode = StandardMaterial3D.SPECULAR_TOON
  :
   .specular_mode = StandardMaterial3D.SPECULAR_SCHLICK_GGX
 ()

 set_material_albedo_color (value):
 ! material is StandardMaterial3D:
  
 .albedo_color = value
 ()

 set_material_albedo_texture (_value):
 ! material is StandardMaterial3D:
  
 .albedo_texture = input_material_albedo_texture.get_texture ()
 ()
 ()

 set_material_vertex_color (value):
 ! material is StandardMaterial3D:
  
 .vertex_color_use_as_albedo = value
 ()

 set_shader_indexed (value):
 .visible = value
 ()
 ('enable_palette', value)

 set_shader_palette (value):
 ()
 ('palette', value.duplicate () if value else None)

 set_shader_dithering_enable (value: bool):
 value and input_shader_dithering_pattern.get_value () == None:
  .set_default_value (preload ('res://asset/dithering/simple.png'))
 ()
 .visible = value
 .visible = value
 .visible = value
 .visible = value
 ('enable_dithering', value)

 set_shader_dithering_amount (value: float):
 .set_amount (value)
 ('dithering_amount', value)

 set_shader_dithering_invert (value):
 .set_invert (value)
 ('invert_dithering', value)

 set_shader_dithering_center (value):
 .set_center (value)
 ('center_dithering', value)

 set_shader_dithering_pattern (value):
 ('dithering_pattern', input_shader_dithering_pattern.get_texture ())



 set_shader_colors_line_enable (value: bool):
 ('enable_colors_line', value)







 set_shader_colors_line_invert (value: bool):
 ('colors_line_invert', value)


 set_shader_colors_line_to_color (value: Color):
 ('colors_line_to_color', value)

 set_shader_colors_line_from_color (value: Color):
 ('colors_line_from_color', value)

 set_shader_colors_line_color (value: Color):
 ('colors_line_color', value)

 colors_line_gradient2d

 set_shader_colors_line_gradient2d (value):
 






 set_shader_colors_line_fill (value):
 




 func get_type () -> String:
 'material'

 func get_external_ext () -> Array:
 []

 func get_internal_ext () -> Array:
 ['material']

 get_export_ext () -> Array:
 res: Array = super.get_export_ext ()
 ! 'material' in res:
  .push_back ('material')
 res

 is_editable () -> bool:
 True




















 _set_mat_shader_param (param: String, value):
 ()
 material.next_pass == None:
  
 .next_pass.set_shader_parameter (param, value)
 ()

 _init_post_process_mat ():
 material.next_pass != None:
  
 .next_pass = ShaderMaterial.new ()
 .next_pass.render_priority = material.render_priority + 1
 .next_pass.shader = preload ('res://shader/post_process_material.gdshader')
 .resync ()
 ()
 ()

 _init ():
 ._init ()
 (StandardMaterial3D.new ())
 = Global.material_icon
 = None
 = None
 .visible = True
 k in inputs:
  k is InputPaletteData:
   .external_generation = True
   .connect ('request_generation', Callable (self, '_palette_request_generation').bind (k))

 generate_preview () -> Image:
 new_mat: = material.duplicate ()
 new_mat is StandardMaterial3D:
  .uv1_scale = Vector3 (3, 1.5, 1)
  .uv1_offset = Vector3 (0.5, 0.75, 0)
 gpu_drawer: = Global.po_image.generate_gpu_drawer (Vector2.ONE * 56)


 scenario_rid: = RenderingServer.scenario_create ()
 .viewport_set_scenario (gpu_drawer.vp_rid, scenario_rid)


 camera_rid: = RenderingServer.camera_create ()
 env_rid: = preload ('res://default_env.tres').get_rid ()



 .camera_set_environment (camera_rid, env_rid)
 .camera_set_orthogonal (camera_rid, 2, 0.05, 4000)
 .camera_set_transform (camera_rid, Transform3D (Basis (), Vector3.BACK * 3))

 camera_instance_rid: = RenderingServer.instance_create ()
 .instance_set_base (camera_instance_rid, camera_rid)
 .instance_set_transform (camera_instance_rid, Transform3D.IDENTITY)
 .instance_set_scenario (camera_instance_rid, scenario_rid)


 mesh: = SphereMesh.new ()
 .surface_set_material (0, new_mat)

 mesh_instance_rid: = RenderingServer.instance_create ()
 .instance_set_base (mesh_instance_rid, mesh.get_rid ())
 .instance_set_transform (mesh_instance_rid, Transform3D.IDENTITY)
 .instance_set_scenario (mesh_instance_rid, scenario_rid)


 light_rid: = RenderingServer.directional_light_create ()
 .light_set_color (light_rid, Color.WHITE)

 light_instance_rid: = RenderingServer.instance_create ()
 .instance_set_base (light_instance_rid, light_rid)

 light_basis: = Basis.from_euler (Vector3 (deg_to_rad (-30), deg_to_rad (45), 0))
 light_transform: = Transform3D (light_basis, Vector3.ZERO)
 .instance_set_transform (light_instance_rid, light_transform)
 .instance_set_scenario (light_instance_rid, scenario_rid)


 .viewport_attach_camera (gpu_drawer.vp_rid, camera_rid)

 image = await Global.po_image.get_gpu_drawer_result (gpu_drawer)
 .delete ()

 image


 _palette_request_generation (k):
 ('enable_palette', False)
 img = await generate_preview ()
 = ImageTexture.create_from_image (img)
 ('enable_palette', input_shader_indexed.get_value ())
 preview_texture:
  .generate_from_img (preview_texture.get_image ())
 input_material_albedo_texture.get_value ():
  .generate_from_img (input_material_albedo_texture.get_value ().get_image ())
 :
  .request_set_value (input_material_albedo_color.get_value ())

 _thread_export_resource (export_path: String):
 tmp = material

 err = ResourceSaver.save (tmp, _get_backup_path (get_path (), 'material'))
 ._thread_export_resource (export_path)

 _set_resource (new_resource):
 ._set_resource (new_resource)
 (resource)

 get_resource_for_export (from_project: Node = None) -> Dictionary:

 ()
 super.get_resource_for_export (from_project)

 synchronize_res (res = get_resource ()):
 tmp = material.duplicate ()

 .next_pass = None
 .synchronize_res (tmp)

 _handle_set_resource_from_data_err (data: Dictionary, err: int):
 k in data:
  d = data [k]
  d is Material:
   (d)
   ()
   ()

 _thread_set_resource_from_path (new_path: String):
 err = _default_set_resource_from_path (new_path)
 err == OK:
  .set_default_value (new_path.get_basename ().get_file ())
 use_custom_thread:
  ('_finalize_set_resource_from_path', err)
 :
  (err)

 _is_valid_resource_type (new_res: Variant):
 new_res is Material

 _set_material (new_material: Material):
 new_material == None:
  
 = None
 input in inputs:
  input == input_object_name:
   
  input == input_saving_mode:
   
  input == input_path:
   
  .value = (input.base_default_value)
 = new_material.duplicate ()
 .next_pass = None
 new_material is StandardMaterial3D:

  new_material.albedo_texture:
   (new_material)
  .set_default_value (new_material.albedo_color)
  .set_default_value (new_material.albedo_texture)
  .set_default_value (new_material.vertex_color_use_as_albedo)
  .set_default_value (new_material.diffuse_mode)
  new_material.shading_mode == BaseMaterial3D.ShadingMode.SHADING_MODE_UNSHADED:
   .set_default_value (-1)

  .set_default_value (new_material.transparency)
  .set_default_value (new_material.cull_mode)

  .set_default_value (new_material.normal_enabled)
  .set_default_value (new_material.normal_scale)
  .set_default_value (new_material.normal_texture)

  .set_default_value (new_material.metallic)
  .set_default_value (new_material.metallic_specular)
  .set_default_value (new_material.metallic_texture)
  .set_default_value (new_material.metallic_texture_channel)

  .set_default_value (new_material.roughness)
  .set_default_value (new_material.roughness_texture)
  .set_default_value (new_material.roughness_texture_channel)

  .set_default_value (new_material.ao_enabled)
  .set_default_value (new_material.ao_light_affect)
  .set_default_value (new_material.ao_texture)
  .set_default_value (new_material.ao_texture_channel)

  .set_default_value (new_material.emission_enabled)
  .set_default_value (new_material.emission)
  .set_default_value (new_material.emission_energy_multiplier)
  .set_default_value (new_material.emission_texture)

  .set_default_value (new_material.heightmap_enabled)
  .set_default_value (new_material.heightmap_scale)
  .set_default_value (new_material.heightmap_texture)


  .set_default_value (new_material.uv1_scale)
  .set_default_value (new_material.uv1_offset)

  .set_default_value (! new_material.disable_receive_shadows)
  .set_default_value (new_material.shadow_to_opacity)

  .set_default_value (new_material.billboard_mode)
  .set_default_value (new_material.billboard_keep_scale)
  new_material.next_pass is ShaderMaterial:

   .set_default_value (new_material.next_pass.get_shader_parameter ('modulate'))
   .set_default_value (new_material.next_pass.get_shader_parameter ('hue_amount'))
   .set_default_value (new_material.next_pass.get_shader_parameter ('bright_amount'))
   .set_default_value (new_material.next_pass.get_shader_parameter ('saturation_amount'))
   .set_default_value (new_material.next_pass.get_shader_parameter ('contrast_amount'))
   .set_default_value (new_material.next_pass.get_shader_parameter ('gamma_amount'))

   .set_default_value (new_material.next_pass.get_shader_parameter ('enable_palette'))
   .set_default_value (new_material.next_pass.get_shader_parameter ('palette'))

   .set_default_value (new_material.next_pass.get_shader_parameter ('enable_match'))
   .set_default_value (new_material.next_pass.get_shader_parameter ('palette_match'))

   .set_default_value (new_material.next_pass.get_shader_parameter ('enable_dithering'))
   .set_default_value (new_material.next_pass.get_shader_parameter ('dithering_amount'))
   .set_default_value (new_material.next_pass.get_shader_parameter ('center_dithering'))
   .set_default_value (new_material.next_pass.get_shader_parameter ('invert_dithering'))
   .set_default_value (new_material.next_pass.get_shader_parameter ('dithering_pattern'))

 is_indexed () -> bool:
 input_shader_palette.value != None and input_shader_indexed.value

 update_indexed_alerts ():
 .toggle_alert = ! is_indexed () && input_shader_dithering_enable.value
 .toggle_alert = ! is_indexed () && input_shader_match.value


 _update_shader_alpha ():
 ! material.next_pass is ShaderMaterial:
  
 ('albedo_texture', input_material_albedo_texture.get_texture () if input_material_transparency.get_value () != 0 else None)
 ('albedo_alpha', input_material_albedo_color.get_value ().a)
 ('transparency_threshold', input_material_transparency_threshold.get_value ())

 _update_shader_uv ():
 ! material.next_pass is ShaderMaterial:
  
 ('uv1_offset', Global.get_vector3 (input_material_uv_offset.get_value ()))
 ('uv1_scale', Global.get_vector3 (input_material_uv_scale.get_value ()))
 ('billboard_mode', input_material_billboard.get_value ())
 ('billboard_keep_scale', input_material_billboard_keep_scale.get_value ())
 _update_shader_cull ():
 ! material.next_pass is ShaderMaterial or ! material.next_pass.shader:
  
 cull_mode = ''
 input_material_cull_mode.get_value ():
  .CULL_BACK:
   = 'cull_back'
  .CULL_FRONT:
   = 'cull_front'
  .CULL_DISABLED:
   = 'cull_disabled'


 shader = preload ('res://shader/post_process_material.gdshader').duplicate ()
 .code = Global.po_shader.load_shader_with_includes ('res://shader/post_process_material.gdshader')
 .code = shader.code.replace ('render_mode unshaded', 'render_mode unshaded,' + cull_mode)
 .next_pass.shader = shader

 _input_custom_signal (key, data, input):
 input == input_material_height_texture:
  key == 'generate_from_image' and input_material_albedo_texture:
   res = PixelOverResources.add_and_get_resource (PixelOverResourceImageMap.new (), {'imagemap_from_image': input_material_albedo_texture.get_value (), 'imagemap_mode': 1}, get_project_node ())
   .request_set_value (res)
 input == input_material_normal_map_texture:
  key == 'generate_from_image' and input_material_albedo_texture:
   res = PixelOverResources.add_and_get_resource (PixelOverResourceImageMap.new (), {'imagemap_from_image': input_material_albedo_texture.get_value (), 'imagemap_mode': 0}, get_project_node ())
   .request_set_value (res)