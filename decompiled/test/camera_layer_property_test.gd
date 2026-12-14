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

 find_by_name (project: SpritesheetEditor, object_name: String):
 k in project.get_po_children_recursive ():
  k.get_object_name () == object_name:
   k
 None

 reload (project: SpritesheetEditor, save_path: String) -> SpritesheetEditor:
 ._save_project (project.get_po_children_recursive (), project.get_all_animations (True), save_path)
 reloaded: SpritesheetEditor = await new_project ()
 .load_project (save_path)
 waited: = 0
 reloaded.loading and waited < 1200:
  wait (1)
  += 1
 wait (10)
 reloaded

 test_resolution (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 child = project.create_po_object ('shader2dlayer', False, {'parent': l2})
 l3 = project.create_po_object ('shader3dlayer', False, {'parent': l2})
 c2 = project.create_po_object ('camera2d', False, {'parent': l2})
 c3 = project.create_po_object ('camera3d', False, {'parent': l3})
 wait (3)
 ('default_null', l2.input_layer_camera.get_value (), None)
 ('no_camera_effective', l2.get_effective_camera (), None)
 .input_layer_camera.request_set_value (c3)
 wait (2)
 ('2d_rejects_3d_camera', l2.input_layer_camera.get_value (), None)
 .input_layer_camera.request_set_value (c2)
 wait (2)
 ('own_camera', l2.active_camera, c2)
 ('child_inherits', child.active_camera, c2)
 ('3d_child_no_cross_inherit', l3.active_camera, None)
 ('in_use', c2.is_in_use (), True)
 ('not_in_use_other', c3.is_in_use (), False)
 .po_project_settings_manager.input_view_camera_result.request_set_value (False)
 wait (2)
 ('raw_none', l2.active_camera, None)
 ('raw_child_none', child.active_camera, None)
 ('raw_not_in_use', c2.is_in_use (), False)

 test_setting_saved (project: SpritesheetEditor):
 s = project.po_project_settings_manager.input_view_camera_result
 ('setting_default', s.get_value (), True)
 .create_po_object ('shader2dlayer', False)
 .request_set_value (False)
 wait (2)
 save_path: = ProjectSettings.globalize_path ('user://resources/clp_setting.pixelover')
 reloaded = await reload (project, save_path)
 ('setting_reload_false', reloaded.po_project_settings_manager.input_view_camera_result.get_value (), False)
 .po_project_settings_manager.input_view_camera_result.request_set_value (True)
 wait (2)
 ._save_project (reloaded.get_po_children_recursive (), reloaded.get_all_animations (True), save_path)
 text: = FileAccess.get_file_as_bytes (save_path).get_string_from_utf8 ()
 ('setting_default_not_written', text.contains ('view_camera_result'), False)
 .remove_absolute (save_path)

 test_layer_camera_saved (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 c2 = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 .input_layer_camera.request_set_value (c2)
 wait (2)
 l_name = l2.get_object_name ()
 c_name = c2.get_object_name ()
 save_path: = ProjectSettings.globalize_path ('user://resources/clp_layer.pixelover')
 reloaded = await reload (project, save_path)
 rl = find_by_name (reloaded, l_name)
 rc = find_by_name (reloaded, c_name)
 ('reload_found', rl != None and rc != None, True)
 rl and rc:
  ('reload_layer_camera', rl.input_layer_camera.get_value () == rc, True)
  ('reload_active', rl.active_camera == rc, True)
 .remove_absolute (save_path)

 _ready ():
 .load_settings ()
 .start_session ()
 test_resolution (await new_project ())
 test_setting_saved (await new_project ())
 test_layer_camera_saved (await new_project ())
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)