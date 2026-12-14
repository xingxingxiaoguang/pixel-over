extends Node









 failures: = 0

 CANVAS: = Vector2 (128, 96)
 AREA: = Rect2 (20, 10, 64, 48)
 ROT: = Vector3 (-30, 45, 0)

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


 setup_area (project: SpritesheetEditor, area: = AREA):
 canvas = project.main_canvas
 .input_canvas_fit_childs.request_set_value (False)
 .input_canvas_max_size.request_set_value (CANVAS)
 wait (1)
 .input_area_position.request_set_value (area.position)
 .input_area_size.request_set_value (area.size)
 wait (3)

 set_camera_result (project: SpritesheetEditor, value: bool):
 .po_project_settings_manager.input_view_camera_result.request_set_value (value)
 wait (5)

 setup_anim (project: SpritesheetEditor, fps: float) -> PixelOverAnimation:
 .create_po_object ('animation', True, {'name': 'anim'})
 wait (2)
 .input_rest_pose_mode_data.request_set_value (1)
 wait (2)
 anim: PixelOverAnimation = project.current_animation
 .input_fps.request_set_value (fps)
 .input_length.request_set_value (1.0)
 .input_loop.request_set_value (True)
 wait (2)
 anim

 square_image (color: Color, size: = Vector2i (4, 4)) -> Image:
 img: = Image.create_empty (size.x, size.y, False, Image.FORMAT_RGBA8)
 .fill (color)
 img

 new_sprite (project: SpritesheetEditor, parent, pos: Vector2, size: = Vector2i (4, 4), color: = Color.RED):
 s = project.create_po_object ('sprite', False, {'parent': parent})
 wait (3)
 .input_image.set_value (square_image (color, size))
 .input_object_position.request_set_value (pos)
 .input_object_scale.request_set_value (Vector2 (100, 100))
 wait (3)
 s

 new_layer_3d (project: SpritesheetEditor, projection: = 1):
 l3 = project.create_po_object ('shader3dlayer', False)
 wait (3)
 .input_camera_projection.request_set_value (projection)
 .input_camera_rotation_3d.request_set_value (ROT)
 wait (3)
 l3

 new_camera_3d (project: SpritesheetEditor, parent):
 cam = project.create_po_object ('camera3d', False, {'parent': parent})
 wait (3)
 cam

 use_camera (layer, cam):
 .input_layer_camera.request_set_value (cam)
 wait (5)

 eye (cam) -> Transform3D:
 cam.get_global_transform ().orthonormalized ()


 rel_basis (l3) -> Basis:
 l3.po_node.layer_3dposition.global_transform.basis.orthonormalized ().inverse () * l3.po_node.camera.global_transform.basis.orthonormalized ()

 root_px (l3) -> Vector2:
 l3.po_node.camera.unproject_position (l3.po_node.layer_3dposition.global_position)


 camera_state (l3) -> Dictionary:
 node = l3.po_node
 res: = {'root': node.layer_3dposition.transform, 'cont': node.camera.get_parent ().transform}
 i in node.cameras.size ():
  c: Camera3D = node.cameras [i]
  ['camera_%d' % i] = [c.global_transform, c.projection, c.fov, c.size, c.h_offset, c.v_offset, c.frustum_offset]
 res

 approx_equal (a, b) -> bool:
 a is Dictionary:
  ! (b is Dictionary) or a.size () != b.size ():
   False
  k in a:
   ! b.has (k) or ! approx_equal (a [k], b [k]):
    False
  True
 a is Array:
  ! (b is Array) or a.size () != b.size ():
   False
  i in a.size ():
   ! approx_equal (a [i], b [i]):
    False
  True
 a is float:
  is_equal_approx (a, b)
 a is Transform3D or a is Transform2D or a is Vector2 or a is Vector3 or a is Basis or a is Rect2:
  a.is_equal_approx (b)
 a == b

 aabb (points: Array) -> Rect2:
 r: = Rect2 (points [0], Vector2.ZERO)
 p in points:
  = r.expand (p)
 r

 has_use_cameras (project: SpritesheetEditor) -> bool:
 'input_use_cameras' in project.po_exporter:
  True
 += 1
 ('TESTFAIL: input_use_cameras missing')
 False

 out_dir (sub: String) -> String:
 ProjectSettings.globalize_path ('user://resources/camera_export_test').path_join (sub)


 prepare_export (project: SpritesheetEditor, sub: String, use_cameras: bool) -> String:
 em = project.po_exporter
 folder: = out_dir (sub)
 .delete_dir_rec (folder)
 .make_dir_recursive_absolute (folder)
 .input_export_reveal.set_value (False)
 .input_anim_folder_structure.set_value (0)
 .input_path.set_value (folder.path_join ('out.png'))
 'input_use_cameras' in em:
  .input_use_cameras.set_value (use_cameras)
 folder



 run_export (project: SpritesheetEditor, on_frame: = Callable ()) -> Dictionary:
 em = project.po_exporter
 state: = {'done': False, 'err': -1, 'frames': 0}
 done_cb: = func (err):
  .done = True
  .err = err
 .finish_loading.connect (done_cb, CONNECT_ONE_SHOT)
 frame_cb: = func (animation, frame_idx, direction):
  .frames += 1
  on_frame.is_valid ():
   .call (animation, frame_idx, direction)
 has_hook: bool = em.has_signal ('export_frame_ready')
 has_hook:
  .export_frame_ready.connect (frame_cb)
 :
  += 1
  ('TESTFAIL: export_frame_ready signal missing')
 .reset_temp_folder ()
 ._start_export_project ()
 waited: = 0
 ! state.done and waited < 900:
  wait (1)
  += 1
 has_hook and em.export_frame_ready.is_connected (frame_cb):
  .export_frame_ready.disconnect (frame_cb)
 ! state.done:
  += 1
  ('TESTFAIL: export never finished')
 wait (3)
 state



 setup_switch_scene (project: SpritesheetEditor) -> Dictionary:
 l2 = project.create_po_object ('shader2dlayer', False)
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 setup_area (project)
 new_sprite (project, l2, Vector2 (100, 50))
 .input_object_position.request_set_value (Vector2 (102, 52))
 .input_camera_zoom.request_set_value (2.0)
 use_camera (l2, cam)
 cam_view: Transform2D = l2.po_node.get_view_transform ()

 l3 = await new_layer_3d (project)
 target = project.create_po_object ('node3d', False, {'parent': l3})
 wait (3)
 .input_object_position_3d.request_set_value (Vector3 (1.5, 0.5, 0))
 cam3 = await new_camera_3d (project, l3)
 .input_camera_pixel_snap.request_set_value (False)
 .input_camera_zoom.request_set_value (2.0)
 .input_object_position_3d.request_set_value (cam3.input_object_position_3d.get_value () + Vector3 (0.4, -0.3, 0))
 use_camera (l3, cam3)
 follower_layer = project.create_po_object ('shader2dlayer', False)
 wait (3)
 follower = project.create_po_object ('node2d', False, {'parent': follower_layer})
 wait (3)
 .input_object_constraint_select.request_set_value (3)
 .input_object_constraint_copy_target.request_set_value (target)
 wait (5)
 follower_camera_pos: Vector2 = follower.get_global_position ()
 set_camera_result (project, False)
 follower_raw_pos: Vector2 = follower.get_global_position ()
 ('follower_differs_raw_vs_camera', follower_raw_pos.is_equal_approx (follower_camera_pos), False)
 ('raw_before_export', [project.is_camera_result (), l2.active_camera], [False, None])
 {'l2': l2, 'cam': cam, 'cam_view': cam_view, 'follower': follower, 'follower_camera_pos': follower_camera_pos, 'follower_raw_pos': follower_raw_pos}



 test_switch_restore (project: SpritesheetEditor):
 sc: = await setup_switch_scene (project)
 ! has_use_cameras (project):
  
 em = project.po_exporter
 l2 = sc.l2
 ('use_cameras_default_on', em.input_use_cameras.get_value (), True)
 .set_project_saved (True)
 undo_version: int = project.undo_redo.get_version ()

 .input_use_cameras.set_value (True)
 ('switch_on', em._switch_view_for_export (), True)
 wait (5)
 ('switched_to_camera_result', [project.is_camera_result (), l2.active_camera == sc.cam, l2.po_node.get_view_transform ().is_equal_approx (sc.cam_view), sc.follower.get_global_position ().is_equal_approx (sc.follower_camera_pos)], [True, True, True, True])
 ._finalize_export (OK)
 wait (5)
 ('restored_raw', [project.is_camera_result (), l2.active_camera, l2.po_node.has_view_transform (), sc.follower.get_global_position ().is_equal_approx (sc.follower_raw_pos)], [False, None, False, True])
 ('restore_once', em._view_camera_result_before_export, None)

 set_camera_result (project, True)
 .set_project_saved (True)
 .input_use_cameras.set_value (False)
 ('switch_off', em._switch_view_for_export (), True)
 wait (5)
 ('switched_to_raw', [project.is_camera_result (), l2.active_camera, l2.po_node.has_view_transform (), sc.follower.get_global_position ().is_equal_approx (sc.follower_raw_pos)], [False, None, False, True])
 ._finalize_export (OK)
 wait (5)
 ('restored_camera_result', [project.is_camera_result (), l2.active_camera == sc.cam, l2.po_node.get_view_transform ().is_equal_approx (sc.cam_view)], [True, True, True])

 .input_use_cameras.set_value (True)
 ('same_view_no_switch', em._switch_view_for_export (), False)
 ._finalize_export (OK)
 wait (3)
 ('same_view_kept', project.is_camera_result (), True)
 ('no_undo_entry', project.undo_redo.get_version (), undo_version)
 ('still_saved', project.project_saved, True)

 .input_use_cameras.set_value (False)
 ._switch_view_for_export ()
 .project_node = None
 ._finalize_export (OK)
 ('no_project_drops_pending', em._view_camera_result_before_export, None)
 .project_node = project


 test_export_mode_switch (project: SpritesheetEditor):
 sc: = await setup_switch_scene (project)
 ! has_use_cameras (project):
  
 l2 = sc.l2
 cam = sc.cam
 cam_view: Transform2D = sc.cam_view
 follower = sc.follower
 follower_camera_pos: Vector2 = sc.follower_camera_pos
 follower_raw_pos: Vector2 = sc.follower_raw_pos

 .set_project_saved (True)
 undo_version: int = project.undo_redo.get_version ()

 folder: = prepare_export (project, 'mode_on', True)
 seen: = []
 res = await run_export (project, func (_a, _i, _d):
  .push_back ([project.is_camera_result (), l2.active_camera == cam, l2.po_node.get_view_transform ().is_equal_approx (cam_view), follower.get_global_position ().is_equal_approx (follower_camera_pos)]))
 ('on_export_ok', [res.err, FileAccess.file_exists (folder.path_join ('out.png'))], [OK, True])
 ('on_exported_through_cameras', seen, [[True, True, True, True]])
 ('on_restored_raw', [project.is_camera_result (), l2.active_camera, l2.po_node.has_view_transform ()], [False, None, False])
 ('on_follower_back_raw', follower.get_global_position ().is_equal_approx (follower_raw_pos), True)
 ('on_no_undo_entry', project.undo_redo.get_version (), undo_version)
 ('on_still_saved', project.project_saved, True)

 set_camera_result (project, True)
 .set_project_saved (True)
 = project.undo_redo.get_version ()
 = prepare_export (project, 'mode_off', False)
 .clear ()
 = await run_export (project, func (_a, _i, _d):
  .push_back ([project.is_camera_result (), l2.active_camera, l2.po_node.has_view_transform (), follower.get_global_position ().is_equal_approx (follower_raw_pos)]))
 ('off_export_ok', [res.err, FileAccess.file_exists (folder.path_join ('out.png'))], [OK, True])
 ('off_exported_raw', seen, [[False, None, False, True]])
 ('off_restored_camera_result', [project.is_camera_result (), l2.active_camera == cam, l2.po_node.get_view_transform ().is_equal_approx (cam_view)], [True, True, True])
 ('off_follower_back_camera', follower.get_global_position ().is_equal_approx (follower_camera_pos), True)
 ('off_no_undo_entry', project.undo_redo.get_version (), undo_version)
 ('off_still_saved', project.project_saved, True)

 = prepare_export (project, 'mode_same', True)
 .clear ()
 = await run_export (project, func (_a, _i, _d): seen.push_back (project.is_camera_result ()))
 ('same_mode', [res.err, seen, project.is_camera_result ()], [OK, [True], True])

 set_camera_result (project, False)
 = prepare_export (project, 'mode_cancel', True)
 .clear ()
 = await run_export (project, func (_a, _i, _d):
  .push_back (project.is_camera_result ())
  .po_exporter.export_progress_dialog.canceled = True)
 ('cancel_seen_camera_result', seen, [True])
 ('cancel_no_file', FileAccess.file_exists (folder.path_join ('out.png')), False)
 ('cancel_restored_raw', [project.is_camera_result (), l2.active_camera, follower.get_global_position ().is_equal_approx (follower_raw_pos)], [False, None, True])


 test_area_selected (project: SpritesheetEditor):
 ! has_use_cameras (project):
  
 em = project.po_exporter
 l2 = project.create_po_object ('shader2dlayer', False)
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 setup_area (project)
 s = await new_sprite (project, l2, Vector2 (100, 50), Vector2i (4, 8))
 .input_object_position.request_set_value (s.get_global_rect ().get_center ())
 .input_object_rotation.request_set_value (90.0)
 .input_camera_zoom.request_set_value (2.0)
 use_camera (l2, cam)
 plain_layer = project.create_po_object ('shader2dlayer', False)
 wait (3)
 plain = await new_sprite (project, plain_layer, Vector2 (30, 20), Vector2i (6, 4))
 .input_object_rotation.request_set_value (30.0)
 wait (3)
 .input_area.set_value (1)
 .request_selection (True, True)
 wait (3)
 ('area_selected_is_sprite', project.get_po_node_selected_or_group (), s)
 view: Transform2D = l2.po_node.get_view_transform ()

 exact: = aabb (Array (s.po_node.get_edges ()).map (func (e): return view * e))
 p: = (exact.position + Vector2 (0.001, 0.001)).floor ()
 expected: = Rect2 (p, (exact.end - Vector2 (0.001, 0.001)).ceil () - p)
 ('area_exact_aabb_size', exact.size.is_equal_approx (Vector2 (16, 8)), True)
 ('area_through_view', em.get_area_rect (), expected)
 ('area_whole_pixels_16x8', [expected.size, expected.position == expected.position.round ()], [Vector2 (16, 8), True])

 .input_object_rotation.request_set_value (30.0)
 .input_camera_zoom.request_set_value (1.5)
 .input_camera_pixel_snap.request_set_value (False)
 wait (3)
 = l2.po_node.get_view_transform ()
 = aabb (Array (s.po_node.get_edges ()).map (func (e): return view * e))
 grown: Rect2 = em.get_area_rect ()
 ('area_turned_covers', [grown.encloses (exact), grown.position == grown.position.floor (), grown.size == grown.size.floor (), grown.size.x - exact.size.x < 2.0, grown.size.y - exact.size.y < 2.0], [True, True, True, True, True])
 .input_object_rotation.request_set_value (90.0)
 .input_camera_zoom.request_set_value (2.0)
 .input_camera_pixel_snap.request_set_value (True)
 wait (3)

 .request_selection (True, True)
 wait (3)
 legacy: Rect2 = plain.get_global_rect ()
 .position += project.main_canvas.get_global_position ()
 ('area_no_camera_legacy', em.get_area_rect (), legacy)

 .request_selection (True, True)
 set_camera_result (project, False)
 = s.get_global_rect ()
 .position += project.main_canvas.get_global_position ()
 ('area_raw_legacy', em.get_area_rect (), legacy)

 .input_use_cameras.set_value (True)
 ._switch_view_for_export ()
 wait (5)
 ('area_switched_through_view', em.get_area_rect (), expected)
 ._finalize_export (OK)
 wait (5)
 ('area_restored_raw', [project.is_camera_result (), em.get_area_rect ()], [False, legacy])
 DisplayServer.get_name () == 'headless':
  

 folder: = prepare_export (project, 'area', True)
 .input_area.set_value (1)
 rects: = []
 res = await run_export (project, func (_a, _i, _d): rects.push_back (em.get_area_rect ()))
 ('area_export_ok', res.err, OK)
 ('area_export_rect_seen', rects, [expected])
 img: = Image.load_from_file (folder.path_join ('out.png'))
 ('area_export_png_size', img.get_size () if img else Vector2i (), Vector2i (16, 8))
 ('area_export_restored_raw', project.is_camera_result (), False)



 test_spin_matches (project: SpritesheetEditor):
 plain = await new_layer_3d (project)
 camd = await new_layer_3d (project)
 .main_canvas.input_canvas_fit_childs.request_set_value (True)
 wait (3)
 cam = await new_camera_3d (project, camd)
 use_camera (camd, cam)
 cam_eye: = eye (cam)
 ('spin_start_same_basis', rel_basis (plain).is_equal_approx (rel_basis (camd)), True)
 state_plain: = camera_state (plain)
 state_camd: = camera_state (camd)
 root_plain: = root_px (plain)
 root_camd: = root_px (camd)
 auto in [Vector3 (0, 90, 0), Vector3 (0, 45, 0), Vector3 (30, 90, 0)]:
  .auto_rotate_value = auto
  .input_camera_rotation_3d.resync ()
  .auto_rotate_value = auto
  .input_camera_rotation_3d.resync ()
  wait (3)
  expected: = Basis.from_euler (Global.deg2radvec3 (ROT + auto))
  ('spin_' + str (auto), rel_basis (plain).is_equal_approx (rel_basis (camd)), True)
  ('spin_expected_' + str (auto), [rel_basis (plain).is_equal_approx (expected), rel_basis (camd).is_equal_approx (expected)], [True, True])
  ('spin_root_on_pixel_' + str (auto), [root_px (plain).distance_to (root_plain) < 0.01, root_px (camd).distance_to (root_camd) < 0.01], [True, True])
  ('spin_camera_object_untouched_' + str (auto), eye (cam).is_equal_approx (cam_eye), True)
 .auto_rotate_value = Vector3.ZERO
 .input_camera_rotation_3d.resync ()
 .auto_rotate_value = Vector3.ZERO
 .input_camera_rotation_3d.resync ()
 wait (3)
 ('spin_back_plain', approx_equal (camera_state (plain), state_plain), True)
 ('spin_back_camd', approx_equal (camera_state (camd), state_camd), True)


 test_spin_export_restore (project: SpritesheetEditor):
 ! has_use_cameras (project):
  
 em = project.po_exporter
 plain = await new_layer_3d (project)
 camd = await new_layer_3d (project)
 img3d = project.create_po_object ('image3d', False, {'parent': camd})
 wait (3)
 .input_image.set_value (square_image (Color.RED))
 .main_canvas.input_canvas_fit_childs.request_set_value (True)
 wait (3)
 cam = await new_camera_3d (project, camd)
 use_camera (camd, cam)
 state_plain: = camera_state (plain)
 state_camd: = camera_state (camd)
 set_camera_result (project, False)
 state_camd_raw: = camera_state (camd)
 (project, 'spin', True)
 .input_export_3d_auto_rotate.set_value (True)
 .input_export_3d_dir.set_value (4)
 .input_export_3d_axes.set_value ({'x': False, 'y': True, 'z': False})
 seen: = []
 res = await run_export (project, func (_a, _i, d):
  expected: = Basis.from_euler (Global.deg2radvec3 (ROT + em.get_direction_rotation (d)))
  .push_back ([d, camd.active_camera == cam, rel_basis (plain).is_equal_approx (expected), rel_basis (camd).is_equal_approx (expected)]))
 ('spin_export_ok', res.err, OK)
 ('spin_export_directions', seen, [[0, True, True, True], [1, True, True, True], [2, True, True, True], [3, True, True, True]])

 ('restore_auto_zero', [plain.auto_rotate_value, camd.auto_rotate_value], [Vector3.ZERO, Vector3.ZERO])
 ('restore_raw', [project.is_camera_result (), camd.active_camera], [False, None])
 ('restore_raw_views', [approx_equal (camera_state (plain), state_plain), approx_equal (camera_state (camd), state_camd_raw)], [True, True])
 set_camera_result (project, True)
 ('restore_camera_view', [camd.active_camera == cam, approx_equal (camera_state (camd), state_camd)], [True, True])
 .input_export_3d_auto_rotate.set_value (False)



 test_cut_on_frame (project: SpritesheetEditor):
 ! has_use_cameras (project):
  
 l2 = project.create_po_object ('shader2dlayer', False)
 cam_a = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 setup_area (project)
 new_sprite (project, l2, Vector2 (60, 30))
 .input_object_position.request_set_value (Vector2 (60, 30))
 .input_camera_zoom.request_set_value (2.0)
 l3 = await new_layer_3d (project)
 cam3 = await new_camera_3d (project, l3)
 .input_camera_pixel_snap.request_set_value (False)
 .input_object_position_3d.request_set_value (cam3.input_object_position_3d.get_value () + Vector3 (0.5, 0.2, 0))
 wait (3)
 frame: Rect2 = project.get_camera_frame_rect ()
 anim: = await setup_anim (project, 2)
 .animation_hud.add_key (l2, l2.input_layer_camera, -1, True, None, anim, 0.0)
 .animation_hud.add_key (l2, l2.input_layer_camera, -1, True, cam_a, anim, 0.5)
 .animation_hud.add_key (l3, l3.input_layer_camera, -1, True, None, anim, 0.0)
 .animation_hud.add_key (l3, l3.input_layer_camera, -1, True, cam3, anim, 0.5)
 wait (3)
 set_camera_result (project, False)
 (project, 'cut', True)
 seen: = []
 res = await run_export (project, func (_a, i, _d):
  pos: float = project.animation_hud.animation_position
  v2 = l2.po_node.get_view_transform () if l2.po_node.has_view_transform () else None
  .push_back ([i, pos, l2.active_camera, v2 != None and v2.is_equal_approx (cam_a.compute_view_transform (frame)), l3.active_camera, l3.po_node.camera.global_transform.is_equal_approx (eye (cam3))]))
 ('cut_export_ok', res.err, OK)
 ('cut_frames', seen, [[0, 0.0, None, False, None, False], [1, 0.5, cam_a, True, cam3, True]])
 ('cut_restored_raw', [project.is_camera_result (), l2.active_camera, l3.active_camera], [False, None, None])


 test_cut_on_summed_frame (project: SpritesheetEditor):
 ! has_use_cameras (project):
  
 l2 = project.create_po_object ('shader2dlayer', False)
 cam_a = project.create_po_object ('camera2d', False, {'parent': l2})
 cam_b = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 setup_area (project)
 new_sprite (project, l2, Vector2 (60, 30))
 .input_object_position.request_set_value (Vector2 (60, 30))
 .input_camera_zoom.request_set_value (2.0)
 .input_object_position.request_set_value (Vector2 (10, 70))
 .input_camera_zoom.request_set_value (3.0)
 wait (3)
 frame: Rect2 = project.get_camera_frame_rect ()
 anim: = await setup_anim (project, 10)
 .animation_hud.add_key (l2, l2.input_layer_camera, -1, True, None, anim, 0.0)
 .animation_hud.add_key (l2, l2.input_layer_camera, -1, True, cam_a, anim, 0.5)
 .animation_hud.add_key (l2, l2.input_layer_camera, -1, True, cam_b, anim, 0.8)
 wait (3)
 positions: Array = project.animation_hud.get_animation_all_positions (anim)
 ('cut_10fps_frame8_below_key', [positions.size (), positions.size () > 8 and positions [8] < 0.8], [10, True])
 (project, 'cut10', True)
 seen: = []
 res = await run_export (project, func (_a, i, _d):
  cut: = 'none'
  l2.active_camera == cam_a:
   = 'a'
  l2.active_camera == cam_b:
   = 'b'
  ok: bool = cut == 'none' or l2.po_node.get_view_transform ().is_equal_approx (l2.active_camera.compute_view_transform (frame))
  .push_back (cut + ('' if ok else '_wrong_view')))
 ('cut_10fps_export_ok', res.err, OK)
 ('cut_10fps_frames', seen, ['none', 'none', 'none', 'none', 'none', 'a', 'a', 'a', 'b', 'b'])



 png_bytes (path: String) -> PackedByteArray:
 FileAccess.get_file_as_bytes (path)

 same_pixels (a: Image, b: Image) -> bool:
 a == None or b == None or a.get_size () != b.get_size ():
  False
 .convert (Image.FORMAT_RGBA8)
 .convert (Image.FORMAT_RGBA8)
 a.get_data () == b.get_data ()


 main_view_image (project: SpritesheetEditor) -> Image:
 wait (25)
 img: Image = project.main_canvas.get_viewport_data ()
 .convert (Image.FORMAT_RGBA8)
 img.get_region (Rect2i (project.main_canvas.get_export_area_rect ()))


 test_pixels_camera_export (project: SpritesheetEditor):
 ! has_use_cameras (project):
  
 l2 = project.create_po_object ('shader2dlayer', False)
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 setup_area (project)
 new_sprite (project, l2, Vector2 (100, 50), Vector2i (4, 4), Color.RED)
 new_sprite (project, l2, Vector2 (40, 30), Vector2i (6, 3), Color.BLUE)
 .input_object_position.request_set_value (Vector2 (90, 45))
 .input_camera_zoom.request_set_value (2.0)
 use_camera (l2, cam)
 camera_view: = await main_view_image (project)
 set_camera_result (project, False)
 raw_view: = await main_view_image (project)
 ('pixels_views_differ', same_pixels (camera_view, raw_view), False)

 folder: = prepare_export (project, 'pixels_on', True)
 run_export (project)
 on_img: = Image.load_from_file (folder.path_join ('out.png'))
 ('pixels_on_is_camera_result', same_pixels (on_img, camera_view), True)

 set_camera_result (project, True)
 = prepare_export (project, 'pixels_off', False)
 run_export (project)
 off_img: = Image.load_from_file (folder.path_join ('out.png'))
 ('pixels_off_is_raw_canvas', same_pixels (off_img, raw_view), True)

 set_camera_result (project, False)
 raw_folder: = prepare_export (project, 'pixels_raw', False)
 run_export (project)
 raw_bytes: = png_bytes (raw_folder.path_join ('out.png'))
 ('pixels_off_same_file_as_raw_export', [raw_bytes.size () > 0, raw_bytes == png_bytes (folder.path_join ('out.png'))], [True, True])

 set_camera_result (project, True)
 cr_folder: = prepare_export (project, 'pixels_cr', True)
 run_export (project)
 ('pixels_on_same_file_from_both_views', png_bytes (cr_folder.path_join ('out.png')) == png_bytes (out_dir ('pixels_on').path_join ('out.png')), True)


 test_pixels_no_camera (project: SpritesheetEditor):
 ! has_use_cameras (project):
  
 l2 = project.create_po_object ('shader2dlayer', False)
 wait (3)
 setup_area (project)
 s = await new_sprite (project, l2, Vector2 (50, 30), Vector2i (8, 5), Color.RED)
 .input_object_rotation.request_set_value (20.0)
 l3 = await new_layer_3d (project)
 img3d = project.create_po_object ('image3d', False, {'parent': l3})
 wait (3)
 .input_image.set_value (square_image (Color.GREEN, Vector2i (6, 6)))
 wait (5)
 a: = prepare_export (project, 'no_cam_on', True)
 run_export (project)
 b: = prepare_export (project, 'no_cam_off', False)
 run_export (project)
 bytes_a: = png_bytes (a.path_join ('out.png'))
 ('no_camera_exported', bytes_a.size () > 0, True)
 ('no_camera_on_off_same_bytes', bytes_a == png_bytes (b.path_join ('out.png')), True)


 run (test: Callable):
 project: = await new_project ()
 test.call (project)
 is_instance_valid (project):
  .queue_free ()
 wait (3)

 _ready ():
 .load_settings ()
 .start_session ()
 run (test_switch_restore)
 run (test_area_selected)
 run (test_spin_matches)

 DisplayServer.get_name () != 'headless':
  run (test_export_mode_switch)
  run (test_spin_export_restore)
  run (test_cut_on_frame)
  run (test_cut_on_summed_frame)
  run (test_pixels_camera_export)
  run (test_pixels_no_camera)
 :
  ('SKIP: test_export_mode_switch, test_spin_export_restore, test_cut_on_*, test_pixels_* export and need the real renderer (run without --headless)')
 .delete_dir_rec (ProjectSettings.globalize_path ('user://resources/camera_export_test'))
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)