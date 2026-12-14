class_name PixelOverShaderLayer extends Node2D

 layer_size_changed ()
 layer_viewports_updated ()
 clipping_mask_updated ()
 viewport_textures_updated ()

 var viewport: SubViewport = get_node ('viewport')

 var viewport_filtered: SubViewport = get_node ('viewport_filtered')
 var sprite_filter: = get_node ('viewport_filtered/sprite_filter')

 var viewport_indexed: SubViewport = get_node ('viewport_indexed')
 var sprite_indexed: = get_node ('viewport_indexed/sprite_indexed')

 var viewport_adjusted: SubViewport = get_node ('viewport_adjusted')
 var sprite_adjust: = get_node ('viewport_adjusted/sprite_adjust')

 var viewport_buffer_filtered: SubViewport = get_node ('viewport_buffer_filtered')
 var sprite_buffer_filter: = get_node ('viewport_buffer_filtered/sprite_buffer_filter')
 var viewport_buffer: SubViewport = get_node ('viewport_buffer')
 var viewport_buffer_indexed: SubViewport = get_node ('viewport_buffer_indexed')
 var sprite_buffer_index: = get_node ('viewport_buffer_indexed/sprite_buffer_index')

 var viewport_depth_buffer_filtered: SubViewport = get_node ('viewport_depth_buffer_filtered')
 var sprite_depth_buffer_filter: = get_node ('viewport_depth_buffer_filtered/sprite_depth_buffer_filter')
 var viewport_depth_buffer: SubViewport = get_node ('viewport_depth_buffer')
 var viewport_depth_buffer_indexed: SubViewport = get_node ('viewport_depth_buffer_indexed')
 var sprite_depth_buffer_index: = get_node ('viewport_depth_buffer_indexed/sprite_depth_buffer_index')

 var viewport_clipping_mask: = $viewport_clipping_mask

 var layer_position: = $'%position'

 var cameras_2d: Array [Camera2D] = [% camera_2d, % camera_2d_clipping_mask, % camera_2d_normal_buffer, % camera_2d_depth_buffer]

 var sprite_result: = get_node ('sprite_result')

 main_layer: PixelOverShaderLayer = self

 activated: = True: set = set_activated
 viewport_refreshing: = 0
 must_update_viewport_pass: = -1
 var skip_effects: = False
 var enable_shaders: = True

 draw_circles = []


 view_transform = None

 set_main_layer (new_main_layer: PixelOverShaderLayer):
 = new_main_layer

 get_views_texture () -> Dictionary [int, Texture]:
 is_disabled = skip_effects or ! enable_shaders
 normal_buffer = viewport_buffer if is_disabled else viewport_buffer_indexed
 depth_buffer = viewport_depth_buffer if is_disabled else viewport_depth_buffer_indexed
 {Global.View.NO_EFFECTS: viewport.get_texture (), Global.View.PREVIEW: sprite_result.texture,
 .View.NORMAL_BUFFER: normal_buffer.get_texture (), Global.View.DEPTH_BUFFER: depth_buffer.get_texture (),
 .View.DEPTH_BUFFER_NO_EFFECTS: viewport_depth_buffer.get_texture ()}

 get_canvas_position () -> Vector2:
 ! sprite_result:
  Vector2.ZERO
 sprite_result.offset

 _draw ():
 col = Color.RED
 k in draw_circles.size ():
  .h -= float (k) / draw_circles.size ()
  value = draw_circles [k]
  value is Vector2:
   (value - get_canvas_position (), 2, col)
  value is Transform2D:
   .origin -= get_canvas_position ()
   (value)
   size: = Vector2 (20, 40)
   (Rect2 (- size / 2, size), col, False, 2)


 get_edges () -> PackedVector2Array:
 PackedVector2Array ([])

 set_activated (new_activated: bool):
 = new_activated
 ()

 _ready ():
 ('pixel_over_layer')
 ()
 tmp: Vector3 = Settings.canvas_max_size.value
 (Vector2 (tmp.x, tmp.y))

 s_filter in [sprite_filter, sprite_buffer_filter, sprite_depth_buffer_filter]:
  .material.set_shader_parameter ('clipping_mask_vp', viewport_clipping_mask.get_texture ())


 ().child_entered_tree.connect (update_all_viewports.unbind (1))
 ().child_exiting_tree.connect (update_all_viewports.unbind (1))
 ()

 sync_vp_worlds ():
 vp: SubViewport in [viewport_buffer, viewport_depth_buffer, viewport_clipping_mask]:
  .world_3d = viewport.world_3d
  .world_2d = viewport.world_2d

 view_transform != None:
  ()



 set_view_transform (xform) -> bool:
 xform == None and view_transform == None:
  False
 xform != None and view_transform != None and xform == view_transform:
  False
 = xform
 ()
 ()
 ()
 True

 _apply_view_transform ():
 camera: Camera2D in cameras_2d:
  view_transform == None:

   .enabled = True
  :

   .enabled = False
   vp: = camera.get_parent () as SubViewport

   vp.is_inside_tree ():
    .canvas_transform = view_transform

 _notification (what):
 what == NOTIFICATION_POST_ENTER_TREE and view_transform != None:
  ()

 get_view_transform () -> Transform2D:
 view_transform != None:
  view_transform
 get_raw_view_transform ()

 has_view_transform () -> bool:
 view_transform != None


 get_raw_view_transform () -> Transform2D:
 Transform2D (0, - sprite_result.offset)


 set_parent_view_compensation (xform: Transform2D) -> void:
 sprite_result.transform != xform:
  .transform = xform

 _init_textures ():
 is_disabled = skip_effects or ! enable_shaders
 normal_buffer = viewport_buffer if is_disabled else viewport_buffer_indexed
 depth_buffer = viewport_depth_buffer if is_disabled else viewport_depth_buffer_indexed
 result = viewport if is_disabled else viewport_indexed

 .texture = viewport.get_texture ()
 .texture = viewport.get_texture ()
 .texture = viewport_filtered.get_texture ()
 .texture = result.get_texture ()
 .texture = viewport_buffer.get_texture ()
 .texture = viewport_depth_buffer.get_texture ()
 .texture = viewport_buffer_filtered.get_texture ()
 .texture = viewport_depth_buffer_filtered.get_texture ()

 .material.set_shader_parameter ('is_disabled', is_disabled)
 .material.set_shader_parameter ('vp', viewport.get_texture ())
 .material.set_shader_parameter ('vp_normal_buffer', normal_buffer.get_texture ())
 .material.set_shader_parameter ('vp_depth_buffer', depth_buffer.get_texture ())
 .material.set_shader_parameter ('viewport_depth_buffer', viewport_depth_buffer.get_texture ())

 .material.set_shader_parameter ('viewport_buffer', normal_buffer.get_texture ())
 .material.set_shader_parameter ('viewport_depth_buffer', depth_buffer.get_texture ())

 .material.set_shader_parameter ('viewport_depth_buffer', viewport_depth_buffer.get_texture ())
 .material.set_shader_parameter ('viewport_depth_buffer', viewport_depth_buffer.get_texture ())
 .material.set_shader_parameter ('viewport_depth_buffer', viewport_depth_buffer.get_texture ())
 .material.set_shader_parameter ('viewport_depth_buffer', viewport_depth_buffer.get_texture ())
 .emit ()

 set_shader_modulate_color (color: Color):
 .material.set_shader_parameter ('modulate', color)
 .material.set_shader_parameter ('modulate', color)
 ()

 set_shader_hue_shift (value: float):
 .material.set_shader_parameter ('hue_amount', value)
 .material.set_shader_parameter ('hue_amount', value)
 ()

 set_shader_brightness (value: float):
 .material.set_shader_parameter ('bright_amount', value)
 .material.set_shader_parameter ('bright_amount', value)
 ()

 set_shader_saturation (value: float):
 .material.set_shader_parameter ('saturation_amount', value)
 .material.set_shader_parameter ('saturation_amount', value)
 ()

 set_shader_contrast (value: float):
 .material.set_shader_parameter ('contrast_amount', value)
 .material.set_shader_parameter ('contrast_amount', value)
 ()

 set_shader_gamma (value: float):
 .material.set_shader_parameter ('gamma_amount', value)
 .material.set_shader_parameter ('gamma_amount', value)
 ()

 set_shader_indexed (value: bool):
 .material.set_shader_parameter ('enable_palette', value)
 .material.set_shader_parameter ('enable_palette', value)
 ()
 set_shader_palette (value):
 .material.set_shader_parameter ('palette', value)
 .material.set_shader_parameter ('palette', value)
 ()

 set_shader_indexation_type (value):
 .material.set_shader_parameter ('indexation_type', value)
 ()

 set_shader_match (value: bool):
 .material.set_shader_parameter ('enable_match', value)
 .material.set_shader_parameter ('enable_match', value)

 ()
 set_shader_match_palette (value):
 .material.set_shader_parameter ('palette_match', value)
 .material.set_shader_parameter ('palette_match', value)

 ()

 set_shader_match_shift (value):
 .material.set_shader_parameter ('match_shift', value)
 .material.set_shader_parameter ('match_shift', value)

 ()

 set_shader_mask (value: bool):
 .material.set_shader_parameter ('enable_mask', value)
 .material.set_shader_parameter ('enable_mask', value)

 ()
 set_shader_mask_for (value: Dictionary):
 .material.set_shader_parameter ('mask_only_outline', value.get ('Outline', False))
 .material.set_shader_parameter ('mask_only_inline', value.get ('Inline', False))

 .material.set_shader_parameter ('mask_only_outline', value.get ('Outline', False))
 .material.set_shader_parameter ('mask_only_inline', value.get ('Inline', False))

 ()
 set_shader_mask_palette (value):
 .material.set_shader_parameter ('palette_mask', value)
 .material.set_shader_parameter ('palette_mask', value)
 ()

 set_shader_dithering_enable (value: bool):

 .material.set_shader_parameter ('enable_dithering', value)
 ()
 set_shader_dithering_amount (value: float):
 .material.set_shader_parameter ('dithering_amount', value)
 .material.set_shader_parameter ('dithering_amount', value)
 ()
 set_shader_dithering_invert (value):
 .material.set_shader_parameter ('invert_dithering', value)
 .material.set_shader_parameter ('invert_dithering', value)
 ()

 set_shader_dithering_center (value):
 .material.set_shader_parameter ('center_dithering', value)
 .material.set_shader_parameter ('center_dithering', value)
 ()

 set_shader_dithering_pattern (value):
 .material.set_shader_parameter ('dithering_pattern', value)
 ()

 set_shader_lines_only (value: bool):
 .material.set_shader_parameter ('lines_only', value)
 (3)
 set_shader_lines_indexed (value: bool):
 .material.set_shader_parameter ('lines_indexed', value)
 (3)

 set_shader_outline_enable (value: bool):
 .material.set_shader_parameter ('enable_outline', value)
 (3)

 set_shader_outline_size (value: float):
 .material.set_shader_parameter ('outline_width', value)
 (3)

 set_shader_outline_color (value: Color):
 .material.set_shader_parameter ('outline_color', value)
 (3)

 set_shader_outline_screen_border (value: bool):
 .material.set_shader_parameter ('outline_screen_border', value)
 (3)

 set_shader_outline_fill (value):
 .material.set_shader_parameter ('outline_fill', value)
 (3)

 outline_gradient2d

 set_shader_outline_gradient2d (value):
 = value
 value is PixelOverGradient2DManager:
  (value, 'outline')
 :
  .material.set_shader_parameter ('outline_gradient_texture', None)
 (3)


 set_shader_inline_enable (value: bool):
 .material.set_shader_parameter ('enable_inline', value)
 (3)
 set_shader_inline_blend (value: bool):
 .material.set_shader_parameter ('inline_blend', value)
 (3)
 set_shader_inline_screen_border (value: bool):
 .material.set_shader_parameter ('inline_screen_border', value)
 (3)
 set_shader_inline_size (value: float):
 .material.set_shader_parameter ('inline_width', value)
 (3)

 set_shader_inline_color (value: Color):
 .material.set_shader_parameter ('inline_color', value)
 (3)

 inline_gradient2d

 set_shader_inline_fill (value):
 .material.set_shader_parameter ('inline_fill', value)
 (3)

 set_shader_inline_gradient2d (value):
 = value
 value is PixelOverGradient2DManager:
  (value, 'inline')
 :
  .material.set_shader_parameter ('inline_gradient_texture', None)
 (3)


 set_shader_colors_line_enable (value: bool):
 .material.set_shader_parameter ('enable_colors_line', value)
 (3)

 set_shader_colors_line_invert (value: bool):
 .material.set_shader_parameter ('colors_line_invert', value)
 (3)

 set_shader_colors_line_to_color (value: Color):
 .material.set_shader_parameter ('colors_line_to_color', value)
 (3)
 set_shader_colors_line_from_color (value: Color):
 .material.set_shader_parameter ('colors_line_from_color', value)
 (3)
 set_shader_colors_line_color (value: Color):
 .material.set_shader_parameter ('colors_line_color', value)
 (3)

 set_shader_colors_line_fill (value):
 .material.set_shader_parameter ('colors_line_fill', value)
 (3)

 colors_line_gradient2d

 set_shader_colors_line_gradient2d (value):
 = value
 value is PixelOverGradient2DManager:
  (value, 'colors_line')
 :
  .material.set_shader_parameter ('colors_line_gradient_texture', None)
 (3)


 set_shader_internal_line_enable (value: bool):
 .material.set_shader_parameter ('normal_line_enable', value)
 (3)
 set_shader_internal_line_invert (value: bool):
 .material.set_shader_parameter ('normal_line_invert', value)
 (3)

 set_shader_internal_line_size (value: float):
 .material.set_shader_parameter ('normal_line_width', value)
 (3)
 set_shader_internal_line_threshold (value: float):
 .material.set_shader_parameter ('normal_line_threshold', value / 100.0)
 (3)
 set_shader_internal_line_color (value: Color):
 .material.set_shader_parameter ('normal_line_color', value)
 (3)
 set_shader_internal_line_color_secondary (value: Color):
 .material.set_shader_parameter ('normal_line_secondary_color', value)
 (3)

 set_shader_internal_line_fill (value):
 .material.set_shader_parameter ('normal_line_fill', value)
 (3)

 internal_line_gradient2d

 set_shader_internal_line_gradient2d (value):
 = value
 value is PixelOverGradient2DManager:
  (value, 'normal_line')
 :
  .material.set_shader_parameter ('normal_line_gradient_texture', None)
 (3)

 set_shader_internal_line_fill_secondary (value):
 .material.set_shader_parameter ('normal_line_secondary_fill', value)
 (3)

 internal_line_gradient2d_secondary

 set_shader_internal_line_gradient2d_secondary (value):
 = value
 value is PixelOverGradient2DManager:
  (value, 'normal_line_secondary')
 :
  .material.set_shader_parameter ('normal_line_secondary_gradient_texture', None)
 (3)



 set_shader_internal_line_depth_enable (value: bool):
 .material.set_shader_parameter ('depth_line_enable', value)
 (3)
 set_shader_internal_line_depth_invert (value: bool):
 .material.set_shader_parameter ('depth_line_invert', value)
 (3)

 set_shader_internal_line_depth_threshold (value: float):
 .material.set_shader_parameter ('depth_line_threshold', value / 100.0)
 (3)
 set_shader_internal_line_depth_color (value: Color):
 .material.set_shader_parameter ('depth_line_color', value)
 (3)

 set_shader_internal_line_depth_fill (value):
 .material.set_shader_parameter ('depth_line_fill', value)
 (3)

 internal_line_depth_gradient2d

 set_shader_internal_line_depth_gradient2d (value):
 = value
 value is PixelOverGradient2DManager:
  (value, 'depth_line')
 :
  .material.set_shader_parameter ('depth_line_gradient_texture', None)
 (3)

 update_shader_sub_layers (sub_layers: Dictionary [int, Array]):
 sprite in [sprite_filter, sprite_buffer_filter, sprite_depth_buffer_filter, sprite_result, sprite_adjust]:
  .material.set_shader_parameter ('sub_layer_count', sub_layers [Global.View.PREVIEW].size ())
  .material.set_shader_parameter ('sub_layers_depth', sub_layers [Global.View.DEPTH_BUFFER])

 .material.set_shader_parameter ('sub_layers', sub_layers [Global.View.PREVIEW])
 .material.set_shader_parameter ('sub_layers', sub_layers [Global.View.PREVIEW])
 .material.set_shader_parameter ('sub_layers', sub_layers [Global.View.NORMAL_BUFFER])
 .material.set_shader_parameter ('sub_layers', sub_layers [Global.View.DEPTH_BUFFER])
 .material.set_shader_parameter ('sub_layers', sub_layers [Global.View.PREVIEW])
 .material.set_shader_parameter ('sub_layers_no_effects', sub_layers [Global.View.NO_EFFECTS])
 .material.set_shader_parameter ('sub_layers_normal', sub_layers [Global.View.NORMAL_BUFFER])

 ()

 set_shader_transparency (value: bool):
 .material.set_shader_parameter ('semi_opacity', value)
 .material.set_shader_parameter ('semi_opacity', value)
 .material.set_shader_parameter ('semi_opacity', value)
 ()
 set_shader_alpha_to_zero (value: float):
 .material.set_shader_parameter ('alphatozero', value)
 .material.set_shader_parameter ('alphatozero', value)
 .material.set_shader_parameter ('alphatozero', value)
 ()
 set_shader_polish_edge (value: int):
 .material.set_shader_parameter ('remove_edges', value)
 .material.set_shader_parameter ('remove_edges', value)
 .material.set_shader_parameter ('remove_edges', value)

 ()

 set_shader_polish_internal_edge (value: int):
 .material.set_shader_parameter ('remove_internal_edges', value)
 .material.set_shader_parameter ('remove_internal_edges', value)
 .material.set_shader_parameter ('remove_internal_edges', value)

 ()

 set_shader_denoise (value: bool):
 .material.set_shader_parameter ('denoise', value)
 .material.set_shader_parameter ('denoise', value)
 .material.set_shader_parameter ('denoise', value)
 ()
 set_shader_denoise_threshold (value: float):
 .material.set_shader_parameter ('denoise_threshold', value)
 .material.set_shader_parameter ('denoise_threshold', value)
 .material.set_shader_parameter ('denoise_threshold', value)
 ()
 set_shader_denoise_sigma (value: float):
 .material.set_shader_parameter ('denoise_sigma', value)
 .material.set_shader_parameter ('denoise_sigma', value)
 .material.set_shader_parameter ('denoise_sigma', value)
 ()
 set_shader_denoise_ksigma (value: float):
 .material.set_shader_parameter ('denoise_ksigma', value)
 .material.set_shader_parameter ('denoise_ksigma', value)
 .material.set_shader_parameter ('denoise_ksigma', value)
 ()

 set_effect_tiled_mode (value: int):
 sprite_filter and is_instance_valid (sprite_filter):
  .material.set_shader_parameter ('tiled_mode', value)
  .material.set_shader_parameter ('tiled_mode', value)
  .material.set_shader_parameter ('tiled_mode', value)
  .material.set_shader_parameter ('tiled_mode', value)
  ()

 set_effect_tiled_size (value):
 sprite_filter and is_instance_valid (sprite_filter):
  .material.set_shader_parameter ('tile_size', value)
  .material.set_shader_parameter ('tile_size', value)
  .material.set_shader_parameter ('tile_size', value)
  .material.set_shader_parameter ('tile_size', value)
  ()

 set_effect_tiled_opacity (value: float):
 sprite_filter and is_instance_valid (sprite_filter):
  .material.set_shader_parameter ('tile_opacity', value / 100.0)
  .material.set_shader_parameter ('tile_opacity', value / 100.0)
  .material.set_shader_parameter ('tile_opacity', value / 100.0)
  .material.set_shader_parameter ('tile_opacity', value / 100.0)
  ()

 set_effect_wave_time (value: float):
 sprite_filter and is_instance_valid (sprite_filter):
  .material.set_shader_parameter ('wave_time', value)
  .material.set_shader_parameter ('wave_time', value)
  .material.set_shader_parameter ('wave_time', value)
  ()

 set_effect_wave_length (value: float):
 sprite_filter and is_instance_valid (sprite_filter):
  .material.set_shader_parameter ('wave_frequency', value)
  .material.set_shader_parameter ('wave_frequency', value)
  .material.set_shader_parameter ('wave_frequency', value)
  ()

 set_effect_wave_amplitude (value: float):
 sprite_filter and is_instance_valid (sprite_filter):
  .material.set_shader_parameter ('wave_amplitude', value)
  .material.set_shader_parameter ('wave_amplitude', value)
  .material.set_shader_parameter ('wave_amplitude', value)
  ()

 set_effect_wave_angle (value: float):
 sprite_filter and is_instance_valid (sprite_filter):
  .material.set_shader_parameter ('wave_angle', value)
  .material.set_shader_parameter ('wave_angle', value)
  .material.set_shader_parameter ('wave_angle', value)
  ()

 set_effect_wave_wrap (value: bool):
 sprite_filter:
  .material.set_shader_parameter ('wave_wrap', value)
  .material.set_shader_parameter ('wave_wrap', value)
  .material.set_shader_parameter ('wave_wrap', value)
  ()

 set_effect_wave (value: bool):
 .material.set_shader_parameter ('wave', value)
 .material.set_shader_parameter ('wave', value)
 .material.set_shader_parameter ('wave', value)
 ()

 set_effect_shockwave_time (value: float):
 .material.set_shader_parameter ('shockwave_time', value)
 .material.set_shader_parameter ('shockwave_time', value)
 .material.set_shader_parameter ('shockwave_time', value)
 ()

 set_effect_shockwave_width (value: float):
 .material.set_shader_parameter ('shockwave_size', value)
 .material.set_shader_parameter ('shockwave_size', value)
 .material.set_shader_parameter ('shockwave_size', value)
 ()

 set_effect_shockwave_height (value: float):
 .material.set_shader_parameter ('shockwave_amplitude', value)
 .material.set_shader_parameter ('shockwave_amplitude', value)
 .material.set_shader_parameter ('shockwave_amplitude', value)
 ()

 set_effect_shockwave_position (value: Vector2):
 .material.set_shader_parameter ('shockwave_pos', value)
 .material.set_shader_parameter ('shockwave_pos', value)
 .material.set_shader_parameter ('shockwave_pos', value)
 ()

 set_effect_shockwave (value: bool):
 .material.set_shader_parameter ('shockwave', value)
 .material.set_shader_parameter ('shockwave', value)
 .material.set_shader_parameter ('shockwave', value)
 ()

 set_view (value: bool, pos: float, left: int, right: int):
 tmp = skip_effects
 = left == 0 and (right == 0 or ! value)
 .material.set_shader_parameter ('compare', value)
 .material.set_shader_parameter ('position', pos)
 .material.set_shader_parameter ('left', left)
 .material.set_shader_parameter ('right', right)
 tmp and ! skip_effects:
  ()

 set_canvas_max_size (new_size: Vector2):
 .size = new_size
 .size = new_size
 .size = new_size
 .size = new_size
 .size = new_size
 .size = new_size
 .size = new_size
 .size = new_size
 .size = new_size
 .size = new_size
 .size = new_size
 .region_rect.size = new_size
 .region_rect.size = new_size
 .region_rect.size = new_size
 .region_rect.size = new_size
 .region_rect.size = new_size
 .region_rect.size = new_size
 .region_rect.size = new_size
 .region_rect.size = new_size
 ()

 set_position (new_pos: Vector2):

 .offset = new_pos
 camera: Camera2D in cameras_2d:
  .offset = new_pos
 '%draw'.offset = new_pos
 ()

 set_canvas_position (new_pos: Vector2):
 .material.set_shader_parameter ('canvas_pos', new_pos)
 .material.set_shader_parameter ('canvas_pos', new_pos)
 .material.set_shader_parameter ('canvas_pos', new_pos)
 .material.set_shader_parameter ('canvas_pos', new_pos)
 ()

 get_children_recursive (nodes = layer_position.get_children ()):
 all_children: = []
 n in nodes:
  n is Node2D:
   .push_back (n)
   n.get_child_count () > 0:
    += get_children_recursive (n.get_children ())
 all_children

 _update_viewport (vp: SubViewport):
 .render_target_update_mode = SubViewport.UPDATE_ONCE

 update_filtered_indexed_viewports ():
 (1)

 update_indexed_viewports ():
 (2)

 update_all_viewports ():
 (0)

 update_viewport_pass (viewport_pass: int):
 viewport_pass < must_update_viewport_pass or must_update_viewport_pass < 0:
  = viewport_pass

 _apply_update_viewports ():
 defer = True
 is_disabled = skip_effects or ! enable_shaders
 must_update_viewport_pass < 0:
  
 ! activated:
  
 ! is_visible_in_tree ():
  
 += 1
 must_update_viewport_pass == 0:
  (viewport)
  (viewport_buffer)
  (viewport_depth_buffer)
  ! is_disabled:
   s_filter in [sprite_filter, sprite_buffer_filter, sprite_depth_buffer_filter]:
    .material.set_shader_parameter ('has_clipping_mask', False)
   c in _layer_position ().get_children ():
    c is PixelOverShaderLayer:
     c.sprite_result.material.get_shader_parameter ('clipping_mask'):
      s_filter in [sprite_filter, sprite_buffer_filter, sprite_depth_buffer_filter]:
       .material.set_shader_parameter ('has_clipping_mask', True)
   (viewport_clipping_mask)
  defer:
   RenderingServer.frame_post_draw
  :
   .force_draw (False)
 must_update_viewport_pass <= 1:
  (viewport_adjusted)
  ! is_disabled:
   (viewport_buffer_filtered)
   (viewport_depth_buffer_filtered)
   (viewport_filtered)
   defer:
    RenderingServer.frame_post_draw
   :
    .force_draw (False)
  :
   defer:
    RenderingServer.frame_post_draw
   :
    .force_draw (False)
 ! is_disabled:
  must_update_viewport_pass <= 2:
   (viewport_buffer_indexed)
   (viewport_depth_buffer_indexed)
   sprite_indexed.material.get_shader_parameter ('normal_line_enable') or sprite_indexed.material.get_shader_parameter ('depth_line_enable'):
    defer:
     RenderingServer.frame_post_draw
    :
     .force_draw (False)
  must_update_viewport_pass <= 3:
   (viewport_indexed)
   defer:
    RenderingServer.frame_post_draw
   :
    .force_draw (False)
 -= 1
 .emit ()


 get_texture_before_effects () -> Texture2D:
 viewport.get_texture ()

 set_opacity (value: float):

 .material.set_shader_parameter ('opacity', value)

 set_visible (value: bool):
 .visible = value
 .emit ()
 .emit ()

 _layer_position ():
 layer_position

 _process (delta):
 must_update_viewport_pass >= 0:
  ()
  = -1

 _update_gradients ():
 (inline_gradient2d, 'inline')
 (outline_gradient2d, 'outline')
 (colors_line_gradient2d, 'colors_line')
 (internal_line_depth_gradient2d, 'depth_line')
 (internal_line_gradient2d, 'normal_line')
 (internal_line_gradient2d_secondary, 'normal_line_secondary')
 _update_gradient (value, type: String):
 value is PixelOverGradient2DManager and value.input_gradient2d_length.value:
  .material.set_shader_parameter (type + '_gradient_texture', value.input_fill_gradient.get_texture ())
  .material.set_shader_parameter (type + '_gradient_type', value.input_fill_gradient_type.value)
  .material.set_shader_parameter (type + '_gradient_repeat', value.input_fill_gradient_repeat.value)

  .material.set_shader_parameter (type + '_gradient_length', value.input_gradient2d_length.value / viewport.size.x)

  tmp
  view_transform != None:
   = view_transform * global_transform.affine_inverse () * (value.get_global_transform ())
  :
   = global_transform.affine_inverse () * (value.get_global_transform ())
   .origin -= sprite_result.offset
  .origin /= Vector2 (viewport.size)

  .material.set_shader_parameter (type + '_gradient_transform_x', tmp.x)
  .material.set_shader_parameter (type + '_gradient_transform_y', tmp.y)
  .material.set_shader_parameter (type + '_gradient_transform_origin', tmp.origin)