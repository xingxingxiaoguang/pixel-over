class_name PixelOverBoneSplit extends RefCounted






 project

 states: = []


 func can_split (m) -> bool:
 ! is_instance_valid (m) or ! (m is PixelOverBone2DManager or m is PixelOverBone3DManager) or m.is_deleted ():
  False
 m is PixelOverBone3DManager and m.input_bone_linked_path.get_value () != '':
  False
 tip = get_rest_tip (m)
 tip != None and tip.length () > 0.0


 func get_rest_tip (bone):
 bone.input_bone_target_child.get_value ():
  child = _get_first_child_bone (bone)
  child == None:
   None
  _get_position_input (child).get_default_value ()
 axis = Vector2.RIGHT if bone is PixelOverBone2DManager else Vector3.UP
 axis * bone.input_bone_length.get_default_value ()


 func split (project_node, bones: Array, count: int) -> Array:
 op: = PixelOverBoneSplit.new ()
 .project = project_node
 = maxi (count, 2)
 bone in bones:
  can_split (bone):
   .states.push_back (op._prepare (bone, count))
 op.states.is_empty ():
  []
 .undo_redo.create_action ('split bones')
 .undo_redo.add_do_method (op.do_split)
 .undo_redo.add_undo_method (op.undo_split)
 ._start_commit_undo_redo ()
 .set_project_saved (False)
 created: = []
 state in op.states:
  .append_array (state.new_bones)
 created

 do_split ():
 state in states:
  .undo_delete_po_nodes (state.new_bones)
  move in state.moves:
   (move.child, state.new_bones.back ())
  edit in state.edits:
   (edit, 1)
 ()

 undo_split ():
 i in range (states.size () - 1, -1, -1):
  state = states [i]
  edit in state.edits:
   (edit, 0)
  move in state.moves:
   (move.child, state.bone, move.index)
  .do_delete_po_nodes (state.new_bones)
 ()

 _finish ():
 state in states:
  .bone.update_top_chain_ik ()
 .scene_panel.request_update ()
 .zorder_panel.request_update ()
 project.animation_hud:
  .animation_hud.need_update_tree = True


 _prepare (bone, count: int) -> Dictionary:
 step = get_rest_tip (bone) / count
 target_child: bool = bone.input_bone_target_child.get_value ()
 state: = {'bone': bone, 'new_bones': [], 'moves': [], 'edits': []}
 child in bone.get_po_children ():
  .moves.push_back ({'child': child, 'index': child.get_index ()})
  child.is_2d () == bone.is_2d ():
   offset = - step * (count - 1)
   .edits.push_back (_get_edit (child, _get_position_input (child), func (v, sub_idx): return v + Global.get_value_sub_idx (offset, sub_idx)))
 ! target_child:
  .edits.push_back (_get_edit (bone, bone.input_bone_length, func (v, _sub_idx): return v / count))
 parent = bone
 i in count - 1:
  new_bone = project._create_po_object (bone.type, False, {'parent': parent, 'name': bone.input_object_name.get_value ()})
  new_bone == None:
   
  (new_bone).set_default_value (step)
  target_child:
   .input_bone_target_child.set_default_value (True)
  :
   .input_bone_length.set_default_value (bone.input_bone_length.get_default_value () / count)
  .new_bones.push_back (new_bone)
  = new_bone
 state

 func _get_first_child_bone (bone):
 k in bone.get_po_children ():
  k.type == bone.type and k.is_visible () and ! k.is_deleted ():
   k
 None

 func _get_position_input (m) -> InputData:
 m.input_object_position if m.is_2d () else m.input_object_position_3d


 _get_edit (m, input: InputData, f: Callable) -> Dictionary:
 edit: = {'m': m, 'input': input, 'default': [input.default_value, f.call (input.default_value, -1)], 'value': [input.value, f.call (input.value, -1)], 'track_defaults': [], 'keys': []}
 anim in project.get_all_animations ():
  ! anim.has_track (m, input, -1, True):
   
  track_default = anim.inputs_tracks [m].inputs [input].default_value
  track_default != None:
   .track_defaults.push_back ([anim, track_default, f.call (track_default, -1)])
  has_sub_tracks: bool = anim.is_input_has_sub_tracks (m, input)
  tracks_idx: Array = anim._get_tracks_idx_array (m, input)
  i in tracks_idx.size ():
   track_idx: int = tracks_idx [i]
   track_idx == -1:
    
   is_bezier: bool = anim._is_track_type_equal (track_idx, POAnimation.TYPE_BEZIER)
   key_idx in anim.animation.track_get_key_count (track_idx):
    v = anim.animation.bezier_track_get_key_value (track_idx, key_idx) if is_bezier else anim.animation.track_get_key_value (track_idx, key_idx)
    .keys.push_back ([anim, track_idx, key_idx, v, f.call (v, i if has_sub_tracks else -1)])
 edit

 _apply_edit (edit: Dictionary, idx: int):
 m = edit.m
 input: InputData = edit.input
 k in edit.track_defaults:
  [0].inputs_tracks [m].inputs [input].default_value = k [1 + idx]
 k in edit.keys:
  [0].__set_key_value (k [1], k [2], k [3 + idx])
 k in edit.track_defaults + edit.keys:
  [0]._check_update_global_transforms (m, input)
 .set_default (edit.default [idx])
 .set_value (edit.value [idx])


 _move (child, new_parent, index: = -1):
 child.get_parent () != new_parent:
  .get_parent ().po_remove_child (child)
  ._po_add_child (child)
 index >= 0 and index < new_parent.get_child_count ():
  .po_move_child (child, index)