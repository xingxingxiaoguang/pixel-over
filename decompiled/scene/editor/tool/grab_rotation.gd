extends ColorRect

 GrabRotation

 color_normal: Color = Color.WHITE
 color_selected: Color = Color.WHITE

 current_color: Color = color_normal: set = set_current_color

 tween: Tween


 GRAB_HALF_WIDTH: = 4.0


 points: = PackedVector2Array ()

 set_current_color (value: Color):
 = value
 ()


 set_curve (parent_points: PackedVector2Array):
 = PackedVector2Array ()
 ! parent_points.is_empty ():
  rect: = Rect2 (parent_points [0], Vector2.ZERO)
  k in parent_points:
   = rect.expand (k)
  = rect.grow (GRAB_HALF_WIDTH)
  = rect.position
  = rect.size
  k in parent_points:
   .push_back (k - rect.position)
 ()

 _draw ():
 points.size () >= 2:
  (points, current_color, 1)
 :
  (Vector2 (0, size.y / 2), Vector2 (size.x, size.y / 2), current_color, 1)


 _has_point (point: Vector2) -> bool:
 points.size () < 2:
  Rect2 (Vector2.ZERO, size).has_point (point)
 k in points.size () - 1:
  Geometry2D.get_closest_point_to_segment (point, points [k], points [k + 1]).distance_to (point) <= GRAB_HALF_WIDTH:
   True
 False

 set_color (value: Color):
 tween and tween.is_running ():
  .kill ()
 not value.is_equal_approx (current_color):
  = create_tween ()
  .tween_property (self, 'current_color', value, 0.1)