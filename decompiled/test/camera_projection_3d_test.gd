extends Node







 failures: = 0

 CANVAS: = Vector2 (128, 96)

 AREA: = Rect2 (20, 10, 64, 48)
 CENTER: = Vector2 (52, 34)
 ROT: = Vector3 (-30, 45, 0)
 PIXELS: = [Vector2 (10, 12), Vector2 (52, 34), Vector2 (117, 81), Vector2 (4, 90), Vector2 (64, 48)]

 check (label: String, got, expected):
 str (got) == str (expected):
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

 setup_canvas (project: SpritesheetEditor, fit: = False):
 canvas = project.main_canvas
 .input_canvas_fit_childs.request_set_value (fit)
 .input_canvas_max_size.request_set_value (CANVAS)
 wait (1)
 ! fit:
  .input_area_position.request_set_value (AREA.position)
  .input_area_size.request_set_value (AREA.size)
 wait (3)

 new_layer (project: SpritesheetEditor, projection: int):
 l3 = project.create_po_object ('shader3dlayer', False)
 wait (3)
 .input_camera_projection.request_set_value (projection)
 .input_camera_fov.request_set_value (50.0)
 .input_camera_rotation_3d.request_set_value (ROT)
 wait (3)
 l3


 view_through_camera (project: SpritesheetEditor, l3, projection: int):
 cam = project.create_po_object ('camera3d', False, {'parent': l3})
 wait (3)
 .input_camera3d_projection.request_set_value (projection)
 .input_camera3d_fov.request_set_value (40.0)
 .input_camera_zoom.request_set_value (2.0)
 .input_camera_pixel_snap.request_set_value (False)
 .input_object_position_3d.request_set_value (cam.input_object_position_3d.get_value () + Vector3 (0.3, -0.2, 0.4))
 .input_object_rotation_3d.request_set_value (Vector3 (-20, 30, 5))
 wait (3)
 .input_layer_camera.request_set_value (cam)
 wait (5)
 cam

 near (a: Vector2, b: Vector2, tolerance: = 0.5) -> bool:
 a.distance_to (b) < tolerance

 unproj (l3, p: Vector3) -> Vector2:
 l3.po_node.camera.unproject_position (p)

 all_pixels_back (l3, to_3d: Callable) -> bool:
 ok: = True
 px in PIXELS:
  p = to_3d.call (px)
  ! (p is Vector3) or ! near (unproj (l3, p), px):
   ('  pixel %s -> %s' % [px, unproj (l3, p) if p is Vector3 else p])
   = False
 ok

 tilted_plane (l3) -> Plane:
 Plane (Vector3 (0.3, 1.0, 0.2).normalized (), l3.po_node.layer_3dposition.global_position + Vector3 (0.1, -0.3, 0.2))


 check_round_trips (project: SpritesheetEditor, l3, n, tag: String):
 rc: Camera3D = l3.po_node.camera
 plane: = tilted_plane (l3)
 ('get_projected_' + tag, all_pixels_back (l3, func (px): return PixelOverGeometry3D.get_projected (rc, px)), True)
 ('get_projected_plane_' + tag, all_pixels_back (l3, func (px): return PixelOverGeometry3D.get_projected (rc, px, plane)), True)
 ('ray_helpers_' + tag, all_pixels_back (l3, func (px): return PixelOverGeometry3D.project_ray_origin (rc, px) + PixelOverGeometry3D.project_ray_normal (rc, px) * 3.0), True)
 ('project_position_' + tag, all_pixels_back (l3, func (px): return PixelOverGeometry3D.project_position (rc, px, 2.5)), True)

 p: Vector3 = PixelOverGeometry3D.get_projected (rc, PIXELS [0])
 ('get_projected_pivot_depth_' + tag, is_equal_approx (- (rc.global_transform.affine_inverse () * p).z, rc.position.z), True)

 tool = preload ('res://scene/editor/tool/transform_tool_visual_3d.tscn').instantiate ()
 .main_node = project
 .linked_po_node = n
 porigin: Vector3 = n.get_global_transform ().origin
 offset = tool._get_offset_on_plane (Vector2 (7, -5), porigin, plane)
 .free ()
 ('tool_offset_on_plane_' + tag, offset is Vector3 and near (unproj (l3, porigin + offset), unproj (l3, porigin) + Vector2 (7, -5)), True)

 target: Vector2 = n.get_global_position () + Vector2 (13, -9)
 .set_global_position (target)
 wait (3)
 ('set_global_position_' + tag, near (n.get_global_position (), target), True)

 o: Vector3 = n.get_global_transform ().origin
 canvas = PixelOverCopyTransform.to_canvas (n, o)
 moved = PixelOverCopyTransform.from_canvas (n, canvas + Vector2 (20, -10), o)
 ('from_canvas_' + tag, moved is Vector3 and near (PixelOverCopyTransform.to_canvas (n, moved), canvas + Vector2 (20, -10)), True)
 ('from_canvas_keeps_depth_' + tag, moved is Vector3 and is_equal_approx (PixelOverCopyTransform.get_depth (n, moved), PixelOverCopyTransform.get_depth (n, o)), True)

 test_round_trip_off_center_perspective (project: SpritesheetEditor):
 l3 = await new_layer (project, 0)
 setup_canvas (project)
 n = project.create_po_object ('node3d', False, {'parent': l3})
 wait (3)
 view_through_camera (project, l3, 0)
 ('off_center_is_frustum', l3.po_node.camera.projection, Camera3D.PROJECTION_FRUSTUM)
 check_round_trips (project, l3, n, 'frustum')

 rc: Camera3D = l3.po_node.camera
 pivot: Vector3 = PixelOverCopyTransform.get_point_at_depth (n, rc.position.z)
 ('factor_frustum_pivot', is_equal_approx (PixelOverCopyTransform.perspective_factor (n, pivot), 1.0), True)
 ('factor_frustum_farther', is_equal_approx (PixelOverCopyTransform.perspective_factor (n, PixelOverCopyTransform.get_point_at_depth (n, rc.position.z * 2.0)), 0.5), True)

 test_round_trip_centered_perspective (project: SpritesheetEditor):
 l3 = await new_layer (project, 0)
 setup_canvas (project, True)
 n = project.create_po_object ('node3d', False, {'parent': l3})
 wait (3)
 view_through_camera (project, l3, 0)
 ('centered_is_perspective', l3.po_node.camera.projection, Camera3D.PROJECTION_PERSPECTIVE)
 check_round_trips (project, l3, n, 'centered')

 test_round_trip_ortho (project: SpritesheetEditor):
 l3 = await new_layer (project, 1)
 setup_canvas (project)
 n = project.create_po_object ('node3d', False, {'parent': l3})
 wait (3)
 view_through_camera (project, l3, 1)
 ('ortho_has_offset', absf (l3.po_node.camera.h_offset) > 0.01 and absf (l3.po_node.camera.v_offset) > 0.01, True)
 check_round_trips (project, l3, n, 'ortho')


 test_follower_off_center (project: SpritesheetEditor):
 l3 = await new_layer (project, 0)
 setup_canvas (project)
 f3 = project.create_po_object ('node3d', False, {'parent': l3})
 t2 = project.create_po_object ('node2d', False)
 wait (3)
 .input_object_position.request_set_value (Vector2 (30, 25))
 view_through_camera (project, l3, 0)
 .input_object_constraint_select.request_set_value (3)
 .input_object_constraint_copy_target.request_set_value (t2)
 wait (5)
 landed = PixelOverCopyTransform.to_canvas (f3, f3.get_global_transform ().origin)
 ('follower_on_target', landed is Vector2 and near (landed, t2.get_global_position ()), True)
 .input_object_position.request_set_value (Vector2 (-12, 40))
 wait (5)
 = PixelOverCopyTransform.to_canvas (f3, f3.get_global_transform ().origin)
 ('follower_follows_target', landed is Vector2 and near (landed, t2.get_global_position ()), True)



 test_helpers_match_engine (project: SpritesheetEditor):
 projection in [0, 1]:
  l3 = await new_layer (project, projection)
  setup_canvas (project)
  rc: Camera3D = l3.po_node.camera
  same: = True
  px in PIXELS:
   = same and PixelOverGeometry3D.project_ray_origin (rc, px) == rc.project_ray_origin (px)
   = same and PixelOverGeometry3D.project_ray_normal (rc, px) == rc.project_ray_normal (px)
   = same and PixelOverGeometry3D.project_position (rc, px, 3.0) == rc.project_position (px, 3.0)
  ('layer_camera_engine_results_%d' % projection, same, True)
 vp: = SubViewport.new ()
 .size = Vector2i (CANVAS)
 (vp)
 c: = Camera3D.new ()
 .add_child (c)
 .transform = Transform3D (Basis.from_euler (Vector3 (-0.4, 0.7, 0.1)), Vector3 (1, 2, 3))
 .keep_aspect = Camera3D.KEEP_HEIGHT
 .set_frustum (0.04, Vector2.ZERO, 0.05, 100.0)
 wait (1)
 same_engine: = True
 px in PIXELS:
  = same_engine and PixelOverGeometry3D.project_ray_origin (c, px).is_equal_approx (c.project_ray_origin (px))
  = same_engine and PixelOverGeometry3D.project_ray_normal (c, px).is_equal_approx (c.project_ray_normal (px))
  = same_engine and PixelOverGeometry3D.project_position (c, px, 3.0).is_equal_approx (c.project_position (px, 3.0))
 ('symmetric_frustum_matches_engine', same_engine, True)

 .set_frustum (0.04, Vector2 (0.006, -0.004), 0.05, 100.0)
 wait (1)
 back: = True
 engine_off: = False
 px in PIXELS:
  = back and near (c.unproject_position (PixelOverGeometry3D.project_position (c, px, 3.0)), px, 0.01)
  = back and near (c.unproject_position (PixelOverGeometry3D.project_ray_origin (c, px) + PixelOverGeometry3D.project_ray_normal (c, px) * 3.0), px, 0.01)
  = engine_off or ! near (c.unproject_position (c.project_position (px, 3.0)), px)
 ('lens_shift_helpers_exact', back, True)
 ('lens_shift_engine_off', engine_off, True)
 .queue_free ()



 check_follow (project: SpritesheetEditor, l3, follower, t2, tag: String):
 p0: Vector3 = follower.get_global_transform ().origin
 wait (10)
 p1: Vector3 = follower.get_global_transform ().origin
 wait (20)
 p2: Vector3 = follower.get_global_transform ().origin
 ('follow_no_drift_' + tag, p0.is_equal_approx (p1) and p1.is_equal_approx (p2), True)
 .input_object_position.request_set_value (Vector2 (50, 40))
 wait (5)
 q0: Vector3 = follower.get_global_transform ().origin
 wait (20)
 q1: Vector3 = follower.get_global_transform ().origin
 ('follow_moved_' + tag, ! q0.is_equal_approx (p2), True)
 ('follow_no_drift_after_move_' + tag, q0.is_equal_approx (q1), True)

 .po_project_settings_manager.input_view_camera_result.request_set_value (False)
 wait (10)
 ('follow_raw_same_place_' + tag, follower.get_global_transform ().origin.is_equal_approx (q1), True)
 landed = PixelOverCopyTransform.to_canvas (follower, follower.get_global_transform ().origin)
 ('follow_raw_on_target_' + tag, landed is Vector2 and near (landed, t2.get_global_position ()), True)


 test_camera_parent_follows_target (project: SpritesheetEditor, projection: int):
 l3 = await new_layer (project, projection)
 setup_canvas (project)
 t2 = project.create_po_object ('node2d', False)
 holder = project.create_po_object ('node3d', False, {'parent': l3})
 wait (3)
 .input_object_position.request_set_value (Vector2 (30, 25))
 cam = project.create_po_object ('camera3d', False, {'parent': holder})
 wait (3)
 .input_camera_pixel_snap.request_set_value (False)
 .input_layer_camera.request_set_value (cam)
 wait (5)
 .input_object_constraint_select.request_set_value (3)
 .input_object_constraint_copy_target.request_set_value (t2)
 wait (5)
 ('holder_active_camera_%d' % projection, l3.active_camera, cam)
 check_follow (project, l3, holder, t2, 'holder_%d' % projection)



 test_camera_follows_target (project: SpritesheetEditor, projection: int):
 l3 = await new_layer (project, projection)
 setup_canvas (project)
 t2 = project.create_po_object ('node2d', False)
 wait (3)
 .input_object_position.request_set_value (Vector2 (30, 25))
 cam = project.create_po_object ('camera3d', False, {'parent': l3})
 wait (3)
 .input_camera_pixel_snap.request_set_value (False)
 xf: Transform3D = cam.get_global_transform ()
 .set_global_transform (Transform3D (xf.basis, xf.origin - xf.basis.z.normalized () * 1.5))
 wait (3)
 .input_layer_camera.request_set_value (cam)
 wait (5)
 .input_object_constraint_select.request_set_value (3)
 .input_object_constraint_copy_target.request_set_value (t2)
 wait (5)
 ('cam_active_camera_%d' % projection, l3.active_camera, cam)
 check_follow (project, l3, cam, t2, 'cam_%d' % projection)

 origins_over (m, frames: int) -> Array:
 res: = []
 i in frames:
  wait (1)
  .push_back (m.get_global_transform ().origin)
 res

 is_still (origins: Array) -> bool:
 origins.all (func (o): return o.is_equal_approx (origins [0]))



 test_holder_follows_other_layer (project: SpritesheetEditor, both: bool, projection: int):
 tag: = '%s_%d' % ['both' if both else 'b_only', projection]
 la = await new_layer (project, projection)
 lb = await new_layer (project, projection)
 setup_canvas (project, True)
 holder = project.create_po_object ('node3d', False, {'parent': la})
 t = project.create_po_object ('node3d', False, {'parent': lb})
 wait (3)
 .input_object_position_3d.request_set_value (t.input_object_position_3d.get_value () + Vector3 (0.5, 0.3, -0.2))
 cam = project.create_po_object ('camera3d', False, {'parent': holder})
 wait (3)
 .input_camera_pixel_snap.request_set_value (False)
 both:
  .input_layer_camera.request_set_value (cam)
 .input_layer_camera.request_set_value (cam)
 wait (5)
 .input_object_constraint_select.request_set_value (3)
 .input_object_constraint_copy_target.request_set_value (t)
 wait (5)
 first: = await origins_over (holder, 30)
 ('other_layer_no_oscillation_' + tag, is_still (first), True)
 ! is_still (first):
  ('  holder: %s' % [first.slice (0, 6)])

 o: Vector3 = holder.get_global_transform ().origin
 held = PixelOverCopyTransform.to_canvas (holder, o, holder)
 target_px = PixelOverCopyTransform.to_canvas (t, t.get_global_transform ().origin, holder)
 ('other_layer_on_target_' + tag, held is Vector2 and target_px is Vector2 and near (held, target_px), True)
 .input_object_position_3d.request_set_value (t.input_object_position_3d.get_value () + Vector3 (-0.4, 0.2, 0.1))
 wait (5)
 second: = await origins_over (holder, 30)
 ('other_layer_follows_move_' + tag, ! second [0].is_equal_approx (first [0]), True)
 ('other_layer_no_oscillation_after_move_' + tag, is_still (second), True)


 test_camera_carrier_as_target (project: SpritesheetEditor, projection: int):
 l3 = await new_layer (project, projection)
 other = await new_layer (project, projection)
 setup_canvas (project)
 character = project.create_po_object ('node3d', False, {'parent': l3})
 wait (3)
 .input_object_position_3d.request_set_value (Vector3 (0.4, -0.3, 0.2))
 cam = project.create_po_object ('camera3d', False, {'parent': character})
 wait (3)
 .input_camera_pixel_snap.request_set_value (False)
 .input_camera3d_projection.request_set_value (projection)
 .input_layer_camera.request_set_value (cam)
 wait (5)
 f2 = project.create_po_object ('node2d', False)
 f3 = project.create_po_object ('node3d', False, {'parent': other})
 wait (3)
 f in [f2, f3]:
  .input_object_constraint_select.request_set_value (3)
  .input_object_constraint_copy_target.request_set_value (character)
 wait (5)
 drawn: Vector2 = unproj (l3, character.get_global_transform ().origin) + l3.po_node.get_canvas_position ()
 ('carrier_2d_follower_on_drawn_%d' % projection, near (f2.get_global_position (), drawn), True)
 f3_px = PixelOverCopyTransform.to_canvas (f3, f3.get_global_transform ().origin)
 ('carrier_3d_follower_on_drawn_%d' % projection, f3_px is Vector2 and near (f3_px, drawn), True)

 .input_object_position_3d.request_set_value (Vector3 (-0.5, 0.2, 0.3))
 wait (5)
 still: = await origins_over (f3, 20)
 = unproj (l3, character.get_global_transform ().origin) + l3.po_node.get_canvas_position ()
 ('carrier_2d_follower_after_move_%d' % projection, near (f2.get_global_position (), drawn), True)
 = PixelOverCopyTransform.to_canvas (f3, f3.get_global_transform ().origin)
 ('carrier_3d_follower_after_move_%d' % projection, f3_px is Vector2 and near (f3_px, drawn) and is_still (still), True)



 test_2d_holder_follows (project: SpritesheetEditor):
 l3 = await new_layer (project, 1)
 setup_canvas (project)
 t3 = project.create_po_object ('node3d', False, {'parent': l3})
 l2 = project.create_po_object ('shader2dlayer', False)
 l2b = project.create_po_object ('shader2dlayer', False)
 wait (3)
 h2 = project.create_po_object ('node2d', False, {'parent': l2})
 t2 = project.create_po_object ('node2d', False, {'parent': l2b})
 wait (3)
 cam2 = project.create_po_object ('camera2d', False, {'parent': h2})
 wait (3)
 .input_object_position.request_set_value (Vector2 (30, 25))
 .input_object_position_3d.request_set_value (Vector3 (0.3, 0.2, 0))
 .input_layer_camera.request_set_value (cam2)
 wait (3)
 target in [t3, t2]:
  tag: = '3d' if target == t3 else '2d'
  .input_object_constraint_select.request_set_value (3)
  .input_object_constraint_copy_target.request_set_value (target)
  wait (5)
  p: = []
  i in 30:
   wait (1)
   .push_back (h2.get_global_position ())
  ('  probe 2d holder %s: %s' % [tag, p.slice (0, 4)])
  ('2d_holder_no_drift_' + tag, p.all (func (v): return v.is_equal_approx (p [0])), True)
  ('2d_holder_active_' + tag, l2.active_camera, cam2)



 test_helper_guards (project: SpritesheetEditor):
 c: = Camera3D.new ()
 .set_frustum (0.04, Vector2 (0.006, -0.004), 0.05, 100.0)
 ('guard_out_of_tree', [PixelOverGeometry3D.project_ray_origin (c, Vector2 (5, 5)), PixelOverGeometry3D.project_ray_normal (c, Vector2 (5, 5)), PixelOverGeometry3D.project_position (c, Vector2 (5, 5), 2.0)], [Vector3 (), Vector3 (), Vector3 ()])
 vp: = SubViewport.new ()
 .size = Vector2i (0, 0)
 (vp)
 .add_child (c)
 wait (1)
 results: = [PixelOverGeometry3D.project_ray_origin (c, Vector2 (5, 5)), PixelOverGeometry3D.project_ray_normal (c, Vector2 (5, 5)), PixelOverGeometry3D.project_position (c, Vector2 (5, 5), 2.0)]
 ('guard_small_viewport_finite', results.all (func (v): return v.is_finite ()), True)
 .queue_free ()



 test_hover_pick (project: SpritesheetEditor):
 l3 = await new_layer (project, 0)
 setup_canvas (project)

 n = project.create_po_object ('image3d', False, {'parent': l3})
 wait (3)
 .input_image.set_value (square_image (Color.RED, 8))
 .input_object_position_3d.request_set_value (Vector3 (0.1, 0.1, 0))
 view_through_camera (project, l3, 0)
 ('pick_frustum_view', l3.po_node.camera.projection, Camera3D.PROJECTION_FRUSTUM)

 back = project.create_po_object ('image3d', False, {'parent': l3})
 wait (3)
 .input_image.set_value (square_image (Color.BLUE, 8))
 rc: Camera3D = l3.po_node.camera
 .set_global_transform (Transform3D (Basis (), n.get_global_transform ().origin - rc.global_transform.basis.z.normalized () * 3.0))
 wait (5)
 tool = n.transform_tooltip
 cont = project.transform_tooltips_cont
 ('pick_tool_exists', is_instance_valid (tool) and tool.get_parent () == cont, True)
 ! is_instance_valid (tool):
  

 t in cont.get_children ():
  t != tool and t is TransformTool:
   .selectionable = False
 ('pick_tool_selectionable', tool.is_selectionable (), True)
 px: = unproj (l3, n.get_global_transform ().origin)
 ('pick_target_on_canvas', Rect2 (Vector2.ZERO, CANVAS).has_point (px), True)
 ! await hover (tool, px):
  ('SKIP: test_hover_pick needs a mouse position the test can set (headless)')
  
 ('pick_at_drawn_pixel', tool.mouse_filter, Control.MOUSE_FILTER_STOP)
 hover (tool, px + Vector2 (40, 30))
 ('no_pick_away', tool.mouse_filter, Control.MOUSE_FILTER_IGNORE)

 square_image (color: Color, size: = 4) -> Image:
 img: = Image.create_empty (size, size, False, Image.FORMAT_RGBA8)
 .fill (color)
 img


 hover (tool, px: Vector2) -> bool:
 root_pos: Vector2 = tool.vp_node_container.get_global_transform_with_canvas () * ((px + tool.get_canvas_offset ()) * tool._get_zoom ())
 ev: = InputEventMouseMotion.new ()
 .position = root_pos
 .global_position = root_pos
 .parse_input_event (ev)
 wait (2)
 near (tool.get_target_local_mouse_pos (), px, 0.01)

 run (test: Callable):
 project: = await new_project ()
 test.call (project)
 is_instance_valid (project):
  .queue_free ()
 wait (3)

 _ready ():
 .load_settings ()
 .start_session ()
 run (test_round_trip_off_center_perspective)
 run (test_round_trip_centered_perspective)
 run (test_round_trip_ortho)
 run (test_follower_off_center)
 run (test_helpers_match_engine)
 projection in [1, 0]:
  run (test_camera_parent_follows_target.bind (projection))
  run (test_camera_follows_target.bind (projection))
  both in [True, False]:
   run (test_holder_follows_other_layer.bind (both, projection))
  run (test_camera_carrier_as_target.bind (projection))
 run (test_2d_holder_follows)
 run (test_helper_guards)
 run (test_hover_pick)
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)