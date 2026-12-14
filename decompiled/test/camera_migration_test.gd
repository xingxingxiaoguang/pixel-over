extends Node





 failures: = 0
 KEYS: = ['camera2d', 'camera3d', 'layer_camera', 'view_camera_result', 'export_use_cameras', 'camera_zoom', 'camera_pixel_snap', 'camera3d_projection', 'camera3d_fov']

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

 _ready ():
 .load_settings ()
 .start_session ()

 fixture: = ProjectSettings.globalize_path ('res://test/fixture_cameras_0_19_4.pixelover')
 ('fixture_is_0_19_4', FileAccess.get_file_as_string (fixture).contains ('version="0.19.4"'), True)
 original: = FileAccess.get_file_as_string (fixture)
 k in KEYS:
  ('fixture_has_' + k, original.contains (k), True)

 up: = FileAccess.get_file_as_string (PixelOverProjectUpdater.apply (fixture))
 k in KEYS:
  ('update_keeps_' + k, up.contains (k), True)
 rb_path: String = PixelOverProjectUpdater.apply (fixture, '0.19')
 rb: = FileAccess.get_file_as_string (rb_path)
 k in KEYS:
  ('rollback_drops_' + k, rb.contains (k), False)
 ('rollback_keeps_layers', rb.contains ('shader2dlayer') and rb.contains ('shader3dlayer'), True)
 ('rollback_keeps_animation', rb.contains ('[animation id=8 type="animation"'), True)
 ('rollback_no_dot_section', RegEx.create_from_string ('\\[\\.\\d').search (rb) == None, True)

 ('fixture_has_camera_track_6', original.contains ('[object_tracks anim_id=8 obj_id=6]'), True)
 ('rollback_drops_camera_track_6', rb.contains ('obj_id=6]'), False)
 ('rollback_drops_camera_object_3', rb.contains ('[object id=3 '), False)
 ('rollback_drops_camera_object_6', rb.contains ('[object id=6 '), False)
 ('rollback_keeps_track_1', rb.contains ('[object_tracks anim_id=8 obj_id=1]'), True)
 ('rollback_keeps_track_4', rb.contains ('[object_tracks anim_id=8 obj_id=4]'), True)
 ('rollback_keeps_shader_5', rb.contains ('[shader id=5 '), True)
 ('rollback_keeps_animation_folder', rb.contains ('[animation id=7 '), True)
 ('rollback_keeps_settings', rb.contains ('[settings]'), True)
 ('rollback_keeps_export', rb.contains ('[export]'), True)
 ('rollback_version', rb.contains ('version="0.19"'), True)


 copy: = ProjectSettings.globalize_path ('user://resources/camera_migration_copy.pixelover')
 .copy_absolute (fixture, copy)
 rb11_path: String = PixelOverProjectUpdater.apply (copy, '0.11')
 ('rollback_0_11_writes_file', rb11_path != '' and rb11_path != copy, True)
 rb11: = FileAccess.get_file_as_string (rb11_path)
 ('rollback_0_11_no_dot_section', RegEx.create_from_string ('\\[\\.\\d').search (rb11) == None, True)
 ('rollback_0_11_drops_cameras', rb11.contains ('camera2d') or rb11.contains ('layer_camera'), False)
 .remove_absolute (copy)


 saved: = ProjectSettings.globalize_path ('user://resources/camera_migration_rb.pixelover')
 .copy_absolute (rb_path, saved)
 project: SpritesheetEditor = await new_project ()
 .load_project (saved)
 waited: = 0
 project.loading and waited < 1200:
  wait (1)
  += 1
 wait (10)
 names: = []
 types: = []
 k in project.get_po_children_recursive ():
  .push_back (k.get_object_name ())
  .push_back (k.type)
 ('loaded_layers', names.has ('Layer') and names.has ('Layer2'), True)
 ('loaded_no_camera_objects', types.has ('camera2d') or types.has ('camera3d'), False)
 .remove_absolute (saved)

 ('TESTDONE failures=%d' % failures)
 ().quit (failures)