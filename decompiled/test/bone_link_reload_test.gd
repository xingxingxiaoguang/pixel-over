extends Node





 failures: = 0

 check (label: String, got, expected):
 str (got) == str (expected):
  ('TESTPASS: ' + label + ' -> ' + str (got))
 :
  += 1
  ('TESTFAIL: ' + label + " -> got '" + str (got) + "' expected '" + str (expected) + "'")

 count_bones (project: SpritesheetEditor) -> int:
 total: = 0
 k in project.get_po_children_recursive ():
  k is PixelOverBone3DManager and ! k.is_deleted ():
   += 1
 total

 count_link_states (project: SpritesheetEditor) -> Dictionary:
 res: = {'none': 0, 'linked': 0, 'broken': 0, 'no_path': 0}
 k in project.get_po_children_recursive ():
  ! k is PixelOverBone3DManager or k.is_deleted ():
   
  k.link_state:
   .LINK_STATE.linked:
    ['linked'] += 1
   .LINK_STATE.broken:
    ['broken'] += 1
   :
    ['none'] += 1
  k.input_bone_linked_path.get_value () == '':
   ['no_path'] += 1
 res

 get_scene3d (project: SpritesheetEditor) -> PixelOverScene3DManager:
 k in project.get_po_children_recursive ():
  k is PixelOverScene3DManager:
   k
 None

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

 gltf: = ProjectSettings.globalize_path ('res://test/3d/flairetic/scene.gltf')
 save_path: = ProjectSettings.globalize_path ('user://bone_link_reload_test.pixelover')


 project: SpritesheetEditor = await new_project ()
 .create_po_object ('scene3d', True, {'path': gltf})
 scene3d: = get_scene3d (project)
 ('scene3d_created', scene3d != None, True)
 scene3d == None:
  finish ()
 waited: = 0
 scene3d.po_node == None or scene3d.po_node.skeletons.is_empty ():
  wait (1)
  += 1
  waited > 600:
   ('scene_imported', False, True)
   finish ()
 .input_scene_edit_bones.request_set_value (True)
 wait (10)

 skeleton: Skeleton3D = scene3d.po_node.skeletons [0]
 expected: = skeleton.get_bone_count () + 1
 created: = count_bones (project)
 ('bones_created', created, expected)
 ('link_states_created', count_link_states (project), {'none': 0, 'linked': expected, 'broken': 0, 'no_path': 0})


 .init_skeletons ()
 wait (5)
 ('bones_stable_same_session', count_bones (project), expected)


 .save_project (save_path)
 = 0
 project.loading:
  wait (1)
  += 1
  waited > 1200:
   ('project_saved', False, True)
   finish ()
 ('project_saved', FileAccess.file_exists (save_path), True)

 reloaded: SpritesheetEditor = await new_project ()
 .load_project (save_path)
 = 0
 reloaded.loading:
  wait (1)
  += 1
  waited > 1200:
   ('project_reloaded', False, True)
   finish ()
 wait (30)

 ('bones_after_reload', count_bones (reloaded), expected)
 ('link_states_after_reload', count_link_states (reloaded), {'none': 0, 'linked': expected, 'broken': 0, 'no_path': 0})


 reloaded2: SpritesheetEditor = await new_project ()
 .load_project (save_path)
 = 0
 reloaded2.loading:
  wait (1)
  += 1
  waited > 1200:
   
 wait (30)
 ('bones_after_second_reload', count_bones (reloaded2), expected)

 .remove_absolute (save_path)
 ()

 finish ():
 ('TESTRESULT: ' + ('OK' if failures == 0 else str (failures) + ' FAILURES'))
 ().quit (failures)