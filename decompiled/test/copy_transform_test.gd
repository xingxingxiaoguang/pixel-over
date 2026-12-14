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

 new_project () -> SpritesheetEditor:
 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 wait (2)
 project

 test_inputs (project: SpritesheetEditor):
 spr = project.create_po_object ('node2d', False)
 n3 = project.create_po_object ('node3d', False)
 b2 = project.create_po_object ('bone2d', False)
 wait (2)
 ('2d_default_none', spr.input_object_constraint_select.get_value (), 1)
 ('2d_items', spr.input_object_constraint_select.items.map (func (i): return i.get ('value', -1)), [1, 3])
 ('3d_default_none', n3.input_object_constraint_select.get_value (), 1)
 ('bone_default_parent', b2.input_object_constraint_select.get_value (), 0)
 ('bone_items', b2.input_object_constraint_select.items.filter (func (i): return i.has ('value')).map (func (i): return i.value), [0, 1, 2, 3])
 ('toggles_hidden', spr.input_object_constraint_copy_position.visible, False)
 ('target_hidden', spr.input_object_constraint_copy_target.visible, False)
 .input_object_constraint_select.request_set_value (3)
 wait (2)
 ('is_copy_transform', spr.is_constraint_copy_transform (), True)
 ('target_visible', spr.input_object_constraint_copy_target.visible, True)
 ('toggles_visible', spr.input_object_constraint_copy_scale.visible, True)
 ('toggle_defaults', [spr.input_object_constraint_copy_position.get_value (), spr.input_object_constraint_copy_rotation.get_value (), spr.input_object_constraint_copy_scale.get_value ()], [True, True, True])
 ('target_accepts_3d', spr.input_object_constraint_copy_target.is_allowed_object (n3), True)
 ('target_accepts_2d', n3.input_object_constraint_copy_target.is_allowed_object (spr), True)
 .input_object_constraint_copy_target.request_set_value (n3)
 wait (2)
 ('get_copy_target', spr.get_copy_target () == n3, True)
 .input_object_constraint_select.request_set_value (3)
 wait (2)
 ('bone_copy_target_visible', b2.input_object_constraint_copy_target.visible, True)
 ('bone_ik_target_hidden', b2.input_bone_constraint_target.visible, False)

 set_copy (m, target):
 .input_object_constraint_select.request_set_value (3)
 .input_object_constraint_copy_target.request_set_value (target)

 test_validity (project: SpritesheetEditor):
 a = project.create_po_object ('node2d', False)
 b = project.create_po_object ('node2d', False)
 c = project.create_po_object ('node2d', False)
 child = project.create_po_object ('node2d', False, {'parent': a})
 p = project.create_po_object ('node2d', False)
 f = project.create_po_object ('node2d', False, {'parent': p})
 bone = project.create_po_object ('bone2d', False)
 wait (2)
 ('null_invalid', PixelOverCopyTransform.is_valid_target (a, None), False)
 ('self_invalid', PixelOverCopyTransform.is_valid_target (a, a), False)
 ('child_invalid', PixelOverCopyTransform.is_valid_target (a, child), False)
 ('ancestor_target_valid', PixelOverCopyTransform.is_valid_target (f, p), True)
 ('other_valid', PixelOverCopyTransform.is_valid_target (a, c), True)

 (a, b)
 (b, a)
 wait (2)
 ('cycle_alert', a.input_object_constraint_copy_target.toggle_alert, True)
 ('cycle_alert_other_end', b.input_object_constraint_copy_target.toggle_alert, True)
 ('cycle_inactive', a.is_copy_transform_active (), False)

 .input_object_constraint_copy_target.request_set_value (c)
 (c, a)
 wait (2)
 ('cycle3_invalid', PixelOverCopyTransform.is_valid_target (a, b), False)
 ('cycle3_alert', a.input_object_constraint_copy_target.toggle_alert, True)

 .input_object_constraint_select.request_set_value (1)
 wait (2)
 ('chain_valid', PixelOverCopyTransform.is_valid_target (a, b), True)
 ('chain_no_alert', a.input_object_constraint_copy_target.toggle_alert, False)
 ('chain_active', a.is_copy_transform_active (), True)
 .input_object_constraint_copy_target.request_set_value (child)
 wait (2)
 ('child_alert', a.input_object_constraint_copy_target.toggle_alert, True)
 .input_object_constraint_copy_target.request_set_value (None)
 wait (2)
 ('null_no_alert', a.input_object_constraint_copy_target.toggle_alert, False)
 ('null_inactive', a.is_copy_transform_active (), False)

 (bone, c)
 (f, c)
 wait (2)
 ('rest_mode', project.is_rest_mode (), True)
 ('rest_bone_inactive', bone.is_copy_transform_active (), False)
 ('rest_node_active', f.is_copy_transform_active (), True)

 find_by_name (project: SpritesheetEditor, object_name: String):
 k in project.get_po_children_recursive ():
  k.get_object_name () == object_name:
   k
 None

 test_follow_2d (project: SpritesheetEditor):
 t = project.create_po_object ('node2d', False)
 f = project.create_po_object ('node2d', False)
 wait (2)
 child = project.create_po_object ('node2d', False, {'parent': f})
 wait (2)
 .input_object_name.request_set_value ('ct_target')
 .input_object_name.request_set_value ('ct_follower')
 .input_object_position.request_set_value (Vector2 (40, 30))
 .input_object_rotation.request_set_value (30.0)
 .input_object_scale.request_set_value (Vector2 (200, 200))
 .input_object_position.request_set_value (Vector2 (10, 0))
 wait (2)
 (f, t)
 wait (3)
 ('snap_position', f.get_global_position ().is_equal_approx (Vector2 (40, 30)), True)
 ('snap_rotation', is_equal_approx (f.get_global_rotation (), 30.0), True)
 ('snap_scale', f.get_global_scale ().is_equal_approx (Vector2 (2, 2)), True)
 ('own_inputs_untouched', f.input_object_position.get_value (), Vector2.ZERO)
 ('position_disabled', f.input_object_position.disabled and f.input_object_global_position.disabled, True)
 ('child_follows', child.get_global_position ().is_equal_approx (t.get_global_transform () * Vector2 (10, 0)), True)


 save_path: = ProjectSettings.globalize_path ('user://resources/ct_reload.pixelover')
 ._save_project (project.get_po_children_recursive (), project.get_all_animations (True), save_path)
 reloaded: SpritesheetEditor = await new_project ()
 .load_project (save_path)
 waited: = 0
 reloaded.loading and waited < 1200:
  wait (1)
  += 1
 wait (10)
 reloaded_f = find_by_name (reloaded, 'ct_follower')
 ('reload_found', reloaded_f != None, True)
 reloaded_f:
  ('reload_keeps_own_and_link', [reloaded_f.input_object_position.get_value (), reloaded_f.get_copy_target () != None], [Vector2.ZERO, True])
  ('reload_driven', reloaded_f.get_global_position ().is_equal_approx (Vector2 (40, 30)), True)
 .remove_absolute (save_path)


 .request_selection (True, True)
 wait (2)
 ._duplicate ()
 wait (3)
 dup = None
 k in project.get_po_children_recursive ():
  k != f and k.has_method ('get_copy_target') and k.get_copy_target () == t:
   = k
 ('duplicate_keeps_target', dup != None, True)
 .deselect_all ()
 wait (2)

 .input_object_constraint_copy_rotation.request_set_value (False)
 wait (3)
 ('rotation_own_when_off', is_equal_approx (f.get_global_rotation (), 0.0), True)
 ('rotation_enabled', f.input_object_rotation.disabled, False)
 .input_object_global_rotation.request_set_value (15.0)
 wait (3)
 ('global_rotation_applied', is_equal_approx (f.get_global_rotation (), 15.0), True)
 ('global_rotation_keeps_own_position', f.input_object_position.get_value (), Vector2.ZERO)
 ('global_rotation_still_driven', f.get_global_position ().is_equal_approx (Vector2 (40, 30)), True)
 .input_object_constraint_select.request_set_value (1)
 wait (3)
 ('off_restores_own', f.get_global_position ().is_equal_approx (Vector2.ZERO), True)
 ('off_position_enabled', f.input_object_position.disabled, False)


 g = project.create_po_object ('node2d', False)
 wait (2)
 .input_object_position.request_set_value (Vector2 (5, 6))
 (g, t)
 wait (3)
 ('driven_before_delete', g.get_global_position ().is_equal_approx (Vector2 (40, 30)), True)
 ._delete ([t])
 wait (3)
 ('target_deleted_restores_own', g.get_global_position ().is_equal_approx (Vector2 (5, 6)), True)


 t2 = project.create_po_object ('node2d', False)
 bone = project.create_po_object ('bone2d', False)
 n = project.create_po_object ('node2d', False)
 wait (2)
 .input_object_position.request_set_value (Vector2 (-20, 12))
 (bone, t2)
 (n, t2)
 wait (3)
 ('rest_bone_not_driven', bone.get_global_position ().is_equal_approx (Vector2.ZERO), True)
 ('rest_bone_inputs_enabled', bone.input_object_position.disabled, False)
 ('rest_node_driven', n.get_global_position ().is_equal_approx (Vector2 (-20, 12)), True)

 test_follow_3d_target (project: SpritesheetEditor):
 layer = project.create_po_object ('shader3dlayer', False)
 wait (2)
 .input_camera_projection.request_set_value (0)
 wait (2)
 n3 = project.create_po_object ('node3d', False, {'parent': layer})
 f = project.create_po_object ('node2d', False)
 wait (2)
 .input_object_position_3d.request_set_value (Vector3 (0.3, -0.2, 0.1))
 wait (2)
 (f, n3)
 wait (3)
 ('from_3d_position', f.get_global_position ().distance_to (n3.get_global_position ()) < 0.01, True)
 scale_before: float = f.get_global_scale ().x
 cam: Camera3D = n3.get_camera_3d ()
 o: Vector3 = n3.get_global_transform ().origin
 .input_object_global_position_3d.request_set_value (o + PixelOverCopyTransform.view_axis (n3) * 2.0)
 wait (3)
 ('from_3d_perspective', f.get_global_scale ().x < scale_before, True)
 ('from_3d_follows_move', f.get_global_position ().distance_to (n3.get_global_position ()) < 0.01, True)
 last_pos: Vector2 = f.get_global_position ()
 .input_object_global_position_3d.request_set_value (cam.global_transform.origin - PixelOverCopyTransform.view_axis (n3) * 5.0)
 wait (3)
 ('behind_camera_holds_last', f.get_global_position ().is_equal_approx (last_pos), True)

 depth_of (m, p: Vector3) -> float:
 - (m.get_camera_3d ().global_transform.affine_inverse () * p).z

 angle_diff (a, b) -> float:
 wrapf (a - b, -180, 180)

 test_follow_3d (project: SpritesheetEditor):
 l1 = project.create_po_object ('shader3dlayer', False)
 wait (2)
 .input_camera_projection.request_set_value (1)
 t3 = project.create_po_object ('node3d', False, {'parent': l1})
 f3 = project.create_po_object ('node3d', False, {'parent': l1})
 wait (2)
 .input_object_position_3d.request_set_value (Vector3 (1, 2, 3))
 .input_object_rotation_3d.request_set_value (Vector3 (0, 45, 30))
 .input_object_scale_3d.request_set_value (Vector3 (150, 150, 150))
 own_pos: = Vector3 (0.5, 0, 0)
 .input_object_position_3d.request_set_value (own_pos)
 wait (2)
 (f3, t3)
 wait (3)
 ('3d_snap_origin', f3.get_global_transform ().origin.is_equal_approx (t3.get_global_transform ().origin), True)
 ('3d_snap_basis', f3.get_global_transform ().basis.is_equal_approx (t3.get_global_transform ().basis), True)
 ('3d_own_untouched', f3.input_object_position_3d.get_value (), own_pos)
 ('3d_disabled_same_layer', [f3.input_object_position_3d.disabled, f3.input_object_global_rotation_3d.disabled, f3.input_object_scale_3d.disabled], [True, True, True])


 .input_object_constraint_copy_rotation.request_set_value (False)
 .input_object_constraint_copy_scale.request_set_value (False)
 wait (3)
 .set_global_basis (Basis (Vector3.UP, 0.5))
 wait (3)
 ('gizmo_keeps_own_position', f3.input_object_position_3d.get_value (), own_pos)
 ('gizmo_rotation_applied', absf (f3.input_object_rotation_3d.get_value ().y - rad_to_deg (0.5)) < 0.01, True)
 ('gizmo_still_driven', f3.get_global_transform ().origin.is_equal_approx (t3.get_global_transform ().origin), True)
 .input_object_constraint_select.request_set_value (1)
 wait (3)
 ('3d_off_restores_own', f3.input_object_position_3d.get_value () == own_pos and f3.get_global_transform ().origin.is_equal_approx (l1.po_node.layer_3dposition.global_transform * own_pos), True)


 l2 = project.create_po_object ('shader3dlayer', False)
 wait (2)
 .input_camera_projection.request_set_value (1)
 .input_camera_rotation_3d.request_set_value (Vector3 (0, 30, 0))
 f3b = project.create_po_object ('node3d', False, {'parent': l2})
 wait (2)
 (f3b, t3)
 wait (3)
 ('cross_layer_screen_pos', f3b.get_global_position ().distance_to (t3.get_global_position ()) < 0.01, True)
 t_angle = PixelOverCopyTransform.screen_angle (t3, t3.get_global_transform ().origin, PixelOverCopyTransform.get_main_axis (t3))
 fb_angle = PixelOverCopyTransform.screen_angle (f3b, f3b.get_global_transform ().origin, PixelOverCopyTransform.get_main_axis (f3b))
 ('cross_layer_screen_angle', t_angle is float and fb_angle is float and absf (angle_diff (fb_angle, t_angle)) < 0.01, True)

 ('cross_layer_depth_copied', absf (depth_of (f3b, f3b.get_global_transform ().origin) - depth_of (t3, t3.get_global_transform ().origin)) < 0.0001, True)
 ('cross_layer_inputs_locked', [f3b.input_object_position_3d.disabled, f3b.input_object_global_position_3d.disabled, f3b.input_object_rotation_3d.disabled, f3b.input_object_scale_3d.disabled], [True, True, True, True])
 fb_pos: Vector3 = f3b.get_global_transform ().origin
 .input_object_position_3d.request_set_value (Vector3 (0, 0, -2))
 wait (3)
 ('cross_layer_own_position_no_effect', f3b.get_global_transform ().origin.is_equal_approx (fb_pos), True)


 t2 = project.create_po_object ('node2d', False)
 g3 = project.create_po_object ('node3d', False, {'parent': l1})
 wait (2)
 .input_object_position.request_set_value (Vector2 (50, 20))
 .input_object_rotation.request_set_value (90.0)
 .input_object_position_3d.request_set_value (Vector3 (0.2, 0.1, 0.3))
 .input_object_rotation_3d.request_set_value (Vector3 (10, 20, 0))
 .input_object_scale_3d.request_set_value (Vector3 (100, 100, 80))
 wait (3)
 own_origin: Vector3 = g3.get_global_transform ().origin
 own_angle = PixelOverCopyTransform.screen_angle (g3, own_origin, PixelOverCopyTransform.get_main_axis (g3))
 (g3, t2)
 wait (3)
 o: Vector3 = g3.get_global_transform ().origin
 ('from_2d_screen_pos', g3.get_global_position ().distance_to (Vector2 (50, 20)) < 0.01, True)
 ('from_2d_keeps_depth', is_equal_approx (snappedf (depth_of (g3, o), 0.0001), snappedf (depth_of (g3, own_origin), 0.0001)), True)
 roll = PixelOverCopyTransform.screen_angle (g3, o, PixelOverCopyTransform.get_main_axis (g3))
 ('from_2d_roll', roll is float and absf (angle_diff (roll, own_angle) - 90.0) < 0.01, True)
 i in 5:
  .update_transform ()
  wait (1)
 wait (3)
 roll_after = PixelOverCopyTransform.screen_angle (g3, g3.get_global_transform ().origin, PixelOverCopyTransform.get_main_axis (g3))
 ('from_2d_no_accumulate', roll_after is float and absf (angle_diff (roll_after, roll)) < 0.01, True)
 ('from_2d_z_scale_own', is_equal_approx (snappedf (g3.get_global_transform ().basis.get_scale ().z, 0.0001), 0.8), True)
 ('from_2d_inputs_enabled', g3.input_object_position_3d.disabled, False)
 ('from_2d_own_untouched', g3.input_object_position_3d.get_value (), Vector3 (0.2, 0.1, 0.3))


 test_follow_skew (project: SpritesheetEditor):
 t = project.create_po_object ('node2d', False)
 f = project.create_po_object ('node2d', False)
 wait (2)
 .input_object_position.request_set_value (Vector2 (40, 30))
 .input_object_rotation.request_set_value (30.0)
 .input_object_skew.request_set_value (20.0)
 .input_object_scale.request_set_value (Vector2 (150, 200))
 .input_object_skew.request_set_value (5.0)
 wait (2)
 ('skew_toggle_hidden', f.input_object_constraint_copy_skew.visible, False)
 (f, t)
 wait (3)
 ('skew_toggle_visible', f.input_object_constraint_copy_skew.visible, True)
 ('skew_toggle_default', f.input_object_constraint_copy_skew.get_value (), True)
 ('skew_copied', is_equal_approx (snappedf (f.get_global_skew (), 0.001), 20.0), True)
 ('skew_full_transform', f.get_global_transform ().is_equal_approx (t.get_global_transform ()), True)
 ('skew_own_untouched', f.input_object_skew.get_value (), 5.0)
 ('skew_disabled', f.input_object_skew.disabled and f.input_object_global_skew.disabled, True)
 .set_global_skew (-10.0)
 wait (3)
 ('skew_tool_keeps_own', f.input_object_skew.get_value (), 5.0)
 .input_object_constraint_copy_skew.request_set_value (False)
 wait (3)
 ('skew_own_when_off', is_equal_approx (snappedf (f.get_global_skew (), 0.001), 5.0), True)
 ('skew_enabled_when_off', f.input_object_skew.disabled, False)
 ('skew_off_rotation_still_copied', is_equal_approx (f.get_global_rotation (), 30.0), True)

 layer = project.create_po_object ('shader3dlayer', False)
 wait (2)
 .input_camera_projection.request_set_value (1)

 .input_camera_rotation_3d.request_set_value (Vector3.ZERO)
 n3 = project.create_po_object ('node3d', False, {'parent': layer})
 g = project.create_po_object ('node2d', False)
 wait (2)
 .input_object_skew.request_set_value (12.0)
 wait (2)
 (g, n3)
 wait (3)
 ('skew_from_3d_upright_zero', absf (g.get_global_skew ()) < 0.01, True)
 ('skew_from_3d_disabled', g.input_object_skew.disabled, True)
 .input_camera_rotation_3d.request_set_value (Vector3 (-30, 45, 0))
 .input_object_rotation_3d.request_set_value (Vector3 (30, 40, 0))
 wait (3)
 cam: Camera3D = n3.get_camera_3d ()
 proj_angle: = func (m, v: Vector3) -> float:
  o: Vector3 = m.get_global_transform ().origin
  rad_to_deg ((cam.unproject_position (o + v.normalized ()) - cam.unproject_position (o)).angle ())
 b: Basis = n3.get_global_transform ().basis
 gt: Transform2D = g.get_global_transform ()
 ('skew_from_3d_skewed', absf (g.get_global_skew ()) > 1.0, True)
 ('skew_from_3d_x_axis', absf (angle_diff (rad_to_deg (gt.x.angle ()), proj_angle.call (n3, b.x))) < 0.01, True)
 ('skew_from_3d_y_axis', absf (angle_diff (rad_to_deg (gt.y.angle ()), proj_angle.call (n3, - b.y))) < 0.01, True)
 b3 = project.create_po_object ('bone3d', False, {'parent': layer})
 h = project.create_po_object ('node2d', False)
 wait (2)
 .input_object_rotation_3d.request_set_value (Vector3 (20, 0, 35))
 wait (2)
 (h, b3)
 wait (3)
 bb: Basis = b3.get_global_transform ().basis
 ht: Transform2D = h.get_global_transform ()
 ('skew_from_bone3d_x_axis', absf (angle_diff (rad_to_deg (ht.x.angle ()), proj_angle.call (b3, bb.y))) < 0.01, True)
 ('skew_from_bone3d_y_axis', absf (angle_diff (rad_to_deg (ht.y.angle ()), proj_angle.call (b3, bb.x))) < 0.01, True)
 .input_object_constraint_copy_skew.request_set_value (False)
 wait (3)
 ('skew_from_3d_off_keeps_own', is_equal_approx (snappedf (g.get_global_skew (), 0.001), 12.0), True)
 ('skew_from_3d_off_enabled', g.input_object_skew.disabled, False)

 .create_po_object ('animation', True, {'name': 'anim_skew'})
 wait (2)
 .input_rest_pose_mode_data.request_set_value (1)
 wait (2)
 bone = project.create_po_object ('bone2d', False)
 wait (2)
 (bone, t)
 wait (3)
 ('skew_bone_copied', is_equal_approx (snappedf (bone.get_global_skew (), 0.001), 20.0), True)


 test_follow_3d_foreshorten (project: SpritesheetEditor):
 layer = project.create_po_object ('shader3dlayer', False)
 wait (2)
 .input_camera_projection.request_set_value (1)
 .input_camera_rotation_3d.request_set_value (Vector3.ZERO)
 n3 = project.create_po_object ('node3d', False, {'parent': layer})
 g = project.create_po_object ('node2d', False)
 wait (2)
 .input_object_scale_3d.request_set_value (Vector3 (150, 200, 100))
 wait (2)
 (g, n3)
 wait (3)
 ('fs_facing_scale', g.get_global_scale ().distance_to (Vector2 (1.5, 2.0)) < 0.001, True)

 .input_object_rotation_3d.request_set_value (Vector3 (0, 60, 0))
 wait (3)
 ('fs_turned_x', absf (g.get_global_scale ().x - 0.75) < 0.001, True)
 ('fs_turned_y', absf (g.get_global_scale ().y - 2.0) < 0.001, True)

 .input_camera_rotation_3d.request_set_value (Vector3 (-30, 45, 0))
 .input_object_rotation_3d.request_set_value (Vector3 (25, -35, 10))
 wait (3)
 cam: Camera3D = n3.get_camera_3d ()
 pivot: Vector3 = cam.global_transform.origin + PixelOverCopyTransform.view_axis (n3) * cam.position.z
 ppu: float = (cam.unproject_position (pivot + cam.global_transform.basis.x) - cam.unproject_position (pivot)).length ()
 o: Vector3 = n3.get_global_transform ().origin
 b: Basis = n3.get_global_transform ().basis
 px: Vector2 = (cam.unproject_position (o + b.x) - cam.unproject_position (o)) / ppu
 py: Vector2 = (cam.unproject_position (o - b.y) - cam.unproject_position (o)) / ppu
 gt: Transform2D = g.get_global_transform ()
 ('fs_x_column', gt.x.distance_to (px) < 0.001, True)
 ('fs_y_column', gt.y.distance_to (py) < 0.001, True)

 .input_camera_rotation_3d.request_set_value (Vector3.ZERO)
 .input_object_rotation_3d.request_set_value (Vector3 (0, 90, 0))
 wait (3)
 ('fs_edge_on_min', g.get_global_scale ().x >= 0.001 and g.get_global_scale ().x < 0.01, True)
 ('fs_edge_on_finite', g.get_global_transform ().affine_inverse ().is_finite (), True)


 test_apply_on_rest (project: SpritesheetEditor):
 t = project.create_po_object ('node2d', False)
 n = project.create_po_object ('node2d', False)
 bone = project.create_po_object ('bone2d', False)
 wait (2)
 .input_object_position.request_set_value (Vector2 (-20, 12))
 .input_object_name.request_set_value ('aor_node')
 .input_object_name.request_set_value ('aor_bone')
 wait (2)
 ('aor_rest_mode', project.is_rest_mode (), True)

 ('aor_hidden_none_and_from_parent', [n.input_object_constraint_apply_on_rest.visible, bone.input_object_constraint_apply_on_rest.visible], [False, False])
 ik_bone = project.create_po_object ('bone2d', False)
 wait (2)
 .input_object_constraint_select.request_set_value (1)
 wait (2)
 ('aor_hidden_bone_none', ik_bone.input_object_constraint_apply_on_rest.visible, False)
 .input_object_constraint_select.request_set_value (2)
 wait (2)
 ('aor_visible_ik', ik_bone.input_object_constraint_apply_on_rest.visible, True)
 .input_object_constraint_select.request_set_value (0)
 wait (2)
 ('aor_hidden_back_to_from_parent', ik_bone.input_object_constraint_apply_on_rest.visible, False)
 (n, t)
 (bone, t)
 wait (3)
 ('aor_visible', [n.input_object_constraint_apply_on_rest.visible, bone.input_object_constraint_apply_on_rest.visible], [True, True])
 ('aor_defaults', [n.input_object_constraint_apply_on_rest.get_value (), bone.input_object_constraint_apply_on_rest.get_value ()], [True, False])
 ('aor_node_driven', n.get_global_position ().is_equal_approx (Vector2 (-20, 12)), True)
 ('aor_bone_not_driven', bone.get_global_position ().is_equal_approx (Vector2.ZERO), True)
 .input_object_constraint_apply_on_rest.request_set_value (False)
 .input_object_constraint_apply_on_rest.request_set_value (True)
 wait (3)
 ('aor_node_off_not_driven', n.get_global_position ().is_equal_approx (Vector2.ZERO), True)
 ('aor_node_off_inputs_enabled', n.input_object_position.disabled, False)
 ('aor_bone_on_driven', bone.get_global_position ().is_equal_approx (Vector2 (-20, 12)), True)
 ('aor_bone_rest_untouched', bone.get_rest_transform ().origin, Vector2.ZERO)

 layer = project.create_po_object ('shader3dlayer', False)
 wait (2)
 t3 = project.create_po_object ('node3d', False, {'parent': layer})
 b3 = project.create_po_object ('bone3d', False, {'parent': layer})
 wait (2)
 .input_object_position_3d.request_set_value (Vector3 (1, 2, 3))
 (b3, t3)
 wait (3)
 ('aor_bone3d_default_not_driven', b3.get_global_transform ().origin.is_equal_approx (t3.get_global_transform ().origin), False)
 .input_object_constraint_apply_on_rest.request_set_value (True)
 wait (3)
 ('aor_bone3d_on_driven', b3.get_global_transform ().origin.is_equal_approx (t3.get_global_transform ().origin), True)

 save_path: = ProjectSettings.globalize_path ('user://resources/ct_aor.pixelover')
 ._save_project (project.get_po_children_recursive (), project.get_all_animations (True), save_path)
 reloaded: SpritesheetEditor = await new_project ()
 .load_project (save_path)
 waited: = 0
 reloaded.loading and waited < 1200:
  wait (1)
  += 1
 wait (10)
 rn = find_by_name (reloaded, 'aor_node')
 rb = find_by_name (reloaded, 'aor_bone')
 ('aor_reload', [rn.input_object_constraint_apply_on_rest.get_value () if rn else None, rb.input_object_constraint_apply_on_rest.get_value () if rb else None], [False, True])
 .remove_absolute (save_path)


 test_triggers (project: SpritesheetEditor):

 a = project.create_po_object ('node2d', False)
 b = project.create_po_object ('node2d', False)
 c = project.create_po_object ('node2d', False)
 wait (2)
 (a, b)
 (b, c)
 wait (3)
 ('chain_priority', [c.process_priority, b.process_priority, a.process_priority], [0, 1, 2])
 .input_object_position.request_set_value (Vector2 (33, -7))
 wait (1)
 ('chain_resolves', a.get_global_position ().is_equal_approx (Vector2 (33, -7)), True)


 k = project.create_po_object ('node2d', False)
 wait (2)
 t = project.create_po_object ('node2d', False, {'parent': k})
 f = project.create_po_object ('node2d', False)
 wait (2)
 .input_object_position.request_set_value (Vector2 (4, 0))
 (f, t)
 wait (3)
 .input_object_position.request_set_value (Vector2 (100, 50))
 wait (1)
 ('chain_ancestor_moved', f.get_global_position ().is_equal_approx (Vector2 (104, 50)), True)


 layer = project.create_po_object ('shader3dlayer', False)
 wait (2)
 n3 = project.create_po_object ('node3d', False, {'parent': layer})
 g = project.create_po_object ('node2d', False)
 wait (2)
 .input_object_position_3d.request_set_value (Vector3 (0.4, 0.2, 0.1))
 (g, n3)
 wait (3)
 before: Vector2 = g.get_global_position ()
 .input_camera_rotation_3d.request_set_value (Vector3 (20, 35, 0))
 wait (3)
 ('camera_moved_target_on_screen', n3.get_global_position ().distance_to (before) > 0.1, True)
 ('camera_change_resolves', g.get_global_position ().distance_to (n3.get_global_position ()) < 0.01, True)

 .input_object_constraint_select.request_set_value (1)
 wait (2)
 ('priority_reset', a.process_priority, 0)


 (a, b)
 (b, a)
 wait (3)
 .update_transform ()
 wait (2)
 ('loop_survives', a.is_copy_transform_active () or b.is_copy_transform_active (), False)

 _ready ():
 .load_settings ()
 .start_session ()
 test_inputs (await new_project ())
 test_validity (await new_project ())
 test_follow_2d (await new_project ())
 test_follow_3d_target (await new_project ())
 test_follow_3d (await new_project ())
 test_triggers (await new_project ())
 test_follow_skew (await new_project ())
 test_follow_3d_foreshorten (await new_project ())
 test_apply_on_rest (await new_project ())
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)