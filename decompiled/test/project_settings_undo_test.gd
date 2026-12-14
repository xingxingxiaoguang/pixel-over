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


 settle ():
 wait (3)
 get_tree ().create_timer (0.6).timeout

 new_project () -> SpritesheetEditor:
 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 wait (2)
 project

 _flip (input: InputData):
 value = input.get_value ()
 input is InputSelectData:
  1 - value
 value is bool:
  ! value
 value is Color:
  value.inverted ()
 value is Vector2:
  value + Vector2 (3, 5)
 value is Vector2i:
  value + Vector2i (3, 5)
 value + 1

 wait_loaded (project: SpritesheetEditor):
 wait (2)
 project.loading:
  wait (1)
 settle ()


 test_settings_not_undoable (project: SpritesheetEditor):
 m: PixelOverProjectSettingsManager = project.po_project_settings_manager
 input in [m.input_enable_grid, m.input_grid_size, m.input_snap, m.input_x_axis_color, m.input_view_color_theme,
   .input_show_bones, m.input_select_canvas, m.input_3d_meter_scale, m.input_zorder_mode, m.layout_vsplit_left,
   .draw_pencil_size, m.draw_main_color, m.input_compare]:
  (input.id + '_flag', input.can_undo_redo, False)
  .project_settings_changed = False
  .set_project_saved (True)
  version: int = project.undo_redo.get_version ()
  new_value = _flip (input)
  .request_set_value (new_value)
  settle ()
  (input.id + '_set', Global.is_values_equal_approx (input.get_value (), new_value), True)
  (input.id + '_no_undo_entry', project.undo_redo.get_version (), version)
  (input.id + '_unsaved', project.project_saved, False)



 test_saved_state (project: SpritesheetEditor):
 m: PixelOverProjectSettingsManager = project.po_project_settings_manager
 path: String = OS.get_environment ('TEMP').path_join ('po_project_settings_undo_test.pixelover')
 .save_project (path)
 wait_loaded (project)
 ('saved_after_save', project.project_saved, True)
 sprite = project.create_po_object ('sprite', False)
 settle ()
 .save_project (path)
 wait_loaded (project)
 ('saved_after_second_save', project.project_saved, True)
 grid: bool = m.input_enable_grid.get_value ()
 .input_enable_grid.request_set_value (! grid)
 settle ()
 ('unsaved_after_setting', project.project_saved, False)
 .input_object_position.request_set_value (sprite.input_object_position.get_value () + Vector2 (4, 4))
 settle ()
 .undo_redo.undo ()
 settle ()
 ('still_unsaved_after_undo_to_saved_version', project.project_saved, False)
 .save_project (path)
 wait_loaded (project)
 ('saved_after_third_save', project.project_saved, True)
 ('flag_cleared_by_save', project.project_settings_changed, False)
 loaded: = await new_project ()
 .load_project (path)
 wait_loaded (loaded)
 ('loaded_setting', loaded.po_project_settings_manager.input_enable_grid.get_value (), ! grid)
 ('loaded_saved', loaded.project_saved, True)
 ('loaded_flag', loaded.project_settings_changed, False)
 .queue_free ()
 .remove_absolute (path)
 wait (2)


 test_rest_pose_mode_undoable (project: SpritesheetEditor):
 .create_po_object ('animation', True, {'name': 'anim'})
 settle ()
 ('rest_pose_flag', project.input_rest_pose_mode_data.can_undo_redo, True)
 .input_rest_pose_mode_data.request_set_value (0)
 settle ()
 version: int = project.undo_redo.get_version ()
 .input_rest_pose_mode_data.request_set_value (1)
 settle ()
 ('pose_mode_set', project.input_rest_pose_mode_data.get_value (), 1)
 ('pose_mode_undo_entry', project.undo_redo.get_version () > version, True)
 .undo_redo.undo ()
 settle ()
 ('pose_mode_undone', project.input_rest_pose_mode_data.get_value (), 0)


 test_settings_sync (project: SpritesheetEditor):
 m: PixelOverProjectSettingsManager = project.po_project_settings_manager
 from_project_before: bool = Settings.layout_from_project.get_value ()
 grid_before: Vector2 = Settings.view_grid_size.get_value ()
 .layout_from_project.set_value (True)
 new_value = _flip (m.input_grid_size)
 .input_grid_size.request_set_value (new_value)
 settle ()
 ('grid_size_synced', Global.is_values_equal_approx (Settings.view_grid_size.get_value (), new_value), True)
 .layout_from_project.set_value (False)
 synced = Settings.view_grid_size.get_value ()
 .input_grid_size.request_set_value (_flip (m.input_grid_size))
 settle ()
 ('grid_size_not_synced_when_off', Global.is_values_equal_approx (Settings.view_grid_size.get_value (), synced), True)
 .view_grid_size.set_value (grid_before)
 .layout_from_project.set_value (from_project_before)


 test_object_still_undoable (project: SpritesheetEditor):
 m: PixelOverProjectSettingsManager = project.po_project_settings_manager
 sprite = project.create_po_object ('sprite', False)
 settle ()
 pos_before: Vector2 = sprite.input_object_position.get_value ()
 version: int = project.undo_redo.get_version ()
 .input_object_position.request_set_value (pos_before + Vector2 (16, 8))
 settle ()
 ('object_undo_entry', project.undo_redo.get_version () > version, True)
 grid: bool = m.input_enable_grid.get_value ()
 .input_enable_grid.request_set_value (! grid)
 settle ()
 .undo_redo.undo ()
 settle ()
 ('object_undone', sprite.input_object_position.get_value (), pos_before)
 ('setting_kept_after_undo', m.input_enable_grid.get_value (), ! grid)

 _ready ():
 project: = await new_project ()
 test_settings_not_undoable (project)
 test_rest_pose_mode_undoable (project)
 test_settings_sync (project)
 test_object_still_undoable (project)
 test_saved_state (project)
 .queue_free ()
 wait (2)
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)