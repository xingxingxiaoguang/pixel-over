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


 joint_side (root, child, target) -> int:
 axis: Vector2 = target.get_global_position () - root.get_global_position ()
 int (signf (axis.cross (child.get_global_position () - root.get_global_position ())))

 test_angle_type (angle_type: int):
 project: = await new_project ()
 root = project.create_po_object ('bone2d', False)
 wait (2)
 child = project.create_po_object ('bone2d', False, {'parent': root})
 target = project.create_po_object ('node2d', False)
 pole = project.create_po_object ('node2d', False)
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
 .input_bone_constraint_angle_type.request_set_value (angle_type)
 .input_bone_constraint_target.request_set_value (target)
 .input_bone_constraint_pole_target.request_set_value (pole)
 side in [1, -1]:
  .input_object_position.request_set_value (Vector2 (35, 100 * side))
  wait (6)
  tag: = 'type%d_pole_%s' % [angle_type, 'below' if side > 0 else 'above']
  (tag + '_bends_to_pole', joint_side (root, child, target), side)
  (tag + '_reaches_target', child.get_tip_global_position ().distance_to (Vector2 (70, 0)) < 1.0, True)
 angle_type != 0:

  .input_bone_constraint_pole_target.request_set_value (None)
  wait (6)
  ('type%d_no_pole_angle_type_side' % angle_type, joint_side (root, child, target), -1 if angle_type == 1 else 1)

 _ready ():
 .load_settings ()
 .start_session ()
 angle_type in [0, 1, 2]:
  test_angle_type (angle_type)
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)