class_name EditorInputCurve2d extends EditorInputCurve

 var keys_sub_bg = $'%keys_sub_bg'

 _ready ():
 ._ready ()
 .hide ()
 .get_parent ().connect ('draw', Callable (self, '_draw_curve').bind (icon.get_parent (), 3))
 .connect ('draw', Callable (self, '_draw_curve').bind (keys_sub_bg))

 _update_icons ():
 .get_parent ().queue_redraw ()
 .queue_redraw ()


 
 input_data:
  ! input_data.icon_texture:
   ._generate_texture ()
  (input_data.icon_texture)
  .texture = input_data.icon_texture

 _update_hud_selected ():
 ._update_hud_selected ()
 ()

 min_val: = INF
 max_val: = - INF
 _draw_curve (node: Control, margin: = 8):
 ! _get_value ():
  
 for_icon = margin < 4
 line: = []
 colors: = []
 height = node.size.y - 2 * margin
 = INF
 = - INF
 k in range (0, node.size.x + 2, 2):
  pos: = float (k) / node.size.x
  new_val: float = _get_value ().sample (pos)
  ! for_icon and _get_value ().get_index (pos) == key_selected:
   .push_back (Settings.theme_color_primary.get_value ())
  :
   .push_back (Settings.theme_color_text.get_value ())
  new_val < min_val:
   = new_val
  new_val > max_val:
   = new_val

  .push_back (Vector2 (k, new_val))
 k in line.size ():
  [k].y = margin + (_get_proportional_value (line [k].y, False, ! for_icon) * height)
 zeroy: float = margin + (_get_proportional_value (0, False, ! for_icon) * height)
 .draw_line (Vector2 (0, zeroy), Vector2 (node.size.x, zeroy), Settings.theme_color_normal.get_value () if for_icon else Settings.theme_color_dark.get_value ())

 .draw_polyline_colors (line, colors)


 _get_proportional_value (val, invert: = False, static_pos: = False):
 vmin: float = max (1, max_val if ! static_pos else _get_value ().get_max_value ())
 vmax: float = min (-1, min_val if ! static_pos else _get_value ().get_min_value ())
 invert:
  p = val * (vmax - vmin) + vmin
  p
 p = (val - vmin) / (vmax - vmin)
 p

 _move_key (offset: Vector2) -> bool:





 margin: = 8
 val = offset.y - (margin)
 /= (keys_sub_bg.size.y - 2 * margin)
 = clamp (val, 0, 1)
 = _get_proportional_value (val, True, True)
 .input_data.request_set_value (val)
 super._move_key (offset)

 _update_key_pos (key, idx):
 .get_node ('color_rect').hide ()
 ! _get_value ():
  
 ._update_key_pos (key, idx)
 margin: = 8
 val = _get_proportional_value (_get_value ().get_point_value (idx), False, True)
 .position.y = val * (keys_sub_bg.size.y - 2 * margin) + (margin - 14)


 _po_theme_changed ():
 ()
 keys_sub_bg:
  .color = Settings.theme_color_darkest.get_value ()