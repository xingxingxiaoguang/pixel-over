extends Control

 h_scrollbar_value: = 0.0
 h_lines: Array [AnimationRuler.TimeLine]
 highlighted_range_computed: Vector2

 _draw () -> void:
 highlighted_range_computed.x != highlighted_range_computed.y:
  (Rect2 (Vector2 (highlighted_range_computed.x + h_scrollbar_value, 0), Vector2 (highlighted_range_computed.y + h_scrollbar_value, size.y)), Settings.theme_color_darker.get_value ())
 l in h_lines:
  l.is_main:
   c = Settings.theme_color_light.get_value ()
   .a = 0.5
   pos = l.position + h_scrollbar_value
   (Vector2 (pos, 0), Vector2 (pos, size.y), c, l.thickness)