extends Node2D

 var target: = $target

 bones: Array = []

 e: = 1.0


 AngleType {
 ,
 ,
 

 angle_type = AngleType.positive
 angle_width = PI * 0.5

 _ready ():
 = []
 ($cont)

 fill_bones (from = self):
 k in from.get_children ():
  k is Bone2D and k.is_visible_in_tree ():
   .push_back (k)
   (k)

 _process (delta):
 ()
 .position = get_global_mouse_position ()
 res = []

 k in bones.size ():
  [k].transform = Transform2D.IDENTITY
  [k].position.x += 64
  k == 0 and angle_type != AngleType.none:
   [k].global_transform = bones [k].global_transform.looking_at (target.position)
   [k].rotate (angle_width / 2 * (-1 if angle_type == AngleType.positive else 1))

  .push_back (bones [k].global_position)

 (res, Color.YELLOW)

 i = 0
 rres: = []
 m = 10.0
 ! res.is_empty () and i < m:
  = solve_fabrik (target.global_position)




  ! res.is_empty ():
   (res, Color.GREEN)
   .push_back (res)
  += 1
 ! rres.is_empty ():
  best = rres.front ()
  k in rres:
   (k.back () - target.global_position).length () < (best.back () - target.global_position).length ():
    = k
  (best)










 _create_tips (gps, col):
 k in gps:
  k is Transform2D:
   = k.origin







 _delete_tips ():
 k in get_children ():
  





 solve_ccd (target_pos, gts = []):
 gts.is_empty ():
  k in bones.size ():
   .push_back (bones [k].transform)
 k in gts.size ():
  [k] = _execute_ccdik_joint (k, target_pos)

 gts

 _execute_ccdik_joint (k: int, target_pos):
 pgt = None
 k > 0:
  = bones [k - 1].global_transform
 gt = bones [k].global_transform





 join_to_tip = gt.origin.angle_to_point (bones [bones.size () - 1].get_tip_global_position ())
 join_to_target = gt.origin.angle_to_point (target_pos)
 .set_rotation (gt.get_rotation () + join_to_target - join_to_tip)
 [k].global_transform = gt










 gt

 clamp_angle (a, amin, amax, invert = False):
 a < 0:
  = TAU + a;
 amin < 0:
  = TAU + amin
 amax < 0:
  = TAU + amax
 amin > amax:
  tmp = amin
  = amax
  = amin

 is_beyond = (a < amin || a > amax);
 is_within = (a > amin && a < amax);

 (! invert and is_beyond) or (invert and is_within):
  amin_vec = Vector2 (cos (amin), sin (amin))
  amax_vec = Vector2 (cos (amax), sin (amax))
  a_vec = Vector2 (cos (a), sin (a))

  a_vec.distance_squared_to (amin_vec) <= a_vec.distance_squared_to (amax_vec):
   = amin
  :
   = amax
 a

 solve_fabrik (target_pos: Vector2):
 bones.is_empty ():
  []
 (bones.back ().get_tip_global_position () - target_pos).length () < e:
  []
 gps: = []
 k in bones:
  .push_back (k.global_position)
 .push_back (target_pos)
 (gps)
 (gps)
 (gps)
 gps

 _solve_forward (gps: Array):

 i in range (gps.size () - 1, 1, -1):


  segment = _get_direction (gps, i - 1, 1) * _length_to_next (i - 1)
  [i - 1] = gps [i] + segment


 _solve_backward (gps: Array):

 i in range (1, gps.size ()):

  segment = _get_direction (gps, i - 1) * _length_to_next (i - 1)
  [i] = gps [i - 1] + segment
  (gps, i)


 _get_constrained_direction (gps, i, before = -1) -> Vector2:
 i + before > gps.size () - 1 or i + before < 0:
  _get_direction (gps, i, before)
 dir: = _get_direction (gps, i, before)
 before_dir: = _get_direction (gps, i + before, before)
 a_start = (0 if angle_type == AngleType.positive else - angle_width)
 a_end = a_start + angle_width
 signed_a: float = acos (before_dir.dot (dir))
 (i, ':', rad_to_deg (signed_a))
 before_dir.cross (dir) <= 0:
  = - signed_a
 signed_a > a_end:
  before_dir.rotated (a_end)
 signed_a < - a_start:
  before_dir.rotated (- a_start)
 dir


 _get_direction (gps, i, before = -1) -> Vector2:
 i > gps.size () - 2:
  _get_direction (gps, i - 1, before)
 (gps [i + 1] - gps [i]).normalized () * - before

 _add_backward_constraints (gps, i):
 i <= 1:
  False
 a = (gps [i] - gps [i - 1]).angle ()
 p_a = (gps [i - 1] - gps [i - 2]).angle () if i >= 2 else 0

 a_start = (0 if angle_type == AngleType.positive else - angle_width) + p_a
 a_end = a_start + angle_width

 closer_angle = clamp_angle (a, a_start, a_end)

 ! is_equal_approx (a, closer_angle):
  valid_position = gps [i] - (Vector2.RIGHT).rotated (closer_angle) * _length_to_next (i - 1)
  [i - 1] = valid_position


 _add_constraints_back (gps, i):
 i >= gps.size () - 2:
  False
 segment = gps [i] - gps [i + 1]
 a = segment.angle ()
 prev_segment = gps [i + 1] - gps [i + 2]
 prev_segment_angle = prev_segment.angle () if i >= 2 else 0

 a0 = (0 if angle_type == AngleType.positive else - angle_width) + prev_segment_angle
 a_width = angle_width
 a1 = a0 + a_width



 ! angle_is_between (a, a0, a1, a_width):
  closer_angle = find_closer_angle (a, a0, a1)
  valid_position = gps [i + 1] + (Vector2.RIGHT).rotated (closer_angle) * _length_to_next (i + 1)
  [i] = valid_position
  rot_offset = a - closer_angle

 _add_constraints (gps, i):
 i <= 1:
  False
 segment = gps [i] - gps [i - 1]
 a = segment.angle ()
 prev_segment = gps [i - 1] - gps [i - 2]
 prev_segment_angle = prev_segment.angle () if i >= 2 else 0

 a0 = 0
 angle_type != AngleType.positive:
  += - angle_width
  angle_type == AngleType.none:
   /= 2
 += prev_segment_angle
 a_width = angle_width
 a1 = a0 + a_width



 ! angle_is_between (a, a0, a1, a_width):
  closer_angle = find_closer_angle (a, a0, a1)
  valid_position = gps [i - 1] + (Vector2.RIGHT).rotated (closer_angle) * _length_to_next (i - 1)
  [i] = valid_position
  rot_offset = a - closer_angle





 angle_is_between (a, a0, a1, a_width):
 abs (a1) > PI:
  += 2 * PI * (1 if a1 < 0 else -1)
 abs (a0) > PI:
  += 2 * PI * (1 if a0 < 0 else -1)

 a0 < a1:
  a_width < 0:
   ((a >= - PI and a <= a0) or (a <= PI and a >= a1))
  (a >= a0 and a <= a1)
 :
  a_width < 0:
   (a >= a1 and a <= a0)
  ((a <= a1 and a >= - PI) or (a <= PI and a >= a0))


 find_closer_angle (a, a0, a1):
 a_width = a1 - a0
 abs (a1) > PI:
  += 2 * PI * (1 if a1 < 0 else -1)
 _a = a + PI
 _a0 = a0 + PI
 _a1 = a1 + PI

 _a1 < _a0:
  not (((_a0 <= _a) and (_a <= 2 * PI)) or ((0 <= _a) and (_a <= _a1))):
   x = min (abs (- a0 - - a), abs (2 * PI - - a0 + - a))
   y = min (abs (- a1 - - a), abs (2 * PI - - a1 + - a))
   closer = a0 if x < y else a1
   closer
  (((_a0 <= _a) and (_a <= 2 * PI)) or ((0 <= _a) and (_a <= _a1))):
   (_a0 <= _a) and (_a <= 2 * PI):
    x = min (abs (_a - _a0), abs (2 * PI - _a + _a0))
    y = min (abs (_a - _a1), abs (2 * PI - _a + _a1))
    closer = a0 if x < y else a1
    closer
   (0 <= _a) and (_a <= _a1):
    x = min (abs (_a0 - _a), abs (2 * PI - _a0 + _a))
    y = min (abs (_a1 - _a), abs (2 * PI - _a1 + _a))
    closer = a0 if x < y else a1
    closer


 ((_a0 <= _a) and (_a <= _a1)):
  x = min (abs (_a - _a0), abs (2 * PI - _a + _a0))
  y = min (abs (_a - _a1), abs (2 * PI - _a + _a1))
  closer = a0 if x < y else a1
  closer
 not ((_a0 <= _a) and (_a <= _a1)):
  _a < _a0:
   x = min (abs (_a0 - _a), abs (2 * PI - _a0 + _a))
   y = min (abs (_a1 - _a), abs (2 * PI - _a1 + _a))
   closer = a0 if x < y else a1
   closer
  _a >= _a1:
   x = min (abs (_a - _a0), abs (2 * PI - _a + _a0))
   y = min (abs (_a - _a1), abs (2 * PI - _a + _a1))
   closer = a0 if x < y else a1
   closer

 _apply (gps):
 k in gps.size () - 1:
  k < bones.size ():
   last_dir = _next_pos (k) - bones [k].global_position

   diff = bones [k].global_rotation - last_dir.angle ()

   dir = gps [k + 1] - gps [k]
   rot = dir.angle ()
   [k].global_rotation = rot + diff

 _next_pos (i):
 bones [i + 1].global_position if i + 1 < bones.size () else bones [i].get_tip_global_position ()

 _length_to_next (i):
 dest = _next_pos (i)
 (bones [i].global_position - dest).length ()