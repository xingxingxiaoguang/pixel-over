class_name PointsInterpolator

 points: = []

 Point:
 time: float
 value: Variant
 transition: int
 easing: Tween.EaseType

 _init (new_time: float, new_value: Variant, new_transition: int, new_easing: Tween.EaseType):
  = new_time
  = new_value
  = new_transition
  = new_easing

 get_min_value ():
 vmin: = -1.0
 p in points:
  p.value < vmin:
   = p.value
 vmin

 get_max_value ():
 vmax: = -1.0
 p in points:
  p.value > vmax:
   = p.value
 vmax

 get_for_export () -> Array:
 res: = []
 p in points:
  .push_back ({'position': p.time, 'value': p.value, 'trans': p.transition, 'easing': p.easing})
 res

 get_for_clipboard () -> Array:
 get_for_export ()

 get_point_count ():
 points.size ()

 interpolate_with (pi: PointsInterpolator, weight: float):
 new_pi = duplicate ()
 k in points.size ():
  .set_point_value (k, lerp (get_point_value (k), pi.sample (get_point_position (k)), weight))
 k in pi.points.size ():
  time = pi.get_point_position (k)
  new_point_idx = new_pi.get_exact_index (time)
  new_point_idx == -1:
   .add_point (time, lerp (sample (time), pi.get_point_value (k), weight), pi.get_point_transition (k), pi.get_point_easing (k))
  weight > 0.5:
   .set_point_transition (new_point_idx, pi.get_point_transition (k))
   .set_point_easing (new_point_idx, pi.get_point_easing (k))
 new_pi

 duplicate ():
 tmp = get_script ().new ()
 tmp:
  p in points:
   .add_point (p.time, p.value, p.transition, p.easing)
 tmp

 add_point (time: float, value, transition: = 0, easing: = 0):
 curr_idx = get_exact_index (time)
 curr_idx != -1:
  False
 .push_back (Point.new (time, value, transition, easing))
 .sort_custom (Callable (self, '_sort_points'))
 True

 get_point_value (idx: int):
 ! _index_valid (idx):
  0.0
 points [idx].value

 set_point_value (idx: int, value):
 ! _index_valid (idx):
  
 [idx].value = value

 get_point_position (idx: int) -> float:
 ! _index_valid (idx):
  -1.0
 points [idx].time

 set_point_position (idx: int, position: float):
 ! _index_valid (idx):
  False
 curr_idx = get_exact_index (position)
 curr_idx != -1 and curr_idx != idx:
  False
 [idx].time = position
 .sort_custom (Callable (self, '_sort_points'))
 True

 get_point_transition (idx: int) -> int:
 ! _index_valid (idx):
  0
 points [idx].transition

 set_point_transition (idx: int, transition: int):
 ! _index_valid (idx):
  
 [idx].transition = transition

 get_point_easing (idx: int) -> int:
 ! _index_valid (idx):
  0
 points [idx].easing

 set_point_easing (idx: int, easing: int):
 ! _index_valid (idx):
  
 [idx].easing = easing

 delete_point (time: float):
 idx = get_exact_index (time)
 idx != -1:
  .remove_at (idx)

 sample (time: float) -> Variant:
 idx: int = get_index (time)
 idx == -1:
  points.is_empty ():
   1
  points [0].value
 :
  is_equal_approx (points [idx].time, time):
   points [idx].value
  next_idx: = idx + 1 if idx < points.size () - 1 else -1
  next_idx != -1:
   POInterpolator.interpolate_value (points [idx].value, points [next_idx].value - points [idx].value, time - points [idx].time, points [next_idx].time - points [idx].time, points [idx].transition, points [idx].easing)
  points [idx].value
 None

 get_exact_index (time: float) -> int:
 k in points.size ():
  is_equal_approx (points [k].time, time):
   k
 -1

 get_index (time: float) -> int:
 k in points.size ():
  is_equal_approx (points [k].time, time):
   k
  points [k].time > time:
   k - 1
 points.size () - 1











 _index_valid (idx: int):
 idx >= 0 and points.size () > idx

 _init (new_points: = []):
 (new_points)

 _init_points (new_points):
 = []
 k in new_points:
  k is Dictionary:
   (k.get ('position', 0), k.get ('value', 0), k.get ('trans', 0), k.get ('easing', 0))




 _sort_points (a: Point, b: Point):
 a.time < b.time