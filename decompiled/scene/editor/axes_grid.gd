extends ColorRect


 var canvas_cont_path: NodePath
 var canvas_cont = get_node (canvas_cont_path)


 var scroll_cont_path: NodePath
 var scroll_cont = get_node (scroll_cont_path)

 origin_offset: Vector2
 unprojected_axes: Dictionary
 canvas_rect: Rect2
 mode_2d: bool = True
 show_canvas: bool = False
 auto_crop: bool = True


 view = None


 _ready ():
 .connect ('draw', Callable (self, '_update_origin'))
 .connect ('draw', Callable (self, '_update_origin'))
 .connect ('po_theme_changed', Callable (self, '_resized'))
 ()

 _resized ():
 .set_shader_parameter ('texture_size', Settings.interface_scale.get_value () / 100.0)

 _update_origin ():
 .set_shader_parameter ('mode_2d', mode_2d)
 (unprojected_axes.has ('x')):
  .set_shader_parameter ('unprojected_origin', unprojected_axes.origin)
  .set_shader_parameter ('unprojected_x', unprojected_axes.x)
  .set_shader_parameter ('unprojected_y', unprojected_axes.y)
  .set_shader_parameter ('unprojected_z', unprojected_axes.z)
 .set_shader_parameter ('canvas_cont_pos', canvas_cont.global_position)
 view != None:

  .set_shader_parameter ('origin', view.origin)
  .set_shader_parameter ('use_view', True)
  .set_shader_parameter ('view_rotation', view.get_rotation ())
  .set_shader_parameter ('view_zoom', view.get_scale ().x)
 :
  .set_shader_parameter ('origin', origin_offset)
  .set_shader_parameter ('use_view', False)
  .set_shader_parameter ('view_rotation', 0.0)
  .set_shader_parameter ('view_zoom', 1.0)
 .set_shader_parameter ('canvas_pos', canvas_rect.position)
 .set_shader_parameter ('canvas_end', canvas_rect.end)
 .set_shader_parameter ('show_canvas', show_canvas and ! auto_crop)