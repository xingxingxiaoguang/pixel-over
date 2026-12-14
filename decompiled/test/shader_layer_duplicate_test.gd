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

 compare_state (manager) -> Array:
 layer_node = manager._get_sub_layer_po_node ()
 ! is_instance_valid (layer_node):
  []
 mat: ShaderMaterial = layer_node.sprite_result.material
 [mat.get_shader_parameter ('compare'), snappedf (mat.get_shader_parameter ('position'), 0.01)]

 select_only (project: SpritesheetEditor, manager):
 .deselect_all ()
 .request_selection (True, False)
 wait (2)

 last_selected (project: SpritesheetEditor):
 project.selected_po_node_managers.back () if ! project.selected_po_node_managers.is_empty () else None

 test_layer (project: SpritesheetEditor, type: String):
 settings: = project.po_project_settings_manager
 .input_compare_position.set_value (30.0)
 layer = project.create_po_object (type, True)
 wait (3)
 (type + '_has_shader', layer.input_shader_manager.get_value () != None, True)
 (type + '_compare_view', compare_state (layer), [True, 0.3])


 select_only (project, layer)
 ._duplicate ()
 wait (3)
 dup = last_selected (project)
 (type + '_dup_created', dup != None and dup != layer and dup.type == type, True)
 dup and dup != layer:
  (type + '_dup_project', dup.get_project_node () == project, True)
  (type + '_dup_compare_view', compare_state (dup), [True, 0.3])


 select_only (project, layer)
 ._copy (SpritesheetEditor.MENU.copy)
 ._paste ()
 wait (3)
 pasted = last_selected (project)
 (type + '_paste_created', pasted != None and pasted != layer and pasted != dup and pasted.type == type, True)
 pasted and pasted != layer:
  (type + '_paste_compare_view', compare_state (pasted), [True, 0.3])


 managers: = {'orig': layer, 'dup': dup, 'paste': pasted}
 .input_compare_position.set_value (70.0)
 wait (2)
 k in managers:
  managers [k]:
   (type + '_follows_compare_' + k, compare_state (managers [k]), [True, 0.7])
 .input_compare.set_value (False)
 wait (2)
 k in managers:
  managers [k]:
   (type + '_compare_off_' + k, compare_state (managers [k]), [False, 0.7])
 .input_compare.set_value (True)
 wait (2)


 type == 'shader3dlayer':
  meter_scale: float = settings.input_3d_meter_scale.get_value ()
  .input_3d_meter_scale.set_value (meter_scale * 2.0)
  wait (2)
  k in managers:
   managers [k]:
    (type + '_meter_scale_' + k, is_equal_approx (managers [k].po_node.pixel_size, 1.0 / (meter_scale * 2.0)), True)
  .input_3d_meter_scale.set_value (meter_scale)
  wait (2)

 _ready ():
 .load_settings ()
 .start_session ()
 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 wait (3)
 .po_project_settings_manager.input_compare.set_value (True)
 wait (2)
 test_layer (project, 'shader2dlayer')
 test_layer (project, 'shader3dlayer')
 .queue_free ()
 wait (2)
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)