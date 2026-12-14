extends Node









 failures: = 0

 SETTING_IDS: = ['animation_track_step_position', 'animation_track_step_rotation', 'animation_track_step_scale',
 , 'animation_track_step_rotation_3d', 'animation_track_step_scale_3d']
 MODULO_IDS: = ['animation_track_rotation_modulo', 'animation_track_rotation_modulo_3d']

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

 load_into_new_project (path: String) -> SpritesheetEditor:
 project: = await new_project ()
 .load_project (path)
 waited: = 0
 project.loading and waited < 1200:
  wait (1)
  += 1
 wait (10)
 project

 setup_anim (project: SpritesheetEditor) -> PixelOverAnimation:
 .create_po_object ('animation', True, {'name': 'anim'})
 wait (2)
 .input_rest_pose_mode_data.request_set_value (1)
 wait (2)
 project.current_animation

 key_twice (project: SpritesheetEditor, anim: PixelOverAnimation, po_m, input: InputData, from, to):
 .animation_hud.add_key (po_m, input, -1, True, from, anim, 0.0)
 .animation_hud.add_key (po_m, input, -1, True, to, anim, 1.0)
 wait (2)

 is_on_grid (value: float, last_key: float, step: float) -> bool:
 r: = fposmod (value - last_key, step)
 is_zero_approx (r) or is_equal_approx (r, step)

 set_setting (project: SpritesheetEditor, id: String, value: float):

 .po_project_settings_manager.get (id).set_value (value)


 all_track_steps (project: SpritesheetEditor) -> Array:
 steps: = []
 anim in project.get_all_animations (True):
  anim is PixelOverAnimation:
   po_m in anim.get_all_po_m ():
    input in anim.get_all_inputs (po_m):
     .push_back (anim.get_track_step (po_m, input, -1))
 .sort ()
 steps

 count (text: String, pattern: String) -> int:
 RegEx.create_from_string (pattern).search_all (text).size ()

 find_animation_editor (n: Node):
 n.get_script () and n.get_script ().resource_path.ends_with ('animation_editor.gd'):
  n
 c in n.get_children ():
  r = find_animation_editor (c)
  r:
   r
 None

 find_track_item (item: TreeItem, input: InputData) -> TreeItem:
 item:
  m = item.get_metadata (0)
  m and m.get ('input') == input:
   item
  r: = find_track_item (item.get_first_child (), input)
  r:
   r
  = item.get_next ()
 None



 test_step_field_reset ():
 project: = await new_project ()
 sprite = project.create_po_object ('sprite', False)
 wait (2)
 anim: = await setup_anim (project)
 inputs: Array = [sprite.input_object_position, sprite.input_object_rotation, sprite.input_object_skew]
 input in inputs:
  .animation_hud.add_key (sprite, input, -1, True, input.get_value (), anim, 0.0)
 wait (5)
 (project, 'animation_track_step_position', 3.0)
 (project, 'animation_track_rotation_modulo', 180.0)
 editor = find_animation_editor (project)
 expected: = {'object_position': 3.0, 'object_rotation': 0.0, 'object_skew': 0.0}
 expected_modulo: = {'object_position': 0.0, 'object_rotation': 180.0, 'object_skew': 0.0}
 input in inputs:
  .set_track_step (sprite, input, -1, 7.0)
  .set_track_modulo (sprite, input, -1, 7.0)
  item: = find_track_item (editor.tree.get_root (), input)
  ('reset_found_track_' + input.id, item != None, True)
  item == None:
   
  .tree.deselect_all ()
  .tree.set_selected (item, 0)
  ._update_hud_selected ()
  wait (2)
  field: InputData = editor.input_track_step.input_data
  ('reset_field_shows_' + input.id, field.get_value (), 7.0)
  .input_track_step._on_button_reset_pressed ()
  wait (3)
  ('reset_' + input.id, anim.get_track_step (sprite, input, -1), expected [input.id])
  modulo_field: InputData = editor.input_track_modulo.input_data
  ('modulo_field_shows_' + input.id, modulo_field.get_value (), 7.0)
  .input_track_modulo._on_button_reset_pressed ()
  wait (3)
  ('modulo_reset_' + input.id, anim.get_track_modulo (sprite, input, -1), expected_modulo [input.id])
 .queue_free ()
 wait (2)

 _ready ():
 .start_session ()
 project: = await new_project ()
 sprite_a = project.create_po_object ('sprite', False)
 wait (2)
 anim: = await setup_anim (project)
 settings: PixelOverProjectSettingsManager = project.po_project_settings_manager


 id in SETTING_IDS:
  ('default_' + id, settings.get (id).get_value (), 0.0)
  ('app_default_' + id, Settings.get (id).get_value (), 0.0)
 id in MODULO_IDS:
  ('default_' + id, settings.get (id).get_value (), 360.0)
  ('app_default_' + id, Settings.get (id).get_value (), 360.0)


 panel in [['project', settings.get_hud_inputs ('', True)], ['app', PixelOverInputGenerator.create_hud_inputs (Settings, 'Project')]]:
  cont: VBoxContainer = panel [1]
  group in [['Default track step', SETTING_IDS], ['Default track modulo', MODULO_IDS]]:
   collapse = cont.get_node_or_null (group [0])
   label: String = panel [0] + '_' + group [0].to_snake_case ()
   (label + '_shown', collapse != None, True)
   collapse:
    (label + '_title', collapse.collapse_data.title, 'Animation')
    ids: Array = collapse.collapse_data.inputs.map (func (i): return i.id)
    .sort ()
    expected_ids: Array = group [1].duplicate ()
    .sort ()
    (label + '_inputs', ids, expected_ids)

  track_collapse = cont.get_node_or_null ('Track')
  track_collapse:
   (panel [0] + '_track_no_rotation_modulo', track_collapse.collapse_data.inputs.any (func (i): return i.id == 'animation_track_rotation_modulo'), False)
  .free ()


 pos_a: InputData = sprite_a.input_object_position
 key_twice (project, anim, sprite_a, pos_a, Vector2 (0, 3), Vector2 (100, 203))
 ('pos2d_default_step', anim.get_track_step (sprite_a, pos_a, -1), 0.0)
 .update_inputs (0.333, False, True)
 ('pos2d_smooth', is_on_grid (pos_a.get_value ().x, 0.0, 1.0), False)


 (project, 'animation_track_step_position', 4.0)
 (project, 'animation_track_step_rotation', 15.0)
 (project, 'animation_track_step_scale', 5.0)
 (project, 'animation_track_step_position_3d', 0.5)
 (project, 'animation_track_step_rotation_3d', 30.0)
 (project, 'animation_track_step_scale_3d', 10.0)
 (project, 'animation_track_rotation_modulo', 180.0)
 (project, 'animation_track_rotation_modulo_3d', 90.0)
 ('existing_track_kept', anim.get_track_step (sprite_a, pos_a, -1), 0.0)

 rot_a: InputData = sprite_a.input_object_rotation
 key_twice (project, anim, sprite_a, rot_a, 0.0, 100.0)
 ('rot2d_step', anim.get_track_step (sprite_a, rot_a, -1), 15.0)
 ('rot2d_modulo', anim.get_track_modulo (sprite_a, rot_a, -1), 180.0)
 ('pos2d_no_modulo', anim.get_track_modulo (sprite_a, pos_a, -1), 0.0)
 scale_a: InputData = sprite_a.input_object_scale
 key_twice (project, anim, sprite_a, scale_a, scale_a.get_value (), scale_a.get_value () * 2)
 ('scale2d_step', anim.get_track_step (sprite_a, scale_a, -1), 5.0)

 sprite_b = project.create_po_object ('sprite', False)
 wait (2)
 pos_b: InputData = sprite_b.input_object_position
 key_twice (project, anim, sprite_b, pos_b, Vector2 (0, 3), Vector2 (100, 203))
 ('pos2d_step', anim.get_track_step (sprite_b, pos_b, -1), 4.0)
 .update_inputs (0.333, False, True)
 ('pos2d_stepped_x', is_on_grid (pos_b.get_value ().x, 0.0, 4.0), True)
 ('pos2d_stepped_y', is_on_grid (pos_b.get_value ().y, 3.0, 4.0), True)

 node3d = project.create_po_object ('node3d', False)
 wait (2)
 key_twice (project, anim, node3d, node3d.input_object_position_3d, Vector3.ZERO, Vector3 (1, 2, 3))
 ('pos3d_step', anim.get_track_step (node3d, node3d.input_object_position_3d, -1), 0.5)
 key_twice (project, anim, node3d, node3d.input_object_rotation_3d, Vector3.ZERO, Vector3 (0, 90, 0))
 ('rot3d_step', anim.get_track_step (node3d, node3d.input_object_rotation_3d, -1), 30.0)
 ('rot3d_modulo', anim.get_track_modulo (node3d, node3d.input_object_rotation_3d, -1), 90.0)
 ('global_rot3d_uses_setting', anim.get_default_track_modulo (node3d.input_object_global_rotation_3d), 90.0)
 scale3d: InputData = node3d.input_object_scale_3d
 key_twice (project, anim, node3d, scale3d, scale3d.get_value (), scale3d.get_value ())
 ('scale3d_step', anim.get_track_step (node3d, scale3d, -1), 10.0)


 ('global_pos_uses_setting', anim.get_default_track_step (sprite_a.input_object_global_position), 4.0)
 skew: InputData = sprite_a.input_object_skew
 ('other_input_hud_step', anim.get_default_track_step (skew), float (skew.get_hud_step ()))


 (project, 'animation_track_step_position', 9.0)
 ('later_change_keeps_track', anim.get_track_step (sprite_b, pos_b, -1), 4.0)
 (project, 'animation_track_rotation_modulo', 45.0)
 ('later_change_keeps_modulo', anim.get_track_modulo (sprite_a, rot_a, -1), 180.0)
 expected_steps: = [0.0, 0.5, 4.0, 5.0, 10.0, 15.0, 30.0]
 ('live_steps', all_track_steps (project), expected_steps)


 saved: = ProjectSettings.globalize_path ('user://resources/tmp_default_track_step.pixelover')
 ('save_ok', project._save_project (project.get_po_children_recursive (), project.get_all_animations (True), saved), OK)
 .queue_free ()
 wait (2)
 saved_text: = FileAccess.get_file_as_string (saved)
 ('saved_version', saved_text.contains ('version="0.19.4.1"'), True)
 ('saved_setting', count (saved_text, 'animation_track_step_position=9'), 1)
 ('saved_modulo_setting', count (saved_text, 'animation_track_rotation_modulo=45'), 1)
 ('update_noop', PixelOverProjectUpdater.apply (saved), saved)
 reloaded: = await load_into_new_project (saved)
 ('reload_steps', all_track_steps (reloaded), expected_steps)
 ('reload_setting', reloaded.po_project_settings_manager.animation_track_step_position.get_value (), 9.0)
 ('reload_modulo_setting', reloaded.po_project_settings_manager.animation_track_rotation_modulo.get_value (), 45.0)
 .queue_free ()
 wait (2)


 old: = ProjectSettings.globalize_path ('user://resources/tmp_default_track_step_0_19_4.pixelover')
 f: = FileAccess.open (old, FileAccess.WRITE)
 .store_string (saved_text.replace ('version="0.19.4.1"', 'version="0.19.4"'))
 .close ()
 up_text: = FileAccess.get_file_as_string (PixelOverProjectUpdater.apply (old))
 ('update_found_steps', count (up_text, '"step": '), 7)
 ('update_steps_zero', count (up_text, '"step": 0.0[,}]'), 7)
 ('update_version', up_text.contains ('version="0.19.4.1"'), True)
 migrated: = await load_into_new_project (old)
 ('migrated_steps', all_track_steps (migrated), [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0])
 .queue_free ()
 wait (2)


 rb_text: = FileAccess.get_file_as_string (PixelOverProjectUpdater.apply (saved, '0.19'))
 ('rollback_drops_settings', count (rb_text, 'animation_track_step_'), 0)
 ('rollback_drops_modulo_settings', count (rb_text, 'animation_track_rotation_modulo'), 0)
 ('rollback_keeps_steps', count (rb_text, '"step": 4.0'), 1)
 ('rollback_version', rb_text.contains ('version="0.19"'), True)

 .remove_absolute (saved)
 .remove_absolute (old)

 test_step_field_reset ()
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)