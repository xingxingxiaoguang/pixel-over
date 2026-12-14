extends Node





 failures: = 0

 check (label: String, got, expected):
 str (got) == str (expected):
  ('TESTPASS: ' + label + ' -> ' + str (got))
 :
  += 1
  ('TESTFAIL: ' + label + " -> got '" + str (got) + "' expected '" + str (expected) + "'")

 check_near (label: String, got, expected, eps: = 0.01):
 ok: bool = (got - expected).length () < eps if (got is Vector2 or got is Vector3) else absf (got - expected) < eps
 ok:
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

 key_values (anim: PixelOverAnimation, m, input: InputData) -> Array:
 res: = []
 track_idx in anim._get_tracks_idx_array (m, input):
  track_idx == -1:
   
  key_idx in anim.animation.track_get_key_count (track_idx):
   anim._is_track_type_equal (track_idx, POAnimation.TYPE_BEZIER):
    .push_back (snappedf (anim.animation.bezier_track_get_key_value (track_idx, key_idx), 0.001))
   :
    .push_back (anim.animation.track_get_key_value (track_idx, key_idx))
 res

 test_split_2d (project: SpritesheetEditor):
 b = project.create_po_object ('bone2d', False)
 wait (2)
 .input_object_position.request_set_value (Vector2 (10, 20))
 .input_object_rotation.request_set_value (30.0)
 .input_bone_length.request_set_value (30.0)
 c = project.create_po_object ('bone2d', False, {'parent': b})
 s = project.create_po_object ('node2d', False, {'parent': b})
 wait (2)
 .input_object_position.request_set_value (Vector2 (30, 0))
 .input_object_position.request_set_value (Vector2 (12, 5))
 .input_object_name.request_set_value ('arm')
 wait (2)
 tip: Vector2 = b.get_tip_global_position ()
 c_global: Vector2 = c.get_global_position ()
 s_global: Vector2 = s.get_global_position ()

 created: Array = PixelOverBoneSplit.split (project, [b], 3)
 wait (3)
 ('2d_created', created.size (), 2)
 created.size () != 2:
  
 ('2d_first_length', b.input_bone_length.get_value (), 10.0)
 ('2d_first_length_rest', b.input_bone_length.get_default_value (), 10.0)
 ('2d_name_kept', b.input_object_name.get_value (), 'arm')
 ('2d_chain_1', created [0].get_parent () == b, True)
 ('2d_chain_2', created [1].get_parent () == created [0], True)
 k in created.size ():
  ('2d_new_type_' + str (k), created [k].type, 'bone2d')
  ('2d_new_length_' + str (k), created [k].input_bone_length.get_value (), 10.0)
  ('2d_new_position_' + str (k), created [k].input_object_position.get_value (), Vector2 (10, 0))
  ('2d_new_position_rest_' + str (k), created [k].input_object_position.get_default_value (), Vector2 (10, 0))
  ('2d_new_from_parent_' + str (k), created [k].input_object_constraint_select.get_value (), 0)
 ('2d_tip_kept', created [1].get_tip_global_position (), tip)
 ('2d_child_moved', c.get_parent () == created [1], True)
 ('2d_other_child_moved', s.get_parent () == created [1], True)
 ('2d_child_local', c.input_object_position.get_value (), Vector2 (10, 0))
 ('2d_child_local_rest', c.input_object_position.get_default_value (), Vector2 (10, 0))
 ('2d_other_child_local', s.input_object_position.get_value (), Vector2 (-8, 5))
 ('2d_child_global_kept', c.get_global_position (), c_global)
 ('2d_other_child_global_kept', s.get_global_position (), s_global)

 .undo ()
 wait (3)
 ('2d_undo_deleted', created.all (func (n): return n.is_deleted ()), True)
 ('2d_undo_length', b.input_bone_length.get_value (), 30.0)
 ('2d_undo_length_rest', b.input_bone_length.get_default_value (), 30.0)
 ('2d_undo_child_parent', c.get_parent () == b, True)
 ('2d_undo_other_child_parent', s.get_parent () == b, True)
 ('2d_undo_child_local', c.input_object_position.get_value (), Vector2 (30, 0))
 ('2d_undo_child_local_rest', c.input_object_position.get_default_value (), Vector2 (30, 0))
 ('2d_undo_child_global', c.get_global_position (), c_global)
 ('2d_undo_name_kept', b.input_object_name.get_value (), 'arm')

 .redo ()
 wait (3)
 ('2d_redo_restored', created.all (func (n): return ! n.is_deleted ()), True)
 ('2d_redo_length', b.input_bone_length.get_value (), 10.0)
 ('2d_redo_child_parent', c.get_parent () == created [1], True)
 ('2d_redo_child_local', c.input_object_position.get_value (), Vector2 (10, 0))
 ('2d_redo_tip', created [1].get_tip_global_position (), tip)

 test_split_3d (project: SpritesheetEditor):
 b = project.create_po_object ('bone3d', False)
 wait (2)
 .input_object_position_3d.request_set_value (Vector3 (1, 2, 3))
 .input_object_rotation_3d.request_set_value (Vector3 (20, 40, 10))
 .input_bone_length.request_set_value (1.0)
 c = project.create_po_object ('bone3d', False, {'parent': b})
 wait (2)
 .input_object_position_3d.request_set_value (Vector3 (0, 1, 0))
 wait (2)
 tip: Vector3 = b.get_tip_global_position ()
 c_global: Vector3 = c.get_global_transform ().origin

 created: Array = PixelOverBoneSplit.split (project, [b], 2)
 wait (3)
 ('3d_created', created.size (), 1)
 created.size () != 1:
  
 ('3d_first_length', b.input_bone_length.get_value (), 0.5)
 ('3d_new_type', created [0].type, 'bone3d')
 ('3d_chain', created [0].get_parent () == b, True)
 ('3d_new_length', created [0].input_bone_length.get_value (), 0.5)
 ('3d_new_position', created [0].input_object_position_3d.get_value (), Vector3 (0, 0.5, 0))
 ('3d_tip_kept', created [0].get_tip_global_position (), tip)
 ('3d_child_moved', c.get_parent () == created [0], True)
 ('3d_child_local', c.input_object_position_3d.get_value (), Vector3 (0, 0.5, 0))
 ('3d_child_global_kept', c.get_global_transform ().origin, c_global)

 .undo ()
 wait (3)
 ('3d_undo_deleted', created [0].is_deleted (), True)
 ('3d_undo_length', b.input_bone_length.get_value (), 1.0)
 ('3d_undo_child_parent', c.get_parent () == b, True)
 ('3d_undo_child_local', c.input_object_position_3d.get_value (), Vector3 (0, 1, 0))

 test_split_3d_target_child (project: SpritesheetEditor):
 b = project.create_po_object ('bone3d', False)
 wait (2)
 .input_bone_target_child.request_set_value (True)
 c = project.create_po_object ('bone3d', False, {'parent': b})
 wait (2)
 .input_object_position_3d.request_set_value (Vector3 (0, 0, 2))
 wait (2)
 created: Array = PixelOverBoneSplit.split (project, [b], 2)
 wait (3)
 ('target_child_created', created.size (), 1)
 created.size () != 1:
  
 ('target_child_flag_copied', created [0].input_bone_target_child.get_value (), True)
 ('target_child_new_position', created [0].input_object_position_3d.get_value (), Vector3 (0, 0, 1))
 ('target_child_first_tip', b.get_tip_position (), Vector3 (0, 0, 1))
 ('target_child_last_tip', created [0].get_tip_position (), Vector3 (0, 0, 1))

 test_skipped (project: SpritesheetEditor):
 linked = project.create_po_object ('bone3d', False)
 n2 = project.create_po_object ('node2d', False)
 lonely = project.create_po_object ('bone3d', False)
 wait (2)
 .input_bone_linked_path.set_value ('Skeleton3D:hips')
 .input_bone_target_child.request_set_value (True)
 wait (2)
 ('linked_not_splittable', PixelOverBoneSplit.can_split (linked), False)
 ('node2d_not_splittable', PixelOverBoneSplit.can_split (n2), False)
 ('no_tip_not_splittable', PixelOverBoneSplit.can_split (lonely), False)
 ('skipped_nothing_created', PixelOverBoneSplit.split (project, [linked, n2, lonely], 3).size (), 0)

 test_multi_and_menu (project: SpritesheetEditor):
 a = project.create_po_object ('bone2d', False)
 b = project.create_po_object ('bone2d', False)
 n = project.create_po_object ('node2d', False)
 wait (2)
 more_cont: Control = project.more_option_buttons [0].get_parent ().get_parent ()
 .set_tool_selected (Global.TOOL.transform)
 .request_selection (True, True)
 wait (3)
 ('menu_hidden_without_bone', more_cont.visible, False)
 .request_selection (True, True)
 .request_selection (True, False)
 wait (3)
 ('menu_visible_with_bones', more_cont.visible, True)
 popup: PopupMenu = project.more_option_buttons [0].get_popup ()
 ('menu_has_split', popup.get_item_index (SpritesheetEditor.MORE_OPTION_SPLIT_BONES) != -1, True)
 .split_selected_bones (2)
 wait (3)
 ('multi_a_split', a.get_po_children ().filter (func (k): return k is PixelOverBone2DManager).size (), 1)
 ('multi_b_split', b.get_po_children ().filter (func (k): return k is PixelOverBone2DManager).size (), 1)
 .undo ()
 wait (3)
 ('multi_one_undo_a', a.get_po_children ().filter (func (k): return ! k.is_deleted ()).size (), 0)
 ('multi_one_undo_b', b.get_po_children ().filter (func (k): return ! k.is_deleted ()).size (), 0)

 test_dialog (project: SpritesheetEditor):
 b = project.create_po_object ('bone2d', False)
 wait (2)
 .request_selection (True, True)
 wait (3)
 ._more_option_button_pressed (SpritesheetEditor.MORE_OPTION_SPLIT_BONES)
 wait (3)
 dialogs: = Global.get_dialogs (False).filter (func (d): return d is ConfirmationDialog and d.title == 'Split bones')
 ('dialog_opened', dialogs.size (), 1)
 dialogs.size () != 1:
  
 inputs: Array = dialogs [0].get_children ().filter (func (n): return n is EditorInputSliderEdit)
 ('dialog_slider_edit', inputs.size (), 1)
 inputs.size () != 1:
  
 ('dialog_default_count', inputs [0].input_data.get_value (), 2.0)
 [0].input_data.set_value (1)
 ('dialog_min_count', inputs [0].input_data.get_value (), 2.0)
 [0].input_data.set_value (3)
 [0].confirmed.emit ()
 wait (3)
 chain: = 0
 tmp = b
 tmp:
  next = tmp.get_po_children ().filter (func (k): return k is PixelOverBone2DManager and ! k.is_deleted ())
  = next.front () if ! next.is_empty () else None
  tmp:
   += 1
 ('dialog_split_count', chain, 2)
 [0].hide ()

 test_animated_child (project: SpritesheetEditor):
 .create_po_object ('animation', True, {'name': 'anim_test'})
 wait (2)
 b = project.create_po_object ('bone2d', False)
 s = project.create_po_object ('node2d', False, {'parent': b})
 wait (2)
 .input_bone_length.request_set_value (20.0)
 .input_object_position.request_set_value (Vector2 (20, 0))
 wait (2)
 .input_rest_pose_mode_data.request_set_value (1)
 wait (2)
 anim: PixelOverAnimation = project.current_animation
 .add_track (s, s.input_object_position)
 .add_key (s, s.input_object_position, -1, 0.0, Vector2 (20, 0))
 .add_key (s, s.input_object_position, -1, 0.5, Vector2 (30, 4))
 wait (2)
 before: = key_values (anim, s, s.input_object_position)
 ('anim_keys_created', before.size () > 0, True)
 created: Array = PixelOverBoneSplit.split (project, [b], 2)
 wait (3)
 ('anim_created', created.size (), 1)
 after: = key_values (anim, s, s.input_object_position)
 expected: = []
 k in before.size ():

  v = before [k]
  v is Vector2:
   .push_back (v - Vector2 (10, 0))
  :
   .push_back (snappedf (v - (10.0 if k < before.size () / 2 else 0.0), 0.001))
 ('anim_child_keys_offset', after, expected)
 .undo ()
 wait (3)
 ('anim_child_keys_restored', key_values (anim, s, s.input_object_position), before)

 _ready ():
 .load_settings ()
 .start_session ()
 test_split_2d (await new_project ())
 test_split_3d (await new_project ())
 test_split_3d_target_child (await new_project ())
 test_skipped (await new_project ())
 test_multi_and_menu (await new_project ())
 test_dialog (await new_project ())
 test_animated_child (await new_project ())
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)