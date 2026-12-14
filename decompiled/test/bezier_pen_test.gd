extends Node




 failures: = 0

 check (label: String, got, expected):
 str (got) == str (expected):
  ('TESTPASS: ' + label)
 :
  += 1
  ('TESTFAIL: ' + label + " -> got '" + str (got) + "' expected '" + str (expected) + "'")

 _ready ():
 ()
 ()
 ()
 ()
 ()
 ()
 ()
 ('TESTRESULT: ' + ('OK' if failures == 0 else str (failures) + ' FAILURES'))
 ().quit (failures)

 _test_data ():

 input: = InputBezierPointsData.new ()
 .set_value ([
  .make_point (Vector2 (0, 0)),
  'pos': Vector2 (10, 0)},
  ,
  'nope': True},
 )
 ('bezier_fix_size', input.value.size (), 2)
 ('bezier_fix_handles', input.value [1] ['in'], Vector2.ZERO)



 .request_set_value ({'edit_idxs': {0: InputBezierPointsData.make_point (Vector2 (5, 5))}})
 ('bezier_partial_edit', input.value [0] ['pos'], Vector2 (5, 5))


 square: = [
  .make_point (Vector2 (0, 0)),
  .make_point (Vector2 (10, 0)),
  .make_point (Vector2 (10, 10)),
 
 open_pts: = InputBezierPointsData.tessellate_points (square, False)
 ('bezier_open_corners', open_pts, PackedVector2Array ([Vector2 (0, 0), Vector2 (10, 0), Vector2 (10, 10)]))


 closed_pts: = InputBezierPointsData.tessellate_points (square, True)
 ('bezier_closed_corners', closed_pts, PackedVector2Array ([Vector2 (0, 0), Vector2 (10, 0), Vector2 (10, 10)]))


 curved: = [
  .make_point (Vector2 (0, 0), Vector2.ZERO, Vector2 (5, -10)),
  .make_point (Vector2 (10, 0), Vector2 (-5, -10), Vector2.ZERO),
 
 curve_pts: = InputBezierPointsData.tessellate_points (curved, False)
 ('bezier_curved_dense', curve_pts.size () > 2, True)
 ('bezier_curved_ends', [curve_pts [0], curve_pts [curve_pts.size () - 1]], [Vector2 (0, 0), Vector2 (10, 0)])

 _test_split ():

 parts: Array = InputBezierPointsData.split_segment (
  .make_point (Vector2 (0, 0)),
  .make_point (Vector2 (10, 0)), 0.5)
 ('split_mid_pos', parts [1] ['pos'], Vector2 (5, 0))
 ('split_from_pos_kept', parts [0] ['pos'], Vector2 (0, 0))
 ('split_to_pos_kept', parts [2] ['pos'], Vector2 (10, 0))


 p_from: = InputBezierPointsData.make_point (Vector2 (0, 0), Vector2.ZERO, Vector2 (5, -10))
 p_to: = InputBezierPointsData.make_point (Vector2 (10, 0), Vector2 (-5, -10), Vector2.ZERO)
 t: = 0.3
 = InputBezierPointsData.split_segment (p_from, p_to, t)
 a: Vector2 = p_from ['pos']
 b: Vector2 = a + p_from ['out']
 d: Vector2 = p_to ['pos']
 c: Vector2 = d + p_to ['in']
 expected_mid: Vector2 = a.bezier_interpolate (b, c, d, t)
 ('split_curved_mid', parts [1] ['pos'].distance_to (expected_mid) < 0.001, True)

 orig: Vector2 = a.bezier_interpolate (b, c, d, 0.15)
 a2: Vector2 = parts [0] ['pos']
 b2: Vector2 = a2 + parts [0] ['out']
 d2: Vector2 = parts [1] ['pos']
 c2: Vector2 = d2 + parts [1] ['in']
 recon: Vector2 = a2.bezier_interpolate (b2, c2, d2, 0.5)
 ('split_first_half_matches', recon.distance_to (orig) < 0.01, True)

 _test_closest ():
 seg: = [
  .make_point (Vector2 (0, 0)),
  .make_point (Vector2 (10, 0)),
 
 hit: Dictionary = InputBezierPointsData.closest_point_on_segments (seg, False, Vector2 (5, 3))
 ('closest_seg', hit ['seg_idx'], 0)
 ('closest_t', abs (hit ['t'] - 0.5) < 0.05, True)
 ('closest_dist', abs (hit ['dist'] - 3.0) < 0.1, True)

 tri: = [
  .make_point (Vector2 (0, 0)),
  .make_point (Vector2 (10, 0)),
  .make_point (Vector2 (0, 10)),
 
 = InputBezierPointsData.closest_point_on_segments (tri, True, Vector2 (-1, 5))
 ('closest_wrap_seg', hit ['seg_idx'], 2)

 = InputBezierPointsData.closest_point_on_segments ([tri [0]], True, Vector2.ZERO)
 ('closest_too_few', hit ['seg_idx'], -1)

 _test_partial_edit_default ():


 input: = InputBezierPointsData.new ()
 .set_value ([
  .make_point (Vector2 (0, 0)),
  .make_point (Vector2 (10, 0)),
 )
 .set_default ({'edit_idxs': {1: InputBezierPointsData.make_point (Vector2 (7, 3))}})
 ('default_is_array', input.default_value is Array, True)
 ('default_resolved', input.default_value [1] ['pos'], Vector2 (7, 3))

 _test_dict_flatten ():


 pts: = [
  .make_point (Vector2 (1, 2), Vector2 (3, 4), Vector2 (5, 6)),
  .make_point (Vector2 (7, 8)),
 
 flat: Array = Global.get_value_array (pts)
 ('flat_size', flat.size (), 12)

 ('flat_head', [flat [0], flat [1], flat [2], flat [3]], [3.0, 4.0, 5.0, 6.0])
 ('sub_indexes', Global.get_sub_indexes (pts), 12)
 ('sub_idx_pick', Global.get_value_sub_idx (pts, 4), 1.0)

 rebuilt = Global.get_value_from_array (flat, pts)
 ('round_trip_count', rebuilt.size (), 2)
 ('round_trip_pos', rebuilt [0] ['pos'], Vector2 (1, 2))
 ('round_trip_out', rebuilt [0] ['out'], Vector2 (5, 6))
 ('round_trip_second', rebuilt [1] ['pos'], Vector2 (7, 8))

 doubled = Global.map_value (pts, func (v, _i): return v * 2)
 ('map_value_pos', doubled [0] ['pos'], Vector2 (2, 4))
 ('map_value_in', doubled [0] ['in'], Vector2 (6, 8))


 shuffled: = [{'out': Vector2 (5, 6), 'pos': Vector2 (1, 2), 'in': Vector2 (3, 4)}]
 ('order_flat_same', Global.get_value_array (shuffled), Global.get_value_array ([pts [0]]))
 rebuilt_shuffled = Global.get_value_from_array (Global.get_value_array ([pts [0]]), shuffled)
 ('order_pos', rebuilt_shuffled [0] ['pos'], Vector2 (1, 2))
 ('order_in', rebuilt_shuffled [0] ['in'], Vector2 (3, 4))
 ('order_out', rebuilt_shuffled [0] ['out'], Vector2 (5, 6))

 _test_track_type_from_value ():


 anim = load ('res://scene/custom_nodes/pixel_over_animation.gd').new ()
 pts: = [InputBezierPointsData.make_point (Vector2 (1, 2), Vector2 (3, 4), Vector2 (5, 6))]
 ('track_type_points', anim._get_track_type_from_value (pts), POAnimation.TYPE_BEZIER)
 ('track_type_dict', anim._get_track_type_from_value (pts [0]), POAnimation.TYPE_BEZIER)
 ('track_type_floats', anim._get_track_type_from_value ([Vector2 (1, 2)]), POAnimation.TYPE_BEZIER)
 ('track_type_other', anim._get_track_type_from_value ('text'), POAnimation.TYPE_VALUE)
 .free ()

 _test_db_entry ():
 input: = InputBezierPointsData.new ('bezier_points')
 ('db_animatable', input.is_animatable (), True)
 ('db_default', input.get_value (), [])