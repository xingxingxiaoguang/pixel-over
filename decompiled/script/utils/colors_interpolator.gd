class_name ColorsInterpolator extends PointsInterpolator


 get_for_export () -> Array:
 res: = []
 k in get_point_count ():
  .push_back ({'position': points [k].time, 'col': get_point_value (k), 'trans': points [k].transition, 'easing': points [k].easing})
 res

 get_for_clipboard () -> Array:
 res: = []
 k in get_point_count ():
  .push_back ({'position': points [k].time, 'col': get_point_value (k).to_html (True), 'trans': points [k].transition, 'easing': points [k].easing})
 res

 _init (new_points: = []):
 (new_points)


 _init_points (new_points):
 = []
 k in new_points:
  k is Dictionary:
   k.get ('col', None) is String:
    ['col'] = Color (k.get ('col'))
   (k.get ('position', 0), k.get ('col', Color.BLACK), k.get ('trans', 0), k.get ('easing', 0))