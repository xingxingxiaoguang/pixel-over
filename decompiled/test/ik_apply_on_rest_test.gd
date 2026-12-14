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

 test_ik_2d (project: SpritesheetEditor):
 root = project.create_po_object ('bone2d', False)
 wait (2)
 child = project.create_po_object ('bone2d', False, {'parent': root})
 target = project.create_po_object ('node2d', False)
 wait (2)
 .input_bone_length.request_set_value (50.0)
 .input_object_position.request_set_value (Vector2 (50, 0))
 .input_bone_length.request_set_value (50.0)
 .input_object_position.request_set_value (Vector2 (0, 80))
 wait (2)
 .input_object_constraint_select.request_set_value (2)
 wait (2)
 .input_bone_constraint_target.request_set_value (target)
 wait (5)
 ('2d_rest_mode', project.is_rest_mode (), True)
 ('2d_default_off_no_solve', root.input_object_rotation.get_value (), 0.0)

 ('2d_off_root_rotation_enabled', root.input_object_rotation.disabled, False)
 ('2d_off_child_position_enabled', child.input_object_position.disabled, False)
 ('2d_off_child_rotation_enabled', child.input_object_rotation.disabled, False)
 .input_object_constraint_apply_on_rest.request_set_value (True)
 wait (5)
 ('2d_on_root_rotation_disabled', root.input_object_rotation.disabled, True)
 ('2d_on_child_position_disabled', child.input_object_position.disabled, True)
 rot: float = root.input_object_rotation.get_value ()
 ('2d_on_solves', absf (rot) > 1.0, True)
 ('2d_on_edits_rest', is_equal_approx (root.input_object_rotation.get_default_value (), rot), True)
 ('2d_tip_reaches_target', child.get_tip_global_position ().distance_to (Vector2 (0, 80)) < 1.0, True)
 .input_object_constraint_apply_on_rest.request_set_value (False)
 .input_object_position.request_set_value (Vector2 (80, 0))
 wait (5)
 ('2d_off_keeps_edited_rest', is_equal_approx (root.input_object_rotation.get_value (), rot), True)
 ('2d_off_again_root_rotation_enabled', root.input_object_rotation.disabled, False)

 .create_po_object ('animation', True, {'name': 'anim'})
 wait (2)
 .input_rest_pose_mode_data.request_set_value (1)
 wait (5)
 ('2d_anim_root_rotation_disabled', root.input_object_rotation.disabled, True)
 ('2d_anim_child_position_disabled', child.input_object_position.disabled, True)
 .input_rest_pose_mode_data.request_set_value (0)
 wait (5)
 ('2d_back_to_rest_root_rotation_enabled', root.input_object_rotation.disabled, False)

 test_ik_3d (project: SpritesheetEditor):
 layer = project.create_po_object ('shader3dlayer', False)
 wait (2)
 root = project.create_po_object ('bone3d', False, {'parent': layer})
 wait (2)
 child = project.create_po_object ('bone3d', False, {'parent': root})
 target = project.create_po_object ('node3d', False, {'parent': layer})
 wait (2)
 .input_bone_length.request_set_value (1.0)
 .input_object_position_3d.request_set_value (Vector3 (0, 1, 0))
 .input_bone_length.request_set_value (1.0)
 .input_object_position_3d.request_set_value (Vector3 (1.5, 0.5, 0))
 wait (2)
 .input_object_constraint_select.request_set_value (2)
 wait (2)
 .input_bone_constraint_target.request_set_value (target)
 wait (5)
 rot0: Vector3 = root.input_object_rotation_3d.get_value ()
 ('3d_default_off_no_solve', rot0.is_equal_approx (Vector3.ZERO), True)
 ('3d_off_root_rotation_enabled', root.input_object_rotation_3d.disabled, False)
 ('3d_off_child_position_enabled', child.input_object_position_3d.disabled, False)
 .input_object_constraint_apply_on_rest.request_set_value (True)
 wait (5)
 ('3d_on_root_rotation_disabled', root.input_object_rotation_3d.disabled, True)
 rot: Vector3 = root.input_object_rotation_3d.get_value ()
 ('3d_on_solves', rot.distance_to (rot0) > 1.0, True)
 ('3d_on_edits_rest', root.input_object_rotation_3d.get_default_value ().is_equal_approx (rot), True)

 _ready ():
 .load_settings ()
 .start_session ()
 test_ik_2d (await new_project ())
 test_ik_3d (await new_project ())
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)