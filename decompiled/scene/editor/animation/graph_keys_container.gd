extends MarginContainer

 height_origin: float
 v_lines: Array [AnimationRuler.TimeLine]

 _draw () -> void:
 (Vector2 (0, height_origin), Vector2 (size.x, height_origin), Settings.theme_color_lighter.get_value (), 2)
 l in v_lines:
  l.is_main:
   c = Settings.theme_color_light.get_value ()
   .a = 0.5
   pos = l.position
   (Vector2 (0, pos), Vector2 (size.x, pos), c, l.thickness)