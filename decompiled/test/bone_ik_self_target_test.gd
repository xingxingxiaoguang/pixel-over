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

 run_case (project: SpritesheetEditor, type: String):
 bone = project.create_po_object (type, False)
 (type + '_created', bone != None, True)
 bone == None:
  
 wait (2)
 .input_object_constraint_select.request_set_value (2)
 wait (2)
 (type + '_target_visible_before', bone.input_bone_constraint_target.visible, True)
 .input_bone_constraint_target.request_set_value (bone)

 .update_top_chain_ik ()
 wait (2)
 (type + '_target_visible_self', bone.input_bone_constraint_target.visible, True)
 (type + '_target_alert_self', bool (bone.input_bone_constraint_target.toggle_alert), True)
 .input_bone_constraint_target.request_set_value (None)
 wait (2)
 (type + '_target_visible_cleared', bone.input_bone_constraint_target.visible, True)
 (type + '_target_alert_cleared', bool (bone.input_bone_constraint_target.toggle_alert), False)

 _ready ():
 .load_settings ()
 .start_session ()
 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 wait (2)
 run_case (project, 'bone2d')
 run_case (project, 'bone3d')
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)