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

 changes: = 0
 _changed ():
 += 1


 activity (objects: Array) -> int:
 wait (10)
 = 0
 o in objects:
  .transform_changed.connect (_changed)
 wait (60)
 o in objects:
  .transform_changed.disconnect (_changed)
 changes

 set_copy (m, target):
 .input_object_constraint_select.request_set_value (3)
 .input_object_constraint_copy_target.request_set_value (target)

 build_ik (project: SpritesheetEditor, parent, is_3d: bool) -> Array:
 bone_type: = 'bone3d' if is_3d else 'bone2d'
 root = project.create_po_object (bone_type, False, {'parent': parent})
 wait (2)
 child = project.create_po_object (bone_type, False, {'parent': root})
 ik_target = project.create_po_object ('node3d' if is_3d else 'node2d', False, {'parent': parent})
 wait (2)
 is_3d:
  .input_object_position_3d.request_set_value (Vector3 (0, 1, 0))
  .input_object_position_3d.request_set_value (Vector3 (1, 1, 0))
 :
  .input_object_position.request_set_value (Vector2 (16, 0))
  .input_object_position.request_set_value (Vector2 (20, 10))
 wait (2)
 .input_object_constraint_select.request_set_value (2)
 wait (2)
 .input_bone_constraint_target.request_set_value (ik_target)

 .input_object_constraint_apply_on_rest.request_set_value (True)
 wait (5)
 [root, child, ik_target]

 test_case (label: String, follower_3d: bool):
 project: = await new_project ()
 layer = project.create_po_object ('shader3dlayer', False)
 wait (2)
 target = project.create_po_object ('node3d', False, {'parent': layer})
 follower = project.create_po_object ('node3d' if follower_3d else 'node2d', False, {'parent': layer} if follower_3d else {})
 wait (2)
 .input_object_position_3d.request_set_value (Vector3 (1, 0.5, 0))
 .input_object_rotation_3d.request_set_value (Vector3 (20, 35, 10))
 watched: Array = await build_ik (project, follower, follower_3d)
 (label + '_still_without_copy', await activity (watched), 0)
 (follower, target)
 wait (5)
 (label + '_follows', follower.is_copy_transform_active (), True)
 (label + '_still_with_copy', await activity (watched), 0)

 tip_before = watched [1].get_global_transform ()
 .input_object_position_3d.request_set_value (Vector3 (1.5, 0.5, 0))
 wait (5)
 (label + '_children_follow_target', watched [1].get_global_transform ().is_equal_approx (tip_before), False)
 (label + '_still_after_move', await activity (watched), 0)
 .queue_free ()
 wait (2)

 _ready ():
 .load_settings ()
 .start_session ()
 test_case ('2d_follower', False)
 test_case ('3d_follower', True)
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)