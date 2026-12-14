class_name PixelOverShaderManager extends PixelOverInputsManager

 update_shader_modulate_color (color)
 update_shader_hue_shift (value)
 update_shader_brightness (value)
 update_shader_saturation (value)
 update_shader_contrast (value)
 update_shader_gamma (value)

 update_shader_indexed (value)
 update_shader_palette (value)
 update_shader_indexation_type (value)
 update_shader_match (value)
 update_shader_match_palette (value)
 update_shader_match_shift (value)
 update_shader_mask (value)
 update_shader_mask_for (value)
 update_shader_mask_palette (value)

 update_shader_dithering_invert (value)
 update_shader_dithering_center (value)
 update_shader_dithering_amount (value)
 update_shader_dithering_enable (value)
 update_shader_dithering_pattern (value)

 update_shader_lines_only (value)
 update_shader_lines_indexed (value)

 update_shader_outline_enable (value)
 update_shader_outline_screen_border (value)
 update_shader_outline_size (value)
 update_shader_outline_color (value)
 update_shader_outline_fill (value)
 update_shader_outline_gradient2d (value)

 update_shader_inline_enable (value)
 update_shader_inline_screen_border (value)
 update_shader_inline_blend (value)
 update_shader_inline_color (value)
 update_shader_inline_fill (value)
 update_shader_inline_gradient2d (value)
 update_shader_inline_size (value)

 update_shader_colors_line_enable (value)
 update_shader_colors_line_to_color (value)
 update_shader_colors_line_from_color (value)
 update_shader_colors_line_color (value)
 update_shader_colors_line_fill (value)
 update_shader_colors_line_gradient2d (value)
 update_shader_colors_line_invert (value)

 update_shader_internal_line_enable (value)
 update_shader_internal_line_invert (value)
 update_shader_internal_line_color (value)
 update_shader_internal_line_color_secondary (value)
 update_shader_internal_line_fill (value)
 update_shader_internal_line_gradient2d (value)
 update_shader_internal_line_fill_secondary (value)
 update_shader_internal_line_gradient2d_secondary (value)
 update_shader_internal_line_size (value)
 update_shader_internal_line_threshold (value)

 update_shader_internal_line_depth_enable (value)
 update_shader_internal_line_depth_invert (value)
 update_shader_internal_line_depth_color (value)
 update_shader_internal_line_depth_fill (value)
 update_shader_internal_line_depth_gradient2d (value)
 update_shader_internal_line_depth_threshold (value)

 update_shader_transparency (value)
 update_shader_alpha_to_zero (value)
 update_shader_polish_edge (value)
 update_shader_polish_internal_edge (value)

 update_shader_denoise (value)
 update_shader_denoise_threshold (value)
 update_shader_denoise_sigma (value)
 update_shader_denoise_ksigma (value)

 update_effect_tiled_mode (value)
 update_effect_tiled_size (value)
 update_effect_tiled_opacity (value)

 update_effect_wave_length (value)
 update_effect_wave (value)
 update_effect_wave_wrap (value)
 update_effect_wave_time (value)
 update_effect_wave_amplitude (value)
 update_effect_wave_angle (value)

 update_effect_shockwave (value)
 update_effect_shockwave_position (value)
 update_effect_shockwave_time (value)
 update_effect_shockwave_width (value)
 update_effect_shockwave_height (value)

 palette_manage (value)

 input_object_path: = InputPathData.new ('object_path')
 input_shader_modulate_color: = InputColorData.new ('shader_modulate_color', 'db_shader')
 input_shader_hue_shift: = InputNumberData.new ('shader_hue_shift', 'db_shader')
 input_shader_brightness: = InputNumberData.new ('shader_brightness', 'db_shader')
 input_shader_contrast: = InputNumberData.new ('shader_contrast', 'db_shader')
 input_shader_saturation: = InputNumberData.new ('shader_saturation', 'db_shader')
 input_shader_gamma: = InputNumberData.new ('shader_gamma', 'db_shader')

 input_shader_indexed: = InputBoolData.new ('shader_indexed', 'db_shader')
 input_shader_palette: = InputPaletteData.new ('shader_palette', 'db_shader')
 input_shader_indexation_type: = InputSelectData.new ('shader_indexation_type', 'db_shader')

 input_shader_match: = InputBoolData.new ('shader_match', 'db_shader')
 input_shader_match_palette: = InputPaletteData.new ('shader_match_palette', 'db_shader')
 input_shader_match_shift: = InputNumberData.new ('shader_match_shift', 'db_shader')

 input_shader_dithering_enable: = InputBoolData.new ('shader_dithering_enable', 'db_shader')
 input_shader_dithering_amount: = InputNumberData.new ('shader_dithering_amount', 'db_shader')
 input_shader_dithering_invert: = InputBoolData.new ('shader_dithering_invert', 'db_shader')
 input_shader_dithering_center: = InputBoolData.new ('shader_dithering_center', 'db_shader')

 input_shader_dithering_pattern: = InputResDitheringData.new ('shader_dithering_pattern', 'db_shader')

 input_shader_lines_only: = InputBoolData.new ('shader_lines_only', 'db_shader')
 input_shader_lines_indexed: = InputBoolData.new ('shader_lines_indexed', 'db_shader')


 input_shader_outline_enable: = InputBoolData.new ('shader_outline_enable', 'db_shader')
 input_shader_outline_screen_border: = InputBoolData.new ('shader_outline_screen_border', 'db_shader')
 input_shader_outline_size: = InputNumberData.new ('shader_outline_size', 'db_shader')
 input_shader_outline_fill: = InputSelectData.new ('shader_outline_fill', 'db_shader')
 input_shader_outline_color: = InputColorData.new ('shader_outline_color', 'db_shader')
 input_shader_outline_gradient2d: = InputObjectData.new ('shader_outline_gradient2d', 'db_shader')

 input_shader_inline_enable: = InputBoolData.new ('shader_inline_enable', 'db_shader')
 input_shader_inline_screen_border: = InputBoolData.new ('shader_inline_screen_border', 'db_shader')
 input_shader_inline_size: = InputNumberData.new ('shader_inline_size', 'db_shader')
 input_shader_inline_blend: = InputBoolData.new ('shader_inline_blend', 'db_shader')
 input_shader_inline_fill: = InputSelectData.new ('shader_inline_fill', 'db_shader')
 input_shader_inline_color: = InputColorData.new ('shader_inline_color', 'db_shader')
 input_shader_inline_gradient2d: = InputObjectData.new ('shader_inline_gradient2d', 'db_shader')

 input_shader_colors_line_enable: = InputBoolData.new ('shader_colors_line_enable', 'db_shader')
 input_shader_colors_line_from_color: = InputColorData.new ('shader_colors_line_from_color', 'db_shader')
 input_shader_colors_line_to_color: = InputColorData.new ('shader_colors_line_to_color', 'db_shader')
 input_shader_colors_line_invert: = InputBoolData.new ('shader_colors_line_invert', 'db_shader')
 input_shader_colors_line_fill: = InputSelectData.new ('shader_colors_line_fill', 'db_shader')
 input_shader_colors_line_color: = InputColorData.new ('shader_colors_line_color', 'db_shader')
 input_shader_colors_line_gradient2d: = InputObjectData.new ('shader_colors_line_gradient2d', 'db_shader')

 input_shader_internal_line_enable: = InputBoolData.new ('shader_internal_line_enable', 'db_shader')
 input_shader_internal_line_invert: = InputBoolData.new ('shader_internal_line_invert', 'db_shader')
 input_shader_internal_line_threshold: = InputNumberData.new ('shader_internal_line_threshold', 'db_shader')
 input_shader_internal_line_size: = InputNumberData.new ('shader_internal_line_size', 'db_shader')
 input_shader_internal_line_fill_secondary: = InputSelectData.new ('shader_internal_line_fill_secondary', 'db_shader')
 input_shader_internal_line_color_secondary: = InputColorData.new ('shader_internal_line_color_secondary', 'db_shader')
 input_shader_internal_line_gradient2d_secondary: = InputObjectData.new ('shader_internal_line_gradient2d_secondary', 'db_shader')
 input_shader_internal_line_fill: = InputSelectData.new ('shader_internal_line_fill', 'db_shader')
 input_shader_internal_line_color: = InputColorData.new ('shader_internal_line_color', 'db_shader')
 input_shader_internal_line_gradient2d: = InputObjectData.new ('shader_internal_line_gradient2d', 'db_shader')

 input_shader_internal_line_depth_enable: = InputBoolData.new ('shader_internal_line_depth_enable', 'db_shader')
 input_shader_internal_line_depth_invert: = InputBoolData.new ('shader_internal_line_depth_invert', 'db_shader')
 input_shader_internal_line_depth_threshold: = InputNumberData.new ('shader_internal_line_depth_threshold', 'db_shader')
 input_shader_internal_line_depth_fill: = InputSelectData.new ('shader_internal_line_depth_fill', 'db_shader')
 input_shader_internal_line_depth_color: = InputColorData.new ('shader_internal_line_depth_color', 'db_shader')
 input_shader_internal_line_depth_gradient2d: = InputObjectData.new ('shader_internal_line_depth_gradient2d', 'db_shader')

 input_shader_mask: = InputBoolData.new ('shader_mask', 'db_shader')
 input_shader_mask_palette: = InputPaletteData.new ('shader_mask_palette', 'db_shader')
 input_shader_transparency: = InputBoolData.new ('shader_transparency', 'db_shader')
 input_shader_alpha_to_zero: = InputNumberData.new ('shader_alpha_to_zero', 'db_shader')
 input_shader_polish_edge: = InputNumberData.new ('shader_polish_edge', 'db_shader')
 input_shader_polish_internal_edge: = InputNumberData.new ('shader_polish_internal_edge', 'db_shader')

 input_shader_denoise: = InputBoolData.new ('shader_denoise', 'db_shader')
 input_shader_denoise_threshold: = InputNumberData.new ('shader_denoise_threshold', 'db_shader')
 input_shader_denoise_sigma: = InputNumberData.new ('shader_denoise_sigma', 'db_shader')
 input_shader_denoise_ksigma: = InputNumberData.new ('shader_denoise_ksigma', 'db_shader')

 input_effect_tiled_mode: = InputSelectData.new ('effect_tiled_mode', 'db_shader')
 input_effect_tiled_size: = InputVec2Data.new ('effect_tiled_size', 'db_shader')
 input_effect_tiled_opacity: = InputNumberData.new ('effect_tiled_opacity', 'db_shader')

 input_effect_wave: = InputBoolData.new ('effect_wave', 'db_shader')
 input_effect_wave_time: = InputNumberData.new ('effect_wave_time', 'db_shader')
 input_effect_wave_angle: = InputNumberData.new ('effect_wave_angle', 'db_shader')
 input_effect_wave_length: = InputNumberData.new ('effect_wave_length', 'db_shader')
 input_effect_wave_amplitude: = InputNumberData.new ('effect_wave_amplitude', 'db_shader')


 input_effect_shockwave: = InputBoolData.new ('effect_shockwave', 'db_shader')
 input_effect_shockwave_position: = InputVec2Data.new ('effect_shockwave_position', 'db_shader')
 input_effect_shockwave_time: = InputNumberData.new ('effect_shockwave_time', 'db_shader')
 input_effect_shockwave_width: = InputNumberData.new ('effect_shockwave_width', 'db_shader')
 input_effect_shockwave_height: = InputNumberData.new ('effect_shockwave_height', 'db_shader')

 mode_2d: = True: set = set_mode_2d

 set_mode_2d (value: bool):
 = value






 _init ():
 ()
 = InputTextData.new ('object_name')

 _before_ready ():
 .filetypes = Global.shader_ext
 = 'shader'
 = Global.shader_icon

 get_object_name () -> String:
 input_object_name.get_value ()

 _ready ():
 ._ready ()
 .visible = False
 ('pixel_over_shader_manager')
 = False
 .connect ('manage_updated', Callable (self, '_palette_manage'))
 .connect ('manage_updated', Callable (self, '_palette_manage'))


 _palette_manage (_value: bool):
 .emit (is_palette_managed ())

 is_palette_managed () -> bool:
 (input_shader_palette.manage and input_shader_indexed.get_value ()) or (input_shader_match_palette.manage and input_shader_match.get_value ())

 palette_select_color_by_color (color: Color):
 .color_select_by_color (color)
 .color_select_by_color (color)

 palette_set_layer_vp (vp: SubViewport):
 k in inputs:
  k is InputPaletteData:
   .layer_viewport = vp

 _layer_viewports_updated (vp: SubViewport):
 k in inputs:
  k is InputPaletteData and k.layer_viewport == vp:
   ._generate_from_layer_delay ()

 set_shader_modulate_color (value: Color):
 .emit (value)

 set_shader_hue_shift (value: float):
 .emit (value)

 set_shader_brightness (value: float):
 .emit (value)

 set_shader_saturation (value: float):
 .emit (value)

 set_shader_contrast (value: float):
 .emit (value)

 set_shader_gamma (value: float):
 .emit (value)

 set_shader_indexed (value: bool):
 ()

 .emit (value && input_shader_palette.value != None)
 .emit (is_palette_managed ())
 .visible = value


 set_shader_palette (value: Texture2D):
 value != None:
  ()
  .emit (input_shader_indexed.value)
 .emit (value)

 set_shader_indexation_type (value):
 .emit (value)

 set_shader_match (value: bool):
 .emit (value && input_shader_match_palette.value != None)
 .emit (is_palette_managed ())
 ()
 input_shader_match_palette.get_value () == None and ! input_shader_match.is_importing:
  .set_value_from_imported (input_shader_palette.get_duplicated_value ())
 .visible = value
 .visible = value

 set_shader_match_palette (value: Texture2D):
 value != None:
  .emit (input_shader_match.value)
 .emit (value)
 .set_max_value (input_shader_match_palette.get_palette_size ())

 set_shader_match_shift (value: float):
 input_shader_match_palette.get_value () != None:
  .set_color_shift (int (value))
 .emit (value)

 set_shader_mask (value: bool):
 .emit (value && input_shader_mask_palette.value != None)
 .visible = value


 set_shader_mask_for (value: Dictionary):
 .emit (value)


 set_shader_mask_palette (value: Texture2D):
 value != None:
  .emit (input_shader_mask.value)
 .emit (value)

 set_shader_dithering_enable (value: bool):
 value and input_shader_dithering_pattern.get_value () == None:
  .set_default_value (preload ('res://asset/dithering/simple.png'))
 .emit (value)
 ()
 .visible = value
 .visible = value
 .visible = value
 .visible = value

 set_shader_dithering_amount (value: float):
 .set_amount (value)
 .emit (value)

 set_shader_dithering_invert (value):
 .set_invert (value)
 .emit (value)

 set_shader_dithering_center (value):
 .set_center (value)
 .emit (value)

 set_shader_dithering_pattern (_value):
 .emit (input_shader_dithering_pattern.get_texture ())

 set_shader_dithering_type (_value):
 .resync ()

 set_shader_lines_only (value: bool):
 .emit (value)

 set_shader_lines_indexed (value: bool):
 ()
 .emit (value)



 set_shader_outline_enable (value: bool):
 .emit (value)
 .visible = value

 .visible = value and input_shader_outline_fill.value == 0
 .visible = value and input_shader_outline_fill.value == 1
 .visible = value
 set_shader_outline_size (value: float):
 .emit (value)

 set_shader_outline_screen_border (value: bool):
 .emit (value)

 set_shader_outline_color (value: Color):
 .emit (value)

 set_shader_outline_gradient2d (value):
 .emit (value)
 set_shader_outline_fill (value):
 .visible = input_shader_outline_enable.value and value == 0
 .visible = input_shader_outline_enable.value and value == 1
 .emit (value)



 set_shader_inline_enable (value: bool):
 .emit (value)
 .visible = value and input_shader_inline_fill.value == 0
 .visible = value and input_shader_inline_fill.value == 1
 .visible = value
 .visible = value



 set_shader_inline_size (value: float):
 .emit (value)
 set_shader_inline_screen_border (value: bool):
 .emit (value)
 set_shader_inline_blend (value: bool):
 .emit (value)
 set_shader_inline_color (value: Color):
 .emit (value)
 set_shader_inline_gradient2d (value):
 .emit (value)
 set_shader_inline_fill (value):
 .visible = input_shader_inline_enable.value and value == 0
 .visible = input_shader_inline_enable.value and value == 1
 .emit (value)





 set_shader_colors_line_enable (value: bool):
 .emit (value)
 .visible = value
 .visible = value
 .visible = value
 .visible = value and input_shader_colors_line_fill.value == 0
 .visible = value and input_shader_colors_line_fill.value == 1
 .visible = value
 set_shader_colors_line_invert (value: bool):
 .emit (value)


 set_shader_colors_line_to_color (value: Color):
 .emit (value)

 set_shader_colors_line_from_color (value: Color):
 .emit (value)

 set_shader_colors_line_color (value: Color):
 .emit (value)

 set_shader_colors_line_gradient2d (value):
 .emit (value)
 set_shader_colors_line_fill (value):
 .visible = input_shader_colors_line_enable.value and value == 0
 .visible = input_shader_colors_line_enable.value and value == 1
 .emit (value)



 set_shader_internal_line_enable (value: bool):
 ()
 .emit (value)

 .visible = value
 .visible = value
 .visible = value and input_shader_internal_line_fill.value == 0
 .visible = value and input_shader_internal_line_fill.value == 1
 .visible = value
 .visible = value and input_shader_internal_line_fill_secondary.value == 0
 .visible = value and input_shader_internal_line_fill_secondary.value == 1
 .visible = value
 set_shader_internal_line_invert (value: bool):
 .emit (value)
 set_shader_internal_line_threshold (value: float):
 .emit (value)
 set_shader_internal_line_size (value: float):
 .emit (value)
 set_shader_internal_line_color (value: Color):
 .emit (value)
 set_shader_internal_line_color_secondary (value: Color):
 .emit (value)
 set_shader_internal_line_gradient2d (value):
 .emit (value)
 set_shader_internal_line_fill (value):
 .visible = input_shader_internal_line_enable.value and value == 0
 .visible = input_shader_internal_line_enable.value and value == 1
 .emit (value)
 set_shader_internal_line_gradient2d_secondary (value):
 .emit (value)
 set_shader_internal_line_fill_secondary (value):
 .visible = input_shader_internal_line_enable.value and value == 0
 .visible = input_shader_internal_line_enable.value and value == 1
 .emit (value)



 set_shader_internal_line_depth_enable (value: bool):
 ()
 .emit (value)


 .visible = value
 .visible = value
 .visible = value and input_shader_internal_line_depth_fill.value == 0
 .visible = value and input_shader_internal_line_depth_fill.value == 1
 .visible = value

 set_shader_internal_line_depth_invert (value: bool):
 .emit (value)

 set_shader_internal_line_depth_threshold (value: float):
 .emit (value)

 set_shader_internal_line_depth_color (value: Color):
 .emit (value)

 set_shader_internal_line_depth_gradient2d (value):
 .emit (value)
 set_shader_internal_line_depth_fill (value):
 .visible = input_shader_internal_line_depth_enable.value and value == 0
 .visible = input_shader_internal_line_depth_enable.value and value == 1
 .emit (value)



 set_shader_transparency (value: bool):
 .emit (value)

 set_shader_alpha_to_zero (value: float):
 .emit (value)

 set_shader_polish_edge (value: int):
 .emit (value)

 set_shader_polish_internal_edge (value: int):
 .emit (value)

 set_shader_denoise (value):
 .emit (value)
 .visible = value
 .visible = value
 .visible = value
 set_shader_denoise_threshold (value):
 .emit (value)

 set_shader_denoise_sigma (value):
 .emit (value)
 set_shader_denoise_ksigma (value):
 .emit (value)

 set_effect_tiled_mode (value: int):
 .emit (value)

 set_effect_tiled_size (value):
 .emit (value)

 set_effect_tiled_opacity (value: float):
 .emit (value)

 set_effect_wave_time (value: float):
 .emit (value)

 set_effect_wave_length (value: float):
 .emit (value)

 set_effect_wave_amplitude (value: float):
 .emit (value)

 set_effect_wave_wrap (value: bool):
 .emit (value)

 set_effect_wave_angle (value: float):
 .emit (value)

 set_effect_wave (value: bool):
 .visible = value
 .visible = value
 .visible = value

 .visible = value
 .emit (value)


 set_effect_shockwave_time (value: float):
 .emit (value)

 set_effect_shockwave_width (value: float):
 .emit (value)

 set_effect_shockwave_height (value: float):
 .emit (value)

 set_effect_shockwave_position (value: Vector2):
 .emit (value)

 set_effect_shockwave (value: bool):
 .visible = value
 .visible = value
 .visible = value
 .visible = value
 .emit (value)

 is_indexed () -> bool:
 input_shader_palette.value != None and input_shader_indexed.value

 update_indexed_alerts ():
 .toggle_alert = ! is_indexed () && input_shader_dithering_enable.value
 .toggle_alert = ! is_indexed () && input_shader_match.value
 .toggle_alert = ! is_indexed () && input_shader_lines_indexed.value

 update_mode_2d_alerts ():
 .toggle_alert = mode_2d && input_shader_internal_line_enable.value