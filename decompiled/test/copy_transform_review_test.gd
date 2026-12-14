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

 set_copy (m, target):
 .input_object_constraint_select.request_set_value (3)
 .input_object_constraint_copy_target.request_set_value (target)

 angle_diff (a, b) -> float:
 wrapf (a - b, -180, 180)

 main_angle (m):
 PixelOverCopyTransform.screen_angle (m, m.get_global_transform ().origin, PixelOverCopyTransform.get_main_axis (m))


 test_screen_link_gizmo (project: SpritesheetEditor):
 l1 = project.create_po_object ('shader3dlayer', False)
 wait (2)
 .input_camera_projection.request_set_value (1)
 t2 = project.create_po_object ('node2d', False)
 g3 = project.create_po_object ('node3d', False, {'parent': l1})
 wait (2)
 .input_object_position.request_set_value (Vector2 (50, 20))
 .input_object_rotation.request_set_value (40.0)
 .input_object_position_3d.request_set_value (Vector3 (0.2, 0.1, 0.3))
 .input_object_rotation_3d.request_set_value (Vector3 (10, 20, 0))
 .input_object_scale_3d.request_set_value (Vector3 (100, 100, 80))
 wait (3)
 (g3, t2)
 wait (3)
 own_rot: Vector3 = g3.input_object_rotation_3d.get_value ()
 own_pos: Vector3 = g3.input_object_position_3d.get_value ()
 own_scale: Vector3 = g3.input_object_scale_3d.get_value ()
 a0 = main_angle (g3)
 p0: Vector2 = g3.get_global_position ()

 .set_global_basis (g3.get_global_transform ().basis)
 wait (3)
 ('1_gizmo_no_jump', absf (angle_diff (main_angle (g3), a0)) < 0.01, True)
 ('1_gizmo_screen_pos_kept', g3.get_global_position ().distance_to (p0) < 0.01, True)
 ('1_gizmo_own_rot_kept', g3.input_object_rotation_3d.get_value ().distance_to (own_rot) < 0.01, True)
 ('1_gizmo_own_pos_kept', g3.input_object_position_3d.get_value ().distance_to (own_pos) < 0.0001, True)
 ('1_gizmo_own_scale_kept', g3.input_object_scale_3d.get_value ().distance_to (own_scale) < 0.01, True)

 view: Vector3 = PixelOverCopyTransform.view_axis (g3)
 gt: Transform3D = g3.get_global_transform ()
 .set_global_transform (Transform3D (gt.basis, gt.origin - view * 0.5))
 wait (3)
 ('1_gizmo_depth_moves_own', absf ((g3.input_object_position_3d.get_value () - own_pos).dot (- view) - 0.5) < 0.001, True)
 ('1_gizmo_depth_keeps_screen_pos', g3.get_global_position ().distance_to (p0) < 0.01, True)


 test_cross_layer_locks (project: SpritesheetEditor):
 l1 = project.create_po_object ('shader3dlayer', False)
 l2 = project.create_po_object ('shader3dlayer', False)
 wait (2)
 t3 = project.create_po_object ('node3d', False, {'parent': l1})
 f3 = project.create_po_object ('node3d', False, {'parent': l2})
 wait (2)
 (f3, t3)
 wait (3)
 ('2_cross_layer_locks', [f3.input_object_position_3d.disabled, f3.input_object_rotation_3d.disabled, f3.input_object_scale_3d.disabled], [True, True, True])


 test_2d_tool_and_reparent (project: SpritesheetEditor):
 t = project.create_po_object ('node2d', False)
 f = project.create_po_object ('node2d', False)
 newp = project.create_po_object ('node2d', False)
 wait (2)
 .input_object_position.request_set_value (Vector2 (80, 80))
 .input_object_scale.request_set_value (Vector2 (200, 200))
 .input_object_position.request_set_value (Vector2 (5, 6))
 .input_object_position.request_set_value (Vector2 (-3, 2))
 wait (2)
 (f, t)
 wait (3)
 .set_global_position (f.get_global_position () + Vector2 (4, 0))
 .set_global_scale (Vector2 (300, 300))
 wait (3)
 ('3_tool_position_kept', f.input_object_position.get_value (), Vector2 (5, 6))
 ('3_tool_scale_kept', f.input_object_scale.get_value (), Vector2 (100, 100))
 .po_move (newp)
 wait (3)
 ('4_reparent_still_driven', f.get_global_position ().is_equal_approx (Vector2 (80, 80)), True)
 .input_object_constraint_select.request_set_value (1)
 wait (3)
 ('4_reparent_then_off_returns_own', f.get_global_position ().is_equal_approx (Vector2 (5, 6)), True)

 l1 = project.create_po_object ('shader3dlayer', False)
 wait (2)
 t3 = project.create_po_object ('node3d', False, {'parent': l1})
 f3 = project.create_po_object ('node3d', False, {'parent': l1})
 p3 = project.create_po_object ('node3d', False, {'parent': l1})
 wait (2)
 .input_object_position_3d.request_set_value (Vector3 (1, 2, 3))
 .input_object_position_3d.request_set_value (Vector3 (0.5, 0, 0))
 .input_object_position_3d.request_set_value (Vector3 (0, 1, 0))
 wait (2)
 own_global: Vector3 = f3.get_global_transform ().origin
 (f3, t3)
 wait (3)
 .po_move (p3)
 wait (3)
 .input_object_constraint_select.request_set_value (1)
 wait (3)
 ('4_reparent_3d_then_off_returns_own', f3.get_global_transform ().origin.is_equal_approx (own_global), True)


 test_rest_mode_switch (project: SpritesheetEditor):
 t2 = project.create_po_object ('node2d', False)
 bone = project.create_po_object ('bone2d', False)
 wait (2)
 .input_object_position.request_set_value (Vector2 (-20, 12))
 (bone, t2)
 wait (3)
 ('5_rest_bone_not_driven', bone.get_global_position ().is_equal_approx (Vector2.ZERO), True)
 .create_po_object ('animation', True, {'name': 'anim_modes'})
 wait (2)
 .input_rest_pose_mode_data.request_set_value (1)
 wait (4)
 ('5_anim_mode_bone_driven', bone.get_global_position ().is_equal_approx (Vector2 (-20, 12)), True)
 .input_rest_pose_mode_data.request_set_value (0)
 wait (4)
 ('5_back_rest_bone_not_driven', bone.get_global_position ().is_equal_approx (Vector2.ZERO), True)


 test_ik_on_follower (project: SpritesheetEditor):
 .create_po_object ('animation', True, {'name': 'anim_ik'})
 wait (2)
 .input_rest_pose_mode_data.request_set_value (1)
 wait (2)
 tt = project.create_po_object ('node2d', False)
 ft = project.create_po_object ('node2d', False)
 ik = project.create_po_object ('bone2d', False)
 wait (2)
 .input_object_position.request_set_value (Vector2 (200, 200))
 .input_object_position.request_set_value (Vector2 (300, 200))
 wait (2)
 (ft, tt)
 .input_object_constraint_select.request_set_value (2)
 wait (2)
 .input_bone_constraint_target.request_set_value (ft)
 wait (4)
 .input_object_position.request_set_value (Vector2 (200, 300))
 wait (1)
 r1: float = ik.get_global_rotation ()
 wait (4)
 ('6_ik_on_follower_same_frame', absf (angle_diff (r1, ik.get_global_rotation ())) < 0.5, True)
 ('6_ik_points_down', absf (angle_diff (ik.get_global_rotation (), 90.0)) < 0.5, True)


 test_offset_child (project: SpritesheetEditor):
 t = project.create_po_object ('node2d', False)
 f = project.create_po_object ('node2d', False)
 z = project.create_po_object ('node2d', False)
 wait (2)
 c = project.create_po_object ('node2d', False, {'parent': f})
 wait (2)
 .input_object_position.request_set_value (Vector2 (10, 0))
 (f, t)
 (z, c)
 wait (4)
 .input_object_position.request_set_value (Vector2 (50, 0))
 wait (1)
 ('7_offset_child_follower_same_frame', z.get_global_position ().is_equal_approx (Vector2 (60, 0)), True)


 test_direct_listener (project: SpritesheetEditor):
 l1 = project.create_po_object ('shader3dlayer', False)
 wait (2)
 t3 = project.create_po_object ('node3d', False, {'parent': l1})
 f3 = project.create_po_object ('node3d', False, {'parent': l1})
 wait (2)
 .input_object_position_3d.request_set_value (Vector3 (1, 2, 3))
 wait (2)
 seen: = [Transform3D ()]
 .direct_transform_changed.connect (func (): seen [0] = f3.get_transform ())
 (f3, t3)
 wait (4)
 ('8_listener_sees_driven_after_enable', seen [0].is_equal_approx (f3.get_transform ()), True)
 .input_object_position_3d.request_set_value (Vector3 (-1, 0, 2))
 wait (4)
 ('8_listener_sees_driven_after_move', seen [0].origin.is_equal_approx (t3.get_global_transform ().origin - l1.po_node.layer_3dposition.global_position), True)


 test_linked_skeleton_bone (project: SpritesheetEditor, target_2d: = False):
 gltf: = ProjectSettings.globalize_path ('res://test/3d/flairetic/scene.gltf')
 .create_po_object ('scene3d', True, {'path': gltf})
 scene3d = None
 k in project.get_po_children_recursive ():
  k is PixelOverScene3DManager:
   = k
 ('8s_scene3d_created', scene3d != None, True)
 scene3d == None:
  
 waited: = 0
 (scene3d.po_node == None or scene3d.po_node.skeletons.is_empty ()) and waited < 600:
  wait (1)
  += 1
 .input_scene_edit_bones.request_set_value (True)
 wait (10)
 skeleton: Skeleton3D = scene3d.po_node.skeletons [0]
 idx: int = scene3d.skeleton_bones [skeleton].keys () [skeleton.get_bone_count () / 2]
 po_bone = scene3d.skeleton_bones [skeleton] [idx]
 target = project.create_po_object ('node2d', False) if target_2d else project.create_po_object ('node3d', False, {'parent': po_bone.get_layer ()})
 wait (2)
 target_2d:
  .input_object_position.request_set_value (Vector2 (40, 30))
  .input_object_rotation.request_set_value (35.0)
 :
  .input_object_position_3d.request_set_value (Vector3 (0.3, 0.4, 0.2))
 wait (2)

 .create_po_object ('animation', True, {'name': 'anim_skin'})
 wait (2)
 .input_rest_pose_mode_data.request_set_value (1)
 wait (2)
 (po_bone, target)
 wait (10)
 tag: = '8s2d_' if target_2d else '8s_'
 target_2d:
  (tag + 'bone_follows', po_bone.get_global_position ().distance_to (target.get_global_position ()) < 0.01, True)
 :
  (tag + 'bone_follows', po_bone.get_global_transform ().origin.distance_to (target.get_global_transform ().origin) < 0.001, True)
 (tag + 'skin_pose_is_driven', skeleton.get_bone_pose (idx).is_equal_approx (po_bone.get_transform ()), True)
 own_rot: Vector3 = po_bone.input_object_rotation_3d.get_value ()
 angle = main_angle (po_bone)
 updates: = [0]
 .pose_updated.connect (func (): updates [0] += 1)
 wait (10)
 (tag + 'skin_settles', updates [0], 0)
 (tag + 'own_rotation_stable', po_bone.input_object_rotation_3d.get_value ().distance_to (own_rot) < 0.01, True)
 (tag + 'no_spin', absf (angle_diff (main_angle (po_bone), angle)) < 0.01, True)


 test_gizmo_grabbers (project: SpritesheetEditor):
 l1 = project.create_po_object ('shader3dlayer', False)
 wait (2)
 t3 = project.create_po_object ('node3d', False, {'parent': l1})
 f3 = project.create_po_object ('node3d', False, {'parent': l1})
 wait (2)
 .request_selection (True, True)
 wait (4)
 tool3 = f3.transform_tooltip
 ('g3_tool_exists', is_instance_valid (tool3), True)
 ! is_instance_valid (tool3):
  
 scale_visible: = func (): return tool3.grabs_scale.any (func (g): return g.get_parent ().visible)
 ('g3_scale_grabbers_baseline', scale_visible.call (), True)
 (f3, t3)
 wait (4)
 .queue_redraw ()
 wait (2)
 ('g3_scale_grabbers_hidden', scale_visible.call (), False)
 .input_object_constraint_copy_scale.request_set_value (False)
 wait (4)
 .queue_redraw ()
 wait (2)
 ('g3_scale_grabbers_back', scale_visible.call (), True)

 t2 = project.create_po_object ('node2d', False)
 f2 = project.create_po_object ('shape', False)
 wait (2)
 .input_object_scale.request_set_value (Vector2 (100, 100))
 .request_selection (True, True)
 wait (4)
 tool2 = f2.transform_tooltip
 ('g2_tool_exists', is_instance_valid (tool2), True)
 ! is_instance_valid (tool2):
  
 ('g2_baseline', [tool2.resize_cont.visible, tool2.grab_rotate.visible, tool2.grab_skew.visible], [True, True, True])
 (f2, t2)
 wait (4)
 .queue_redraw ()
 wait (2)
 ('g2_size_disabled', f2.input_object_size.disabled, True)
 ('g2_grabbers_hidden', [tool2.resize_cont.visible, tool2.grab_rotate.visible, tool2.grab_skew.visible], [False, False, False])
 own_scale: Vector2 = f2.input_object_scale.get_value ()
 .set_global_size (Vector3 (300, 300, 1))
 wait (3)
 ('g2_resize_keeps_own_scale', f2.input_object_scale.get_value (), own_scale)
 .input_object_constraint_select.request_set_value (1)
 wait (4)
 .queue_redraw ()
 wait (2)
 ('g2_grabbers_back', [tool2.resize_cont.visible, tool2.grab_rotate.visible, tool2.grab_skew.visible], [True, True, True])


 test_hierarchy_loop (project: SpritesheetEditor):
 a = project.create_po_object ('node2d', False)
 c = project.create_po_object ('node2d', False)
 wait (2)
 b = project.create_po_object ('node2d', False, {'parent': c})
 d = project.create_po_object ('node2d', False, {'parent': a})
 wait (2)
 .input_object_position.request_set_value (Vector2 (10, 0))
 .input_object_position.request_set_value (Vector2 (0, 10))
 wait (2)
 (a, b)
 (c, d)
 wait (3)
 ('9_hier_loop_alert', a.input_object_constraint_copy_target.toggle_alert or c.input_object_constraint_copy_target.toggle_alert, True)
 p0: Vector2 = a.get_global_position ()
 wait (20)
 ('9_hier_loop_no_drift', a.get_global_position ().is_equal_approx (p0), True)


 test_refresh_cost (project: SpritesheetEditor):
 t = project.create_po_object ('node2d', False)
 f = project.create_po_object ('node2d', False)
 bystander = project.create_po_object ('node2d', False)
 wait (2)
 (f, t)
 wait (3)
 counter: = [0]
 .input_object_constraint_copy_target.metadata_updated.connect (func (): counter [0] += 1)
 i in 10:
  .input_object_position.request_set_value (Vector2 (i, i))
  wait (1)
 wait (2)
 ('10_bystander_not_refreshed', counter [0], 0)
 ('10_follower_still_follows', f.get_global_position ().is_equal_approx (Vector2 (9, 9)), True)

 _ready ():
 .load_settings ()
 .start_session ()
 test_screen_link_gizmo (await new_project ())
 test_cross_layer_locks (await new_project ())
 test_2d_tool_and_reparent (await new_project ())
 test_rest_mode_switch (await new_project ())
 test_ik_on_follower (await new_project ())
 test_offset_child (await new_project ())
 test_direct_listener (await new_project ())
 test_linked_skeleton_bone (await new_project ())
 test_linked_skeleton_bone (await new_project (), True)
 test_hierarchy_loop (await new_project ())
 test_refresh_cost (await new_project ())
 test_gizmo_grabbers (await new_project ())
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)