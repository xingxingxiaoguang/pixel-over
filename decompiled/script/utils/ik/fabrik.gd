class_name Fabrik

 target
 target_global_position
 bones: Array = []
 angle_type: = 0






 bone_k: Array = []
 bone_w: Array = []
 root_parent_basis: = Transform2D.IDENTITY
 root_origin: = Vector2.ZERO




 solved_phi: PackedFloat32Array = PackedFloat32Array ()




 lengths: PackedFloat32Array = PackedFloat32Array ()

 max_iterations: = 100
 tolerance: = 0.01
 ccd_rounds: = 4
 ccd_samples: = 16
 ccd_refines: = 16

 solve (from_bone):
 res: = _prepare_transforms (from_bone)
 r in res:
  ! r.is_finite ():
   ('Fabrik issue : contains NAN positions')
   
 res.is_empty ():
  
 (res)



 _solve_and_apply (res: Array):




 best: Array = res
 best_sol = _snapshot ()
 best_dist: float = _tip_distance (res)
 i: = 0
 stale: = 0
 i < max_iterations and best_dist > tolerance:
  next: Array = _solve (res)
  next.is_empty ():
   
  = next
  d: float = _tip_distance (res)
  d < best_dist - 0.0001:
   = d
   = res
   = _snapshot ()
   = 0
  :
   += 1
   stale >= 3:
    
  += 1
 best_dist > tolerance:
  = _polish (best_sol, best_dist)


 (best, best_sol)




 _snapshot ():
 solved_phi.duplicate ()

 _polish (sol, err: float):
 _ccd_polish (sol, err)

 _tip_distance (gps: Array) -> float:
 (gps.back () - target_global_position).length ()

 _prepare_transforms (from_bone) -> Array:
 from_bone == None:
  []
 = from_bone.input_bone_constraint_target.value
 target == None or target == from_bone:
  []
 from_bone.input_bone_constraint_target.toggle_alert:
  []
 from_bone.input_bone_constraint_pole_target.toggle_alert:
  []
 = target.get_global_position ()
 = from_bone.input_bone_constraint_angle_type.get_value ()
 = [from_bone]
 tmp = from_bone.get_next_bone ()
 tmp and tmp != target:
  tmp.input_bone_constraint_pole_target.toggle_alert:
   []
  .push_back (tmp)
  = tmp.get_next_bone ()





 pgt: Transform2D = _parent_global_transform (from_bone)
 = Transform2D (pgt.x, pgt.y, Vector2.ZERO)
 = pgt * from_bone.get_transform ().origin
 = []
 = []
 i in bones.size ():
  lt: Transform2D = bones [i].get_transform ()
  k: Transform2D = Transform2D (0.0, lt.get_scale (), lt.get_skew (), Vector2.ZERO)
  .push_back (k)
  .push_back (k.basis_xform (_next_local_pos (i)))



 bend_side: = 0.0
 pole_idx: = _pole_target_index ()
 pole_idx >= 0:
  = 0
  pole_pos: Vector2 = bones [pole_idx].input_bone_constraint_pole_target.get_value ().get_global_transform ().origin
  = signf ((target_global_position - root_origin).cross (pole_pos - root_origin))
 angle_type != 0:
  = 1.0 if angle_type == 2 else -1.0



 = PackedFloat32Array ()
 .resize (bones.size ())
 i in bones.size ():
  [i] = deg_to_rad (bones [i].input_object_rotation.get_default_value ()) if bend_side == 0.0 else 0.0
 bend_side != 0.0:



  a: float = root_origin.angle_to_point (target_global_position)
  += PI / 3 * bend_side
  psi: float = _psi_for_direction (root_parent_basis, Vector2.RIGHT.rotated (a))
  ! is_nan (psi) and ! bone_w [0].is_zero_approx ():
   [0] = psi - bone_w [0].angle ()
 res: = _fk_positions (solved_phi)
 (res)
 res

 _parent_global_transform (bone) -> Transform2D:
 p = bone.get_parent ()
 p and p.is_in_group ('pixel_over_node2d_manager'):
  p.get_global_transform ()
 Transform2D.IDENTITY

 _cache_lengths (gps: Array) -> void:
 = PackedFloat32Array ()
 i in gps.size () - 1:
  .push_back ((gps [i + 1] - gps [i]).length ())



 _fk_positions (phi: PackedFloat32Array) -> Array:
 res: = [root_origin]
 pos: Vector2 = root_origin
 a: Transform2D = root_parent_basis
 i in bones.size ():
  r: Transform2D = _rot_basis (phi [i])
  += a * (r * bone_w [i])
  .push_back (pos)
  = a * r * bone_k [i]
 res

 _rot_basis (phi: float) -> Transform2D:
 Transform2D (phi, Vector2.ONE, 0.0, Vector2.ZERO)

 _solve (gps: Array):
 = gps.duplicate ()
 gps.back ().is_equal_approx (target_global_position):
  []
 [-1] = target_global_position
 (gps)


 (gps)
 (gps)
 gps



 _can_apply () -> bool:
 top = bones.front () if ! bones.is_empty () else None
 project = top.get_project_node () if is_instance_valid (top) else Global.get_active_project ()
 project and project.is_rest_mode ():
  is_instance_valid (top) and top.input_object_constraint_apply_on_rest.get_value ()
 True

 _apply (_gps, sol):
 ! _can_apply ():
  
 phi: PackedFloat32Array = sol
 k in bones.size ():
  k >= phi.size ():
   
  is_nan (phi [k]):
   


  [k].input_object_rotation.set_value (rad_to_deg (wrapf (phi [k], - PI, PI)))




 _solve_forward (gps: Array):
 i in range (gps.size () - 2, 0, -1):
  dir = (gps [i] - gps [i + 1]).normalized ()
  [i] = gps [i + 1] + dir * _length_to_next (i)




 _solve_backward (gps: Array):
 a: Transform2D = root_parent_basis
 i in range (1, gps.size ()):
  b: int = i - 1
  dir: Vector2 = gps [i] - gps [i - 1]
  ! dir.is_zero_approx ():
   n: Vector2 = dir.normalized ()
   psi: float = _psi_for_direction (a, n)
   is_nan (psi) or bone_w [b].is_zero_approx ():
    [i] = gps [i - 1] + n * _length_to_next (b)
    (gps, i)
   :
    [i] = gps [i - 1] + n * _span (a, psi, b)
    (gps, i)



    d2: Vector2 = gps [i] - gps [i - 1]
    ! d2.is_zero_approx ():
     n2: Vector2 = d2.normalized ()
     psi2: float = _psi_for_direction (a, n2)
     ! is_nan (psi2):
      = psi2
      [i] = gps [i - 1] + n2 * _span (a, psi, b)
    [b] = psi - bone_w [b].angle ()
    [b] = (gps [i] - gps [i - 1]).length ()
  = a * _rot_basis (solved_phi [b]) * bone_k [b]


 _next_local_pos (i):
 bones [i + 1].get_transform ().origin if i + 1 < bones.size () else bones [i].get_tip_position ()


 _next_pos (i):
 bones [i + 1].get_global_transform ().origin if i + 1 < bones.size () else bones [i].get_tip_global_position ()

 _length_to_next (i) -> float:
 lengths [i] if i >= 0 and i < lengths.size () else 0.0















 _psi_for_direction (a: Transform2D, dir: Vector2) -> float:
 dir.is_zero_approx ():
  NaN
 cx: float = a.x.cross (dir)
 cy: float = a.y.cross (dir)
 is_zero_approx (cx) and is_zero_approx (cy):
  NaN
 psi: float = atan2 (- cx, cy)
 (a.x * cos (psi) + a.y * sin (psi)).dot (dir) < 0.0:
  += PI
 psi









 _span (a: Transform2D, psi: float, b: int) -> float:
 bone_w [b].length () * (a.x * cos (psi) + a.y * sin (psi)).length ()










 _ccd_polish (phi: PackedFloat32Array, err: float) -> PackedFloat32Array:
 angle_type != 0 or bone_w.is_empty () or phi.size () != bones.size ():
  phi
 best: PackedFloat32Array = phi.duplicate ()
 best_err: float = err
 n: int = bones.size ()
 _r in ccd_rounds:
  improved: = False
  i in range (n - 1, -1, -1):
   origins: = [root_origin]
   bases: = [root_parent_basis]
   pos: Vector2 = root_origin
   a: Transform2D = root_parent_basis
   k in n:
    r: Transform2D = _rot_basis (best [k])
    += a * (r * bone_w [k])
    = a * r * bone_k [k]
    .push_back (pos)
    .push_back (a)
   ai: Transform2D = bases [i]
   is_zero_approx (ai.determinant ()):
    


   q: Vector2 = (ai.affine_inverse () * (origins [n] - origins [i])).rotated (- best [i])
   bf: float = best [i]
   be: float = _ccd_error (origins [i], ai, q, bf)
   s in ccd_samples:
    f: float = - PI + TAU * s / float (ccd_samples)
    e: float = _ccd_error (origins [i], ai, q, f)
    e < be:
     = e
     = f
   step: float = TAU / float (ccd_samples)
   _b in ccd_refines:
    *= 0.5
    sg in [1.0, -1.0]:
     f: float = bf + sg * step
     e: float = _ccd_error (origins [i], ai, q, f)
     e < be - 1e-06:
      = e
      = f
   be < best_err - 1e-06:
    [i] = bf
    = be
    = True
  ! improved or best_err <= tolerance:
   
 best

 _ccd_error (origin: Vector2, a: Transform2D, q: Vector2, f: float) -> float:
 (origin + a * (_rot_basis (f) * q) - target_global_position).length ()









 _apply_pole_targets (gps: Array) -> void:
 angle_type != 0:

  
 idx: int = _pole_target_index ()
 idx < 0:
  
 pole_target = bones [idx].input_bone_constraint_pole_target.get_value ()
 j: int = clampi (idx + 1, 1, gps.size () - 2)
 j < 1 or j >= gps.size () - 1:
  
 root: Vector2 = gps [0]
 axis: Vector2 = gps [gps.size () - 1] - root
 axis.is_zero_approx ():
  
 pole_side: float = axis.cross (pole_target.get_global_transform ().origin - root)
 joint_side: float = axis.cross (gps [j] - root)
 is_zero_approx (pole_side) or is_zero_approx (joint_side) or signf (pole_side) == signf (joint_side):
  
 n: Vector2 = axis.normalized ()
 k in range (1, gps.size () - 1):
  v: Vector2 = gps [k] - root
  [k] = root + (n * (2.0 * v.dot (n)) - v)

 _pole_target_index () -> int:
 k in bones.size ():
  is_instance_valid (bones [k].input_bone_constraint_pole_target.get_value ()):
   k
 -1

 _add_constraints (gps, i):
 i <= 1:
  False
 segment = gps [i] - gps [i - 1]
 a = segment.angle ()
 prev_segment = gps [i - 1] - gps [i - 2]
 prev_segment_angle = prev_segment.angle () if i >= 2 else 0

 a0 = 0
 angle_type != 1:
  += - PI
  angle_type == 0:
   /= 2
 += prev_segment_angle
 a_width = PI
 angle_type == 0:
  *= 2
 a1 = a0 + a_width
 ! angle_is_between (a, a0, a1, a_width):
  closer_angle = find_closer_angle (a, a0, a1)
  valid_position = gps [i - 1] + (Vector2.RIGHT).rotated (closer_angle) * _length_to_next (i - 1)
  [i] = valid_position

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