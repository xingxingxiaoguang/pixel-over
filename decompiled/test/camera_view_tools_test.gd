extends Node








 failures: = 0

 AREA: = Rect2 (20, 10, 64, 48)
 CENTER: = Vector2 (52, 34)
 ODD_AREA: = Rect2 (20, 10, 65, 49)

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
 wait (1)
 .input_area_position.request_set_value (area.position)
 .input_area_size.request_set_value (area.size)
 wait (2)

 set_raw_mode (project: SpritesheetEditor, value: bool):
 .po_project_settings_manager.input_view_camera_result.request_set_value (! value)
 wait (4)

 setup_anim (project: SpritesheetEditor) -> PixelOverAnimation:
 .create_po_object ('animation', True, {'name': 'anim'})
 wait (2)
 .input_rest_pose_mode_data.request_set_value (1)
 wait (2)
 project.current_animation

 near (a: Vector2, b: Vector2, tolerance: = 0.001) -> bool:
 a.distance_to (b) < tolerance

 xform_near (a: Transform2D, b: Transform2D, tolerance: = 0.001) -> bool:
 near (a.x, b.x, tolerance) and near (a.y, b.y, tolerance) and near (a.origin, b.origin, tolerance)

 frame_corners (rect: Rect2) -> Array:
 [rect.position, Vector2 (rect.end.x, rect.position.y), rect.end, Vector2 (rect.position.x, rect.end.y)]


 setup_camera_layer (project: SpritesheetEditor) -> Dictionary:
 l2 = project.create_po_object ('shader2dlayer', False)
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 s = project.create_po_object ('shape', False, {'parent': l2})
 wait (3)
 setup_area (project)
 .input_object_position.request_set_value (Vector2 (100, 50))
 .input_object_rotation.request_set_value (30.0)
 .input_camera_zoom.request_set_value (2.0)
 .input_camera_pixel_snap.request_set_value (False)
 .input_object_size.request_set_value (Vector2 (4, 4))
 .input_object_position.request_set_value (Vector2 (100, 50))
 .input_object_rotation.request_set_value (10.0)
 .input_layer_camera.request_set_value (cam)
 wait (4)
 {'l2': l2, 'cam': cam, 's': s}


 test_raw_matches_legacy (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 s = project.create_po_object ('shape', False, {'parent': l2})
 wait (3)
 setup_area (project)
 .input_object_size.request_set_value (Vector2 (12, 8))
 .input_object_position.request_set_value (Vector2 (40, 30))
 .input_object_rotation.request_set_value (20.0)
 wait (4)
 tool = s.transform_tooltip
 offset: Vector2 = project.get_canvas_offset ()
 zoom: float = project.get_real_zoom ()
 ('raw_tool_view', tool.get_view_transform () == Transform2D (0, offset), True)
 ('raw_canvas_view', s.get_canvas_view_transform () == Transform2D (0, offset), True)
 p in [Vector2 (0, 0), Vector2 (13.5, -7), Vector2 (200, 90)]:
  legacy = project.get_global_pos_from_canvas (p + offset)
  ('raw_pos_' + str (p), tool.get_tool_pos_from_po_pos (p) == legacy, True)
  ('raw_po_pos_' + str (p), tool.get_po_pos_from_tool_pos (legacy) == project.get_canvas_pos (legacy) - offset, True)
 T = Transform2D (0.3, Vector2 (2, 1), 0.1, Vector2 (5, 6))
 lt = Transform2D (T.get_rotation (), T.get_scale () * zoom, T.get_skew (), project.get_global_pos_from_canvas (T.origin + offset))
 ('raw_xform', tool.get_tool_transform_from_po_transform (T) == lt, True)
 ('raw_mouse', tool.get_target_local_mouse_pos () == tool.vp_node_container.get_local_mouse_position () / zoom - offset, True)
 ('raw_tool_zoom', tool._get_tool_zoom () == zoom, True)
 ('raw_tool_vector', tool.get_tool_vector_from_po_vector (Vector2 (3, -1)) == Vector2 (3, -1) * zoom, True)

 rect: Rect2 = s.get_global_rect ()
 ('raw_gizmo_pos', tool.global_position.is_equal_approx ((rect.position + offset) * zoom + project.img_cont.global_position), True)
 ('raw_gizmo_rot', is_equal_approx (tool.rotation_degrees, 20.0), True)
 ('raw_gizmo_size', tool.size.is_equal_approx (rect.size * zoom), True)

 l3 = project.create_po_object ('shader3dlayer', False)
 wait (3)
 n3 = project.create_po_object ('node3d', False, {'parent': l3})
 wait (3)
 ('raw_3d_identity', n3.transform_tooltip.get_view_transform () == Transform2D.IDENTITY, True)
 ('raw_canvas_identity', project.main_canvas.transform_tooltip.get_view_transform () == Transform2D.IDENTITY, True)
 ('raw_crop_identity', project.main_canvas.transform_tool_crop.get_view_transform () == Transform2D.IDENTITY, True)

 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 .input_layer_camera.request_set_value (cam)
 wait (3)
 set_raw_mode (project, True)
 ('raw_mode_tool_view', tool.get_view_transform () == Transform2D (0, offset), True)
 ('raw_mode_pos', tool.get_tool_pos_from_po_pos (Vector2 (13.5, -7)) == project.get_global_pos_from_canvas (Vector2 (13.5, -7) + offset), True)


 test_camera_mapping (project: SpritesheetEditor):
 d: = await setup_camera_layer (project)
 l2 = d.l2
 s = d.s
 tool = s.transform_tooltip
 v: Transform2D = l2.po_node.get_view_transform ()
 zoom: float = project.get_real_zoom ()
 ('cam_has_view', l2.po_node.has_view_transform (), True)
 ('cam_canvas_view', s.get_canvas_view_transform () == v, True)
 ('cam_tool_view', tool.get_view_transform () == v, True)
 ('roundtrip', tool.get_po_pos_from_tool_pos (tool.get_tool_pos_from_po_pos (Vector2 (7, 3))).is_equal_approx (Vector2 (7, 3)), True)
 ('cam_pos_at_frame_center', tool.get_tool_pos_from_po_pos (Vector2 (100, 50)).is_equal_approx (project.get_global_pos_from_canvas (project.get_camera_frame_rect ().get_center ())), True)
 T = Transform2D (0.3, Vector2 (2, 1), 0.1, Vector2 (5, 6))
 c: Transform2D = v * T
 et = Transform2D (c.get_rotation (), c.get_scale () * zoom, c.get_skew (), project.get_global_pos_from_canvas (c.origin))
 ('cam_xform', xform_near (tool.get_tool_transform_from_po_transform (T), et), True)
 ('cam_tool_zoom', is_equal_approx (tool._get_tool_zoom (), zoom * 2.0), True)
 ('cam_tool_vector', tool.get_tool_vector_from_po_vector (Vector2 (3, -1)).is_equal_approx (v.basis_xform (Vector2 (3, -1)) * zoom), True)
 ('cam_mouse', tool.get_target_local_mouse_pos ().is_equal_approx (v.affine_inverse () * project.get_canvas_pos ()), True)

 edges: Array = s.po_node.get_edges ()
 gt: Transform2D = tool.get_global_transform ()
 ('gizmo_corner_first', near (gt * Vector2.ZERO, tool.get_tool_pos_from_po_pos (edges [0]), 0.01), True)
 ('gizmo_corner_opposite', near (gt * tool.size, tool.get_tool_pos_from_po_pos (edges [2]), 0.01), True)
 ('gizmo_pivot', near (tool.rotation_cont.global_position, tool.get_tool_pos_from_po_pos (s.get_global_position ()), 0.01), True)
 ('gizmo_rotation', is_zero_approx (angle_difference (gt.get_rotation (), deg_to_rad (10.0) + v.get_rotation ())), True)

 b = project.create_po_object ('bone2d', False, {'parent': l2})
 wait (3)
 .input_object_position.request_set_value (Vector2 (100, 50))
 .input_bone_length.request_set_value (20.0)

 .request_selection (True, True)
 wait (5)
 bt = b.transform_tooltip
 ('bone_tool_pos', near (bt.global_position, bt.get_tool_pos_from_po_pos (b.get_global_position ()), 0.01), True)
 ('bone_tool_rot', is_zero_approx (angle_difference (bt.get_global_transform ().get_rotation (), deg_to_rad (b.get_global_rotation ()) + v.get_rotation ())), True)
 ('bone_tool_drawn', bt.is_visible_in_tree (), True)
 ('bone_tool_length', is_equal_approx (bt.grab_rotate.size.x, zoom * 20.0 * 2.0 * b.get_global_scale ().x), True)

 press_left (pressed: bool):
 ev: = InputEventMouseButton.new ()
 .button_index = MOUSE_BUTTON_LEFT
 .pressed = pressed
 .position = Vector2 (-5000, -5000)
 .global_position = ev.position
 .parse_input_event (ev)
 wait (2)


 rect_selects (project: SpritesheetEditor, s, a: Vector2, b: Vector2) -> bool:
 .set_tool_selected (Global.TOOL.mouse)
 wait (2)
 .selection_start_pos = a
 .rect_selection.visible = True
 press_left (True)
 .update_selection (project.get_global_pos_from_canvas (b))
 res: bool = s.transform_tooltip.prepare_selection
 press_left (False)
 .prepare_selection (False)
 .rect_selection.visible = False
 wait (2)
 res

 test_selection_rect (project: SpritesheetEditor):
 d: = await setup_camera_layer (project)
 s = d.s
 ('sel_mouse_pressed_works', await press_and_read (), True)
 raw_canvas: Vector2 = Vector2 (100, 50) + project.get_canvas_offset ()
 ('sel_camera_at_frame_center', await rect_selects (project, s, CENTER - Vector2 (12, 12), CENTER + Vector2 (12, 12)), True)
 ('sel_camera_not_at_raw_place', await rect_selects (project, s, raw_canvas - Vector2 (12, 12), raw_canvas + Vector2 (12, 12)), False)
 set_raw_mode (project, True)
 ('sel_raw_not_at_frame_center', await rect_selects (project, s, CENTER - Vector2 (12, 12), CENTER + Vector2 (12, 12)), False)
 ('sel_raw_at_raw_place', await rect_selects (project, s, raw_canvas - Vector2 (12, 12), raw_canvas + Vector2 (12, 12)), True)

 press_and_read () -> bool:
 press_left (True)
 res: = Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT)
 press_left (False)
 res


 test_gizmo_visibility (project: SpritesheetEditor):
 d: = await setup_camera_layer (project)
 l2 = d.l2
 cam = d.cam
 ('gizmo_hidden_in_use', cam.transform_tooltip.visible, False)
 set_raw_mode (project, True)
 ('gizmo_shown_raw', cam.transform_tooltip.visible, True)
 set_raw_mode (project, False)
 ('gizmo_hidden_camera_result', cam.transform_tooltip.visible, False)
 .input_layer_camera.request_set_value (None)
 wait (3)
 ('gizmo_shown_not_in_use', cam.transform_tooltip.visible, True)
 .input_layer_camera.request_set_value (cam)
 wait (3)
 ('gizmo_hidden_set_again', cam.transform_tooltip.visible, False)

 lo = project.create_po_object ('shader2dlayer', False)
 cam_o = project.create_po_object ('camera2d', False, {'parent': lo})
 lu = project.create_po_object ('shader2dlayer', False)
 wait (3)
 .input_layer_camera.request_set_value (cam_o)
 wait (3)
 ('other_layer_gizmo_hidden', cam_o.transform_tooltip.visible, False)
 get_tree ().create_timer (0.5).timeout
 ._delete ([lu])
 wait (3)
 ('user_layer_deleted_gizmo_shown', cam_o.transform_tooltip.visible, True)
 .undo ()
 wait (4)
 ('user_layer_undo_gizmo_hidden', cam_o.transform_tooltip.visible, False)

 get_tree ().create_timer (0.5).timeout
 ._delete ([cam])
 wait (3)
 ('deleted_camera_unused', l2.active_camera, None)
 .undo ()
 wait (4)
 ('undo_camera_active', l2.active_camera, cam)
 ('undo_camera_gizmo_hidden', is_instance_valid (cam.transform_tooltip) and ! cam.transform_tooltip.visible, True)

 test_gizmo_cuts (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 anim: = await setup_anim (project)
 .animation_hud.add_key (l2, l2.input_layer_camera, -1, True, None, anim, 0.0)
 .animation_hud.add_key (l2, l2.input_layer_camera, -1, True, cam, anim, 0.5)
 wait (3)
 .animation_hud.set_animation_position (0.0)
 wait (3)
 ('cut_none_gizmo_shown', cam.transform_tooltip.visible, True)
 .animation_hud.set_animation_position (0.5)
 wait (3)
 ('cut_cam_active', l2.active_camera, cam)
 ('cut_cam_gizmo_hidden', cam.transform_tooltip.visible, False)
 .animation_hud.set_animation_position (0.25)
 wait (3)
 ('cut_back_gizmo_shown', cam.transform_tooltip.visible, True)


 test_gizmo_visibility_3d (project: SpritesheetEditor):
 l3 = project.create_po_object ('shader3dlayer', False)
 wait (3)
 .input_camera_projection.request_set_value (0)
 wait (2)
 cam = project.create_po_object ('camera3d', False, {'parent': l3})
 wait (3)

 .input_object_position_3d.request_set_value (cam.input_object_position_3d.get_value () + Vector3 (0.3, 0.2, -1.0))
 wait (2)
 .input_layer_camera.request_set_value (cam)
 wait (5)
 ('gizmo3d_hidden_in_use', cam.transform_tooltip.visible, False)
 set_raw_mode (project, True)
 ('gizmo3d_shown_raw', cam.transform_tooltip.visible, True)
 set_raw_mode (project, False)
 ('gizmo3d_hidden_camera_result', cam.transform_tooltip.visible, False)
 .input_layer_camera.request_set_value (None)
 wait (4)
 ('gizmo3d_shown_not_in_use', cam.transform_tooltip.visible, True)

 frame_matches (cam, v: Transform2D, frame: Rect2) -> bool:
 edges: Array = cam.po_node.get_edges ()
 corners: = frame_corners (frame)
 i in 4:
  ! near (edges [i], v.affine_inverse () * corners [i]):
   ('  edge %d: %s expected %s' % [i, edges [i], v.affine_inverse () * corners [i]])
   False
 True


 test_frame_gizmo (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 setup_area (project, ODD_AREA)
 .input_object_position.request_set_value (Vector2 (55, 30))
 .input_layer_camera.request_set_value (cam)
 wait (4)
 frame: Rect2 = project.get_camera_frame_rect ()
 v: Transform2D = l2.po_node.get_view_transform ()
 ('odd_view_is_camera_view', v == cam.compute_view_transform (frame), True)
 ('odd_frame_on_render', frame_matches (cam, v, frame), True)

 ('odd_naive_frame_off', near (cam.get_global_position () - frame.size / 2.0, v.affine_inverse () * frame.position, 0.25), False)
 .input_camera_zoom.request_set_value (2.0)
 .input_object_rotation.request_set_value (30.0)
 .input_object_position.request_set_value (Vector2 (55.3, 30.7))
 wait (4)
 = l2.po_node.get_view_transform ()
 ('rot_zoom_frame_on_render', frame_matches (cam, v, frame), True)

 p = project.create_po_object ('node2d', False, {'parent': l2})
 cam_f = project.create_po_object ('camera2d', False, {'parent': p})
 wait (3)
 .input_object_position.request_set_value (Vector2 (55, 30))
 .input_layer_camera.request_set_value (cam_f)
 wait (4)
 .input_object_position.request_set_value (Vector2 (10.3, 4.6))
 wait (4)
 = l2.po_node.get_view_transform ()
 ('follow_view_is_camera_view', v == cam_f.compute_view_transform (frame), True)
 ('follow_frame_on_render', frame_matches (cam_f, v, frame), True)
 .input_layer_camera.request_set_value (cam)
 wait (4)

 set_raw_mode (project, True)
 tool = cam.transform_tooltip
 vc: Transform2D = cam.compute_view_transform (frame)
 offset: Vector2 = project.get_canvas_offset ()
 ('raw_frame_gizmo_shown', tool.visible, True)
 ('raw_frame_gizmo_first', near (tool.get_global_transform () * Vector2.ZERO, project.get_global_pos_from_canvas (vc.affine_inverse () * frame.position + offset), 0.01), True)
 ('raw_frame_gizmo_opposite', near (tool.get_global_transform () * tool.size, project.get_global_pos_from_canvas (vc.affine_inverse () * frame.end + offset), 0.01), True)

 test_toggle_button (project: SpritesheetEditor):
 button: Button = None
 b in project.find_children ('*', 'Button', True, False):
  b.get ('linked_input_id') == 'view_camera_result':
   = b
 ('toggle_exists', button != None, True)
 button == None:
  

 ('toggle_in_camera_row', button.get_parent () == project.get_node ('%layer_camera_row'), True)
 ('toggle_before_layer_camera', button.get_index () < project.get_node ('%layer_camera_select').get_index (), True)
 ('toggle_icon', button.icon.resource_path, 'res://asset/icons/camera_pa.png')
 ('toggle_tooltip', button.tooltip_text, 'view_camera_result_tooltip')
 ('toggle_pressed_camera_result', button.button_pressed, True)
 count: int = project.undo_redo.get_history_count ()
 version = project.undo_redo.get_version ()
 .button_pressed = False
 wait (3)
 ('toggle_sets_raw', project.is_camera_result (), False)
 ('toggle_no_undo', [project.undo_redo.get_history_count (), project.undo_redo.get_version ()], [count, version])
 .button_pressed = True
 wait (3)
 ('toggle_sets_camera_result', project.is_camera_result (), True)
 .po_project_settings_manager.input_view_camera_result.request_set_value (False)
 wait (2)
 ('toggle_follows_setting', button.button_pressed, False)


 camera_pivot (cam, depth: float) -> Vector3:
 xf: Transform3D = cam.po_node.global_transform
 xf.origin - xf.basis.orthonormalized ().z * depth


 pivot_near (a: Vector3, b: Vector3) -> bool:
 a.distance_to (b) < 0.001

 basis_near (a: Basis, b: Basis) -> bool:
 a.orthonormalized ().is_equal_approx (b.orthonormalized ())



 test_presets_drive_camera (project: SpritesheetEditor):
 l3 = project.create_po_object ('shader3dlayer', False)
 wait (3)
 .input_camera_rotation_3d.request_set_value (Vector3 (-30, 45, 0))
 wait (2)
 cam = project.create_po_object ('camera3d', False, {'parent': l3})
 n3 = project.create_po_object ('node3d', False, {'parent': l3})
 wait (3)
 .input_object_position_3d.request_set_value (cam.input_object_position_3d.get_value () + Vector3 (0, 0, -1))
 .input_layer_camera.request_set_value (cam)
 wait (4)
 .request_selection (True, True)
 wait (3)
 rot: Vector3 = l3.input_camera_rotation_3d.get_value ()
 projection: int = l3.input_camera_projection.get_value ()
 depth: float = l3.get_camera_3d ().position.z
 ('view_camera', l3.get_view_camera3d (), cam)
 ('pivot_depth_positive', depth > 0.0, True)
 pivot: = camera_pivot (cam, depth)
 pos_before: Vector3 = cam.po_node.global_transform.origin
 get_tree ().create_timer (0.5).timeout
 ._preset_button_pressed (4)
 get_tree ().create_timer (0.3).timeout
 ('preset_turns_camera', basis_near (cam.po_node.global_transform.basis, Basis.IDENTITY), True)
 ('preset_view_rotation', l3.get_view_rotation_3d ().is_equal_approx (Vector3.ZERO), True)
 ('preset_keeps_pivot', pivot_near (camera_pivot (cam, depth), pivot), True)
 ('preset_moves_camera', cam.po_node.global_transform.origin.is_equal_approx (pos_before), False)
 ('preset_rendered', basis_near (l3.get_camera_3d ().global_transform.basis, Basis.IDENTITY), True)
 ('preset_layer_kept', l3.input_camera_rotation_3d.get_value (), rot)

 get_tree ().create_timer (0.5).timeout
 ._preset_button_pressed (0)
 get_tree ().create_timer (0.3).timeout
 ('top_looks_down', (- cam.po_node.global_transform.basis.orthonormalized ().z).is_equal_approx (Vector3.DOWN), True)
 ('top_keeps_pivot', pivot_near (camera_pivot (cam, depth), pivot), True)

 get_tree ().create_timer (0.5).timeout
 ._preset_button_pressed (4)
 get_tree ().create_timer (0.3).timeout
 get_tree ().create_timer (0.5).timeout
 ._preset_button_pressed (7)
 get_tree ().create_timer (0.3).timeout
 ('rotate_right_from_camera', l3.get_view_rotation_3d ().is_equal_approx (Vector3 (0, 15, 0)), True)
 ('rotate_layer_kept', l3.input_camera_rotation_3d.get_value (), rot)

 get_tree ().create_timer (0.5).timeout
 .undo ()
 wait (4)
 ('undo_rotation', l3.get_view_rotation_3d ().is_equal_approx (Vector3.ZERO), True)
 ('undo_pivot', pivot_near (camera_pivot (cam, depth), pivot), True)

 cam_projection: int = cam.input_camera3d_projection.get_value ()
 get_tree ().create_timer (0.5).timeout
 ._on_camera_view_toggle_button_pressed ()
 wait (4)
 ('projection_camera', cam.input_camera3d_projection.get_value (), (cam_projection + 1) % 2)
 ('projection_layer_kept', l3.input_camera_projection.get_value (), projection)
 ('projection_icon', project.get_node ('%camera_view_toggle_button').icon == (Global.camera_orthogonal_icon if cam.input_camera3d_projection.get_value () == 1 else Global.camera_perspective_icon), True)
 get_tree ().create_timer (0.5).timeout
 ._on_camera_view_toggle_button_pressed ()
 wait (4)
 ('projection_camera_back', cam.input_camera3d_projection.get_value (), cam_projection)

 = l3.get_camera_3d ().position.z
 = camera_pivot (cam, depth)
 basis_before: Basis = cam.po_node.global_transform.basis
 vrt = project.get_node ('%viewport_rotation_tool')
 .viewport = l3
 .rot = l3.get_rot2d_from_camera ()
 .orbiting = True
 mm: = InputEventMouseMotion.new ()
 .relative = Vector2 (40, 10)
 ._gui_input (mm)
 .orbiting = False
 .set_mouse_mode (Input.MOUSE_MODE_VISIBLE)
 wait (3)
 ('orbit_turns_camera', basis_near (cam.po_node.global_transform.basis, basis_before), False)
 ('orbit_keeps_pivot', pivot_near (camera_pivot (cam, depth), pivot), True)
 ('orbit_layer_kept', l3.input_camera_rotation_3d.get_value (), rot)

 set_raw_mode (project, True)
 ('raw_no_view_camera', l3.get_view_camera3d (), None)
 cam_xf: Transform3D = cam.po_node.global_transform
 ._preset_button_pressed (4)
 get_tree ().create_timer (0.3).timeout
 ('preset_applies_raw', l3.input_camera_rotation_3d.get_value ().is_equal_approx (Vector3.ZERO), True)
 ('raw_camera_kept', cam.po_node.global_transform.is_equal_approx (cam_xf), True)


 gizmo_on_object (s) -> bool:
 tool = s.transform_tooltip
 gt: Transform2D = tool.get_global_transform ()
 edges: Array = s.po_node.get_edges ()
 view: Transform2D = tool.get_view_transform ()
 expected_rot: float = deg_to_rad (s.get_global_rotation ()) + view.get_rotation ()
 first: Vector2 = tool.get_tool_pos_from_po_pos (edges [0])
 opposite: Vector2 = tool.get_tool_pos_from_po_pos (edges [2])
 near (gt * Vector2.ZERO, first, 0.01) and near (gt * tool.size, opposite, 0.01) and is_zero_approx (angle_difference (gt.get_rotation (), expected_rot)):
  True
 ('  gizmo %s %s rot %s, drawn %s %s rot %s' % [gt * Vector2.ZERO, gt * tool.size, gt.get_rotation (), first, opposite, expected_rot])
 False


 test_gizmo_follows_view (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 s = project.create_po_object ('shape', False, {'parent': l2})
 wait (3)
 setup_area (project)
 .input_object_position.request_set_value (Vector2 (90, 40))
 .input_camera_pixel_snap.request_set_value (False)
 .input_object_size.request_set_value (Vector2 (6, 4))
 .input_object_position.request_set_value (Vector2 (100, 50))
 .input_object_rotation.request_set_value (10.0)
 wait (4)
 ('follow_no_camera', gizmo_on_object (s), True)
 .input_layer_camera.request_set_value (cam)
 wait (3)
 ('follow_camera_set', gizmo_on_object (s), True)
 .input_object_rotation.request_set_value (30.0)
 wait (3)
 ('follow_camera_rotated', gizmo_on_object (s), True)
 .input_camera_zoom.request_set_value (2.0)
 wait (3)
 ('follow_camera_zoomed', gizmo_on_object (s), True)
 .input_object_position.request_set_value (Vector2 (110, 45))
 wait (3)
 ('follow_camera_moved', gizmo_on_object (s), True)
 set_raw_mode (project, True)
 ('follow_raw', gizmo_on_object (s), True)
 set_raw_mode (project, False)
 ('follow_camera_result_again', gizmo_on_object (s), True)
 .input_layer_camera.request_set_value (None)
 wait (3)
 ('follow_camera_cleared', gizmo_on_object (s), True)


 test_gizmo_follows_animation (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 p = project.create_po_object ('node2d', False, {'parent': l2})
 cam = project.create_po_object ('camera2d', False, {'parent': p})
 s = project.create_po_object ('shape', False, {'parent': l2})
 wait (3)
 setup_area (project)
 .input_object_position.request_set_value (Vector2 (90, 40))
 .input_object_rotation.request_set_value (30.0)
 .input_camera_zoom.request_set_value (2.0)
 .input_camera_pixel_snap.request_set_value (False)
 .input_object_size.request_set_value (Vector2 (6, 4))
 .input_object_position.request_set_value (Vector2 (100, 50))
 wait (3)
 anim: = await setup_anim (project)
 .animation_hud.add_key (l2, l2.input_layer_camera, -1, True, None, anim, 0.0)
 .animation_hud.add_key (l2, l2.input_layer_camera, -1, True, cam, anim, 0.5)
 .animation_hud.add_key (p, p.input_object_position, -1, True, Vector2 (0, 0), anim, 0.5)
 .animation_hud.add_key (p, p.input_object_position, -1, True, Vector2 (30, -12), anim, 1.0)
 wait (3)
 t in [0.0, 0.5, 0.75, 1.0, 0.25]:
  .animation_hud.set_animation_position (t)
  wait (3)
  ('follow_scrub_%s_camera' % t, l2.active_camera == (cam if t >= 0.5 else None), True)
  ('follow_scrub_%s' % t, gizmo_on_object (s), True)

 key_shift (pressed: bool):
 ev: = InputEventKey.new ()
 .keycode = KEY_SHIFT
 .physical_keycode = KEY_SHIFT
 .pressed = pressed
 .parse_input_event (ev)
 wait (2)

 mouse_motion (pos: Vector2, mask: = 0):
 ev: = InputEventMouseMotion.new ()
 .position = pos
 .global_position = pos
 .button_mask = mask
 .parse_input_event (ev)
 wait (2)

 mouse_button (pos: Vector2, index: int, pressed: bool):
 ev: = InputEventMouseButton.new ()
 .position = pos
 .global_position = pos
 .button_index = index
 .pressed = pressed
 .button_mask = MOUSE_BUTTON_MASK_MIDDLE if pressed and index == MOUSE_BUTTON_MIDDLE else 0
 .parse_input_event (ev)
 wait (2)


 shift_drag (project: SpritesheetEditor):
 p0: Vector2 = project.main_view_container.get_global_rect ().get_center ()
 mouse_motion (p0)
 key_shift (True)
 mouse_button (p0, MOUSE_BUTTON_MIDDLE, True)
 mouse_motion (p0 + Vector2 (40, 10), MOUSE_BUTTON_MASK_MIDDLE)
 mouse_motion (p0 + Vector2 (80, 20), MOUSE_BUTTON_MASK_MIDDLE)
 mouse_button (p0 + Vector2 (80, 20), MOUSE_BUTTON_MIDDLE, False)
 key_shift (False)


 test_shift_drag_orbits (project: SpritesheetEditor):
 l3 = project.create_po_object ('shader3dlayer', False)
 wait (3)
 .input_camera_rotation_3d.request_set_value (Vector3 (-30, 45, 0))
 wait (2)
 cam = project.create_po_object ('camera3d', False, {'parent': l3})
 n3 = project.create_po_object ('node3d', False, {'parent': l3})
 wait (3)
 .input_object_position_3d.request_set_value (cam.input_object_position_3d.get_value () + Vector3 (0, 0, -1))
 .input_layer_camera.request_set_value (cam)
 wait (4)
 .request_selection (True, True)
 wait (4)
 ('drag_3d_mode', project.axes_grid.mode_2d, False)
 ('drag_mouse_in_view', project.main_view_container.get_global_rect ().has_area (), True)
 rot: Vector3 = l3.input_camera_rotation_3d.get_value ()
 depth: float = l3.get_camera_3d ().position.z
 pivot: = camera_pivot (cam, depth)
 basis_before: Basis = cam.po_node.global_transform.basis
 shift_drag (project)
 ('shift_drag_layer_kept', l3.input_camera_rotation_3d.get_value (), rot)
 ('shift_drag_turns_camera', basis_near (cam.po_node.global_transform.basis, basis_before), False)
 ('shift_drag_keeps_pivot', pivot_near (camera_pivot (cam, depth), pivot), True)
 set_raw_mode (project, True)
 cam_xf: Transform3D = cam.po_node.global_transform
 shift_drag (project)
 ('shift_drag_turns_raw', l3.input_camera_rotation_3d.get_value ().is_equal_approx (rot), False)
 ('shift_drag_raw_camera_kept', cam.po_node.global_transform.is_equal_approx (cam_xf), True)

 grid_param (project: SpritesheetEditor, param: String):
 project.axes_grid.material.get_shader_parameter (param)

 select (m):
 .request_selection (True, True)
 get_tree ().create_timer (0.2).timeout
 wait (3)



 on_grid_line (project: SpritesheetEditor, canvas_pos: Vector2) -> bool:
 zoom = grid_param (project, 'zoom')
 zoom == None:
  = 1.0
 pos: Vector2 = (canvas_pos - grid_param (project, 'origin')) * zoom
 spacing: Vector2 = project.grid_size () * zoom
 grid_param (project, 'use_view'):
  r: float = grid_param (project, 'view_rotation')
  = Vector2 (cos (r) * pos.x + sin (r) * pos.y, - sin (r) * pos.x + cos (r) * pos.y)
  *= grid_param (project, 'view_zoom')
 i in 2:
  m: = fposmod (pos [i], spacing [i])
  minf (m, spacing [i] - m) > 0.001:
   False
 True

 grid_uses_view (project: SpritesheetEditor, view: Transform2D) -> bool:
 grid_param (project, 'use_view') == True and grid_param (project, 'origin') == view.origin and is_equal_approx (grid_param (project, 'view_rotation'), view.get_rotation ()) and is_equal_approx (grid_param (project, 'view_zoom'), view.get_scale ().x)

 grid_is_legacy (project: SpritesheetEditor) -> bool:
 [grid_param (project, 'origin') == project.main_canvas.get_global_position (), grid_param (project, 'use_view'), grid_param (project, 'view_rotation'), grid_param (project, 'view_zoom')] == [True, False, 0.0, 1.0]


 world_grid_on_lines (project: SpritesheetEditor, view: Transform2D, tool) -> bool:
 gs: Vector2 = project.grid_size ()
 w in [Vector2.ZERO, Vector2 (gs.x * 3, - gs.y * 2), Vector2 (- gs.x * 7, gs.y * 5)]:
  ! on_grid_line (project, view * w):
   ('  world grid point %s off the drawn lines' % w)
   False
 p in [Vector2 (103.3, 47.8), Vector2 (-21.6, 9.2)]:
  snapped: Vector2 = tool._snap_new_pos (p)
  ! on_grid_line (project, view * snapped):
   ('  snapped %s -> %s off the drawn lines' % [p, snapped])
   False
 True


 test_grid_raw_legacy (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 s = project.create_po_object ('shape', False, {'parent': l2})
 wait (3)
 setup_area (project)
 select (s)
 ('grid_no_camera_legacy', grid_is_legacy (project), True)
 ('grid_no_camera_on_canvas_offset', on_grid_line (project, project.get_canvas_offset ()), True)
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 .input_layer_camera.request_set_value (cam)
 wait (3)
 set_raw_mode (project, True)
 select (s)
 ('grid_raw_mode_legacy', grid_is_legacy (project), True)


 test_grid_follows_camera (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 s = project.create_po_object ('shape', False, {'parent': l2})
 lb = project.create_po_object ('shader2dlayer', False)
 sb = project.create_po_object ('shape', False, {'parent': lb})
 wait (3)

 setup_area (project, ODD_AREA)
 .po_project_settings_manager.input_snap.set_value (True)
 .po_project_settings_manager.input_enable_grid.set_value (True)
 .po_project_settings_manager.input_snap_grid.set_value (True)
 .input_object_position.request_set_value (Vector2 (90.3, 40.6))
 .input_object_rotation.request_set_value (30.0)
 .input_camera_zoom.request_set_value (2.0)
 .input_object_position.request_set_value (Vector2 (100, 50))
 .input_layer_camera.request_set_value (cam)
 wait (3)
 select (s)
 tool = s.transform_tooltip
 ('grid_snap_on', project.must_snap_to_grid (), True)
 ('grid_size_param', grid_param (project, 'grid_size') == project.grid_size (), True)
 v: Transform2D = l2.po_node.get_view_transform ()
 ('grid_camera_view', grid_uses_view (project, v), True)
 ('grid_axes_origin', grid_param (project, 'origin') == v * Vector2.ZERO, True)
 ('grid_camera_points_on_lines', world_grid_on_lines (project, v, tool), True)
 ('grid_half_cell_off_lines', on_grid_line (project, v * Vector2 (project.grid_size ().x * 0.5, 0)), False)

 .input_object_position.request_set_value (Vector2 (121.7, 28.2))
 .input_object_rotation.request_set_value (-20.0)
 .input_camera_zoom.request_set_value (3.0)
 wait (4)
 = l2.po_node.get_view_transform ()
 ('grid_follows_camera_change', grid_uses_view (project, v), True)
 ('grid_follows_points_on_lines', world_grid_on_lines (project, v, tool), True)
 set_raw_mode (project, True)
 ('grid_raw_toggle_legacy', grid_is_legacy (project), True)
 set_raw_mode (project, False)
 ('grid_camera_result_again', grid_uses_view (project, l2.po_node.get_view_transform ()), True)

 select (sb)
 ('grid_plain_layer_legacy', grid_is_legacy (project), True)
 select (s)
 ('grid_camera_layer_again', grid_uses_view (project, l2.po_node.get_view_transform ()), True)

 select (sb)
 ('grid_before_move_legacy', grid_is_legacy (project), True)
 ._move_po_node_to (l2, 0, [sb])
 wait (4)
 ('grid_moved_into_camera_layer', grid_uses_view (project, l2.po_node.get_view_transform ()), True)
 ._move_po_node_to (lb, 0, [sb])
 wait (4)
 ('grid_moved_back_legacy', grid_is_legacy (project), True)
 select (s)
 .input_layer_camera.request_set_value (None)
 wait (4)
 ('grid_camera_cleared_legacy', grid_is_legacy (project), True)



 test_axes_3d_follow_camera (project: SpritesheetEditor):
 l3 = project.create_po_object ('shader3dlayer', False)
 wait (3)
 .input_camera_projection.request_set_value (0)
 wait (2)
 setup_area (project)
 cam = project.create_po_object ('camera3d', False, {'parent': l3})
 n3 = project.create_po_object ('node3d', False, {'parent': l3})
 wait (3)
 .input_object_position_3d.request_set_value (cam.input_object_position_3d.get_value () + Vector3 (0.3, 0.2, -1.0))
 .input_layer_camera.request_set_value (cam)
 wait (4)
 select (n3)
 rc: Camera3D = l3.po_node.camera
 ('axes3d_frustum', rc.projection, Camera3D.PROJECTION_FRUSTUM)
 ('axes3d_3d_mode', project.axes_grid.mode_2d, False)
 ('axes3d_no_2d_view', grid_param (project, 'use_view'), False)
 expected: Vector2 = rc.unproject_position (l3.get_axes_3d ().origin)
 ('axes3d_through_camera', near (project.axes_grid.unprojected_axes.origin, expected, 0.01), True)
 .input_object_position_3d.request_set_value (cam.input_object_position_3d.get_value () + Vector3 (0.4, -0.3, 0))
 wait (5)
 = rc.unproject_position (l3.get_axes_3d ().origin)
 ('axes3d_follow_camera_move', near (project.axes_grid.unprojected_axes.origin, expected, 0.01), True)


 test_crop_dims (project: SpritesheetEditor):
 setup_camera_layer (project)
 crop = project.main_canvas.transform_tool_crop
 ('crop_visible_camera_result', crop.visible, True)
 ('crop_canvas_mapping', crop.get_view_transform () == Transform2D.IDENTITY, True)


 test_3d_in_2d_camera_layer (project: SpritesheetEditor):
 d: = await setup_camera_layer (project)
 l2 = d.l2
 l3 = project.create_po_object ('shader3dlayer', False, {'parent': l2})
 wait (3)
 n3 = project.create_po_object ('node3d', False, {'parent': l3})
 wait (3)
 .input_object_position_3d.request_set_value (Vector3 (0.2, 0.1, 0))
 wait (3)
 tool = n3.transform_tooltip
 ('nested3d_identity', tool.get_view_transform () == Transform2D.IDENTITY, True)
 ('nested3d_layer_not_stacked', (l2.po_node.get_view_transform () * l3.po_node.sprite_result.transform).is_equal_approx (Transform2D (0, project.get_canvas_offset ())), True)
 camera_pos: Vector2 = tool.get_tool_pos_from_po_pos (n3.get_position_on_canvas ())
 set_raw_mode (project, True)
 ('nested3d_same_pos_raw', near (tool.get_tool_pos_from_po_pos (n3.get_position_on_canvas ()), camera_pos), True)


 test_multi_select (project: SpritesheetEditor):
 d: = await setup_camera_layer (project)
 l2 = d.l2
 s = d.s
 lb = project.create_po_object ('shader2dlayer', False)
 sb = project.create_po_object ('shape', False, {'parent': lb})
 wait (3)
 .request_selection (True, True)
 .request_selection (True, False)
 wait (4)
 multi = project.po_multi_select_manager
 ('multi_exists', multi != None, True)
 multi == None:
  
 ('multi_project', multi.project_node == project, True)
 ('multi_last_view', multi.get_canvas_view_transform () == l2.po_node.get_view_transform (), True)
 ('multi_tool_view', multi.transform_tooltip.get_view_transform () == l2.po_node.get_view_transform (), True)
 set_raw_mode (project, True)
 = project.po_multi_select_manager
 ('multi_raw_view', multi.transform_tooltip.get_view_transform () == Transform2D (0, project.get_canvas_offset ()), True)


 test_create_draw_align (project: SpritesheetEditor):
 d: = await setup_camera_layer (project)
 l2 = d.l2
 s = d.s
 v: Transform2D = l2.po_node.get_view_transform ()
 gpos: Vector2 = project.get_global_pos_from_canvas (CENTER + Vector2 (3.3, -2.6))
 ('create_pos_camera', project.get_canvas_pos_offset_for (s, gpos).is_equal_approx (v.affine_inverse () * project.get_canvas_pos (gpos)), True)
 .set_tool_selected (Global.TOOL.draw)
 wait (2)
 drawer = project.drawer
 .po_manager_drawn = s
 .cursor_pos = gpos
 ('draw_cursor_camera', drawer.get_cursor_pos (), (v.affine_inverse () * project.get_canvas_pos (gpos)).floor ())
 dt = load ('res://scene/editor/tool/transform_tool_drawing.tscn').instantiate ()
 .main_node = project
 .linked_po_node = l2
 draw_node = l2.po_node.get_node ('%draw')
 ('draw_overlay_camera', xform_near (dt.get_node_to_draw_transform (draw_node), v * draw_node.global_transform), True)
 .set_tool_selected (Global.TOOL.mouse)
 wait (2)

 ._align_pressed (0, s)
 wait (3)
 min_x: = INF
 e in s.po_node.get_edges ():
  = minf (min_x, (v * e).x)
 ('align_left_camera', absf (min_x) < 0.01, True)

 set_raw_mode (project, True)
 offset: Vector2 = project.get_canvas_offset ()
 ('create_pos_raw', project.get_canvas_pos_offset_for (s, gpos) == project.get_canvas_pos_offset (gpos), True)
 ('draw_cursor_raw', drawer.get_cursor_pos () == project.get_canvas_pos (gpos).floor () - offset.floor (), True)
 t: Transform2D = draw_node.global_transform
 .origin += offset
 ('draw_overlay_raw', dt.get_node_to_draw_transform (draw_node) == t, True)
 .free ()
 ._align_pressed (0, s)
 wait (3)
 = INF
 e in s.po_node.get_edges ():
  = minf (min_x, e.x)
 ('align_left_raw', is_equal_approx (min_x, - offset.x), True)

 run (test: Callable):
 project: = await new_project ()
 test.call (project)
 is_instance_valid (project):
  .queue_free ()
 wait (3)

 _ready ():
 .load_settings ()
 .start_session ()
 run (test_raw_matches_legacy)
 run (test_camera_mapping)
 run (test_selection_rect)
 run (test_gizmo_visibility)
 run (test_gizmo_cuts)
 run (test_gizmo_visibility_3d)
 run (test_frame_gizmo)
 run (test_toggle_button)
 run (test_presets_drive_camera)
 run (test_gizmo_follows_view)
 run (test_gizmo_follows_animation)
 run (test_shift_drag_orbits)
 run (test_grid_raw_legacy)
 run (test_grid_follows_camera)
 run (test_axes_3d_follow_camera)
 run (test_crop_dims)
 run (test_3d_in_2d_camera_layer)
 run (test_multi_select)
 run (test_create_draw_align)
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)