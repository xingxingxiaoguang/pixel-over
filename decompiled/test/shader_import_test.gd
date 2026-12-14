extends Node




 failures: = 0

 check (label: String, got, expected):
 str (got) == str (expected):
  ('TESTPASS: ' + label)
 :
  += 1
  ('TESTFAIL: ' + label + " -> got '" + str (got) + "' expected '" + str (expected) + "'")

 wait_frames (n: int) -> void:
 i in n:
  get_tree ().process_frame

 run_case (label: String, hide_shader_panel: bool) -> void:
 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 wait_frames (3)
 hide_shader_panel:
  .show_panel ('settings')
  wait_frames (2)
 (label + '_shader_panel_visible', project.shader_panel.is_visible_in_tree (), ! hide_shader_panel)
 sprite: = project.create_po_object ('sprite', True, {})
 wait_frames (3)
 layer = sprite.get_layer ()
 (label, ' layer=', layer, ' selection=', project.selected_managers_shader, ' selected_shader=', project.shader_panel.selected_shader)
 (label + '_selection_is_layer', layer in project.selected_managers_shader, True)
 shader_path: = ProjectSettings.globalize_path ('res://').path_join ('../export_src/shader/default.poshader').simplify_path ()
 (label + '_load_shader_ok', project._load_shader (shader_path), OK)
 wait_frames (3)
 (label + '_layer_has_shader', layer.input_shader_manager.get_value () != None, True)
 .queue_free ()
 wait_frames (2)

 _ready ():
 .load_settings ()
 .start_session ()
 run_case ('visible', False)
 run_case ('hidden', True)
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)