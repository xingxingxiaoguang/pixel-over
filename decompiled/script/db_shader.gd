class_name DbShader



 inputs: Dictionary = {

 :
  'input_name': 'Enable',
  : 'shader_enable',
  : '',
  : True,
  : {
   : True
  ,
  : '',
  : 'shader'
  ,
 :
  'input_name': 'Apply on children',
  : 'shader_children_apply_tooltip',
  : '',
  : True,
  : {
   : True
  ,
  : '',
  : 'shader'
  ,
 :
  'input_name': 'Modulate Color',
  : 'shader_modulate_color_tooltip',
  : 'Adjustments',
  : {
   : True,
   : True
  ,
  : 'Color',
  ,
 :
  'input_name': 'Hue',
  : 'shader_hue_shift_tooltip',
  : {
   : True,
   : 0,
   : 100,
   : 1,
   : '%',
   : True
  ,
  : 'Adjustments',
  : 'Color'
  ,
 :
  'input_name': 'Brightness',
  : 'shader_brightness_tooltip',
  : {'value': 100},
  : {
   : True,
   : 0,
   : 300,
   : 1,
   : '%',
   : True,
   : True
  ,
  : 'Adjustments',
  : 'Color',
  ,
 :
  'input_name': 'Contrast',
  : 'shader_contrast_tooltip',
  : {'value': 100},
  : {
   : True,
   : 0,
   : 300,
   : 1,
   : '%',
   : True,
   : True
  ,
  : 'Adjustments',
  : 'Color',
  ,
 :
  'input_name': 'Saturation',
  : 'shader_saturation_tooltip',
  : {'value': 100},
  : {
   : True,
   : 0,
   : 300,
   : 1,
   : '%',
   : True,
   : True
  ,
  : 'Adjustments',
  : 'Color',
  ,
 :
  'input_name': 'Gamma',
  : 'shader_gamma_tooltip',
  : {'value': 100},
  : {
   : True,
   : 0,
   : 300,
   : 1,
   : '%',
   : True,
   : True
  ,
  : 'Adjustments',
  : 'Color',
  ,
 :
  'input_name': 'Indexed',
  : 'shader_indexed_tooltip',
  : False,
  : {
   : True,
   : True
  ,
  : 'Indexation',
  : 'Color',},
 :
  'input_name': 'Palette',
  : 'shader_palette_tooltip',
  : {
   : True,
   : False,
   : True
  ,
  : 'Indexation',
  : 'Color',},
 : {
  : 'Generated size',
  : 8,
  : {
   : False,
   : 1,
   : 256
   
 ,
 : {
  : 'Indexed by',
  : '',
  : {'value': 0},
  : {
   : True,
   : False,
   : [{'text': 'RGB', 'value': 0}, {'text': 'HSB', 'value': 1}, {'text': 'CIELAB', 'value': 2}],
   : True
  ,
  : 'Indexation',
  : 'Color'
 ,
 :
  'input_name': 'Match',
  : 'shader_match_tooltip',
  : {
   : True,
   : True,
   : 'shader_indexation_alert_tooltip'
  ,
  : 'Match indexation',
  : 'Color'},
 :
  'input_name': 'Shift Colors',
  : 'shader_match_shift_tooltip',
  : {'value': 0},
  : {
   : 0,
   : 8,
   : True,
   : True,
   : 1,
   : True,
   : False,
   : True
  ,
  : 'Match indexation',
  : 'Color'},
 :
  'input_name': 'Match Palette',
  : 'shader_match_palette_palette',
  : {
   : True,
   : False,
   : True
  ,
  : 'Match indexation',
  : 'Color'},
 :
  'input_name': 'Mask',
  : 'shader_mask_tooltip',
  : {
   : True,
   : True
  ,
  : 'Mask',
  : 'Filters'},












 :
  'input_name': 'Mask Palette',
  : 'Mask colors from this palette.',
  : {
   : True,
   : False,
   : True
  ,
  : 'Mask',
  : 'Filters'},
 :
  'input_name': 'Dithering',
  : 'shader_dithering_enable_tooltip',
  : {
   : True,
   : True,
   : 'shader_indexation_alert_tooltip'
  ,
  : 'Dithering',
  : 'Color'},
 :
  'input_name': 'Amount',
  : 'shader_dithering_amount_tooltip',
  : {'value': 2},
  : {
   : True,
   : 0,
   : 100,
   : True,
   : True,
   : 0.1,
   : '%',
   : False,
   : True
  ,
  : 'Dithering',
  : 'Color'},
 :
  'input_name': 'Invert',
  : 'shader_dithering_invert_tooltip',
  : {
   : True,
   : False,
   : True
  ,
  : 'Dithering',
  : 'Color'},
 :
  'input_name': 'Center',
  : 'shader_dithering_center_tooltip',
  : {'value': True},
  : {
   : True,
   : False,
   : True
  ,
  : 'Dithering',
  : 'Color'},
 :
  'input_name': 'Type',
  : 'shader_dithering_type_tooltip',
  : {'value': 0},
  : {
   : True,
   : False,
   : [{'text': 'Value', 'value': 0}, {'text': 'Indexed', 'value': 1}, {'text': 'Separated', 'value': 2}],
   : True
  ,
  : 'Dithering',
  : 'Color'},
 :
  'input_name': 'Pattern',
  : '',
  : None,
  : {
   : False,
   : True,
   : True,
   : False
  ,
  : 'Dithering',
  : 'Color'},

 :
  'input_name': 'Lines Only',
  : 'shader_lines_only_tooltip',
  : 'General',
  : {'value': False},
  : {
   : True,
   : True
  ,
  : 'Lines'},
 :
  'input_name': 'Indexed',
  : 'shader_lines_indexed_tooltip',
  : 'General',
  : {'value': True},
  : {
   : True,
   : True,
   : 'shader_indexation_alert_tooltip'
  ,
  : 'Lines'},

 :
  'input_name': 'Outline',
  : 'shader_outline_enable_tooltip',
  : 'Outline',
  : False,
  : {
   : True,
   : True
  ,
  : 'Lines'},
 :
  'input_name': 'Fill',
  : 'fill_tooltip',
  : 'Outline',
  : 'Lines',
  : {'value': False},
  : {
   : True,
   : False,
   : True,
   : [{'text': 'Color', 'value': 0}, {'text': 'Gradient', 'value': 1}]
  },
 :
  'input_name': 'Color',
  : 'shader_outline_color_tooltip',
  : {'value': Color (0, 0, 0)},
  : 'Lines',
  : {
   : True,
   : False,
   : True
  ,
  : 'Outline'},
 :
  'input_name': 'Gradient',
  : 'fill_gradient_tooltip',
  : 'Outline',
  : 'Lines',
  : {
   : False,
   : 'gradient2d',
   : ['pixel_over_gradient2d_manager'],
   : False,
   : True
  },
 :
  'input_name': 'Canvas Border',
  : 'shader_outline_screen_border_tooltip',
  : 'Outline',
  : {'value': True},
  : {
   : True,
   : False,
   : True
  ,
  : 'Lines'},
 :
  'input_name': 'Size',
  : 'shader_outline_size_tooltip',
  : {'value': 1},
  : 'Lines',
  : {
   : True,
   : False,
   : 0,
   : 4,
   : True,
   : 1,
   : 'px',
   : True
  ,
  : 'Outline'},

 :
  'input_name': 'Inline',
  : 'shader_inline_enable_tooltip',
  : 'Inline',
  : False,
  : {
   : True,
   : True
  ,
  : 'Lines'},
 :
  'input_name': 'Blend',
  : 'shader_inline_blend_tooltip',
  : 'Inline',
  : {'value': True},
  : {
   : True,
   : False,
   : True
  ,
  : 'Lines'},
 :
  'input_name': 'Canvas Border',
  : 'shader_inline_screen_border_tooltip',
  : 'Inline',
  : {'value': True},
  : {
   : True,
   : False,
   : True
  ,
  : 'Lines'},
 :
  'input_name': 'Size',
  : 'shader_inline_size_tooltip',
  : {'value': 1},
  : 'Lines',
  : {
   : True,
   : False,
   : 0,
   : 4,
   : True,
   : 1,
   : 'px',
   : True
  ,
  : 'Inline'},
 :
  'input_name': 'Fill',
  : 'fill_tooltip',
  : 'Inline',
  : 'Lines',
  : {'value': False},
  : {
   : True,
   : False,
   : True,
   : [{'text': 'Color', 'value': 0}, {'text': 'Gradient', 'value': 1}]
  },
 :
  'input_name': 'Color',
  : 'shader_inline_color_tooltip',
  : 'Lines',
  : {'value': Color (0, 0, 0)},
  : {
   : True,
   : False,
   : True
  ,
  : 'Inline'},
 :
  'input_name': 'Gradient',
  : 'fill_gradient_tooltip',
  : 'Inline',
  : 'Lines',
  : {
   : False,
   : 'gradient2d',
   : ['pixel_over_gradient2d_manager'],
   : False,
   : True
  },

 :
  'input_name': 'Line',
  : 'shader_colors_line_enable_tooltip',
  : 'Colors Line',
  : False,
  : {
   : True,
   : True
  ,
  : 'Lines'},
 :
  'input_name': 'From Color',
  : 'shader_colors_line_from_to_color_tooltip',
  : 'Colors Line',
  : {'value': Color (0, 0, 0)},
  : {
   : True,
   : False,
   : True
  ,
  : 'Lines'},
 :
  'input_name': 'To Color',
  : 'shader_colors_line_from_to_color_tooltip',
  : 'Colors Line',
  : {'value': Color (0, 0, 0)},
  : {
   : True,
   : False,
   : True
  ,
  : 'Lines'},
 :
  'input_name': 'Invert',
  : 'shader_colors_line_invert_tooltip',

  : 'Colors Line',
  : {'value': False},
  : {
   : True,
   : False,
   : True
  ,
  : 'Lines'},
 :
  'input_name': 'Fill',
  : 'fill_tooltip',

  : 'Colors Line',
  : 'Lines',
  : {'value': False},
  : {
   : True,
   : False,
   : True,
   : [{'text': 'Color', 'value': 0}, {'text': 'Gradient', 'value': 1}]
  },
 :
  'input_name': 'Line Color',
  : 'shader_colors_line_color_tooltip',
  : {'value': Color (0, 0, 0)},
  : 'Colors Line',
  : {
   : True,
   : False,
   : True
  ,

  : 'Lines'},
 :
  'input_name': 'Gradient',
  : 'fill_gradient_tooltip',

  : 'Colors Line',
  : 'Lines',
  : {
   : False,
   : 'gradient2d',
   : ['pixel_over_gradient2d_manager'],
   : False,
   : True
  },

 :
  'input_name': 'Internal Line',
  : 'shader_internal_line_depth_enable_tooltip',

  : 'Depth Line',
  : {'value': False},
  : {
   : True,
   : True,
   : 'shader_internal_line_enable_alert_tooltip'
  ,
  : 'Lines'},
 :
  'input_name': 'Invert',
  : 'shader_internal_line_invert_tooltip',

  : 'Depth Line',
  : {'value': False},
  : {
   : True,
   : True
  ,
  : 'Lines'},
 :
  'input_name': 'Threshold',
  : 'shader_internal_line_threshold_tooltip',
  : {'value': 50},
  : 'Lines',
  : {
   : True,
   : False,
   : 1,
   : 100,
   : True,
   : 1,
   : '%.',
   : True
  ,

  : 'Depth Line'},
 :
  'input_name': 'Fill',
  : 'fill_tooltip',

  : 'Depth Line',
  : 'Lines',
  : {'value': False},
  : {
   : True,
   : False,
   : True,
   : [{'text': 'Color', 'value': 0}, {'text': 'Gradient', 'value': 1}]
  },
 :
  'input_name': 'Color',
  : 'shader_internal_line_color_tooltip',
  : 'Internal Line color.',
  : 'Lines',
  : {'value': Color (1, 1, 1)},
  : {
   : True,
   : False,
   : True
  ,

  : 'Depth Line'},
 :
  'input_name': 'Gradient',
  : 'fill_gradient_tooltip',

  : 'Depth Line',
  : 'Lines',
  : {
   : False,
   : 'gradient2d',
   : ['pixel_over_gradient2d_manager'],
   : False,
   : True
  },

 :
  'input_name': 'Internal Line',
  : 'shader_internal_line_enable_tooltip',

  : 'Normal Line',
  : {'value': False},
  : {
   : True,
   : True,
   : 'shader_internal_line_enable_alert_tooltip'
  ,
  : 'Lines'},
 :
  'input_name': 'Invert',
  : 'shader_internal_line_invert_tooltip',

  : 'Normal Line',
  : {'value': False},
  : {
   : True,
   : True
  ,
  : 'Lines'},
 :
  'input_name': 'Threshold',
  : 'shader_internal_line_threshold_tooltip',
  : {'value': 30},
  : 'Lines',
  : {
   : True,
   : False,
   : 1,
   : 100,
   : True,
   : 1,
   : '%',
   : True
  ,

  : 'Normal Line'},
 :
  'input_name': 'Size',
  : 'shader_internal_line_size_tooltip',
  : {'value': 1},
  : 'Lines',
  : {
   : True,
   : False,
   : 0,
   : 4,
   : True,
   : 1,
   : 'px',
   : True
  ,

  : 'Normal Line'},
 :
  'input_name': 'Fill Outward',
  : 'fill_tooltip',

  : 'Normal Line',
  : 'Lines',
  : {'value': False},
  : {
   : True,
   : False,
   : True,
   : [{'text': 'Color', 'value': 0}, {'text': 'Gradient', 'value': 1}]
  },
 :
  'input_name': 'Color Outward',
  : 'shader_internal_line_color_outward_tooltip',
  : {'value': Color (1, 1, 1)},
  : 'Lines',
  : {
   : True,
   : False,
   : True
  ,

  : 'Normal Line'},
 :
  'input_name': 'Gradient Outward',
  : 'fill_gradient_tooltip',

  : 'Normal Line',
  : 'Lines',
  : {
   : False,
   : 'gradient2d',
   : ['pixel_over_gradient2d_manager'],
   : False,
   : True
  },
 :
  'input_name': 'Fill Inward',
  : 'fill_tooltip',

  : 'Normal Line',
  : 'Lines',
  : {'value': False},
  : {
   : True,
   : False,
   : True,
   : [{'text': 'Color', 'value': 0}, {'text': 'Gradient', 'value': 1}]
  },
 :
  'input_name': 'Color Inward',
  : 'shader_internal_line_color_inward_tooltip',
  : {'value': Color (0, 0, 0)},
  : 'Lines',
  : {
   : True,
   : False,
   : True
  ,

  : 'Normal Line'},
 :
  'input_name': 'Gradient Inward',
  : 'fill_gradient_tooltip',

  : 'Normal Line',
  : 'Lines',
  : {
   : False,
   : 'gradient2d',
   : ['pixel_over_gradient2d_manager'],
   : False,
   : True
  },
 :
  'input_name': 'Transparency',
  : 'shader_transparency_tooltip',

  : 'Opacity',
  : {'value': True},
  : {
   : True,
   : True
  ,
  : 'Color'},
 :
  'input_name': 'Hide Under',
  : 'shader_alpha_to_zero_tooltip',

  : {'value': 0},
  : {
   : True,
   : 0,
   : 100,
   : 1,
   : '% Opacity',
   : True
  ,
  : 'Opacity',
  : 'Color'},
 :
  'input_name': 'Remove Edge',
  : 'shader_polish_edge_tooltip',

  : {'value': 0},
  : {
   : True,
   : 0,
   : 4,
   : True,
   : 1,
   : 'px',
   : True
  ,
  : 'Polish',
  : 'Filters'},
 :
  'input_name': 'Remove Internal Edge',
  : 'shader_polish_internal_edge_tooltip',

  : {'value': 0},
  : {
   : True,
   : 0,
   : 4,
   : True,
   : 1,
   : 'px',
   : True
  ,
  : 'Polish',
  : 'Filters'},
 :
  'input_name': 'Denoising',
  : 'shader_denoise_tooltip',

  : 'Denoising',
  : {
   : True,
   : True
  ,
  : 'Filters'},
 :
  'input_name': 'Edge Threshold',
  : 'shader_denoise_threshold_tooltip',

  : {'value': 0.1},
  : {
   : True,
   : 0.01,
   : 1,
   : 0.01,
   : True,
   : False,
   : True
  ,
  : 'Denoising',
  : 'Filters'},
 :
  'input_name': 'Sigma Radius',
  : 'shader_denoise_sigma_tooltip',

  : {'value': 2},
  : {
   : True,
   : 1,
   : 10,
   : 0.1,
   : True,
   : False,
   : True
  ,
  : 'Denoising',
  : 'Filters'},
 :
  'input_name': 'Sigma coef.',
  : 'shader_denoise_ksigma_tooltip',

  : {'value': 2},
  : {
   : True,
   : 1,
   : 3,
   : 0.01,
   : False,
   : True
  ,
  : 'Denoising',
  : 'Filters'},
 :
  'input_name': 'Tiled mode',
  : 'effect_tiled_mode_tooltip',

  : {'value': 0},
  : {
   : True,
   : True,
   : [{'text': 'None', 'value': 0}, {'text': 'X axis', 'value': 1}, {'text': 'Y axis', 'value': 2}, {'text': 'Both axes', 'value': 3}]
  , 'collapse': 'Tiled Mode',
  : 'Effects'},
 :
  'input_name': 'Size',
  : '',

  : {'value': 16},
  : {
   : True,
   : 0,
   : 100,
   : 1,
   : 'px',
   : True,
   : True,
   : True
  , 'collapse': 'Tiled Mode',
  : 'Effects'},
 :
  'input_name': 'Opacity Drop',
  : 'effect_tiled_opacity_tooltip',

  : {'value': 25},
  : {
   : True,
   : 0,
   : 100,
   : 1,
   : '%',
   : True
  , 'collapse': 'Tiled Mode',
  : 'Effects'},
 :
  'input_name': 'Enable',
  : 'effect_wave_tooltip',

  : {'value': False},
  : {
   : True,
   : True
  ,
  : 'Water',
  : 'Effects'},
 :
  'input_name': 'Time',
  : 'effect_wave_time_tooltip',

  : {'value': 0},
  : {
   : True,
   : 0,
   : 100,
   : True,
   : 0.01,
   : '%',
   : False,
   : True
  ,
  : 'Water',
  : 'Effects'},
 :
  'input_name': 'Angle',
  : 'effect_wave_angle_tooltip',

  : {'value': 45},
  : {
   : True,
   : -360,
   : 360,
   : True,
   : True,
   : 45,
   : '°',
   : False,
   : True
  ,
  : 'Water',
  : 'Effects'},
 :
  'input_name': 'Frequency',
  : 'effect_wave_length_tooltip',

  : {'value': 1},
  : {
   : True,
   : 0,
   : 10,
   : True,
   : 1,
   : '',
   : False,
   : True
  ,
  : 'Water',
  : 'Effects'},
 :
  'input_name': 'Amplitude',
  : 'effect_wave_amplitude_tooltip',

  : {'value': 10},
  : {
   : True,
   : 0,
   : 100,
   : True,
   : 1,
   : '%',
   : False,
   : True
  ,
  : 'Water',
  : 'Effects'},
 :
  'input_name': 'Wrap',
  : 'effect_wave_wrap_tooltip',

  : {'value': False},
  : {
   : True,
   : False,
   : True
  ,
  : 'Water',
  : 'Effects'},
 :
  'input_name': 'Enable',
  : 'effect_shockwave_tooltip',

  : {'value': False},
  : {
   : True,
   : True
  ,
  : 'Shockwave',
  : 'Effects'},
 :
  'input_name': 'Position',
  : 'effect_shockwave_position_tooltip',

  : {'value': Vector2.ONE * 50},
  : {
   : True,
   : 0,
   : 100,
   : True,
   : True,
   : 0.01,
   : '%',
   : False,
   : True
  ,
  : 'Shockwave',
  : 'Effects'},
 :
  'input_name': 'Time',
  : 'effect_shockwave_time_tooltip',

  : {'value': 0},
  : {
   : True,
   : 0,
   : 100,
   : 0.01,
   : '%',
   : False,
   : True
  ,
  : 'Shockwave',
  : 'Effects'},
 :
  'input_name': 'Width',
  : 'effect_shockwave_width_tooltip',

  : {'value': 10},
  : {
   : True,
   : 0,
   : 100,
   : True,
   : 0.01,
   : '%',
   : False,
   : True
  ,
  : 'Shockwave',
  : 'Effects'},
 :
  'input_name': 'Height',
  : 'effect_shockwave_height_tooltip',

  : {'value': 10},
  : {
   : True,
   : 0,
   : 100,
   : True,
   : 0.01,
   : '%',
   : False,
   : True
  ,
  : 'Shockwave',
  : 'Effects'},
