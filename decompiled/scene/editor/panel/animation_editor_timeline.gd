class_name AnimationRuler extends Control

 var display_horizontaly: = True

 default_scale: = 200.0

 font: Font = get_theme_default_font ()
 font_size: int = get_theme_default_font_size ()

 offset: float = 0.0
 zoom: float = 1.0
 highlighted_range: Vector2 = Vector2.ZERO
 scroll_value: float = 0.0

 is_integer_value: = False

 TimeLine:
 position: float
 display_value: String
 color: Color
 thickness: = 1.0
 is_main: = True

 lines: Array [TimeLine]
 highlighted_range_computed: Vector2 = Vector2.ZERO

 main_separator_value: float
 secondary_separator_value: float

 _draw ():
 display_horizontaly:
  highlighted_range_computed.x != highlighted_range_computed.y:
   (Rect2 (Vector2 (highlighted_range_computed.x, 0), Vector2 (highlighted_range_computed.y, size.y)), Settings.theme_color_darker.get_value ())
  l in lines:
   (Vector2 (l.position, 0), Vector2 (l.position, size.y if l.is_main else size.y / 4), l.color, l.thickness)
   l.is_main:
    (font, Vector2 (l.position + 2, font.get_height () - 4), l.display_value, HORIZONTAL_ALIGNMENT_FILL, -1, font_size, l.color)
 :
  highlighted_range_computed.x != highlighted_range_computed.y:
   (Rect2 (Vector2 (0, highlighted_range_computed.x), Vector2 (size.x, highlighted_range_computed.y)), Settings.theme_color_darker.get_value ())
  l in lines:
   (Vector2 (0, l.position), Vector2 (size.x if l.is_main else size.x / 4, l.position), l.color, l.thickness)
   l.is_main:
    (font, Vector2 (2, l.position - font.get_height () + 8), l.display_value, HORIZONTAL_ALIGNMENT_FILL, -1, font_size, l.color)

 _compute_rule_lines (transform: Transform2D, basic_rule: float, is_main: = True):
 fixed_size: = size if display_horizontaly else Vector2 (size.y, size.x)
 ruler_transform: = Transform2D ().scaled (Vector2 (basic_rule, basic_rule))
 = ruler_transform.scaled ((-1 if ! display_horizontaly else 1) * Vector2.ONE)
 frame_offset: = default_scale / basic_rule
 first: = int (ceil (((transform * ruler_transform).affine_inverse () * (- Vector2.ONE * (scroll_value))).x))
 last: = int (ceil (((transform * ruler_transform).affine_inverse () * (fixed_size)).x))
 is_length_displayed: = False
 j in range (first, last):
  j_offset = j
  position: Vector2 = (transform * ruler_transform) * (Vector2 (j_offset, 0))
  val: float = ((ruler_transform) * (Vector2 (j, 0))).x / default_scale
  unit_val: float = Global.stepify_custom (val, 1, 0)
  = Global.stepify_custom (val, 0.01, 0)
  col: Color = Settings.theme_color_lighter.get_value ()
  val < highlighted_range.y and val > highlighted_range.x:
   = Settings.theme_color_text.get_value ()
  .a = 0.75 if is_main else 0.5
  is_equal_approx (val, highlighted_range.x) or is_equal_approx (val, highlighted_range.y):
   
  display_val = str (val)

  is_equal_approx (val, unit_val):
   = str (int (val))
  is_integer_value:
   = ''
  display_val != '':
   line: = TimeLine.new ()
   .position = position.x
   .display_value = display_val
   .color = col
   .is_main = is_main
   .push_back (line)

 k in [highlighted_range.x, highlighted_range.y]:
  hightlight_scaled = k * default_scale
  p_highlight: Vector2 = (transform * ruler_transform) * ((ruler_transform.affine_inverse () * (Vector2 (hightlight_scaled, 0))))
  ! is_main:
   
  line: = TimeLine.new ()
  .position = p_highlight.x
  .color = Settings.theme_color_text.get_value ()
  display_length: = str (int (k)) if Global.stepify_custom (k, 1, 0) == k else str (k)
  is_integer_value:
   = str (int (k))
  .display_value = display_length
  .thickness = 2
  .push_back (line)
  k == highlighted_range.x:
   .x = p_highlight.x
  k == highlighted_range.y:
   .y = p_highlight.x

 _compute_rules ():
 .clear ()
 = Vector2.ZERO
 default_scale == 0:
  
 z = zoom
 transform: = Transform2D ()
 .x = Vector2.ONE * z
 = transform.scaled ((-1 if ! display_horizontaly else 1) * Vector2.ONE)
 .origin = - Vector2.ONE * (scroll_value - offset)
 basic_rule: = default_scale
 secondary_rule: = default_scale
 unit_value: = basic_rule / default_scale
 is_integer_value:
  (basic_rule * z < 60):
   = basic_rule / default_scale
   int (unit_value) % 2 == 1:
    = basic_rule
   *= 2.5 if int (unit_value) % 2 == 0 else 2.0
  = basic_rule / default_scale
 :
  = default_scale * 0.1
  (basic_rule * z > 60):
   = basic_rule / default_scale
   int_unit_value = int (unit_value * step_decimals (unit_value) * 10)
   int_unit_value % 2 == 1:
    = basic_rule
   /= 2.0 if int_unit_value % 2 == 0 else 2.5
  (basic_rule * z < 60):
   = basic_rule / default_scale
   int_unit_value = int (unit_value * step_decimals (unit_value) * 10)
   int_unit_value % 2 == 1:
    = basic_rule
   *= 2.5 if int_unit_value % 2 == 0 else 2.0
  = max (basic_rule, 2)
  = basic_rule / default_scale
 = unit_value
 = secondary_rule / default_scale
 (transform, secondary_rule, False)
 (transform, basic_rule)

 update_rule ():
 ()
 ()