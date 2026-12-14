extends Node





 failures: = 0

 check (label: String, got, expected):
 str (got) == str (expected):
  ('TESTPASS: ' + label + ' -> ' + str (got))
 :
  += 1
  ('TESTFAIL: ' + label + " -> got '" + str (got) + "' expected '" + str (expected) + "'")

 check_vec (label: String, got: Vector3, expected: Vector3, tolerance: = 0.01):
 got.distance_to (expected) < tolerance:
  ('TESTPASS: ' + label + ' -> ' + str (got))
 :
  += 1
  ('TESTFAIL: ' + label + " -> got '" + str (got) + "' expected '" + str (expected) + "'")

 wait (frames: int):
 i in frames:
  get_tree ().process_frame

 new_project () -> SpritesheetEditor:
 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 wait (2)
 project

 from_deg (v: Vector3) -> Basis:
 Basis.from_euler (Vector3 (deg_to_rad (v.x), deg_to_rad (v.y), deg_to_rad (v.z)))

 same_rotation (a: Basis, b: Basis) -> bool:
 a.orthonormalized ().is_equal_approx (b.orthonormalized ()) or (a.orthonormalized () * b.orthonormalized ().inverse ()).get_rotation_quaternion ().angle_to (Quaternion.IDENTITY) < 0.001

 test_helper ():
 closest: = PixelOverGeometry3D.get_euler_closest
 ('y_past_180', closest.call (from_deg (Vector3 (0, 190, 0)), Vector3 (0, 170, 0)), Vector3 (0, 190, 0))
 ('y_below_minus_180', closest.call (from_deg (Vector3 (0, -200, 0)), Vector3 (0, -170, 0)), Vector3 (0, -200, 0))
 ('multi_turn', closest.call (from_deg (Vector3 (0, 0, 725)), Vector3 (0, 0, 715)), Vector3 (0, 0, 725))

 bx: = from_deg (Vector3 (80, 0, 0)).rotated (Vector3.RIGHT, deg_to_rad (20)).rotated (Vector3.UP, 1e-06)
 ('x_past_90_no_flip', closest.call (bx, Vector3 (80, 0, 0)), Vector3 (100, 0, 0))

 g: = from_deg (Vector3 (90, 30, 40))
 gr: Vector3 = closest.call (g, Vector3 (89, 30, 40))
 ('gimbal_keeps_reference', gr, Vector3 (90, 30, 40))
 ('gimbal_same_rotation', same_rotation (from_deg (gr), g), True)

 rng: = RandomNumberGenerator.new ()
 .seed = 7
 bad: = 0
 i in 500:
  e: = Vector3 (rng.randf_range (-400, 400), rng.randf_range (-400, 400), rng.randf_range (-400, 400))
  i % 25 == 0:
   .x = 90.0 * (1 if i % 50 == 0 else -1)
  ref: = Vector3 (rng.randf_range (-720, 720), rng.randf_range (-720, 720), rng.randf_range (-720, 720))
  b: = from_deg (e)
  ! same_rotation (from_deg (closest.call (b, ref)), b):
   += 1
 ('random_same_rotation', bad, 0)

 axis in [Vector3.RIGHT, Vector3.UP, Vector3 (1, 1, 0).normalized (), Vector3 (0.3, 0.8, 0.5).normalized ()]:
  b: = from_deg (Vector3 (10, 20, 30))
  value: = Vector3 (10, 20, 30)
  max_step: = 0.0
  step in 240:
   = b.rotated (axis, deg_to_rad (3))
   new_value: Vector3 = closest.call (b, value)
   = max (max_step, new_value.distance_to (value))
   = new_value
  ('continuous_' + str (axis), max_step < 20.0, True)


 old_euler_yxz (p_euler: Vector3) -> Basis:
 c: = cos (p_euler.x)
 s: = sin (p_euler.x)
 xmat = Basis (Vector3 (1, 0, 0), Vector3 (0, c, - s), Vector3 (0, s, c))
 = cos (p_euler.y)
 = sin (p_euler.y)
 ymat = Basis (Vector3 (c, 0, s), Vector3 (0, 1, 0), Vector3 (- s, 0, c))
 = cos (p_euler.z)
 = sin (p_euler.z)
 zmat = Basis (Vector3 (c, - s, 0), Vector3 (s, c, 0), Vector3 (0, 0, 1))
 ymat * xmat * zmat

 test_euler_basis ():
 rng: = RandomNumberGenerator.new ()
 .seed = 11
 bad_from_euler: = 0
 bad_particle: = 0
 bad_scale: = 0
 i in 200:
  e: = Vector3 (rng.randf_range (-7, 7), rng.randf_range (-7, 7), rng.randf_range (-7, 7))
  ! PixelOverGeometry3D.set_basis_euler_yxz (Basis (), e).is_equal_approx (Basis.from_euler (e)):
   += 1

  ! PixelOverGeometry3D.set_basis_euler_yxz (Basis (), e).is_equal_approx (old_euler_yxz (- e)):
   += 1
  sc: = Vector3 (rng.randf_range (0.2, 3), rng.randf_range (0.2, 3), rng.randf_range (0.2, 3))
  b: = PixelOverGeometry3D.set_basis_rotation_euler (Basis.from_scale (sc), e)
  ! b.is_equal_approx (Basis.from_euler (e) * Basis.from_scale (sc)):
   += 1
 ('euler_yxz_is_from_euler', bad_from_euler, 0)
 ('euler_yxz_particle_unchanged', bad_particle, 0)
 ('rotation_euler_keeps_scale', bad_scale, 0)

 test_global_rotation (project: SpritesheetEditor):
 layer = project.create_po_object ('shader3dlayer', False)
 wait (2)
 parent = project.create_po_object ('node3d', False, {'parent': layer})
 wait (2)
 n = project.create_po_object ('node3d', False, {'parent': parent})
 wait (2)
 .input_object_rotation_3d.request_set_value (Vector3 (20, 35, -10))
 wait (2)

 target: = Vector3 (30, 60, 15)
 .input_object_global_rotation_3d.request_set_value (target)
 wait (2)
 ('global_typed_orientation', same_rotation (n.po_node.global_transform.basis, from_deg (target)), True)
 ('global_typed_display', n.input_object_global_rotation_3d.get_value (), target)
 expected_local: Basis = n.po_node.get_parent ().global_transform.basis.orthonormalized ().inverse () * from_deg (target)
 ('global_typed_local', same_rotation (from_deg (n.input_object_rotation_3d.get_value ()), expected_local), True)

 .resync_to_global ()
 wait (2)
 ('resync_to_global_orientation', same_rotation (n.po_node.global_transform.basis, from_deg (target)), True)

 test_manager (project: SpritesheetEditor):
 layer = project.create_po_object ('shader3dlayer', False)
 wait (2)
 n = project.create_po_object ('node3d', False, {'parent': layer})
 wait (2)
 parent_basis: Basis = n.po_node.get_parent ().global_transform.basis
 .input_object_rotation_3d.request_set_value (Vector3 (0, 170, 0))
 wait (2)
 .set_global_basis (parent_basis * from_deg (Vector3 (0, 190, 0)))
 wait (2)
 ('manager_y_190', n.input_object_rotation_3d.get_value (), Vector3 (0, 190, 0))
 .input_object_rotation_3d.request_set_value (Vector3 (80, 0, 0))
 wait (2)
 b: Basis = n.po_node.global_transform.basis
 .set_global_basis (b.rotated (b.x.normalized (), deg_to_rad (20)))
 wait (2)
 ('manager_x_100', n.input_object_rotation_3d.get_value (), Vector3 (100, 0, 0))

 .input_object_rotation_3d.request_set_value (Vector3 (0, 170, 0))
 wait (2)
 ('global_display_no_drift', n.input_object_global_rotation_3d.get_value (), Vector3 (0, 170, 0))

 test_tool (project: SpritesheetEditor):
 layer = project.create_po_object ('shader3dlayer', False)
 wait (2)
 n = project.create_po_object ('node3d', False, {'parent': layer})
 wait (2)
 .input_object_position_3d.request_set_value (Vector3 (0.3, 0.2, -0.1))
 .input_object_rotation_3d.request_set_value (Vector3 (0, 90, 30))
 wait (2)
 .request_selection (True, True)
 wait (4)
 tool = n.transform_tooltip
 ('tool_exists', is_instance_valid (tool), True)
 ! is_instance_valid (tool):
  
 camera: Camera3D = n.get_camera_3d ()
 start_rot: Vector3 = n.input_object_rotation_3d.get_value ()
 press: = func (new_axes: Vector3):
  .axes = new_axes
  .old_t = n.get_global_transform ()
  .old_local_t = n.get_transform ()
  .old_scale = n.input_object_scale_3d.get_value ()
 reset: = func ():
  .input_object_rotation_3d.request_set_value (start_rot)
  .input_object_scale_3d.request_set_value (Vector3 (100, 100, 100))
 origin: Vector3 = n.get_global_transform ().origin
 screen_dir: = func (v: Vector3) -> Vector2:
  (camera.unproject_position (origin + v) - camera.unproject_position (origin)).normalized ()


 .call (Vector3 (0, 1, 1))
 start: = Vector2 (20, 5)
 .set_po_node_rotation (start, start)
 wait (1)
 ('ring_no_drag_no_change', n.input_object_rotation_3d.get_value (), start_rot)
 x_before: Vector3 = n.get_global_transform ().basis.x.normalized ()
 .set_po_node_rotation (start, start.rotated (0.5))
 wait (1)
 x_after: Vector3 = n.get_global_transform ().basis.x.normalized ()
 ('ring_keeps_local_x', x_before.distance_to (x_after) < 0.001, True)
 ('ring_rotated', n.input_object_rotation_3d.get_value ().distance_to (start_rot) > 1.0, True)
 .call ()
 wait (1)



 .call (Vector3 (1, 0, 0))
 global_axis: Vector3 = tool.old_t.basis.orthonormalized () * Vector3.RIGHT
 along: Vector2 = screen_dir.call (global_axis) * 30.0
 .set_po_node_rotation (Vector2.ZERO, along)
 wait (1)
 ('bis_along_axis_no_rotation', n.input_object_rotation_3d.get_value (), start_rot, 0.5)
 .set_po_node_rotation (Vector2.ZERO, along.orthogonal ())
 wait (1)
 ('bis_across_rotates', n.input_object_rotation_3d.get_value ().distance_to (start_rot) > 1.0, True)
 ('bis_keeps_local_x', n.get_global_transform ().basis.x.normalized ().distance_to (global_axis) < 0.001, True)
 .call ()
 wait (1)


 .call (Vector3 (1, 0, 0))
 .set_po_node_scale (Vector2.ZERO)
 wait (1)
 ('scale_no_drag_no_change', n.input_object_scale_3d.get_value (), Vector3 (100, 100, 100))
 .set_po_node_scale (screen_dir.call (global_axis) * 10.0)
 wait (1)
 s: Vector3 = n.input_object_scale_3d.get_value ()
 ('scale_x_changed', absf (s.x - 100.0) > 0.5, True)
 ('scale_others_untouched', Vector3 (0, s.y, s.z), Vector3 (0, 100, 100))

 mouse_motion (pos: Vector2, mask: = 0):
 ev: = InputEventMouseMotion.new ()
 .position = pos
 .global_position = pos
 .button_mask = mask
 .parse_input_event (ev)
 wait (2)

 mouse_button (pos: Vector2, pressed: bool):
 ev: = InputEventMouseButton.new ()
 .position = pos
 .global_position = pos
 .button_index = MOUSE_BUTTON_LEFT
 .pressed = pressed
 .button_mask = MOUSE_BUTTON_MASK_LEFT if pressed else 0
 .parse_input_event (ev)
 wait (2)


 ring_point (g, angle: float) -> Vector2:
 a: = deg_to_rad (angle)
 local: Vector2 = Vector2 (cos (a), - sin (a)) * 0.93 * g.size.x
 g.get_parent ().get_global_transform_with_canvas () * local

 ring_presses: = []

 _log_ring_press (event, g):
 event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
  .push_back (str (g.get_parent ().name))



 test_ring_pick (project: SpritesheetEditor):
 layer = project.create_po_object ('shader3dlayer', False)
 wait (3)
 n = project.create_po_object ('node3d', False, {'parent': layer})
 wait (3)
 .request_selection (True, True)
 wait (4)
 tool = n.transform_tooltip
 ('ring_tool_exists', is_instance_valid (tool), True)
 ! is_instance_valid (tool):
  
 g in tool.grabs_all:
  .gui_input.connect (_log_ring_press.bind (g))

 cfg in [[Vector3 (0, 0, 0), 1, Vector3 (0, 90, 30)], [Vector3 (-30, 45, 0), 1, Vector3 (40, -30, 70)],
   Vector3 (-30, 45, 0), 0, Vector3 (40, -30, 70)], [Vector3 (-60, 20, 0), 1, Vector3 (40, -30, 70)],
   Vector3 (0, 0, 0), 1, Vector3 (0, 0, 0)]]:
  .input_camera_projection.request_set_value (cfg [1])
  .input_camera_rotation_3d.request_set_value (cfg [0])
  .input_object_rotation_3d.request_set_value (cfg [2])
  wait (6)
  label: = 'ring_cam%s_%s_obj%s' % [cfg [0], ['persp', 'ortho'] [cfg [1]], cfg [2]]
  i in 3:
   axis_name: String = ['x', 'y', 'z'] [i]
   g = tool.grabs_rotate [i]
   p = g.get_parent ()
   p.modulate.a == 0.0:
    (label + '_%s_edge_on_not_grabbable' % axis_name, p.is_visible_in_tree (), False)
    
   pts: = []
   a in [30, 40, 50, 60, 70]:
    .push_back (ring_point (g, a))
   before: Basis = n.po_node.global_transform.basis.orthonormalized ()
   axis: Vector3 = before * [Vector3.RIGHT, Vector3.UP, Vector3.BACK] [i]
   .clear ()
   mouse_motion (pts [0])
   mouse_button (pts [0], True)
   k in range (1, pts.size ()):
    mouse_motion (pts [k], MOUSE_BUTTON_MASK_LEFT)
   mouse_button (pts.back (), False)
   mouse_motion (pts.back () + Vector2 (300, 300))
   after: Basis = n.po_node.global_transform.basis.orthonormalized ()
   rel: Quaternion = (after * before.inverse ()).get_rotation_quaternion ()
   turned: = rad_to_deg (rel.get_angle ()) > 2.0
   around_axis: = turned and absf (rel.get_axis ().normalized ().dot (axis.normalized ())) > 0.99
   (label + '_%s_pressed_on_ring' % axis_name, ring_presses.slice (0, 1), [str (p.name)])
   (label + '_%s_turns_around_axis' % axis_name, [turned, around_axis], [True, True])
   .input_object_rotation_3d.request_set_value (cfg [2])
   wait (3)



 arc_point (tool, i: int, angle: float) -> Vector2:
 other: Array = [[tool.z, tool.y], [tool.z, tool.x], [tool.y, tool.x]] [i]
 a: = deg_to_rad (angle)
 local: Vector2 = (other [0] * cos (a) + other [1] * sin (a)) * 0.93 * tool.grabs_rotate [i].size.x / 25.0
 tool.get_global_transform_with_canvas () * (tool.origin + local)


 click (pos: Vector2) -> Array:
 .clear ()
 mouse_motion (pos)
 mouse_button (pos, True)
 mouse_button (pos, False)
 mouse_motion (pos + Vector2 (300, 300))
 ring_presses.slice (0, 1)


 drag_rotation (n, p0: Vector2, offset: Vector2) -> Quaternion:
 before: Basis = n.po_node.global_transform.basis.orthonormalized ()
 mouse_motion (p0)
 mouse_button (p0, True)
 k in range (1, 6):
  mouse_motion (p0 + offset * k / 5.0, MOUSE_BUTTON_MASK_LEFT)
 mouse_button (p0 + offset, False)
 mouse_motion (p0 + offset + Vector2 (300, 300))
 after: Basis = n.po_node.global_transform.basis.orthonormalized ()
 (after * before.inverse ()).get_rotation_quaternion ()




 test_line_handle (project: SpritesheetEditor):
 layer = project.create_po_object ('shader3dlayer', False)
 wait (3)
 n = project.create_po_object ('node3d', False, {'parent': layer})
 wait (3)
 .request_selection (True, True)
 wait (4)
 tool = n.transform_tooltip
 ('line_tool_exists', is_instance_valid (tool), True)
 ! is_instance_valid (tool):
  
 g in tool.grabs_all:
  .gui_input.connect (_log_ring_press.bind (g))
 angles: = []

 cfg in [[Vector3 (0, 0, 0), 1, Vector3 (0, 0, 0)], [Vector3 (0, 0, 0), 1, Vector3 (0, 90, 30)],
   Vector3 (-60, 20, 0), 1, Vector3 (0, 90, 30)], [Vector3 (-60, 20, 0), 1, Vector3 (40, -30, 70)],
   Vector3 (-30, 45, 0), 1, Vector3 (40, -30, 70)], [Vector3 (-30, 45, 0), 0, Vector3 (40, -30, 70)],
   Vector3 (0, 0, 0), 0, Vector3 (0, 0, 0)]]:
  .input_camera_projection.request_set_value (cfg [1])
  .input_camera_rotation_3d.request_set_value (cfg [0])
  .input_object_rotation_3d.request_set_value (cfg [2])
  wait (6)
  label: = 'line_cam%s_%s_obj%s' % [cfg [0], ['persp', 'ortho'] [cfg [1]], cfg [2]]
  i in 3:
   axis_name: String = ['x', 'y', 'z'] [i]
   g = tool.grabs_rotate_bis [i]
   p = g.get_parent ()
   ! p.is_visible_in_tree () or p.modulate.a == 0.0:
    
   camera: Camera3D = n.get_camera_3d ()
   origin: Vector3 = n.po_node.global_transform.origin
   axis: Vector3 = n.po_node.global_transform.basis.orthonormalized () * [Vector3.RIGHT, Vector3.UP, Vector3.BACK] [i]
   view: Vector3 = PixelOverGeometry3D.project_ray_normal (camera, PixelOverGeometry3D.get_unprojected (camera, origin))

   front: Vector3 = - (view - axis * view.dot (axis)).normalized ()

   o: Vector2 = PixelOverGeometry3D.get_unprojected (camera, origin)
   dir: Vector2 = (PixelOverGeometry3D.get_unprojected (camera, origin + view.cross (axis).normalized ()) - o).normalized ()

   basis_before: Basis = n.po_node.global_transform.basis
   a in [20, 45, 70]:
    (label + '_%s_on_arc_%d' % [axis_name, a], await click (arc_point (tool, i, a)), [str (p.name)])
   (label + '_%s_off_arc_not_grabbed' % axis_name, (await click (arc_point (tool, i, 45) + dir.orthogonal () * 9.0)).has (str (p.name)), False)

   .request_selection (True, True)
   wait (4)
   (label + '_%s_click_no_turn' % axis_name, n.po_node.global_transform.basis.is_equal_approx (basis_before), True)
   mid: = arc_point (tool, i, 45)
   .clear ()
   along: Quaternion = await drag_rotation (n, mid, dir * 30.0)
   deg: = rad_to_deg (along.get_angle ())
   (label + '_%s_pressed_on_line' % axis_name, ring_presses.slice (0, 1), [str (p.name)])
   (label + '_%s_along_turns_around_axis' % axis_name, deg > 2.0 and absf (along.get_axis ().normalized ().dot (axis)) > 0.99, True)
   moved: Vector2 = PixelOverGeometry3D.get_unprojected (camera, origin + Basis (along) * front) - PixelOverGeometry3D.get_unprojected (camera, origin + front)
   (label + '_%s_front_follows_mouse' % axis_name, moved.dot (dir) > 0.0, True)
   .push_back (deg)
   ('line angle %s %s: %.1f' % [label, axis_name, deg])
   .input_object_rotation_3d.request_set_value (cfg [2])
   wait (3)
   across: Quaternion = await drag_rotation (n, mid, dir.orthogonal () * 30.0)
   (label + '_%s_across_no_turn' % axis_name, rad_to_deg (across.get_angle ()) < 1.0, True)
   .input_object_rotation_3d.request_set_value (cfg [2])
   wait (3)
 ('line_handles_found', angles.size () >= 7, True)
 ! angles.is_empty ():
  ('line_same_angle_every_view', angles.max () - angles.min () < 3.0, True)



 test_ring_scaled (project: SpritesheetEditor):
 layer = project.create_po_object ('shader3dlayer', False)
 wait (3)
 n = project.create_po_object ('node3d', False, {'parent': layer})
 wait (3)
 .input_object_scale_3d.request_set_value (Vector3 (100, 80, 130))
 wait (2)
 .request_selection (True, True)
 wait (4)
 tool = n.transform_tooltip
 ('scaled_tool_exists', is_instance_valid (tool), True)
 ! is_instance_valid (tool):
  
 g in tool.grabs_all:
  .gui_input.connect (_log_ring_press.bind (g))
 turned_rings: = 0
 cfg in [[1, Vector3 (0, 0, 0)], [0, Vector3 (0, 0, 0)], [1, Vector3 (20, 30, 0)], [0, Vector3 (20, 30, 0)]]:
  .input_camera_projection.request_set_value (cfg [0])
  .input_camera_rotation_3d.request_set_value (Vector3 (-30, 45, 0))
  .input_object_rotation_3d.request_set_value (cfg [1])
  wait (6)
  label: = 'scaled_%s_obj%s' % [['persp', 'ortho'] [cfg [0]], cfg [1]]
  i in 3:
   axis_name: String = ['x', 'y', 'z'] [i]
   g = tool.grabs_rotate [i]
   p = g.get_parent ()
   ! p.is_visible_in_tree () or p.modulate.a == 0.0:
    
   pts: = []
   a in [30, 40, 50, 60, 70]:
    .push_back (ring_point (g, a))
   before: Basis = n.po_node.global_transform.basis.orthonormalized ()
   axis: Vector3 = before * [Vector3.RIGHT, Vector3.UP, Vector3.BACK] [i]
   .clear ()
   mouse_motion (pts [0])
   mouse_button (pts [0], True)
   k in range (1, pts.size ()):
    mouse_motion (pts [k], MOUSE_BUTTON_MASK_LEFT)
   mouse_button (pts.back (), False)
   mouse_motion (pts.back () + Vector2 (300, 300))
   after: Basis = n.po_node.global_transform.basis.orthonormalized ()
   rel: Quaternion = (after * before.inverse ()).get_rotation_quaternion ()
   turned: = rad_to_deg (rel.get_angle ()) > 2.0
   (label + '_%s_pressed_on_ring' % axis_name, ring_presses.slice (0, 1), [str (p.name)])
   (label + '_%s_turns_around_axis' % axis_name, [turned, turned and absf (rel.get_axis ().normalized ().dot (axis.normalized ())) > 0.99], [True, True])
   (label + '_%s_scale_kept' % axis_name, n.input_object_scale_3d.get_value (), Vector3 (100, 80, 130), 0.5)
   turned:
    += 1
   .input_object_rotation_3d.request_set_value (cfg [1])
   wait (3)
 ('scaled_rings_found', turned_rings >= 8, True)

 _ready ():
 .load_settings ()
 .start_session ()
 ()
 ()
 test_manager (await new_project ())
 test_global_rotation (await new_project ())
 test_tool (await new_project ())
 test_ring_pick (await new_project ())
 test_line_handle (await new_project ())
 test_ring_scaled (await new_project ())
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)