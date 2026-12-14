class_name Fabrik3D extends Fabrik





 bone_l3: Array = []
 bone_v3: Array = []

 solved_basis: Array = []
 root_basis_3d: = Basis.IDENTITY
 root_origin_3d: = Vector3.ZERO

 polish_rounds: = 12
 polish_tries: PackedFloat32Array = PackedFloat32Array ([1.0, 0.5, 0.25, 0.75, 1.25, 1.5])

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

 = target.get_global_transform ().origin
 = from_bone.input_bone_constraint_angle_type.get_value ()
 = [from_bone]
 tmp = from_bone.get_next_bone ()
 tmp and tmp != target:
  tmp.input_bone_constraint_pole_target.toggle_alert:
   []
  .append (tmp)
  = tmp.get_next_bone ()



 = []
 = []
 = PackedFloat32Array ()




 pgt: Transform3D = _parent_global_transform_3d (from_bone)
 = pgt.basis
 = pgt * from_bone.get_transform ().origin

 = []
 = []
 = []
 i in bones.size ():
  lb: Basis = bones [i].get_transform ().basis
  .append (lb)
  .append (_next_local_pos (i))


  angle_type == 0:
   .append (PixelOverGeometry3D.set_basis_rotation_euler (lb, bones [i].get_rest_transform ().basis.get_rotation_quaternion ().get_euler ()))
  :
   .append (PixelOverGeometry3D.set_basis_rotation_euler (lb, Vector3.ZERO))

 res: Array = _fk_positions_3d (solved_basis)
 (res)
 res

 _parent_global_transform_3d (bone) -> Transform3D:
 p = bone.get_parent ()
 p and p.is_in_group ('pixel_over_node3d_manager'):
  p.get_global_transform ()
 Transform3D.IDENTITY



 _fk_positions_3d (bs: Array) -> Array:
 res: Array = [root_origin_3d]
 pos: Vector3 = root_origin_3d
 a: Basis = root_basis_3d
 i in bones.size ():
  += a * (bs [i] * bone_v3 [i])
  .append (pos)
  = a * bs [i]
 res

 _snapshot ():
 solved_basis.duplicate ()







 _polish (sol, err: float):
 bone_v3.is_empty () or _pole_target_index () >= 0:
  sol
 n: int = bones.size ()
 best: Array = (sol as Array).duplicate ()
 best_err: float = err
 _r in polish_rounds:
  improved: bool = False
  i in range (n - 1, -1, -1):
   origins: Array = [root_origin_3d]
   bases: Array = [root_basis_3d]
   pos: Vector3 = root_origin_3d
   a: Basis = root_basis_3d
   k in n:
    += a * (best [k] * bone_v3 [k])
    = a * best [k]
    .append (pos)
    .append (a)
   ai: Basis = bases [i]
   is_zero_approx (ai.determinant ()):
    
   inv: Basis = ai.inverse ()


   tc: Vector3 = inv * (origins [n] - origins [i])
   td: Vector3 = inv * (target_global_position - origins [i])
   tc.length_squared () == 0.0 or td.length_squared () == 0.0:
    
   s: Vector3 = tc.normalized ()
   e: Vector3 = td.normalized ()
   d: float = clampf (s.dot (e), -1.0, 1.0)
   d > 0.9999999:
    
   ax: Vector3 = s.cross (e).normalized ()
   ax.length_squared () == 0.0:
    = s.cross (Vector3.UP)
    ax.length_squared () == 0.0:
     = s.cross (Vector3.RIGHT)
    = ax.normalized ()
   full: float = acos (d)


   f in polish_tries:
    cand: Array = best.duplicate ()
    [i] = Basis (ax, full * f) * best [i]
    e2: float = (_fk_positions_3d (cand) [n] - target_global_position).length ()
    e2 < best_err - 1e-06:
     = e2
     = cand
     = True
  ! improved or best_err <= tolerance:
   
 best
















 _solve_backward (gps: Array):
 a: Basis = root_basis_3d
 i in range (1, gps.size ()):
  b: int = i - 1
  dir: Vector3 = gps [i] - gps [i - 1]
  cur: Vector3 = bone_l3 [b] * bone_v3 [b]
  dir.length_squared () > 0.0 and cur.length_squared () > 0.0 and ! is_zero_approx (a.determinant ()):
   t: Vector3 = a.inverse () * dir
   t.length_squared () > 0.0:
    tn: Vector3 = t.normalized ()
    [b] = _rotate_to_align (bone_l3 [b], cur.normalized (), tn)
    span: float = cur.length () * (a * tn).length ()
    [i] = gps [i - 1] + dir.normalized () * span
    [b] = span
   :
    [i] = gps [i - 1] + dir.normalized () * _length_to_next (b)
  dir.length_squared () > 0.0:
   [i] = gps [i - 1] + dir.normalized () * _length_to_next (b)
  = a * solved_basis [b]

 _apply (_gps, sol):
 ! _can_apply ():
  
 bs: Array = sol
 k in bones.size ():
  k >= bs.size ():
   



  [k].set_basis (bs [k], False)

 _rotate_to_align (basis: Basis, p_start_direction: Vector3, p_end_direction: Vector3) -> Basis:


 dot = clamp (p_start_direction.dot (p_end_direction), -1.0, 1.0)
 dot > 0.9999999:
  basis
 axis: = p_start_direction.cross (p_end_direction).normalized ()
 axis.length_squared () == 0.0:



  = p_start_direction.cross (Vector3.UP)
  axis.length_squared () == 0.0:
   = p_start_direction.cross (Vector3.RIGHT)
  = axis.normalized ()
 Basis (axis, acos (dot)) * basis

 _add_constraints (gps, i):
 





 _apply_pole_targets (gps: Array) -> void:
 idx: int = _pole_target_index ()
 idx < 0:
  
 pole_target = bones [idx].input_bone_constraint_pole_target.get_value ()
 j: int = clampi (idx + 1, 1, gps.size () - 2)
 j < 1 or j >= gps.size () - 1:
  
 root: Vector3 = gps [0]
 axis: Vector3 = gps [gps.size () - 1] - root
 axis.length_squared () == 0.0:
  
 = axis.normalized ()
 pole_dir: Vector3 = _reject (pole_target.get_global_transform ().origin - root, axis)
 joint_dir: Vector3 = _reject (gps [j] - root, axis)
 pole_dir.length_squared () == 0.0 or joint_dir.length_squared () == 0.0:
  
 ang: float = joint_dir.normalized ().signed_angle_to (pole_dir.normalized (), axis)
 is_zero_approx (ang):
  
 b: = Basis (axis, ang)
 k in range (1, gps.size () - 1):
  [k] = root + b * (gps [k] - root)

 _reject (v: Vector3, axis: Vector3) -> Vector3:
 v - axis * v.dot (axis)