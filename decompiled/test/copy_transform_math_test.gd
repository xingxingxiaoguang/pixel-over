extends Node




 failures: = 0

 check (label: String, got, expected):
 str (got) == str (expected):
  ('TESTPASS: ' + label + ' -> ' + str (got))
 :
  += 1
  ('TESTFAIL: ' + label + " -> got '" + str (got) + "' expected '" + str (expected) + "'")

 wait (frames: int):
 i in frames:
  get_tree ().process_frame

 _ready ():
 .load_settings ()
 .start_session ()
 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 wait (2)
 layer = project.create_po_object ('shader3dlayer', False)
 wait (2)
 .input_camera_projection.request_set_value (0)
 wait (2)
 n = project.create_po_object ('node3d', False, {'parent': layer})
 bone3d = project.create_po_object ('bone3d', False, {'parent': layer})
 wait (2)
 .input_object_position_3d.request_set_value (Vector3 (0.3, -0.2, 0.1))
 .input_object_rotation_3d.request_set_value (Vector3 (10, 20, 30))
 .input_object_rotation_3d.request_set_value (Vector3 (0, 0, 40))
 wait (3)

 o: Vector3 = n.get_global_transform ().origin
 canvas = PixelOverCopyTransform.to_canvas (n, o)
 ('to_canvas_matches_manager', canvas is Vector2 and canvas.is_equal_approx (n.get_global_position ()), True)
 back = PixelOverCopyTransform.from_canvas (n, canvas, o)
 ('roundtrip', back is Vector3 and back.is_equal_approx (o), True)

 moved = PixelOverCopyTransform.from_canvas (n, canvas + Vector2 (20, -10), o)
 cam: Camera3D = n.get_camera_3d ()
 depth: = func (p: Vector3): return - (cam.global_transform.affine_inverse () * p).z
 ('from_canvas_keeps_depth', is_equal_approx (depth.call (moved), depth.call (o)), True)
 ('from_canvas_screen_pos', PixelOverCopyTransform.to_canvas (n, moved).distance_to (canvas + Vector2 (20, -10)) < 0.01, True)

 pivot: Vector3 = layer.po_node.layer_3dposition.global_position
 ('factor_at_pivot', is_equal_approx (PixelOverCopyTransform.perspective_factor (n, pivot), 1.0), True)
 farther: Vector3 = o + PixelOverCopyTransform.view_axis (n) * 2.0
 ('factor_farther_smaller', PixelOverCopyTransform.perspective_factor (n, farther) < PixelOverCopyTransform.perspective_factor (n, o), True)

 ang0 = PixelOverCopyTransform.screen_angle (n, o, PixelOverCopyTransform.get_main_axis (n))
 ('main_axis_angle_valid', ang0 is float, True)
 rolled: Basis = PixelOverCopyTransform.roll_around_view (n, n.get_global_transform ().basis, 90.0)
 ang1 = PixelOverCopyTransform.screen_angle (n, o, rolled.x.normalized ())

 ('roll_clockwise_90_perspective', ang1 is float and absf (wrapf (ang1 - ang0, -180, 180) - 90.0) < 1.0, True)

 ('degenerate_axis_null', PixelOverCopyTransform.screen_angle (n, o, (cam.global_transform.origin - o).normalized ()), None)
 behind: Vector3 = cam.global_transform.origin - PixelOverCopyTransform.view_axis (n) * 5.0
 ('behind_camera_null', PixelOverCopyTransform.to_canvas (n, behind), None)
 ('camera_basis_orthonormal', PixelOverCopyTransform.camera_basis (n).is_equal_approx (cam.global_transform.basis.orthonormalized ()), True)

 ('bone_main_axis_y', PixelOverCopyTransform.get_main_axis (bone3d).is_equal_approx (bone3d.get_global_transform ().basis.y.normalized ()), True)
 ('node_main_axis_x', PixelOverCopyTransform.get_main_axis (n).is_equal_approx (n.get_global_transform ().basis.x.normalized ()), True)

 .input_camera_projection.request_set_value (1)
 wait (3)
 ('factor_ortho', PixelOverCopyTransform.perspective_factor (n, o + PixelOverCopyTransform.view_axis (n) * 2.0), 1.0)
 o_ortho: Vector3 = n.get_global_transform ().origin
 a0 = PixelOverCopyTransform.screen_angle (n, o_ortho, PixelOverCopyTransform.get_main_axis (n))
 r: Basis = PixelOverCopyTransform.roll_around_view (n, n.get_global_transform ().basis, 90.0)
 a1 = PixelOverCopyTransform.screen_angle (n, o_ortho, r.x.normalized ())
 ('roll_clockwise_90_ortho', a0 is float and a1 is float and absf (wrapf (a1 - a0, -180, 180) - 90.0) < 0.01, True)

 ('TESTDONE failures=' + str (failures))
 ().quit (failures)