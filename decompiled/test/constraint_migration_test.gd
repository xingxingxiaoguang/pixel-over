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

 matches (text: String, pattern: String) -> bool:
 re: = RegEx.new ()
 .compile (pattern)
 re.search (text) != None

 _ready ():
 .load_settings ()
 .start_session ()

 fixture: = ProjectSettings.globalize_path ('res://test/fixture_bone_constraint_0_19_2.pixelover')


 up_text: = FileAccess.get_file_as_string (PixelOverProjectUpdater.apply (fixture))
 ('update_renamed_key', up_text.contains ('object_constraint_select=1'), True)
 ('update_renamed_track_key', up_text.contains ('"object_constraint_select": {'), True)
 ('update_old_key_removed', up_text.contains ('bone_constraint_select'), False)

 ('update_version', up_text.contains ('"0.19.4.1"'), True)



 upgraded_copy: = ProjectSettings.globalize_path ('user://resources/tmp_constraint_upgraded.pixelover')
 edited: = up_text.replace ('object_constraint_select=1', 'object_constraint_select=3\nobject_constraint_copy_position=false')
 = edited.replace ('object_name="Canvas"', 'object_name="Canvas"\nobject_constraint_select=3\nobject_constraint_copy_scale=false\nobject_constraint_apply_on_rest=false')
 f: = FileAccess.open (upgraded_copy, FileAccess.WRITE)
 .store_string (edited)
 .close ()
 rb_text: = FileAccess.get_file_as_string (PixelOverProjectUpdater.apply (upgraded_copy, '0.19'))
 ('rollback_restored_key', rb_text.contains ('bone_constraint_select'), True)
 ('rollback_new_key_removed', rb_text.contains ('object_constraint_select'), False)
 ('rollback_copy_rows_removed', rb_text.contains ('object_constraint_copy_'), False)
 ('rollback_apply_on_rest_removed', rb_text.contains ('object_constraint_apply_on_rest'), False)
 ('rollback_copy_to_none', matches (rb_text, 'type="bone2d"[^\\[]*bone_constraint_select=1'), True)
 ('rollback_ik_kept', matches (rb_text, 'type="bone3d"[^\\[]*bone_constraint_select=2'), True)
 ('rollback_track_restored', rb_text.contains ('"bone_constraint_select": {'), True)

 ('rollback_version', rb_text.contains ('version="0.19"\n'), True)


 load_path: = ProjectSettings.globalize_path ('user://resources/tmp_constraint_fixture.pixelover')
 .copy_absolute (fixture, load_path)
 project: SpritesheetEditor = await new_project ()
 .load_project (load_path)
 waited: = 0
 project.loading and waited < 1200:
  wait (1)
  += 1
 wait (10)
 bone2d = None
 bone3d = None
 k in project.get_po_children_recursive ():
  k is PixelOverBone2DManager:
   = k
  k is PixelOverBone3DManager:
   = k
 ('load_found_bones', bone2d != None and bone3d != None, True)
 bone2d and bone3d:
  ('load_bone2d_none', bone2d.input_object_constraint_select.get_value (), 1)
  ('load_bone3d_ik', bone3d.input_object_constraint_select.get_value (), 2)
  has_track: = False
  anim in project.get_all_animations (True):
   anim is PixelOverAnimation and anim.animation:
    idx in anim._get_tracks_idx_array (bone2d, bone2d.input_object_constraint_select):
     idx != -1:
      = True
  ('load_track_kept', has_track, True)

 .remove_absolute (upgraded_copy)
 .remove_absolute (load_path)
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)