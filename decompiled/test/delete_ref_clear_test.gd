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


 wait_merge ():
 get_tree ().create_timer (0.5).timeout

 new_project () -> SpritesheetEditor:
 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 wait (2)
 project

 set_copy (m, target):
 .input_object_constraint_select.request_set_value (3)
 .input_object_constraint_copy_target.request_set_value (target)

 action_name (project: SpritesheetEditor) -> String:
 project.undo_redo.get_current_action_name ()


 test_copy_target (project: SpritesheetEditor):
 a = project.create_po_object ('node2d', False)
 b = project.create_po_object ('node2d', False)
 wait (2)
 .input_object_position.request_set_value (Vector2 (40, 30))
 (a, b)
 wait (3)
 ('ct_driven', a.get_global_position ().is_equal_approx (Vector2 (40, 30)), True)
 wait_merge ()
 count_before: int = project.undo_redo.get_history_count ()
 ._delete ([b])
 wait (3)
 ('ct_deleted', b.deleted, True)
 ('ct_cleared', a.input_object_constraint_copy_target.get_value (), None)
 ('ct_own_transform', a.get_global_position ().is_equal_approx (Vector2.ZERO), True)
 ('ct_one_action', [project.undo_redo.get_history_count () - count_before, action_name (project)], [1, 'delete objects'])
 .undo ()
 wait (3)
 ('ct_undo_undeleted', b.deleted, False)
 ('ct_undo_restored', a.input_object_constraint_copy_target.get_value () == b, True)
 ('ct_undo_driven', a.get_global_position ().is_equal_approx (Vector2 (40, 30)), True)
 .redo ()
 wait (3)
 ('ct_redo_deleted', b.deleted, True)
 ('ct_redo_cleared', a.input_object_constraint_copy_target.get_value (), None)
 .undo ()
 wait (3)
 ('ct_undo2_restored', [b.deleted, a.input_object_constraint_copy_target.get_value () == b], [False, True])


 test_copy_target_merged (project: SpritesheetEditor):
 a = project.create_po_object ('node2d', False)
 b = project.create_po_object ('node2d', False)
 other = project.create_po_object ('node2d', False)
 wait (2)
 (a, b)
 wait (3)
 wait_merge ()
 ._delete ([other])
 ._delete ([b])
 wait (3)
 ('merged_cleared', [other.deleted, b.deleted, a.input_object_constraint_copy_target.get_value ()], [True, True, None])
 ('merged_action', action_name (project), 'delete objects')
 .undo ()
 wait (3)
 ('merged_undo', [other.deleted, b.deleted, a.input_object_constraint_copy_target.get_value () == b], [False, False, True])
 .redo ()
 wait (3)
 ('merged_redo', [other.deleted, b.deleted, a.input_object_constraint_copy_target.get_value ()], [True, True, None])


 test_ik_target (project: SpritesheetEditor):
 root = project.create_po_object ('bone2d', False)
 wait (2)
 child = project.create_po_object ('bone2d', False, {'parent': root})
 target = project.create_po_object ('node2d', False)
 wait (2)
 .input_bone_length.request_set_value (50.0)
 .input_object_position.request_set_value (Vector2 (50, 0))
 .input_bone_length.request_set_value (50.0)
 .input_object_position.request_set_value (Vector2 (70, 0))
 wait (2)
 .create_po_object ('animation', True, {'name': 'anim'})
 wait (2)
 .input_rest_pose_mode_data.request_set_value (1)
 wait (2)
 .input_object_constraint_select.request_set_value (2)
 wait (2)
 .input_bone_constraint_target.request_set_value (target)
 wait (4)
 ('ik_set', root.input_bone_constraint_target.get_value () == target, True)
 wait_merge ()
 ._delete ([target])
 wait (3)
 ('ik_cleared', [target.deleted, root.input_bone_constraint_target.get_value ()], [True, None])
 ('ik_action', action_name (project), 'delete objects')
 .undo ()
 wait (3)
 ('ik_undo', [target.deleted, root.input_bone_constraint_target.get_value () == target], [False, True])
 .redo ()
 wait (3)
 ('ik_redo', [target.deleted, root.input_bone_constraint_target.get_value ()], [True, None])
 .undo ()
 wait (3)
 ('ik_undo2', [target.deleted, root.input_bone_constraint_target.get_value () == target], [False, True])



 test_fast_delete (project: SpritesheetEditor):
 spr = project.create_po_object ('node2d', False)
 t1 = project.create_po_object ('node2d', False)
 t2 = project.create_po_object ('node2d', False)
 wait (3)
 (spr, t1)
 wait (2)
 .input_object_constraint_copy_target.request_set_value (t2)
 wait (2)
 ._delete ([t1])
 wait (2)
 ._delete ([t2])
 wait (3)
 ('fast_cleared', [t1.deleted, t2.deleted, spr.input_object_constraint_copy_target.get_value ()], [True, True, None])
 .undo ()
 wait (3)
 ('fast_undo_undeleted', [t1.deleted, t2.deleted], [False, False])
 .redo ()
 wait (3)
 ('fast_redo', [t1.deleted, t2.deleted, spr.input_object_constraint_copy_target.get_value ()], [True, True, None])


 test_child_target (project: SpritesheetEditor):
 a = project.create_po_object ('node2d', False)
 p = project.create_po_object ('node2d', False)
 wait (2)
 c = project.create_po_object ('node2d', False, {'parent': p})
 wait (2)
 (a, c)
 wait (3)
 wait_merge ()
 ._delete ([p])
 wait (3)
 ('child_cleared', [c.is_deleted (), a.input_object_constraint_copy_target.get_value ()], [True, None])
 .undo ()
 wait (3)
 ('child_undo', [c.is_deleted (), a.input_object_constraint_copy_target.get_value () == c], [False, True])
 .redo ()
 wait (3)
 ('child_redo', [c.is_deleted (), a.input_object_constraint_copy_target.get_value ()], [True, None])


 test_both_deleted (project: SpritesheetEditor):
 a = project.create_po_object ('node2d', False)
 b = project.create_po_object ('node2d', False)
 wait (2)
 (a, b)
 wait (3)
 wait_merge ()
 ._delete ([a, b])
 wait (3)
 ('both_kept', a.input_object_constraint_copy_target.get_value () == b, True)
 .undo ()
 wait (3)
 ('both_undo', [a.deleted, b.deleted, a.input_object_constraint_copy_target.get_value () == b], [False, False, True])

 _ready ():
 .load_settings ()
 .start_session ()
 test_copy_target (await new_project ())
 test_copy_target_merged (await new_project ())
 test_ik_target (await new_project ())
 test_both_deleted (await new_project ())
 test_child_target (await new_project ())
 test_fast_delete (await new_project ())
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)