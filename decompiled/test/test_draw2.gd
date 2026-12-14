extends CanvasItem

 points: = []
 drawing: = False
 num_points: = 20

 _input (event):
 event is InputEventMouseButton:
  event.button_index == MOUSE_BUTTON_LEFT:
   event.pressed:
    .clear ()
    .append (event.position)
    = True
   :
    = False
 event is InputEventMouseMotion and drawing:
  .append (event.position)

 cubic_bezier (P0: Vector2, P1: Vector2, P2: Vector2, P3: Vector2, num_points: int) -> PackedVector2Array:
 bezier_points: = PackedVector2Array ()
 i in range (num_points + 1):
  t: = float (i) / num_points
  x: = pow (1 - t, 3) * P0.x + 3 * pow (1 - t, 2) * t * P1.x + 3 * (1 - t) * pow (t, 2) * P2.x + pow (t, 3) * P3.x
  y: = pow (1 - t, 3) * P0.y + 3 * pow (1 - t, 2) * t * P1.y + 3 * (1 - t) * pow (t, 2) * P2.y + pow (t, 3) * P3.y
  .append (Vector2 (x, y))
 bezier_points

 _draw ():
 points.size () < 4:
  

 i in range (0, points.size () - 3, 3):
  bezier_points = cubic_bezier (points [i], points [i + 1], points [i + 2], points [i + 3], num_points)
  j in range (bezier_points.size () - 1):
   (bezier_points [j], bezier_points [j + 1], Color (1, 1, 1), 2)

 p in points:

  half_texture_size = texture.get_size () / 2
  draw_rect = Rect2 (p - half_texture_size, texture.get_size ())


  clipped_draw_area = draw_area.intersection (draw_rect)


  texture_offset = clipped_draw_area.position - draw_rect.position
  clipped_texture_region = Rect2 (texture_offset, clipped_draw_area.size)


  (texture, clipped_draw_area, clipped_texture_region)



 _process (delta):
 ()



 texture = preload ('res://icon.png')


 draw_area = Rect2 (Vector2 (50, 50), Vector2 (200, 150))