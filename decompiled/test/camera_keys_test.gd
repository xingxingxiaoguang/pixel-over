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

 find_nodes (root: Node, cond: Callable, res: Array = []) -> Array:
 cond.call (root):
  .push_back (root)
 c in root.get_children ():
  (c, cond, res)
 res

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

 setup_anim (project: SpritesheetEditor) -> PixelOverAnimation:
 .create_po_object ('animation', True, {'name': 'anim'})
 wait (2)
 .input_rest_pose_mode_data.request_set_value (1)
 wait (2)
 project.current_animation

 track_idx (anim: PixelOverAnimation, m, input: InputData) -> int:
 tracks: Array = anim._get_tracks_idx_array (m, input)
 tracks.is_empty ():
  -1
 tracks [0]

 key_values (anim: PixelOverAnimation, m, input: InputData) -> Array:
 idx: = track_idx (anim, m, input)
 idx == -1:
  ['no_track']
 res: = []
 i in anim.animation.track_get_key_count (idx):
  .push_back (anim.animation.track_get_key_value (idx, i))
 res

 key_count (anim: PixelOverAnimation, m, input: InputData) -> int:
 idx: = track_idx (anim, m, input)
 idx == -1:
  -1
 anim.animation.track_get_key_count (idx)

 is_connected_to (sig: Signal, target: Object) -> bool:
 c in sig.get_connections ():
  c.callable.get_object () == target:
   True
 False


 setup_cuts (project: SpritesheetEditor) -> Dictionary:
 l2 = project.create_po_object ('shader2dlayer', False)
 cam_a = project.create_po_object ('camera2d', False, {'parent': l2})
 cam_b = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 .input_object_name.request_set_value ('ck_cam_a')
 .input_object_name.request_set_value ('ck_cam_b')
 .input_object_name.request_set_value ('ck_layer')
 wait (2)
 anim: = await setup_anim (project)
 .animation_hud.add_key (l2, l2.input_layer_camera, -1, True, None, anim, 0.0)
 .animation_hud.add_key (l2, l2.input_layer_camera, -1, True, cam_a, anim, 0.5)
 .animation_hud.add_key (l2, l2.input_layer_camera, -1, True, cam_b, anim, 1.0)
 wait (2)
 {'l2': l2, 'cam_a': cam_a, 'cam_b': cam_b, 'anim': anim}

 test_input_defaults (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 spr = project.create_po_object ('node2d', False)
 wait (2)
 ('layer_camera_keeps_on_delete', l2.input_layer_camera.get ('clear_on_object_deleted'), False)
 ('other_object_inputs_clear_on_delete', spr.input_object_constraint_copy_target.get ('clear_on_object_deleted'), True)
 ('object_track_type_value', l2.input_layer_camera.animation_track_type, POAnimation.TYPE_VALUE)
 ('null_exports_minus_one', l2.input_layer_camera.get_fixed_value_for_export (project, None), -1)
 ('minus_one_imports_null', l2.input_layer_camera.get_fixed_value_from_imported (-1, project), None)
 .input_layer_camera.set_value_from_imported (-1, True, project)
 ('minus_one_set_imported_null', l2.input_layer_camera.get_value (), None)
 ('minus_one_no_pending_load', is_connected_to (project.project_loaded, l2.input_layer_camera), False)
 .input_layer_camera.set_value_from_imported (None, True, project)
 ('old_null_imports_null', l2.input_layer_camera.get_value (), None)

 test_cuts (project: SpritesheetEditor):
 c: = await setup_cuts (project)
 l2 = c.l2
 anim: PixelOverAnimation = c.anim
 ('track_from_null', anim._get_tracks_idx_array (l2, l2.input_layer_camera).size (), 1)
 idx: = track_idx (anim, l2, l2.input_layer_camera)
 ('track_is_value', anim.animation.track_get_type (idx) if idx != -1 else -1, POAnimation.TYPE_VALUE)
 ('keys', key_values (anim, l2, l2.input_layer_camera), [None, c.cam_a, c.cam_b])
 .animation_hud.set_animation_position (0.25)
 wait (2)
 ('cut_none', l2.active_camera, None)
 .animation_hud.set_animation_position (0.75)
 wait (2)
 ('cut_stepped_A', l2.active_camera, c.cam_a)
 .animation_hud.set_animation_position (1.0)
 wait (2)
 ('cut_B', l2.active_camera, c.cam_b)
 .animation_hud.set_animation_position (0.25)
 wait (2)
 ('cut_back_to_none', l2.active_camera, None)

 save_path: = ProjectSettings.globalize_path ('user://resources/ck_cuts.pixelover')
 reloaded = await reload (project, save_path)
 rl2 = find_by_name (reloaded, 'ck_layer')
 rcam_a = find_by_name (reloaded, 'ck_cam_a')
 rcam_b = find_by_name (reloaded, 'ck_cam_b')
 ranim = None
 a in reloaded.get_all_animations ():
  a.get_object_name () == 'anim':
   = a
 ('reload_found', rl2 != None and rcam_a != None and rcam_b != None and ranim != None, True)
 rl2 and rcam_a and rcam_b and ranim:
  ('reload_key_count', key_count (ranim, rl2, rl2.input_layer_camera), 3)
  ('reload_keys', key_values (ranim, rl2, rl2.input_layer_camera), [None, rcam_a, rcam_b])
 .remove_absolute (save_path)

 test_stale_signals (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 cam_a = project.create_po_object ('camera2d', False, {'parent': l2})
 cam_b = project.create_po_object ('camera2d', False, {'parent': l2})
 spr = project.create_po_object ('node2d', False)
 t1 = project.create_po_object ('node2d', False)
 t2 = project.create_po_object ('node2d', False)
 wait (3)
 .input_layer_camera.request_set_value (cam_a)
 .input_object_constraint_copy_target.request_set_value (t1)
 wait (2)
 .input_layer_camera.request_set_value (cam_b)
 .input_object_constraint_copy_target.request_set_value (t2)
 wait (2)
 ('old_camera_disconnected', is_connected_to (cam_a.deletion_updated, l2.input_layer_camera) or is_connected_to (cam_a.transform_changed, l2.input_layer_camera), False)
 ('old_target_disconnected', is_connected_to (t1.deletion_updated, spr.input_object_constraint_copy_target), False)
 ._delete ([cam_a])
 ._delete ([t1])
 wait (2)
 ('stale_camera_value', l2.input_layer_camera.get_value (), cam_b)
 ('stale_target_value', spr.input_object_constraint_copy_target.get_value (), t2)


 ._delete ([t2])
 wait (2)
 ('cleared_on_delete', spr.input_object_constraint_copy_target.get_value (), None)

 standalone: = InputObjectData.new ()
 .accept_all_types = True
 .set_value (t1)
 ('no_manager_not_connected', is_connected_to (t1.deletion_updated, standalone) or is_connected_to (t1.transform_changed, standalone), False)

 test_delete_undo_restores_view (project: SpritesheetEditor):
 c: = await setup_cuts (project)
 l2 = c.l2
 anim: PixelOverAnimation = c.anim
 .animation_hud.set_animation_position (1.0)
 wait (2)
 ('before_delete_B', l2.active_camera, c.cam_b)

 get_tree ().create_timer (0.5).timeout
 ._delete ([c.cam_b])
 wait (2)
 ('deleted_value_kept', l2.input_layer_camera.get_value (), c.cam_b)
 ('deleted_falls_back', l2.active_camera, None)
 .undo ()
 wait (2)
 ('undo_restores', l2.active_camera, c.cam_b)
 ('delete_kept_keys', key_count (anim, l2, l2.input_layer_camera), 3)


 group = project.create_po_object ('node2d', False, {'parent': l2})
 cam_c = project.create_po_object ('camera2d', False, {'parent': group})
 wait (3)
 .animation_hud.add_key (l2, l2.input_layer_camera, -1, True, cam_c, anim, 1.0)
 .animation_hud.set_animation_position (1.0)
 wait (2)
 ('nested_before_delete', l2.active_camera, cam_c)
 get_tree ().create_timer (0.5).timeout
 ._delete ([group])
 wait (2)
 ('nested_deleted_falls_back', l2.active_camera, None)
 .undo ()
 wait (2)
 ('nested_undo_restores', l2.active_camera, cam_c)

 test_key_widget (project: SpritesheetEditor):
 c: = await setup_cuts (project)
 l2 = c.l2
 anim: PixelOverAnimation = c.anim
 hud = project.animation_hud

 .set_animation_position (1.0)
 .need_update_tree = True
 wait (3)
 idx: = track_idx (anim, l2, l2.input_layer_camera)
 key_id: int = anim.animation.track_get_key_id (idx, 1) if idx != -1 else -2
 key_huds: = find_nodes (hud, func (n): return n is KeyHud and n.po_m == l2 and n.input == l2.input_layer_camera and n.multi_key.is_empty () and n.id == key_id)
 ('key_hud_found', key_huds.size () > 0, True)
 key_huds.size () > 0:
  ._select_key (key_huds [0], True)
  ._update_hud_selected ()
  widget = hud.key_cont.get_node_or_null ('input_key_value')
  ('key_widget_shows_key', widget.input_data.get_value () if widget else None, c.cam_a)
 wait (3)
 ('widget_keeps_key', anim.animation.track_get_key_value (idx, 1) if idx != -1 else None, c.cam_a)
 ('widget_keeps_others', key_values (anim, l2, l2.input_layer_camera), [None, c.cam_a, c.cam_b])


 key_id_b: int = anim.animation.track_get_key_id (idx, 2) if idx != -1 else -2
 key_huds_b: = find_nodes (hud, func (n): return n is KeyHud and n.po_m == l2 and n.input == l2.input_layer_camera and n.multi_key.is_empty () and n.id == key_id_b)
 ('key_hud_b_found', key_huds_b.size () > 0, True)
 key_huds_b.size () > 0:
  ._select_key (key_huds_b [0], True)
  ._update_hud_selected ()
  widget = hud.key_cont.get_node_or_null ('input_key_value')
  ('two_keys_widget_shows_b', [hud._get_keys_selected ().size (), widget.input_data.get_value () if widget else None], [2, c.cam_b])
 .cam_b.input_object_position.set_value (Vector2 (40, 40))
 wait (4)
 ('shown_camera_moves_keys_kept', key_values (anim, l2, l2.input_layer_camera), [None, c.cam_a, c.cam_b])
 get_tree ().create_timer (0.5).timeout
 ._delete ([c.cam_b])
 wait (4)
 ('shown_camera_deleted_keys_kept', key_values (anim, l2, l2.input_layer_camera), [None, c.cam_a, c.cam_b])

 new_objects (project: SpritesheetEditor, before: Array) -> Array:
 project.get_po_children_recursive ().filter (func (k): return ! before.has (k))


 find_copies (project: SpritesheetEditor, before: Array, a) -> Array:
 a2 = None
 b2 = None
 k in new_objects (project, before):
  k.get_script () != a.get_script ():
   
  k.input_object_constraint_copy_target.get_value () != None:
   = k
  :
   = k
 [a2, b2]



 test_copy_undo_redo_keeps_references (project: SpritesheetEditor):
 a = project.create_po_object ('node2d', False)
 b = project.create_po_object ('node2d', False)
 wait (3)
 .input_object_constraint_copy_target.request_set_value (b)
 wait (2)
 order in [[a, b], [b, a], 'paste']:
  label: String = 'dup_ab' if order is Array and order [0] == a else ('dup_ba' if order is Array else 'paste_ab')
  get_tree ().create_timer (0.5).timeout
  before: = project.get_po_children_recursive ()
  order is Array:
   [0].request_selection (True, True)
   [1].request_selection (True, False)
   wait (2)
   ._duplicate ()
  :
   .request_selection (True, True)
   .request_selection (True, False)
   wait (2)
   ._copy (SpritesheetEditor.MENU.copy)
   .deselect_all ()
   wait (2)
   ._paste ()
  wait (5)
  copies: = find_copies (project, before, a)
  a2 = copies [0]
  b2 = copies [1]
  (label + '_linked', a2 != None and b2 != None and a2.input_object_constraint_copy_target.get_value () == b2, True)
  .deselect_all ()
  get_tree ().create_timer (0.5).timeout
  .undo ()
  wait (3)
  a2 and b2:
   (label + '_undo', [a2.is_deleted (), b2.is_deleted (), project.undo_redo.has_redo (), a2.input_object_constraint_copy_target.get_value () == b2], [True, True, True, True])
  .redo ()
  wait (3)
  a2 and b2:
   (label + '_redo', [a2.is_deleted (), b2.is_deleted (), a2.input_object_constraint_copy_target.get_value () == b2], [False, False, True])
  .deselect_all ()
  wait (2)

 test_duplicate_remaps_camera (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 cam_a = project.create_po_object ('camera2d', False, {'parent': l2})
 l4 = project.create_po_object ('shader2dlayer', False)
 wait (3)
 .input_layer_camera.request_set_value (cam_a)
 .input_layer_camera.request_set_value (cam_a)
 wait (2)
 anim: = await setup_anim (project)
 .animation_hud.add_key (l2, l2.input_layer_camera, -1, True, cam_a, anim, 0.0)
 wait (2)
 ._insert_key (track_idx (anim, l2, l2.input_layer_camera), 0.5, None)
 .animation_hud.set_animation_position (0.0)
 wait (2)
 .set_track_default_value (l2, l2.input_layer_camera, -1, cam_a)
 ('dup_setup_keys', key_values (anim, l2, l2.input_layer_camera), [cam_a, None])


 get_tree ().create_timer (0.5).timeout
 before: = project.get_po_children_recursive ()
 .request_selection (True, True)
 wait (2)
 ._duplicate ()
 wait (5)
 created: = new_objects (project, before)
 dup = None
 dup_cam_a = None
 k in created:
  k is PixelOverShader2DLayerManager:
   = k
  k is PixelOverCamera2DManager:
   = k
 ('dup_found', dup != None and dup_cam_a != None and dup_cam_a.get_parent () == dup, True)
 dup and dup_cam_a:
  ('dup_value_is_copy', dup.input_layer_camera.get_value () == dup_cam_a, True)
  ('dup_default_is_copy', dup.input_layer_camera.get_default_value () == dup_cam_a, True)
  ('dup_keys_remapped', key_values (anim, dup, dup.input_layer_camera), [dup_cam_a, None])
  ('dup_track_default_remapped', anim.inputs_tracks [dup].inputs [dup.input_layer_camera].default_value == dup_cam_a if anim.has_track (dup, dup.input_layer_camera, -1, True) else 'no_track', True)
  ('dup_active_is_copy', dup.active_camera == dup_cam_a, True)
  ('orig_untouched', [l2.input_layer_camera.get_value () == cam_a] + key_values (anim, l2, l2.input_layer_camera), [True, cam_a, None])

  .deselect_all ()
  get_tree ().create_timer (0.5).timeout
  .undo ()
  wait (3)
  ('dup_undo', [dup.is_deleted (), dup_cam_a.is_deleted (), project.undo_redo.has_redo ()], [True, True, True])
  .redo ()
  wait (3)
  ('dup_redo', [dup.is_deleted (), dup.input_layer_camera.get_value () == dup_cam_a, dup.active_camera == dup_cam_a], [False, True, True])
  ('dup_redo_keys', key_values (anim, dup, dup.input_layer_camera), [dup_cam_a, None])
 .deselect_all ()
 wait (2)


 = project.get_po_children_recursive ()
 .request_selection (True, True)
 wait (2)
 ._duplicate ()
 wait (5)
 dup_l4 = None
 k in new_objects (project, before):
  k is PixelOverShader2DLayerManager:
   = k
 ('dup_l4_found', dup_l4 != None, True)
 dup_l4:
  ('dup_outside_camera_kept', dup_l4.input_layer_camera.get_value (), cam_a)
 .deselect_all ()
 wait (2)


 = project.get_po_children_recursive ()
 .request_selection (True, True)
 .request_selection (True, False)
 wait (2)
 ._duplicate ()
 wait (5)
 created2: = new_objects (project, before)
 dup2_l4 = None
 dup2_cam = None
 k in created2:

  k is PixelOverShader2DLayerManager and ! k.get_po_children ().any (func (c): return c is PixelOverCamera2DManager):
   = k
  k is PixelOverCamera2DManager:
   = k
 ('dup_together_found', dup2_l4 != None and dup2_cam != None, True)
 dup2_l4 and dup2_cam:
  ('dup_together_remaps', dup2_l4.input_layer_camera.get_value () == dup2_cam, True)
 .deselect_all ()
 wait (2)


 l5 = project.create_po_object ('shader2dlayer', False)
 cam_x = project.create_po_object ('camera2d', False, {'parent': l5})
 wait (2)
 .request_selection (True, True)
 wait (2)
 ._copy (SpritesheetEditor.MENU.copy)

 .input_layer_camera.request_set_value (cam_x)
 wait (2)
 .request_selection (True, True)
 wait (2)
 = project.get_po_children_recursive ()
 ._paste ()
 wait (5)
 pasted_l4 = None
 k in new_objects (project, before):
  k is PixelOverShader2DLayerManager:
   = k
 ('paste_l4_found', pasted_l4 != None and pasted_l4.get_parent () != l4.get_parent (), True)
 pasted_l4:
  ('paste_outside_camera_kept', pasted_l4.input_layer_camera.get_value (), cam_a)
 ('paste_original_retargeted', l4.input_layer_camera.get_value (), cam_x)
 .deselect_all ()
 wait (2)
 .request_selection (True, True)
 wait (2)
 ._copy (SpritesheetEditor.MENU.copy)
 .request_selection (True, True)
 wait (2)
 = project.get_po_children_recursive ()
 ._paste ()
 wait (5)
 pasted = None
 pasted_cam = None
 k in new_objects (project, before):
  k is PixelOverShader2DLayerManager:
   = k
  k is PixelOverCamera2DManager:
   = k
 ('paste_found', pasted != None and pasted_cam != None and pasted_cam.get_parent () == pasted, True)
 pasted and pasted_cam:
  ('paste_value_is_copy', pasted.input_layer_camera.get_value () == pasted_cam, True)
  ('paste_keys_remapped', key_values (anim, pasted, pasted.input_layer_camera), [pasted_cam, None])
 .deselect_all ()
 wait (2)


 get_tree ().create_timer (0.5).timeout
 .request_selection (True, True)
 wait (2)
 ._copy (SpritesheetEditor.MENU.cut)
 .request_selection (True, True)
 wait (2)
 = project.get_po_children_recursive ()
 ._paste ()
 wait (5)
 cut_l2 = None
 cut_cam = None
 k in new_objects (project, before):
  k is PixelOverShader2DLayerManager:
   = k
  k is PixelOverCamera2DManager:
   = k
 ('cut_paste_found', cut_l2 != None and cut_cam != None and cut_cam.get_parent () == cut_l2, True)
 ('cut_original_deleted', l2.is_deleted () and cam_a.is_deleted (), True)
 cut_l2 and cut_cam:
  ('cut_paste_value_is_copy', cut_l2.input_layer_camera.get_value () == cut_cam, True)
  ('cut_paste_keys_remapped', key_values (anim, cut_l2, cut_l2.input_layer_camera), [cut_cam, None])
  ('cut_paste_active_is_copy', cut_l2.active_camera == cut_cam, True)

 _ready ():
 .load_settings ()
 .start_session ()
 test_input_defaults (await new_project ())
 test_cuts (await new_project ())
 test_stale_signals (await new_project ())
 test_delete_undo_restores_view (await new_project ())
 test_key_widget (await new_project ())
 test_duplicate_remaps_camera (await new_project ())
 test_copy_undo_redo_keeps_references (await new_project ())
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)