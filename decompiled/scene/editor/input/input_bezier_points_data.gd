extends InputArrayData

 InputBezierPointsData




 is_manageable: = True

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 load ('res://scene/editor/input_bezier_points.tscn')

 func make_point (pos: Vector2, handle_in: = Vector2.ZERO, handle_out: = Vector2.ZERO) -> Dictionary:
 {'pos': pos, 'in': handle_in, 'out': handle_out}

 func build_curve (points: Array, closed: bool) -> Curve2D:
 curve: = Curve2D.new ()
 k in points:
  .add_point (k ['pos'], k ['in'], k ['out'])
 closed and points.size () > 1:
  first: Dictionary = points [0]
  .add_point (first ['pos'], first ['in'], first ['out'])
 curve

 func tessellate_points (points: Array, closed: bool, max_stages: = 5, tolerance_degrees: = 4.0) -> PackedVector2Array:
 points.size () < 2:
  res: PackedVector2Array = []
  k in points:
   .push_back (k ['pos'])
  res
 tessellated: PackedVector2Array = build_curve (points, closed).tessellate (max_stages, tolerance_degrees)
 closed and tessellated.size () > 1:
  .remove_at (tessellated.size () - 1)
 tessellated

 tessellate (closed: bool) -> PackedVector2Array:
 tessellate_points (value if value is Array else [], closed)



 func split_segment (p_from: Dictionary, p_to: Dictionary, t: float) -> Array:
 a: Vector2 = p_from ['pos']
 b: Vector2 = a + p_from ['out']
 d: Vector2 = p_to ['pos']
 c: Vector2 = d + p_to ['in']
 ab: = a.lerp (b, t)
 bc: = b.lerp (c, t)
 cd: = c.lerp (d, t)
 abc: = ab.lerp (bc, t)
 bcd: = bc.lerp (cd, t)
 m: = abc.lerp (bcd, t)
 [
  'pos': a, 'in': p_from ['in'], 'out': ab - a},
  'pos': m, 'in': abc - m, 'out': bcd - m},
  'pos': d, 'in': cd - d, 'out': p_to ['out']},
 


 func closest_point_on_segments (points: Array, closed: bool, pos: Vector2, samples: = 32) -> Dictionary:
 res: = {'seg_idx': -1, 't': 0.0, 'pos': Vector2.ZERO, 'dist': INF}
 points.size () < 2:
  res
 seg_count: int = points.size () if closed else points.size () - 1
 i in seg_count:
  p_from: Dictionary = points [i]
  p_to: Dictionary = points [(i + 1) % points.size ()]
  a: Vector2 = p_from ['pos']
  b: Vector2 = a + p_from ['out']
  d: Vector2 = p_to ['pos']
  c: Vector2 = d + p_to ['in']
  s in samples + 1:
   t: = float (s) / samples
   p: Vector2 = a.bezier_interpolate (b, c, d, t)
   dist: = p.distance_to (pos)
   dist < res ['dist']:
    = {'seg_idx': i, 't': t, 'pos': p, 'dist': dist}
 res



 _get_a_valid_value ():
 []

 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 new_value is Dictionary:

  new_value
 ! new_value is Array:
  None
 res: = []
 k in new_value:
  ! k is Dictionary or ! k.get ('pos') is Vector2:
   
  .push_back ({
   : k ['pos'],
   : k.get ('in') if k.get ('in') is Vector2 else Vector2.ZERO,
   : k.get ('out') if k.get ('out') is Vector2 else Vector2.ZERO,
  )
 res