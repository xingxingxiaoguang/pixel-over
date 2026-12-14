extends VBoxContainer

 tracks_modified (animation)
 position_changed ()
 start_commit_undo_redo ()

 key_button_packed: = preload ('res://scene/editor/animation/key_button.tscn')

 main: SpritesheetEditor

 var input_animation_name: = % input_animation_name

 var slider_position: = % animation_slider_position

 var slider_length: = % animation_slider_length

 var play_button: = % play_button
 var rewind_button: = % rewind_button
 var previous_key_button: = % previous_key_button
 var next_key_button: = % next_key_button
 var loop_button: = % loop_button

 var control_buttons: = [play_button, rewind_button, previous_key_button, next_key_button]

 var input_zoom: = % input_zoom

 var search_track_path: NodePath
 var search_track: = get_node_or_null (search_track_path)

 var add_button_path: NodePath
 var add_button: = get_node_or_null (add_button_path)

 var tree_path: NodePath
 var tree: DragTree = get_node_or_null (tree_path)

 var scroll_container = % scroll_container
 var bg_keys_container: = % bg_keys_container
 var keys_container: = % keys_container
 var graph_keys_container: = % graph_keys_container

 var timeline: = % timeline
 var graph_v_ruler: = % graph_v_ruler

 var cursor_path: NodePath
 var cursor_bottom_path: NodePath

 var label_no_track_key_path: NodePath
 var label_no_track_key: Label = get_node_or_null (label_no_track_key_path)

 var track_key_cont_path: NodePath
 var track_key_cont: = get_node_or_null (track_key_cont_path)

 var track_cont: = track_key_cont.get_node ('Track/v_box_container')
 var key_cont: = track_key_cont.get_node ('Key/v_box_container')

 var input_key_time: = % input_key_time
 var input_track_step_path: NodePath
 var input_track_step: EditorInput = get_node_or_null (input_track_step_path)
 var input_track_wrap_path: NodePath
 var input_track_wrap: EditorInput = get_node_or_null (input_track_wrap_path)
 var input_track_modulo_path: NodePath
 var input_track_modulo: EditorInput = get_node_or_null (input_track_modulo_path)

 var keys_menu_path: NodePath
 var keys_menu: PopupMenu = get_node_or_null (keys_menu_path).get_popup ()

 var track_menu_path: NodePath
 var track_menu: PopupMenu = get_node_or_null (track_menu_path).get_popup ()

 var rect_selection: AdvancedSelection = % advanced_selection_rect

 var time_icon_path: NodePath
 var time_icon: = get_node (time_icon_path)

 var cursor: = get_node_or_null (cursor_path)
 var cursor_bottom: = get_node_or_null (cursor_bottom_path)
 var cursors: = [cursor, cursor_bottom]

 default_width: = 200
 default_height: = 1.0
 height_offset: = 200.0: set = set_height_offset

 animation_position: float = 0.0

 real_animation_position: = 0.0

 playing: = False: set = play
 force_update: = False

 keys_selected: = []
 multi_keys_selected: = []

 tree_v_scrollbar: VScrollBar
 keys_v_scrollbar: VScrollBar
 keys_h_scrollbar: HScrollBar

 undo_redo: POUndoRedo

 need_update_hud_selected: bool = False
 need_update_tree: bool = False
 need_update_linked_key: Array = []
 need_update_rule: = False
 need_update_curve: Array = []
 need_update_tracks_modified: = False
 need_update_menu_keys: = False

 MENU {
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 


 PoManagerAndInput:
 po_manager
 input: InputData
 _init (new_po_manager, new_input: InputData):
  = new_po_manager
  = new_input


 get_current_animation () -> PixelOverAnimation:
 ! is_visible_in_tree ():
  None
 ! main:
  None
 main.current_animation

 set_animation_position (new_position: float):

 = new_position
 = True
 .set_value (new_position)

 get_animation_fps (c_a = get_current_animation ()) -> float:
 c_a:
  c_a.get_fps ()
 0.0

 get_animation_all_positions (c_a = get_current_animation ()) -> Array:
 ! c_a:
  []
 c_a.get_all_positions ()

 set_track_default_value (po_manager, input: InputData, sub_track_idx: = -1, force_create: = False, animation: = get_current_animation ()):
 animation == None and main:
  ._refresh_current_animation ()
  = get_current_animation ()
 new_value: Variant = input.get_value_for_animation (sub_track_idx)
 input.is_values_equal_approx (new_value, input.get_default_value (False, sub_track_idx)) and ! force_create and ! animation.has_track (po_manager, input, sub_track_idx, True):
  
 (po_manager, input, sub_track_idx, False, {}, None, animation)
 .create_action ('set track default value', POUndoRedo.MERGE_CUSTOM, False, {'action': 'set track default value', 'po_animation': animation, 'po_manager': po_manager, 'input': input, 'sub_track_idx': sub_track_idx})
 old_value: Variant = animation.get_track_default_value (po_manager, input, sub_track_idx)
 .add_do_method (_set_track_default_value.bind (animation, po_manager, input, sub_track_idx, new_value))
 .add_undo_method (_set_track_default_value.bind (animation, po_manager, input, sub_track_idx, old_value))
 .emit ()

 reset_track (po_manager, input: InputData, sub_track_idx: = -1, animation: = get_current_animation ()):
 ! animation.track_has_key (po_manager, input, sub_track_idx):
  (po_manager, input, sub_track_idx)

 add_key_from_obj (key_param: PixelOverAnimation.KeyParameter, create_track: bool = False):
 key_param.po_animation == None:
  False
 ! create_track:
  ! _is_rec ():
   False
  Settings.animation_auto_add_key_replace_only.get_value ():
   key_param.po_animation.find_key (key_param.po_manager, key_param.input, key_param.sub_track_idx, key_param.time) == -1:
    False
 :
  .show_panel ('animation')
 valid: = False
 sub_idx in key_param.input.get_sub_indexes (key_param.sub_track_idx):
  new_key_param = key_param.duplicate ()
  .sub_track_idx = sub_idx
  ! create_track:
   ! new_key_param.po_animation.has_active_track (new_key_param.po_manager, new_key_param.input, new_key_param.sub_track_idx):
    
   Settings.animation_auto_add_key_non_empty_track_only.get_value ():
    ! new_key_param.po_animation.track_has_key (new_key_param.po_manager, new_key_param.input, new_key_param.sub_track_idx):
     
  data: = new_key_param.get_dictionary (True)
  ['action'] = 'add key'
  (new_key_param.po_manager, new_key_param.input, new_key_param.sub_track_idx, False, {}, None, new_key_param.po_animation)
  .create_action ('add key', POUndoRedo.MERGE_CUSTOM, False, data)
  id: int = new_key_param.po_animation.find_key (new_key_param.po_manager, new_key_param.input, new_key_param.sub_track_idx, new_key_param.time)
  id == -1:
   .add_do_method (_add_key_from_obj.bind (new_key_param))
   .add_undo_method (_remove_key.bind (new_key_param))
  :
   value = new_key_param.po_animation.get_key_value_by_time (new_key_param.po_manager, new_key_param.input, new_key_param.sub_track_idx, new_key_param.time)
   .add_do_method (_set_key_value.bind (new_key_param.po_animation, new_key_param.po_manager, new_key_param.input, new_key_param.sub_track_idx, id, new_key_param.value))
   .add_undo_method (_set_key_value.bind (new_key_param.po_animation, new_key_param.po_manager, new_key_param.input, new_key_param.sub_track_idx, id, value))
  .emit ()
  = True
 valid

 add_key (po_manager, input: InputData, sub_track_idx: int, create_track: bool, value = None, animation: = get_current_animation (), pos: = animation_position) -> bool:
 ! animation:
  False
 new_value: Variant = input.get_value_for_animation (sub_track_idx) if value == None else value
 key_param: = animation.get_new_key_parameter (po_manager, input, sub_track_idx, pos)
 sub_idx in input.get_sub_indexes (sub_track_idx):
  ! create_track:
   ! _is_rec () and animation.track_has_key (po_manager, input, sub_idx):
    
   Settings.animation_auto_add_key_replace_only.get_value ():
    key_param.po_animation.find_key (key_param.po_manager, key_param.input, key_param.sub_track_idx, key_param.time) == -1:
     
  (po_manager, input, sub_idx, False, animation)
 .value = new_value
 add_key_from_obj (key_param, create_track)

 add_track (po_manager, input: InputData, sub_track_idx: int, replace: = False, copied_data: Dictionary = {}, from_po_animation: PixelOverAnimation = None, to_po_animation: PixelOverAnimation = get_current_animation ()) -> bool:
 c_a = to_po_animation
 ! c_a:
  False
 has_track: = c_a.has_track (po_manager, input, sub_track_idx, True)
 has_track and ! replace:
  False
 .create_action ('Add track', POUndoRedo.MERGE_CUSTOM, False, {'action': 'add track', 'po_manager': po_manager, 'input': input, 'sub_track_idx': sub_track_idx})
 .add_do_method (_add_track.bind (c_a, po_manager, input, sub_track_idx, copied_data, from_po_animation))
 ! has_track:
  .add_undo_method (_remove_track.bind (c_a, po_manager, input, sub_track_idx, False))
 :
  .add_undo_method (_add_track.bind (c_a, po_manager, input, sub_track_idx, c_a.get_track_dictionary_data (po_manager, input)))
 .emit ()
 Settings.animation_auto_add_key_track_creation.get_value ():
  (po_manager, input, sub_track_idx, True, None, c_a)
 True


 multi_add_track (params: Array) -> bool:
 success: = False
 k in params:
  po_manager = k.get ('po_manager', None)
  input = k.get ('input', None)
  sub_track_idx = k.get ('sub_track_idx', -1)
  po_manager and input is InputData:
   add_track (po_manager, input, sub_track_idx):
    = True
 success

 remove_key (key_param: PixelOverAnimation.KeyParameter):
 data: = key_param.get_dictionary (True)
 ['action'] = 'Remove key'
 .create_action ('add key', POUndoRedo.MERGE_CUSTOM, False, data)
 .add_do_method (_remove_key.bind (key_param))
 .add_undo_method (_add_key_from_obj.bind (key_param))
 .emit ()

 remove_track (po_manager, input: InputData, sub_track_idx: int, anim: = get_current_animation ()) -> bool:
 c_a: = anim
 ! c_a:
  False
 ! c_a.has_track (po_manager, input, sub_track_idx, True):
  False
 .create_action ('Remove track', POUndoRedo.MERGE_CUSTOM, False, {'action': 'remove track', 'po_manager': po_manager, 'input': input, 'sub_track_idx': sub_track_idx})
 .add_do_method (_remove_track.bind (c_a, po_manager, input, sub_track_idx, False))
 .add_undo_method (_add_track.bind (c_a, po_manager, input, sub_track_idx, c_a.get_track_dictionary_data (po_manager, input)))
 .emit ()
 True

 stack: int = 0
 handle_event (event: InputEvent):
 get_viewport ().gui_get_focus_owner () is LineEdit:
  
 get_viewport ().gui_get_focus_owner () is TextEdit:
  
 event.is_action_released ('ui_left') or event.is_action_released ('ui_right'):
  = 0
  ()
 event.is_action ('ui_left'):
  -= 1
  (stack)
 event.is_action ('ui_right'):
  += 1
  (stack)
 Settings.keybinding_editor_deselect_all.is_match (event) and event.is_pressed ():
  ()
  ()

 move_keys_pos (dir: int):
 c_a: = get_current_animation ()
 (_get_h_ratio () * (get_h_step () * dir))
 ('_update_selection')

 get_h_step () -> float:
 c_a: = get_current_animation ()
 c_a and c_a.input_snap.value:
  c_a.input_snap_mode.get_value () == 0:
   factor = c_a.get_fps () if get_current_animation ().input_unit.get_value () == DbAnimation.Unit.FRAME else 1.0
   min (timeline.secondary_separator_value, timeline.main_separator_value) * factor
  c_a.get_h_step ()
 0.001

 get_v_step () -> float:
 c_a: = get_current_animation ()
 c_a and c_a.input_snap.value:
  c_a.input_snap_mode.get_value () == 0:
   min (graph_v_ruler.secondary_separator_value, graph_v_ruler.main_separator_value)
  c_a.get_v_step ()
 0.001

 create_from_copied (params: Array, tracks_only: = True):
 params.is_empty ():
  
 apply_next_tracks: = False
 replace: = False
 to_key_conts: = _get_key_conts_from_tree_selected ()
 k in params.size ():
  po_clip: PixelOverClipBoard = params [k]
  i in po_clip.from_anims.size ():
   from_anim: PixelOverAnimation = po_clip.from_anims [i]
   from_anim_data: Dictionary = po_clip.animations_data.get (from_anim, {})
   to_anim = get_current_animation ()
   po_clip.to_anims.size () > i:
    = po_clip.to_anims [i]
   ! to_anim:
    
   ! tracks_only and from_anim != None and k == 0:
    ! from_anim_data.is_empty ():
     .resync_from_dictionary (from_anim_data, ['inputs_tracks'])
    :
     .resync_from_node (from_anim)
   po_clip.po_manager == None:
    
   new_to_po_ms: = _get_po_m_from_key_conts (to_key_conts)
   po_clip.to_po_manager != None:
    = [po_clip.to_po_manager]
   new_to_po_ms.is_empty ():
    main.has_manager (po_clip.po_manager):
     = [po_clip.po_manager]
    po_clip.po_manager is PixelOverNodeManager:
     manager = main.get_manager_from_path (po_clip.po_manager.get_path_in_project ())
     manager:
      = [manager]
   to_po_m in new_to_po_ms:
    to_po_m == None:
     
    to_po_m == po_clip.po_manager and from_anim == to_anim:
     

    inputs: Array = from_anim.get_all_inputs (po_clip.po_manager) if po_clip.input == None else [po_clip.input]
    input in inputs:
     to_input = to_po_m.get_input (input.id)
     to_input == None:
      
     data: Dictionary = from_anim_data.get ('inputs_tracks', {}).get (po_clip.po_manager, {}).get ('inputs', {}).get (input, {})
     input is InputObjectData and ! po_clip.copy_map.is_empty ():

      = data.duplicate ()
      ['remap'] = po_clip.copy_map

     sub_idx in input.get_sub_indexes (po_clip.sub_track_idx):
      ! apply_next_tracks and to_anim.has_track (to_po_m, to_input, sub_idx):
       tmp = _create_replace_track_dialog (to_po_m, to_input, sub_idx)
       val = await tmp.reply
       val:
        .REPLY.cancel:
         
        .REPLY.yes:
         = True
        .REPLY.no:
         = False
        .REPLY.yes_all:
         = True
         = True
        .REPLY.no_all:
         = False
         = True
      (to_po_m, to_input, sub_idx, replace, data, from_anim, to_anim)
    po_clip.type == PixelOverClipBoard.TYPE.cut:
     anim_hud = from_anim.get_animation_panel_node ()
     .remove_track (po_clip.po_manager, po_clip.input, po_clip.sub_track_idx, from_anim)

 _create_replace_track_dialog (to_po_m, to_input: InputData, sub_idx: = -1) -> Window:
 tmp = preload ('res://scene/editor/dialog/replace_track_dialog.tscn').instantiate ()
 n = ''
 to_input.collapse != '':
  = tr (to_input.collapse) + ' / '
 += to_input.get_pretty_name ()
 sub_idx_name: = to_input.get_sub_idx_name (sub_idx)
 sub_idx_name != '':
  += ' / ' + sub_idx_name
 .text = tr ('track_exist_replace') % [n, to_po_m.get_object_name ()]

 .add_dialog (tmp)
 tmp

 play (value: bool):
 = value
 .button_pressed = value
 get_current_animation () and value:
  animation_position >= _get_animation_length ():
   = 0.0
 = animation_position
 .emit ()

 disable_shortcuts (value: bool):
 button in control_buttons:
  .disabled = (get_current_animation () == None) or value
 k in track_menu.get_item_count ():
  .set_item_shortcut_disabled (k, value)
 k in keys_menu.get_item_count ():
  .set_item_shortcut_disabled (k, value)


 _ready ():
 ()
 .po_global.defer_call_unique (self, '_update_current_animation')
 ()
 ()
 ()
 k in tree.get_children (True):
  k is VScrollBar:
   = k
   .value_changed.connect (_tree_v_scrollbar_scrolling.unbind (1))
 k in scroll_container.get_children (True):
  k is VScrollBar:
   = k
   .value_changed.connect (_keys_v_scrollbar_scrolling.unbind (1))
  k is HScrollBar:
   = k
   .value_changed.connect (_keys_h_scrollbar_scrolling.unbind (1))
 .gui_input.connect (_key_cont_gui_input.bind (None))
 .changed.connect (_update_menus)
 .po_theme_changed.connect (_po_theme_changed)
 ()
 ()
 ()
 .animation_only_selected.value_changed.connect (func (_v): need_update_tree = True)

 _po_theme_changed ():
 timeline:
  .modulate = Settings.theme_color_text.get_value ()
  .get_node ('cursor_bar/texture_rect').modulate = Settings.theme_color_primary.get_value ()
 = True

 _update_translation ():
 rewind_button:
  .tooltip_text = tr ('rewind_button_tooltip')
  .tooltip_text = tr ('play_button_tooltip')
  .tooltip_text = tr ('previous_key_button_tooltip')
  .tooltip_text = tr ('next_key_button_tooltip')
 _init_menu_tracks ():
 .add_icon_item (Global.add_icon, 'Add', MENU.track_add)
 .set_item_tooltip (track_menu.get_item_count () - 1, 'add_new_track_tooltip')
 .add_separator ()
 .add_icon_item (Global.arrow_down_icon, 'Toggle collapse', MENU.track_collapse)
 .set_item_tooltip (track_menu.get_item_count () - 1, 'Toggle collapse tracks.')
 .add_separator ()



 .add_icon_item (Global.copy_icon, 'Copy', MENU.track_copy)
 .set_item_shortcut (track_menu.get_item_count () - 1, Global.shortcut (KEY_C), True)
 .set_item_tooltip (track_menu.get_item_count () - 1, 'Copy track(s).')
 .add_icon_item (Global.paste_icon, 'Paste', MENU.track_paste)
 .set_item_shortcut (track_menu.get_item_count () - 1, Global.shortcut (KEY_V), True)
 .set_item_tooltip (track_menu.get_item_count () - 1, 'Add copied track(s).')
 .add_separator ()
 .add_icon_item (Global.reset_icon, 'Apply to rest', MENU.track_apply_to_rest)
 .set_item_tooltip (track_menu.get_item_count () - 1, 'Apply the default tracks value to rest. It also delete it if the tracks do not have keys.')
 .add_separator ()
 .add_icon_item (Global.remove_icon, 'Delete tracks', MENU.track_delete)
 .set_item_tooltip (track_menu.get_item_count () - 1, 'Delete selected tracks.')
 .connect ('id_pressed', Callable (self, '_on_menu_tracks_item_pressed').bind (), CONNECT_DEFERRED)

 _show_menu_tracks (_menu, _pos):
 k in track_menu.get_item_count ():
  track_menu.get_item_id (k):
   .track_add:
    
   .track_cut, MENU.track_copy, MENU.track_delete, MENU.track_apply_to_rest:
    .set_item_disabled (k, tree.get_last_selected () == None)
   .track_paste:
    .set_item_disabled (k, Global.po_node_tracks_copied.is_empty ())
   .track_collapse:
    disable: = True
    i in tree.get_selected_items_by_pos ():
     ! i.get_children ().is_empty ():
      = False
    .set_item_disabled (k, disable)

 _on_menu_tracks_item_pressed (id):
 c_a: PixelOverAnimation = get_current_animation ()
 c_a:
  id:
   .track_add:
    kc = tree.get_last_selected_item_metadata ()
    kc is KeyCont:
     .show_add_track_dialog (kc.po_m)
   .track_collapse:
    tree.get_last_selected ():
     collapse = ! tree.get_last_selected ().collapsed
     i in tree.get_all_items (tree.get_last_selected ()):
      .collapsed = collapse
   .track_paste:
    (Global.po_node_tracks_copied)
   .track_delete:
    k_cont in get_deepest_key_conts_from_tree_selected ():
     (k_cont.po_m, k_cont.input, k_cont.sub_track_idx)
   .track_apply_to_rest:
    k_cont in get_deepest_key_conts_from_tree_selected ():
     k_cont.input:
      track_value = c_a.get_track_value (k_cont.po_m, k_cont.input, k_cont.sub_track_idx, animation_position)
      .input.request_set_default (Global.replace_value_sub_idx (k_cont.input.default_value, track_value, k_cont.sub_track_idx))
      ! c_a.track_has_key (k_cont.po_m, k_cont.input, k_cont.sub_track_idx):
       (k_cont.po_m, k_cont.input, k_cont.sub_track_idx)
   .track_cut, MENU.track_copy:
    res: = []
    k_cont in get_deepest_key_conts_from_tree_selected ():
     po_clipboard: PixelOverClipBoard = PixelOverClipBoard.new ()
     .set_animation_track (PixelOverClipBoard.TYPE.cut if id == MENU.track_cut else PixelOverClipBoard.TYPE.copy, c_a, k_cont.po_m, k_cont.input, k_cont.sub_track_idx)
     .push_back (po_clipboard)
    .po_node_tracks_copied = res

 _update_menus ():
 .shortcut = Settings.keybinding_animation_play.get_value ()
 .shortcut = Settings.keybinding_animation_rewind.get_value ()
 .shortcut = Settings.keybinding_animation_previous_key.get_value ()
 .shortcut = Settings.keybinding_animation_next_key.get_value ()
 button_recenter.shortcut = Settings.keybinding_animation_rescale_graph.get_value ()
 k in keys_menu.get_item_count ():
  keys_menu.get_item_id (k):
   .key_add:
    .set_item_shortcut (k, Settings.keybinding_animation_key_add.get_value (), True)
   .key_duplicate:
    .set_item_shortcut (k, Settings.keybinding_animation_key_duplicate.get_value (), True)
   .key_delete:
    .set_item_shortcut (k, Settings.keybinding_animation_key_delete.get_value (), True)
 k in track_menu.get_item_count ():
  track_menu.get_item_id (k):
   .track_cut:
    .set_item_shortcut (k, Settings.keybinding_animation_track_cut.get_value (), True)
   .track_copy:
    .set_item_shortcut (k, Settings.keybinding_animation_track_copy.get_value (), True)
   .track_paste:
    .set_item_shortcut (k, Settings.keybinding_animation_track_paste.get_value (), True)
   .track_delete:
    .set_item_shortcut (k, Settings.keybinding_animation_track_delete.get_value (), True)

 _init_zoom ():
 zooms: = [0.5, 1, 2, 4, 8]
 popup: PopupMenu = % zoom_menu_button.get_popup ()
 k in zooms:
  .add_item (str (int (k * 100)) + '%')
  .set_item_metadata (popup.get_item_count () - 1, k)
 .connect ('id_pressed', Callable (self, '_zoom_menu_id_pressed'))

 _zoom_menu_id_pressed (idx: int):
 ! get_current_animation ():
  
 popup: PopupMenu = % zoom_menu_button.get_popup ()
 ().input_zoom.set_value (popup.get_item_metadata (idx))

 _init_menu_keys (from_selection = False):
 .clear ()
 .add_icon_item (Global.add_icon, 'Add Key', MENU.key_add)
 .set_item_tooltip (keys_menu.item_count - 1, 'add_key_tooltip')
 .add_separator ()
 from_selection:
  .add_icon_item (Global.flip_h_icon, 'Flip Selection Horizontal', MENU.selection_flip_h)
  .set_item_tooltip (keys_menu.item_count - 1, 'flip_selection_h_tooltip')
  _is_graph_view ():
   .add_icon_item (Global.flip_v_icon, 'Flip Selection Vertical', MENU.selection_flip_v)
   .set_item_tooltip (keys_menu.item_count - 1, 'flip_selection_v_tooltip')
  .add_separator ()
 .add_icon_item (Global.duplicate_icon, 'Duplicate Key', MENU.key_duplicate)
 .set_item_tooltip (keys_menu.item_count - 1, 'duplicate_key_tooltip')
 .add_separator ()
 .add_icon_item (Global.remove_icon, 'Delete Key', MENU.key_delete)
 .set_item_tooltip (keys_menu.item_count - 1, 'delete_key_tooltip')
 ! keys_menu.id_pressed.is_connected (_on_menu_keys_item_pressed):
  .id_pressed.connect (_on_menu_keys_item_pressed, CONNECT_DEFERRED)

 _show_menu_keys (from_selection = False):
 keys_menu.visible:
  
 (from_selection)
 .popup (Rect2 (get_screen_transform () * get_local_mouse_position (), Vector2.ONE * 100))

 _update_menu_keys (from_selection = False):
 (from_selection)
 ()
 disabled = ! get_current_animation () or get_current_animation ().inputs_tracks.is_empty ()
 .set_item_disabled (0, disabled)
 = disabled or _get_keys_selected ().is_empty ()
 i in keys_menu.item_count:
  keys_menu.get_item_id (i) in [MENU.key_delete, MENU.key_duplicate]:
   .set_item_disabled (i, disabled)

 _add_keys ():

 c_a: PixelOverAnimation = get_current_animation ()
 c_a:
  k_cont in get_deepest_key_conts_from_tree_selected ():
   (_get_new_key_parameter (k_cont, animation_position), True)

 _on_menu_keys_item_pressed (id: int):
 id:
  .key_add:
   ()
  .selection_flip_h:
   (True, False)
  .selection_flip_v:
   (False, True)
  .key_duplicate:

   c_a: PixelOverAnimation = get_current_animation ()
   c_a:
    min_time: float = -1.0
    k in _get_keys_selected ():
     min_time > _get_key_time (k) or min_time < 0.0:
      = _get_key_time (k)
    params: = []
    k in _get_keys_selected ():
     k.input != None:
      p: = _get_key_parameter (k)
      .time = animation_position + _get_key_time (k) - min_time
      (p, True)
  .key_delete:

   params: = []
   k in _get_keys_selected ():
    (_get_key_parameter (k))

 _update_current_animation ():
 = []
 = []
 get_current_animation ():
  .set_input_data (get_current_animation ().input_length)
  ! get_current_animation ().input_length.value_changed.is_connected (_set_animation_length.unbind (1)):
   ().input_length.value_changed.connect (_set_animation_length.unbind (1))
  ().input_length.resync ()

  ! get_current_animation ().input_loop.value_changed.is_connected (_on_input_loop_value_changed):
   ().input_loop.value_changed.connect (_on_input_loop_value_changed)
  .set_pressed_no_signal (get_current_animation ().input_loop.get_value ())
  ! get_current_animation ().input_snap.value_changed.is_connected (% button_snap.set_pressed_no_signal):
   ().input_snap.value_changed.connect (% button_snap.set_pressed_no_signal)
  ! get_current_animation ().input_unit.value_changed.is_connected (_update_unit.unbind (1)):
   ().input_unit.value_changed.connect (_update_unit.unbind (1))
  button_snap.set_pressed_no_signal (get_current_animation ().input_snap.get_value ())
  ().input_loop.resync ()
  ! get_current_animation ().input_fps.value_changed.is_connected (_on_animation_input_fps_value_changed.unbind (1)):
   ().input_fps.value_changed.connect (_on_animation_input_fps_value_changed.unbind (1))
  .set_input_data (get_current_animation ().input_object_name)
  ! get_current_animation ().input_zoom.value_changed.is_connected (_on_animation_input_zoom_value_changed.unbind (1)):
   ().input_zoom.value_changed.connect (_on_animation_input_zoom_value_changed.unbind (1))
  .set_input_data (get_current_animation ().input_zoom)
  ! get_current_animation ().request_rescale.is_connected (_on_apply_rescale.bind (get_current_animation ())):
   ().request_rescale.connect (_on_apply_rescale.bind (get_current_animation ()))
 :
  .set_input_data (None)
  .set_max_value (0)

  .set_pressed_no_signal (False)
  .set_input_data (None)
  .set_input_data (None)
 (animation_position)
 = True
 ()


 .disabled = (get_current_animation () == None)

 .set_disable_input (get_current_animation () == None)
 button_reset_zoom.disabled = get_current_animation () == None

 (False)



 _set_animation_position (new_value: float):
 get_current_animation ():
  ! is_equal_approx (new_value, animation_position) or force_update:
   = get_current_animation ().update_inputs (new_value, playing, force_update)
   is_equal_approx (animation_position, _get_animation_length ()) and ! get_current_animation ().input_loop.get_value ():
    (False)
   ! playing:
    .emit ()
 ()

 _get_animation_length () -> float:
 get_current_animation ():
  get_current_animation ().input_length.get_value ()
 0.0

 _set_animation_length ():
 get_current_animation ():
  .set_max_value (_get_animation_length ())
  .input_data.set_max_value (_get_animation_length ())

 ()
 ()
 = True

 _update_keys_container_size ():
 get_current_animation ():
  .get_parent ().custom_minimum_size.x = max (scroll_container.size.x, _get_animation_length () * _get_h_ratio () + default_width)
  .get_parent ().size.x = keys_container.get_parent ().custom_minimum_size.x
 :
  .get_parent ().custom_minimum_size.x = 0
  .get_parent ().size.x = 0

 _on_animation_input_fps_value_changed ():
 get_current_animation ():
  ! get_current_animation ().input_fps.is_editing:
   ()

 _on_loop_button_toggled (button_pressed):
 get_current_animation ():
  ().input_loop.request_set_value (button_pressed)

 _on_input_loop_value_changed (value):
 .set_pressed_no_signal (value)
 = True

 _on_tool_button_toggled (button_pressed):
 button_pressed:
  .icon = Global.pause_big_icon
 :
  .icon = Global.play_big_icon
 get_current_animation ():
  playing != button_pressed:
   (button_pressed)

 _process (delta):
 need_update_tracks_modified:
  .emit (get_current_animation ())
  = False
 playing and is_visible_in_tree ():
  get_current_animation () and ! main.loading:
   fps: float = get_current_animation ().get_fps ()
   abs (real_animation_position - animation_position) > fps + delta * get_current_animation ().input_speed_scale.value:
    = animation_position
   += delta * get_current_animation ().input_speed_scale.value
   .set_value (real_animation_position)
  :
   (False)
 (! is_equal_approx (slider_position.value, animation_position) and slider_position.visible) or force_update:
  (slider_position.value)
  .set_value (animation_position)
  = False
 need_update_tree:
  ()
  = False
 need_update_rule:
  ()
  = False
 need_update_hud_selected:
  ()
  = False
 ! need_update_curve.is_empty ():
  cont in need_update_curve:
   is_instance_valid (cont):
    (cont)
  .clear ()
 ! need_update_linked_key.is_empty ():
  ! Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
   cont in need_update_linked_key:
    is_instance_valid (cont):
     (cont)
   .clear ()
  :
   cont in need_update_linked_key:
    is_instance_valid (cont):
     .queue_redraw ()
 ! Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  need_update_menu_keys:
   ()
   = False

 updating_tree = False
 _update_tree ():
 = True

 c_a: PixelOverAnimation = get_current_animation ()
 selected_tracks_po_m: Array = []
 c_a:
  = c_a.tracks_ordered.filter (func (e): return e in _get_po_m_from_tree_selected_by_object ())
 .smart_clear ()
 new_keys_selected: = []
 key in _get_keys_selected ():
  .push_back (_get_key_hud_data (key))
 = []
 = []
 c in keys_container.get_children ():
  .queue_free ()
 k in graph_keys_container.get_children ():
  .queue_free ()
 ! c_a:
  = True
  = False
  
 inputs_tracks = c_a.inputs_tracks
 root: TreeItem = tree.create_item ()
 .set_text (0, tr ('No track') if inputs_tracks.is_empty () else tr ('All tracks'))
 .set_collapsed (c_a.is_track_collapsed ())
 (None, None, root, -1)
 po_ms: Array = _get_active_objects_tracks (selected_tracks_po_m)
 po_m in po_ms:
  new_item: TreeItem = tree.create_item (root)
  .set_icon (0, Global.get_icon_by_type (po_m.get_type ()))
  .set_text (0, po_m.get_object_name ())
  po_m in c_a.tracks_ordered:
   .add_button (0, Global.check_off_icon if c_a.is_track_disabled (po_m, None) else Global.check_on_icon, 0)
  .set_collapsed (c_a.is_track_collapsed (po_m))
  (po_m, None, new_item, -1, new_keys_selected)
  input in c_a.get_inputs (po_m):
   ! input is InputData:
    



   input is InputArrayData and input.animation_track_type != POAnimation.TYPE_VALUE and c_a.has_track (po_m, input) and ! input.is_connected ('request_to_set_value', Callable (self, '_update_array_input_tracks')):
    .connect ('request_to_set_value', Callable (self, '_update_array_input_tracks').bind (c_a, c_a.inputs_tracks [po_m].inputs [input]))
   new_sub_item: TreeItem = tree.create_item (new_item)
   n = ''
   input.collapse != '':
    = tr (input.collapse) + ' / '
   += input.get_pretty_name ()
   .set_text (0, n)
   .add_button (0, Global.check_off_icon if c_a.is_track_disabled (po_m, input) else Global.check_on_icon, 0)
   .set_collapsed (c_a.is_track_collapsed (po_m, input))
   (po_m, input, new_sub_item, -1, new_keys_selected)
   c_a.is_input_has_sub_tracks (po_m, input):
    sub_idx in input.get_sub_indexes (-1):
     sub_idx == -1:
      
     ! c_a.has_track (po_m, input, sub_idx, True):
      
     new_sub_sub_item: TreeItem = tree.create_item (new_sub_item)
     .set_text (0, input.get_sub_idx_name (sub_idx))
     (po_m, input, new_sub_sub_item, sub_idx, new_keys_selected)

 .finish_init (search_track.text)
 tree.get_root () and ! tree.get_root ().is_selected (0):
  k in tree.get_item_children (tree.get_root ()):
   k.get_metadata (0) and k.get_metadata (0).po_m is PixelOverNodeManager:
    k.get_metadata (0).po_m.selected:
     ! k.is_selected (0):
      valid = False
      i in tree.get_all_items (k):
       i.is_selected (0):
        = True
      ! valid:
       .select (k, 0)
    :
     k.is_selected (0):
      .deselect (k, 0)
     i in tree.get_all_items (k):
      i.is_selected (0):
       .deselect (i, 0)
 (new_keys_selected)
 = True
 k in keys_container.get_children ():
  k is KeyCont and ! is_instance_valid (k.tree_item):
   .queue_free ()



 = True
 = True
 = False

 _update_dopesheet_track (po_m, input: InputData, tree_item: TreeItem, sub_idx: = -1, new_keys_selected: Array = []) -> void:
 c_a: = get_current_animation ()
 ! c_a:
  
 control: = KeyCont.new (po_m, input, sub_idx)
 .tree_item = tree_item
 .tree = tree
 .gui_input.connect (_key_cont_gui_input.bind (control))
 .modulate.a = 0.5 if c_a.is_track_or_parent_disabled (po_m, input) else 1.0
 .visible = ! c_a.is_parent_track_collapsed (po_m, input, sub_idx)
 .set_metadata (0, control)
 .add_child (control)
 (control, new_keys_selected)
 control.visible:
  (control)

 _update_dopesheet_keys (k_cont: KeyCont, new_keys_selected: Array = []):
 _is_graph_view ():
  
 c_a: = get_current_animation ()
 ! c_a:
  
 k_cont.po_m != None and k_cont.input != None and (! c_a.is_input_has_sub_tracks (k_cont.po_m, k_cont.input) or k_cont.sub_track_idx != -1):
  key_idx in c_a.get_key_count (k_cont.po_m, k_cont.input, k_cont.sub_track_idx):
   new_key_button: = key_button_packed.instantiate ()
   .po_m = k_cont.po_m
   .input = k_cont.input
   .sub_track_idx = k_cont.sub_track_idx
   .tree_item = k_cont.tree_item
   .id = c_a.get_key_id (new_key_button.po_m, new_key_button.input, new_key_button.sub_track_idx, key_idx)
   .key_time = c_a.get_key_time (new_key_button.po_m, new_key_button.input, new_key_button.sub_track_idx, new_key_button.id)
   .key_value = c_a.get_key_value (new_key_button.po_m, new_key_button.input, new_key_button.sub_track_idx, new_key_button.id)
   .add_child (new_key_button)
   (new_key_button)
   key_selected in new_keys_selected:
    _is_variant_same_keys (key_selected, new_key_button):
     (new_key_button, True)
   parent_key: KeyHud = _create_dopesheet_parent_key (new_key_button)


 _get_first_visible_key_cont (k_cont: KeyCont) -> KeyCont:
 parent_item: TreeItem = k_cont.tree_item
 parent_control: = k_cont
 parent_control is KeyCont and ! parent_control.visible:
  = parent_item.get_parent ()
  = parent_item.get_metadata (0) if parent_item else None
 parent_control

 _create_dopesheet_parent_key (key_hud: KeyHud) -> KeyHud:
 _is_graph_view ():
  None
 control: = key_hud.get_parent ()
 ! control is KeyCont:
  None
 parent_key: KeyHud
 parent_control: = _get_first_visible_key_cont (control)
 parent_control is KeyCont and parent_control != control:
  = parent_control.get_key (key_hud.position.x)
  parent_key:
   .multi_key.push_back (key_hud)
  :
   = key_button_packed.instantiate ()
   .po_m = parent_control.po_m
   .input = parent_control.input
   .tree_item = parent_control.tree_item
   .multi_key = [key_hud]
   .key_time = key_hud.key_time
   .position.x = key_hud.position.x
   .add_child (parent_key)
  (parent_control)
 is_key_selected: = False
 key_selected in keys_selected:
  _is_same_keys (key_selected, key_hud):
   = True
 parent_key:
  (parent_key, is_key_selected)
 parent_key

 _po_m_name_changed ():
 = True

 _update_array_input_tracks (input, new_value, c_a, track_input):


 old_tracks: Variant = track_input.tracks.duplicate () if track_input.tracks is Array else track_input.tracks
 .create_action ('update array track', POUndoRedo.MERGE_CUSTOM, False, {'c_a': c_a, 'input': input})
 .add_undo_method (c_a._rollback_array_input_tracks.bind (track_input, old_tracks))
 .add_do_method (c_a._update_array_input_tracks.bind (input, new_value, track_input))
 .emit ()


 starting_pos: Vector2
 keys_moved: = False
 scroll_moved: = False
 is_key_touched: = False
 key_handle_in_starting_pos: = {}
 key_handle_out_starting_pos: = {}
 _key_cont_gui_input (event: InputEvent, cont: KeyCont, allow_scrolling: = True):
 c_a: = get_current_animation ()
 ! c_a:
  
 event is InputEventMouseButton:
  s_k = None
  handle: = KeyHud.Handle.NONE
  cont:
   k in cont.get_children ():
    cont.for_graph:
     h in [KeyHud.Handle.NONE, KeyHud.Handle.IN, KeyHud.Handle.OUT]:
      event.position.distance_to (k.get_pos (h)) < 16:
       s_k == None or event.position.distance_to (k.get_pos (h)) < event.position.distance_to (s_k.get_pos (h)):
        = k
        = h
    abs (event.position.x - k.position.x) < 16:
     s_k == None or abs (event.position.x - s_k.position.x) > abs (event.position.x - k.position.x):
      = k
  event.button_index == MOUSE_BUTTON_LEFT:
   event.double_click and Settings.keybinding_animation_key_add_dclick.get_value ():
    s_k == None and (! cont or ! cont.for_graph):
     ()
   event.pressed:
    allow_scrolling:
     .mode = rect_selection.Mode.HIDDEN
    = False

    s_k:
     = True
     .mode = rect_selection.Mode.HIDDEN
    ! Input.is_key_pressed (KEY_CTRL) and ! Input.is_key_pressed (KEY_SHIFT):
     s_k == None and ! _is_graph_view ():
      ()
     (s_k and ! s_k.is_selected (handle)):
      ()
    s_k != None:
     s_k.is_selected (handle) and (Input.is_key_pressed (KEY_CTRL) or Input.is_key_pressed (KEY_SHIFT)):
      (s_k, False, handle)
     :
      (s_k, True, handle)
    allow_scrolling and ! is_key_touched:
     .selection_start_pos = _get_stepified_position (rect_selection.get_parent ().get_local_mouse_position ())
     .mode = rect_selection.Mode.SELECTING
     ()


    = event.position
    k in _get_keys_selected ():
     [k] = k.get_pos (KeyHud.Handle.IN)
     [k] = k.get_pos (KeyHud.Handle.OUT)
   :
    = False
    ()
    keys_moved:
     ()
     _is_graph_view ():
      ()
     = False
    cont:
     .mouse_default_cursor_shape = CURSOR_ARROW
   = True
  event.button_index == MOUSE_BUTTON_MIDDLE:
   = False
  event.button_index == MOUSE_BUTTON_RIGHT:
   ! event.pressed:
    ! scroll_moved:
     cont and cont.tree_item and ! cont.tree_item.is_selected (0):
      .select (cont.tree_item, 0)
      ! (Input.is_key_pressed (KEY_CTRL) or Input.is_key_pressed (KEY_SHIFT)):
       (False, [cont.tree_item])
     new_pos = (event.position.x)
     .set_value (_get_time_from_position (new_pos))
     s_k != None:
      (s_k, True, handle)



     (False)
   :
    = False
 event is InputEventMouseMotion and (Input.is_mouse_button_pressed (MOUSE_BUTTON_MIDDLE) or Input.is_mouse_button_pressed (MOUSE_BUTTON_RIGHT)):
  allow_scrolling:
   .value -= event.relative.x
   .value -= event.relative.y
   _is_graph_view ():
    .position.y += event.relative.y
    (height_offset + event.relative.y)
 event is InputEventPanGesture:
  allow_scrolling:
   pages: = Vector2 (keys_h_scrollbar.page, keys_v_scrollbar.page)
   event_delta = - event.delta * pages / 16
   .value -= event_delta.x
   .value -= event_delta.y
   _is_graph_view ():
    .y = graph_keys_container.size.y
    = - event.delta * pages / 16
    .position.y += event_delta.y
    (height_offset + event_delta.y)
 event is InputEventMouseMotion and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  allow_scrolling:
   no_selected: = _get_keys_selected ().is_empty ()
   cont:
    no_selected:
     .mouse_default_cursor_shape = CURSOR_ARROW
    :
     offset: Vector2 = event.position - starting_pos
     (offset)
     move_status: = _move_keys_pos (offset.x)
     move_status == 2:
      = True
     _move_keys_value (offset.y):
      = True
     .mouse_default_cursor_shape = CURSOR_MOVE if move_status > 0 else CURSOR_FORBIDDEN
   no_selected:
    ()
    = True
 cont and cont.for_graph and allow_scrolling:
  (event, graph_keys_container, True, True)

 _move_keys_bezier (offset: Vector2, grabber: Grabber = None) -> bool:
 ! _is_graph_view ():
  False
 c_a: = get_current_animation ()
 ! c_a:
  False
 selected: = _get_keys_selected ()
 selected.is_empty ():
  False
 keys_handle_in: Array [Dictionary] = []
 keys_handle_out: Array [Dictionary] = []
 k in selected:
  k.is_selected (KeyHud.Handle.IN):
   new_offset: = offset
   grabber:
    pos_norm = ((key_handle_in_starting_pos.get (k, Vector2.ZERO) - rect_selection.start_rect.position) / rect_selection.start_rect.size)
    grabber in rect_selection.grabbers_pos:
     *= Vector2.ONE - pos_norm
    :
     *= pos_norm
   new_pos: = _get_key_handle_in_from_position (k, key_handle_in_starting_pos.get (k, Vector2.ZERO) + new_offset)
   old_pos: = _get_key_in (k)
   ! new_pos.is_equal_approx (old_pos):
    key_data = _get_key_hud_data (k)
    ['new_value'] = new_pos
    ['old_value'] = old_pos
    .push_back (key_data)
  k.is_selected (KeyHud.Handle.OUT):
   new_offset: = offset
   grabber:
    pos_norm = ((key_handle_out_starting_pos.get (k, Vector2.ZERO) - rect_selection.start_rect.position) / rect_selection.start_rect.size)
    grabber in rect_selection.grabbers_pos:
     *= Vector2.ONE - pos_norm
    :
     *= pos_norm
   new_pos: = _get_key_handle_out_from_position (k, key_handle_out_starting_pos.get (k, Vector2.ZERO) + new_offset)
   old_pos: = _get_key_out (k)
   ! new_pos.is_equal_approx (old_pos):
    key_data = _get_key_hud_data (k)
    ['new_value'] = new_pos
    ['old_value'] = old_pos
    .push_back (key_data)
 ('set keys handle in', keys_handle_in, c_a.set_key_handle_in)
 ('set keys handle out', keys_handle_out, c_a.set_key_handle_out)
 True

 _move_keys_value (offset: float, grabber: Grabber = None) -> bool:
 ! _is_graph_view ():
  False
 c_a: = get_current_animation ()
 ! c_a:
  False
 selected: = _get_keys_selected ()
 selected.is_empty ():
  False
 first_selected: KeyHud = selected.front ()
 moved: = False
 k in selected:
  ! k.is_selected (KeyHud.Handle.NONE):
   
  key_value = _get_key_value (k)
  ! key_value is float:
   
  new_offset: = offset
  grabber:
   pos_norm = ((k.old_pos.y - rect_selection.start_rect.position.y) / rect_selection.start_rect.size.y)
   grabber in rect_selection.grabbers_pos:
    *= 1.0 - pos_norm
   :
    *= pos_norm
  new_value: float = _get_value_from_position (new_offset + k.old_pos.y, True, k.input)
  (k, new_value)
  = True
 moved


 _move_keys_pos (offset: float, grabber: Grabber = None) -> int:
 c_a: = get_current_animation ()
 ! c_a:
  0
 selected: = _get_keys_selected ()
 selected.is_empty ():
  0
 moved: = False
 new_times: = {}
 first_selected: KeyHud = selected.front ()
 to_right: bool = first_selected.position.x < offset + first_selected.old_pos.x
 ! to_right:
  .sort_custom (_sort_key_by_pos)
 :
  .sort_custom (_sort_key_by_pos_desc)
 k in selected:
  ! k.is_selected (KeyHud.Handle.NONE):
   
  new_offset: = offset
  grabber:
   pos_norm = ((k.old_pos.x - rect_selection.start_rect.position.x) / rect_selection.start_rect.size.x)
   grabber in rect_selection.grabbers_pos:
    *= 1.0 - pos_norm
   :
    *= pos_norm
  [k] = max (0, _get_time_from_position (k.old_pos.x + new_offset))
  target_id: = c_a.find_key (k.po_m, k.input, k.sub_track_idx, new_times [k])
  _is_key_valid (k) and target_id != k.id and (_is_id_selected (k.po_m, k.input, k.sub_track_idx, target_id) or target_id == -1):
   = True
  :
   target_id != k.id or target_id == -1:
    0
 moved:
  key_hud: KeyHud in new_times:
   key_hud2: KeyHud in new_times:
    key_hud != key_hud2 and _is_keys_same_track (key_hud, key_hud2) and is_equal_approx (new_times [key_hud], new_times [key_hud2]):
     False
 new_times.is_empty ():
  = False
 moved:
  k in selected:
   new_times.has (k):
    (k, new_times [k])

 2 if moved else 1

 _select_key (key_hud: KeyHud, value: bool, handle: KeyHud.Handle = KeyHud.Handle.NONE):
 ! key_hud:
  
 key_hud.is_selected (handle) == value:
  
 .set_selected (value, handle)
 array: = keys_selected if key_hud.multi_key.is_empty () else multi_keys_selected
 idx in range (array.size () - 1, -1, -1):
  key = array [idx]
  key.is_selected ():
   _is_same_keys (key_hud, key):
    .remove_at (idx)
  :
   .remove_at (idx)
 value:
  .push_back (key_hud)
 :

  idx in range (multi_keys_selected.size () - 1, -1, -1):
   k in multi_keys_selected [idx].multi_key:
    k == key_hud:
     .remove_at (idx)
 ! key_hud.multi_key.is_empty ():
  k in key_hud.multi_key:
   (k, value, handle)
 ! updating_tree:
  .current_tab = 0 if keys_selected.is_empty () else 1
  parent = key_hud.get_parent ()
  key_hud.get_parent () is KeyCont:
   value:
    = True
   (key_hud.get_parent ())
  .queue_redraw ()

 _add_update_linked_key (cont: KeyCont):
 ! cont:
  
 ! need_update_linked_key.has (cont):
  .push_back (cont)

 _update_linked_key (cont: KeyCont):
 res: = []
 = _prepare_update_linked_key (cont)
 .update_linked_keys (res)

 _prepare_update_linked_key (cont: KeyCont) -> Array:
 res: = []
 keys: = cont.get_children ()
 .sort_custom (_sort_key_by_pos)
 k in cont.get_child_count ():
  k > 0:
   ! keys [k].multi_key.is_empty () or ! keys [k - 1].multi_key.is_empty ():
    linked: = True
    has_second_key: = False
    i in keys [k].multi_key:
     ! is_instance_valid (i):
      
     j in keys [k - 1].multi_key:
      ! is_instance_valid (j):
       
      i.po_m == j.po_m and i.input == j.input and i.sub_track_idx == j.sub_track_idx:
       = True
       ! i.input.is_values_equal_approx (_get_key_value (i), _get_key_value (j)):
        = False
    ! has_second_key:
     = False
    linked:
     .push_back ([keys [k - 1], keys [k]])
   :
    cont.input and cont.input.is_values_equal_approx (_get_key_value (keys [k]), _get_key_value (keys [k - 1])):
     .push_back ([keys [k - 1], keys [k]])
 res

 _sort_key_by_pos (k1: KeyHud, k2: KeyHud):
 ! k1.multi_key.is_empty () and ! k2.multi_key.is_empty ():
  is_instance_valid (k1.multi_key [0]) and is_instance_valid (k2.multi_key [0]):
   k1.multi_key [0].position.x < k2.multi_key [0].position.x
 k1.position.x < k2.position.x

 _sort_key_by_pos_desc (k1: KeyHud, k2: KeyHud):
 ! _sort_key_by_pos (k1, k2)

 _is_key_valid (key_hud: KeyHud):
 c_a: = get_current_animation ()
 c_a:
  c_a.get_key_idx_by_id (key_hud.po_m, key_hud.input, key_hud.sub_track_idx, key_hud.id) != -1
 -1

 _get_previous_key (key_hud: KeyHud) -> KeyHud:
 c_a: = get_current_animation ()
 ! c_a:
  None
 key_id = c_a.find_previous_key (key_hud.po_m, key_hud.input, key_hud.sub_track_idx, _get_key_time (key_hud))
 k in key_hud.get_parent ().get_children ():
  k.id == key_id:
   k
 None

 _get_next_key (key_hud: KeyHud) -> KeyHud:
 c_a: = get_current_animation ()
 ! c_a:
  None
 key_id = c_a.find_next_key (key_hud.po_m, key_hud.input, key_hud.sub_track_idx, _get_key_time (key_hud))
 k in key_hud.get_parent ().get_children ():
  k.id == key_id:
   k
 None

 _get_key_value (key_hud: KeyHud):
 c_a: = get_current_animation ()
 c_a:
  c_a.get_key_value (key_hud.po_m, key_hud.input, key_hud.sub_track_idx, key_hud.id)
 None

 _get_key_value_by_time (key_hud: KeyHud):
 c_a: = get_current_animation ()
 c_a:
  c_a.get_key_value_by_time (key_hud.po_m, key_hud.input, key_hud.sub_track_idx, key_hud.key_time)
 None

 _is_key_handle_in_visible (key_hud: KeyHud) -> bool:
 c_a: = get_current_animation ()
 ! c_a:
  False
 c_a.is_key_handle_in_visible (key_hud.po_m, key_hud.input, key_hud.sub_track_idx, key_hud.id)

 _is_key_handle_out_visible (key_hud: KeyHud) -> bool:
 c_a: = get_current_animation ()
 ! c_a:
  False
 c_a.is_key_handle_out_visible (key_hud.po_m, key_hud.input, key_hud.sub_track_idx, key_hud.id)

 _get_key_in (key_hud: KeyHud) -> Vector2:
 c_a: = get_current_animation ()
 ! c_a:
  Vector2.ZERO
 c_a.get_key_handle_in (key_hud.po_m, key_hud.input, key_hud.sub_track_idx, key_hud.id)

 _get_key_handle_in_from_position (key_hud: KeyHud, pos: Vector2) -> Vector2:
 Vector2 (_get_time_from_position (pos.x, True), _get_value_from_position (pos.y, True, key_hud.input)) - Vector2 (_get_time_from_position (key_hud.position.x, False), _get_value_from_position (key_hud.position.y, False, key_hud.input))

 _get_key_handle_in_position (key_hud: KeyHud) -> Vector2:
 ! key_hud.key_value is float:
  Vector2.ZERO
 val = _get_key_in (key_hud)
 Vector2 (_get_h_position (val.x), _get_v_position (val.y + key_hud.key_value, key_hud.input) - _get_v_position (key_hud.key_value, key_hud.input))

 _get_key_handle_out_from_position (key_hud: KeyHud, pos: Vector2) -> Vector2:
 Vector2 (_get_time_from_position (pos.x, True), _get_value_from_position (pos.y, True, key_hud.input)) - Vector2 (_get_time_from_position (key_hud.position.x, False), _get_value_from_position (key_hud.position.y, False, key_hud.input))

 _get_key_handle_out_position (key_hud: KeyHud) -> Vector2:
 ! key_hud.key_value is float:
  Vector2.ZERO
 val = _get_key_out (key_hud)
 Vector2 (_get_h_position (val.x), _get_v_position (val.y + key_hud.key_value, key_hud.input) - _get_v_position (key_hud.key_value, key_hud.input))

 _get_key_out (key_hud: KeyHud) -> Vector2:
 c_a: = get_current_animation ()
 ! c_a:
  Vector2.ZERO
 c_a.get_key_handle_out (key_hud.po_m, key_hud.input, key_hud.sub_track_idx, key_hud.id)

 _get_key_transition_mode (key_hud: KeyHud):
 c_a: = get_current_animation ()
 c_a:
  c_a.get_key_transition_mode (key_hud.po_m, key_hud.input, key_hud.sub_track_idx, key_hud.id)


 _get_key_transition (key_hud: KeyHud):
 c_a: = get_current_animation ()
 c_a:
  c_a.get_key_transition (key_hud.po_m, key_hud.input, key_hud.sub_track_idx, key_hud.id)

 _get_key_easing (key_hud: KeyHud):
 c_a: = get_current_animation ()
 c_a:
  c_a.get_key_easing (key_hud.po_m, key_hud.input, key_hud.sub_track_idx, key_hud.id)


 _get_key_time (key_hud: KeyHud) -> float:
 c_a: = get_current_animation ()
 c_a:
  c_a.get_key_time (key_hud.po_m, key_hud.input, key_hud.sub_track_idx, key_hud.id)
 0.0

 _set_hud_key_time (key_hud: KeyHud, new_time: float):
 c_a: = get_current_animation ()
 ! c_a:
  
 success: = c_a.set_key_time (key_hud.po_m, key_hud.input, key_hud.sub_track_idx, key_hud.id, new_time)
 success:
  (key_hud, new_time)
 :
  (key_hud, c_a.get_key_time (key_hud.po_m, key_hud.input, key_hud.sub_track_idx, key_hud.id))

 _set_hud_key_value (key_hud: KeyHud, new_value: Variant):
 c_a: = get_current_animation ()
 ! c_a:
  
 .set_key_value (key_hud.po_m, key_hud.input, key_hud.sub_track_idx, key_hud.id, new_value)
 (key_hud)

 _update_moved_key_h_position (key_hud: KeyHud, new_time: float):
 (key_hud, False)
 cont: = key_hud.get_parent ()
 (cont)
 selected: = _get_keys_selected ()
 ! selected.is_empty () and selected.back () == key_hud:
  .input_data.set_value_no_signal (new_time)
 (cont)
 parent_cont: = _get_first_visible_key_cont (cont)
 parent_cont is KeyCont and parent_cont != cont:
  k in parent_cont.get_children ():
   key_hud in k.multi_key:
    .position.x = new_time * _get_h_ratio ()
  (parent_cont)

 _update_moved_key_v_position (key_hud: KeyHud):
 (key_hud, False)
 cont: = key_hud.get_parent ()
 (cont)
 parent_cont: = _get_first_visible_key_cont (cont)
 parent_cont is KeyCont and parent_cont != cont:
  (parent_cont)
 selected: = _get_keys_selected ()
 ! selected.is_empty () and selected.back () == key_hud:
  selected_param: = _get_selected_key_paremeter_for_hud ()
  selected_param:
   key_val = selected_param.po_animation.get_key_value_by_time (selected_param.po_manager, selected_param.input, selected_param.sub_track_idx, selected_param.time)
   = selected_param.input.format_new_value_sub_idx (key_val, selected_param.sub_track_idx)
   hud_input_key_value: = key_cont.get_node_or_null ('input_key_value')
   input_key_value: InputData
   hud_input_key_value:
    = hud_input_key_value.input_data
   input_key_value:
    .set_value_no_signal (key_val)
 (cont)

 _log_keys_value (keys: = _get_keys_selected ()):
 c_a: = get_current_animation ()
 c_a:
  res: Array [Dictionary] = []
  k in keys:
   new_value = _get_key_value (k)
   data: = _get_key_hud_data (k)
   ['old_value'] = k.key_value
   ['new_value'] = new_value
   ! Global.is_values_equal_approx (new_value, k.key_value):
    .push_back (data)
  ('set keys value', res, _set_keys_value, False)

 _log_keys_time (keys: = _get_keys_selected ()):
 c_a: = get_current_animation ()
 c_a:
  res: Array [Dictionary] = []
  k in keys:
   new_time: = _get_key_time (k)
   data: = _get_key_hud_data (k)
   ['old_value'] = k.key_time
   ['new_value'] = new_time
   ! is_equal_approx (k.key_time, new_time):
    .push_back (data)
  ('set keys time', res, _set_keys_time, False)

 _set_keys_time (data: Array [Dictionary], is_do: bool):
 keys_hud: = _get_all_unique_keys ()
 key_data in data:
  ! key_data.get ('po_animation'):
   
  new_time = key_data.get ('new_value') if is_do else key_data.get ('old_value')
  success: bool = key_data.get ('po_animation').set_key_time (key_data.get ('po_m'), key_data.get ('input'), key_data.get ('sub_track_idx'), key_data.get ('id'), new_time)
  ['real_key_time'] = new_time if success else key_data.get ('po_animation').get_key_time (key_data.get ('po_m'), key_data.get ('input'), key_data.get ('sub_track_idx'), key_data.get ('id'))
  k in keys_hud:
   k.po_m == key_data.get ('po_m') and k.input == key_data.get ('input') and k.sub_track_idx == key_data.get ('sub_track_idx') and k.id == key_data.get ('id'):
    (k, key_data ['real_key_time'])
    .key_time = key_data ['real_key_time']
    .old_pos.x = k.position.x
    success:
     cont = k.get_parent ()
     ! cont is KeyCont:
      
     k_cont_parent = _get_first_visible_key_cont (cont)
     k_cont_parent and k_cont_parent != cont:
      n in k_cont_parent.get_children ():
       k in n.multi_key:
        .erase (n)
        .queue_free ()
     :
      = None
     k_cont_parent is KeyCont and k_cont_parent != cont:
      (k)

 _get_new_key_parameter (k_cont: KeyCont, pos: float) -> PixelOverAnimation.KeyParameter:
 c_a: = get_current_animation ()
 c_a:
  c_a.get_new_key_parameter (k_cont.po_m, k_cont.input, k_cont.sub_track_idx, pos)
 None

 _get_key_parameter (key_hud: KeyHud) -> PixelOverAnimation.KeyParameter:
 c_a: = get_current_animation ()
 c_a:
  c_a.get_key_parameter (key_hud.po_m, key_hud.input, key_hud.sub_track_idx, key_hud.id)
 None

 _is_keys_same_track (keya: KeyHud, keyb: KeyHud) -> bool:
 keya.po_m == keyb.po_m and keya.input == keyb.input and keya.sub_track_idx == keyb.sub_track_idx

 _is_same_keys (keya: KeyHud, keyb: KeyHud) -> bool:
 ! _is_keys_same_track (keya, keyb):
  False
 keya.id == keyb.id

 _is_variant_keys_same_track (keya: Variant, keyb: Variant) -> bool:
 ! keya is Dictionary and ! keya is KeyHud:
  False
 ! keyb is Dictionary and ! keyb is KeyHud:
  False
 keya.get ('po_m') == keyb.get ('po_m') and keya.get ('input') == keyb.get ('input') and keya.get ('sub_track_idx') == keyb.get ('sub_track_idx')

 _is_variant_same_keys (keya: Variant, keyb: Variant) -> bool:
 ! _is_variant_keys_same_track (keya, keyb):
  False
 keya.get ('id') == keyb.get ('id')

 _get_key_cont_data (key_cont: KeyCont) -> Dictionary:
 {'po_animation': get_current_animation (), 'po_m': key_cont.po_m, 'input': key_cont.input, 'sub_track_idx': key_cont.sub_track_idx}

 _get_key_hud_data (key_hud: KeyHud, use_id: = True) -> Dictionary:
 data: = key_hud.get_dictionary (use_id)
 ['po_animation'] = get_current_animation ()
 data

 _get_keys_selected () -> Array:
 keys_selected

 _get_multi_keys_selected () -> Array:
 multi_keys_selected

 _get_selected_key_for_hud (allow_multi: = True) -> KeyHud:
 multi_keys: = _get_multi_keys_selected ()
 ! multi_keys.is_empty ():
  last_key: KeyHud = multi_keys.back ()
  allow_multi:
   last_key
  ! last_key.multi_key.is_empty ():
   multi_keys.back ().multi_key.back ()
 keys: = _get_keys_selected ()
 ! keys.is_empty ():
  keys.back ()
 None

 _get_selected_key_paremeter_for_hud () -> PixelOverAnimation.KeyParameter:
 key_parameter: PixelOverAnimation.KeyParameter
 sub_indexes: = []
 idx in range (keys_selected.size () - 1, -1, -1):
  key = keys_selected [idx]
  key is KeyHud and is_instance_valid (key) and ! key.is_queued_for_deletion ():
   ! key_parameter:
    = _get_key_parameter (key)
    key_parameter.sub_track_idx == -1:
     key_parameter
    :
     .push_back (key_parameter.sub_track_idx)
   :
    new_key_parameter = _get_key_parameter (key)
    key_parameter.po_manager != new_key_parameter.po_manager or key_parameter.input != new_key_parameter.input or new_key_parameter.sub_track_idx == -1:
     key_parameter
    .push_back (new_key_parameter.sub_track_idx)
 key_parameter and key_parameter.input and sub_indexes.size () == key_parameter.input.sub_idx_count:
  .sub_track_idx = -1
 key_parameter

 _get_po_m_from_tree_selected_by_object () -> Array:
 s: = []
 k_cont in _get_key_conts_from_tree_selected ():
  k_cont.po_m != None and ! s.has (k_cont.po_m):
   .push_back (k_cont.po_m)
 s

 get_deepest_key_conts_from_tree_selected () -> Array [KeyCont]:
 ! get_current_animation ():
  []
 selected_keys_conts: = _get_key_conts_from_tree_selected ()
 result: Array [KeyCont] = []
 k_cont in keys_container.get_children ():
  ! k_cont is KeyCont:
   
  ! is_instance_valid (k_cont):
   
  k_cont.is_queued_for_deletion ():
   
  s_k_cont in selected_keys_conts:
   k_cont.po_m == None or k_cont.input == None:
    
   k_cont.sub_track_idx == -1 and get_current_animation ().is_input_has_sub_tracks (k_cont.po_m, k_cont.input):
    
   k_cont.po_m != s_k_cont.po_m and s_k_cont.po_m != None:
    
   k_cont.input != s_k_cont.input and s_k_cont.input != None:
    
   k_cont.sub_track_idx != s_k_cont.sub_track_idx and s_k_cont.sub_track_idx != -1:
    
   ! result.has (k_cont):
    .push_back (k_cont)
 result

 _get_all_keys () -> Array:
 res: = []
 k_cont in keys_container.get_children () + graph_keys_container.get_children ():
  k_cont is KeyCont:
   k in k_cont.get_children ():
    .push_back (k)
 res

 _get_all_unique_keys () -> Array:
 res: = []
 k_cont in keys_container.get_children () + graph_keys_container.get_children ():
  k_cont is KeyCont:
   k in k_cont.get_children ():
    k.multi_key.is_empty ():
     .push_back (k)
 res

 _has_any_selected_same_row () -> bool:
 parents: = []
 k in _get_keys_selected ():
  parent = k.get_parent ()
  ! parents.has (parent):
   .push_back (parent)
  :
   True
 False

 _is_id_selected (po_m, input: InputData, sub_track_idx: int, id: int) -> bool:
 id == -1:
  False
 k in _get_keys_selected ():
  k.po_m == po_m and k.input == input and k.sub_track_idx == sub_track_idx and k.id == id:
   True
 False

 _unselect_all_keys_of_key_cont (k_cont: KeyCont):
 k_cont is KeyCont:
  k in k_cont.get_children ():
   i in 3 if _is_graph_view () else [2]:
    (k, False, i)
 = True

 _unselect_all_keys (hide_selection: = True):
 k_cont in keys_container.get_children () + graph_keys_container.get_children ():
  (k_cont)
 hide_selection:
  .mode = rect_selection.Mode.HIDDEN
 = True

 _unselect_all_track (except_with_key_selected: bool = False, except: = []):
 k_cont in keys_container.get_children () + graph_keys_container.get_children ():
  k_cont is KeyCont:
   deselect = True
   except_with_key_selected:
    k in k_cont.get_children ():
     k.is_selected ():
      = False
   deselect and ! k_cont.tree_item in except:
    .deselect (k_cont.tree_item, 0)
 = True

 _unselect (po_m, input):
 k_cont in keys_container.get_children () + graph_keys_container.get_children ():
  k_cont is KeyCont:
   k in k_cont.get_children ():
    k.po_m == po_m and (k.input == input or input == None):
     (k, False)
   k_cont.po_m == po_m and (k_cont.input == input or input == None):
    .deselect (k_cont.tree_item, 0)
 = True

 _update_hud_selected ():
 keys_selected.is_empty ():
  .current_tab = 0
 c_a = get_current_animation ()
 .visible = True
 hud_input_key_value: = key_cont.get_node_or_null ('input_key_value')
 input_key_value: InputData
 hud_input_key_value:
  = hud_input_key_value.input_data
 label_no_key: = key_cont.get_node ('label_no_key')
 label_no_track: = track_cont.get_node ('label_no_track')
 .visible = True
 .visible = True
 .get_node ('label_key_transition').visible = False
 .input_data.visible = False
 .input_data.visible = False
 .input_data.visible = False
 key_handle_mode = key_cont.get_node ('input_key_handle_mode')
 key_handle_in = key_cont.get_node ('input_key_handle_in')
 key_handle_out = key_cont.get_node ('input_key_handle_out')
 key_transition = key_cont.get_node ('input_key_transition')
 key_easing = key_cont.get_node ('input_key_easing')
 .input_data.visible = False
 .input_data.visible = False
 .input_data.visible = False
 .input_data.visible = False
 .input_data.visible = False
 .input_data.max_values.x = 0
 .input_data.metadata_updated.emit ()
 .slider_edit_x.allow_greater = False
 .input_data.min_values.x = 0
 .slider_edit_x.allow_lower = False
 .input_data.metadata_updated.emit ()
 ! c_a:
  .visible = False
  
 tree.get_last_selected () and tree.get_last_selected ().get_metadata (0):
  last_s = tree.get_last_selected ()
  k_cont = last_s.get_metadata (0)
  input = k_cont.input
  po_m = k_cont.po_m
  sub_track_idx = k_cont.sub_track_idx
  po_m == None:
   tmp: Array = c_a.get_all_po_m ()
   ! tmp.is_empty ():
    = tmp.front ()
  input == None and po_m != None:
   tmp: Array = c_a.get_all_inputs (po_m)
   ! tmp.is_empty ():
    = tmp.front ()
  input != None:
   new_step = c_a.get_track_step (po_m, input, sub_track_idx)
   .visible = False
   .visible = True
   .visible = False
   input.has_method ('get_hud_step'):
    .input_data.visible = True
    .input_data.set_value_no_signal (new_step)
    .input_data.set_min_value (input.step)

    .input_data.set_default (c_a.get_default_track_step (input, False), True)
    .input_data.set_value_no_signal (new_step)
    .input_data.set_suffix (input.suffix)
   .input_data.set_value_no_signal (c_a.get_track_wrap (po_m, input, sub_track_idx))
   .input_data.visible = True

   .input_data.set_default (c_a.get_default_track_modulo (input, False), True)
   .input_data.set_value_no_signal (c_a.get_track_modulo (po_m, input, sub_track_idx))
   .input_data.visible = c_a.get_track_type (po_m, input) == POAnimation.TYPE_BEZIER
 :
  .visible = False
 is_frame: bool = c_a.input_unit.get_value () == DbAnimation.Unit.FRAME
 selected_param: = _get_selected_key_paremeter_for_hud ()
 unique_selected: KeyHud = _get_selected_key_for_hud (False)
 .input_data.visible = selected_param != None
 selected_param != None:
  .visible = False
  .visible = True
  .visible = False
  input: InputData = selected_param.input
  input != None:
   key_val = c_a.get_key_value_by_time (selected_param.po_manager, selected_param.input, selected_param.sub_track_idx, selected_param.time)
   = input.format_new_value_sub_idx (key_val, selected_param.sub_track_idx)
   formated_default = input.format_new_value_sub_idx (input.get_default_value (False, selected_param.sub_track_idx), selected_param.sub_track_idx)
   hud_input_key_value == None or input_key_value == None or input_key_value.get_meta ('input') != input or hud_input_key_value.sub_idx != selected_param.sub_track_idx:
    hud_input_key_value:
     .remove_child (hud_input_key_value)
     .queue_free ()
    = input.get_script ().new (input.id)
    .set_meta ('input', input)
    .copy_from (input, True)
    .input_name = 'Value'
    .tooltip = 'selected_key_value'
    .visible = True
    .can_undo_redo = False
    .can_be_animated = False
    = input_key_value.get_packed_hud_input (selected_param.sub_track_idx).instantiate ()
    .sub_idx = selected_param.sub_track_idx
    .name = 'input_key_value'
    .input_data = input_key_value
    .add_sibling (hud_input_key_value)


    .connect ('value_changed', Callable (self, '_on_input_key_value_value_changed'))
   .set_default (formated_default, True)
   .set_value_no_signal (key_val)
   c_a.get_track_type (selected_param.po_manager, input, selected_param.sub_track_idx):
    .TYPE_BEZIER:
     is_bezier: bool = _get_key_transition_mode (unique_selected) == POAnimation.BEZIER

     .get_node ('label_key_transition').visible = True

     .input_data.visible = is_bezier and _is_key_handle_in_visible (unique_selected)
     .input_data.set_value_no_signal (_get_key_in (unique_selected))
     .input_data.visible = is_bezier and _is_key_handle_out_visible (unique_selected)
     .input_data.set_value_no_signal (_get_key_out (unique_selected))
     handle_mode: int = Settings.animation_key_handle_mode.get_value ()
     handle_normalized: bool = handle_mode == 2
     .input_data.with_slider = handle_normalized
     .input_data.with_slider = handle_normalized
     handle_normalized:
      key_handle in [key_handle_in, key_handle_out]:
       .input_data.set_suffix ('%')
       .input_data.hud_step = 1.0

       .input_data.min_values = - Vector2.ONE
       .input_data.max_values = Vector2.ONE
     :
      key_handle in [key_handle_in, key_handle_out]:
       .input_data.set_suffix_x ('Frame' if is_frame else 's')
       .input_data.hud_steps.x = 1.0 if is_frame else 0.0
       .input_data.hud_steps.y = 0


       .input_data.min_values.x = 0
       .input_data.max_values.x = c_a.input_length.get_value ()
       input_key_value is InputNumberData or input_key_value is InputVec2Data or input_key_value is InputVec3Data:
        .input_data.set_suffix_y (input_key_value.suffix)
        .input_data.hud_steps.y = input_key_value.hud_step
        .input_data.min_values.y = key_handle.input_data.min_value
        .input_data.max_values.y = key_handle.input_data.max_value
       input_key_value is InputColorData:
        .input_data.set_suffix_y ('')
        .input_data.hud_steps.y = 1
        .input_data.min_values.y = 0
        .input_data.max_values.y = 1
     key_handle in [key_handle_in, key_handle_out]:
      .input_data.hud_value_formater = _key_handle_value_formater.bind (selected_param, key_handle.input_data)
      .input_data.hud_value_deformater = _key_handle_value_deformater.bind (selected_param, key_handle.input_data)
     .input_data.visible = True
     .input_data.set_value_no_signal (_get_key_transition (unique_selected) if ! is_bezier else -1)
     .input_data.visible = ! is_bezier
     .input_data.set_value_no_signal (_get_key_easing (unique_selected))
  hud_input_key_value:
   .remove_child (hud_input_key_value)
   .queue_free ()
  .input_data.set_disabled (_has_any_selected_same_row ())
  key_time: float = _get_key_time (unique_selected)
  .input_data.set_default (key_time)
  .input_data.set_value_no_signal (key_time)
  .input_data.hud_step = 1.0 if is_frame else 0.0
  .input_data.hud_value_factor = c_a.input_fps.get_value () if is_frame else 1.0
  .input_data.suffix = 'Frame' if is_frame else 's'
 hud_input_key_value:
  .remove_child (hud_input_key_value)
  .queue_free ()

 _key_handle_value_formater (value: Vector2, key_param: PixelOverAnimation.KeyParameter, key_handle_input: InputData):

 handle_mode: int = Settings.animation_key_handle_mode.get_value ()
 handle_normalized: bool = handle_mode == 2
 is_frame: bool = key_param.po_animation.input_unit.get_value () == DbAnimation.Unit.FRAME
 handle_normalized:
  key_offset: Vector2 = Vector2.ONE
  key_handle_input.id == 'anim_key_in':
   previous_key_id = key_param.po_animation.find_previous_key (key_param.po_manager, key_param.input, key_param.sub_track_idx, key_param.time)
   previous_key_id != -1:
    previous_key_value = key_param.po_animation.get_key_value (key_param.po_manager, key_param.input, key_param.sub_track_idx, previous_key_id)
    previous_key_time = key_param.po_animation.get_key_time (key_param.po_manager, key_param.input, key_param.sub_track_idx, previous_key_id)
    key_param.value is float and previous_key_value is float:
     previous_key_time > key_param.time:
      -= key_param.po_animation.animation.length
     = Vector2 (key_param.time, key_param.value) - Vector2 (previous_key_time, previous_key_value)
     = - key_offset
  key_handle_input.id == 'anim_key_out':
   next_key_id = key_param.po_animation.find_next_key (key_param.po_manager, key_param.input, key_param.sub_track_idx, key_param.time)
   next_key_id != -1:
    next_key_value = key_param.po_animation.get_key_value (key_param.po_manager, key_param.input, key_param.sub_track_idx, next_key_id)
    next_key_time = key_param.po_animation.get_key_time (key_param.po_manager, key_param.input, key_param.sub_track_idx, next_key_id)
    key_param.value is float and next_key_value is float:
     next_key_time < key_param.time:
      += key_param.po_animation.animation.length
     = Vector2 (key_param.time, key_param.value) - Vector2 (next_key_time, next_key_value)
     = - key_offset
  key_offset.x == 0.0:
   .x = 1.0
  key_offset.y == 0.0:
   .y = 1.0
  value / key_offset * 100.0
 :
  handle_mode == 0:
   .x += key_param.time
   key_param.value is float:
    .y += key_param.value
    key_param.input is InputColorData:
     .y *= 255
  .x *= key_param.po_animation.input_fps.get_value () if is_frame else 1.0
 value

 _key_handle_value_deformater (value: Vector2, key_param: PixelOverAnimation.KeyParameter, key_handle_input: InputData):
 handle_mode: int = Settings.animation_key_handle_mode.get_value ()
 handle_normalized: bool = handle_mode == 2
 is_frame: bool = key_param.po_animation.input_unit.get_value () == DbAnimation.Unit.FRAME
 handle_normalized:
  key_offset: Vector2 = Vector2.ONE
  key_handle_input.id == 'anim_key_in':
   previous_key_id = key_param.po_animation.find_previous_key (key_param.po_manager, key_param.input, key_param.sub_track_idx, key_param.time)
   previous_key_id != -1:
    previous_key_value = key_param.po_animation.get_key_value (key_param.po_manager, key_param.input, key_param.sub_track_idx, previous_key_id)
    previous_key_time = key_param.po_animation.get_key_time (key_param.po_manager, key_param.input, key_param.sub_track_idx, previous_key_id)
    key_param.value is float and previous_key_value is float:
     previous_key_time > key_param.time:
      -= key_param.po_animation.animation.length
     = Vector2 (key_param.time, key_param.value) - Vector2 (previous_key_time, previous_key_value)
     = - key_offset
  key_handle_input.id == 'anim_key_out':
   next_key_id = key_param.po_animation.find_next_key (key_param.po_manager, key_param.input, key_param.sub_track_idx, key_param.time)
   next_key_id != -1:
    next_key_value = key_param.po_animation.get_key_value (key_param.po_manager, key_param.input, key_param.sub_track_idx, next_key_id)
    next_key_time = key_param.po_animation.get_key_time (key_param.po_manager, key_param.input, key_param.sub_track_idx, next_key_id)
    key_param.value is float and next_key_value is float:
     next_key_time < key_param.time:
      += key_param.po_animation.animation.length
     = Vector2 (key_param.time, key_param.value) - Vector2 (next_key_time, next_key_value)
     = - key_offset
  key_offset.x == 0.0:
   .x = 1.0
  key_offset.y == 0.0:
   .y = 1.0
  value / 100.0 * key_offset
 :
  .x /= key_param.po_animation.input_fps.get_value () if is_frame else 1.0
  handle_mode == 0:
   .x -= key_param.time
   key_param.value is float:
    key_param.input is InputColorData:
     .y /= 255
    .y -= key_param.value
 value

 _on_tree_button_pressed (item: TreeItem, column: int, _id: int, _mouse_button_index: int):
 ca: = get_current_animation ()
 ca and item:
  cont: = tree.get_selected_items_by_pos () if item in tree.get_selected_items_by_pos () else [item]
  k in cont:
   ! is_instance_valid (k):
    
   kcont: KeyCont = k.get_metadata (column)
   .set_track_disabled (kcont.po_m, kcont.input, kcont.sub_track_idx, ! ca.is_track_disabled (kcont.po_m, kcont.input, kcont.sub_track_idx))
  ()

 _update_cursor_position ():
 ! keys_h_scrollbar:
  
 c in cursors:
  .position.x = animation_position * _get_h_ratio ()
 .position.x -= keys_h_scrollbar.value

 set_height_offset (value: float):
 value != height_offset:
  = value
  = True
  = True
  ()

 _get_h_ratio () -> float:
 get_zoom () * default_width

 _get_v_ratio () -> float:
 get_zoom () * graph_keys_container.size.y / default_height

 _get_h_position (time: float) -> float:
 time * _get_h_ratio ()

 _get_v_position (value: float, input: InputData = None) -> float:
 input is InputColorData:
  *= 255
 - value / default_height * get_zoom () * graph_keys_container.size.y + height_offset


 _on_timeline_gui_input (event):
 get_current_animation ():
  (event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT) or (event is InputEventMouseMotion and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT)):
   new_pos = (event.position.x + keys_h_scrollbar.value)
   = True
   .set_value (_get_time_from_position (new_pos))
  (event, timeline)

 get_zoom () -> float:
 (get_current_animation ().input_zoom.value if get_current_animation () else 1.0)

 _zoom (event, anchor_control: Control = None, vertical: = False, anchor_in_scroll: = False):
 rect_selection.mode != rect_selection.Mode.HIDDEN:
  
 ! get_current_animation ():
  
 old_zoom: float = get_current_animation ().input_zoom.get_value ()
 tmp = clamp (get_current_animation ().input_zoom.get_value () / 10, 0.01, 10.0)
 event.is_action_pressed ('scroll_down'):
  new_val: float = get_current_animation ().input_zoom.get_value () - tmp
  ().input_zoom.set_value (new_val)
 event.is_action_pressed ('scroll_up'):
  new_val: = min (100, get_current_animation ().input_zoom.get_value () + tmp)
  ().input_zoom.set_value (new_val)
 event is InputEventMagnifyGesture:
  f = (1.0 - event.factor)
  s = -1 if f > 0 else 1
  = clamp (get_current_animation ().input_zoom.get_value () * abs (f), 0.01, 10.0)
  new_val: float = get_current_animation ().input_zoom.get_value () + tmp * s
  ().input_zoom.set_value (new_val)
 new_zoom: float = get_current_animation ().input_zoom.get_value ()
 anchor_control and old_zoom > 0 and new_zoom != old_zoom:


  view_x: float = anchor_control.get_local_mouse_position ().x
  anchor_in_scroll:
   -= keys_h_scrollbar.value
  content_x: float = view_x + keys_h_scrollbar.value
  .value = content_x * new_zoom / old_zoom - view_x
  vertical:
   mouse_y: float = graph_keys_container.get_local_mouse_position ().y
   (mouse_y - (mouse_y - height_offset) * new_zoom / old_zoom)


 _on_animation_input_zoom_value_changed ():
 ()
 ()
 ()
 = True
 get_current_animation ():
  button_reset_zoom.set_pressed_no_signal (! is_equal_approx (get_current_animation ().input_zoom.get_value (), 1.0))

 _update_keys_position ():
 get_current_animation ():
  k_cont in keys_container.get_children () + graph_keys_container.get_children ():
   k_cont is KeyCont:
    ._update_size ()
    k in k_cont.get_children ():
     k is KeyHud:
      (k)

 _update_key_position (key_hud: KeyHud):
 (key_hud)
 (key_hud)

 _update_key_h_position (key_hud: KeyHud, update_old_pos: = True):
 ! key_hud.multi_key.is_empty ():
  key in key_hud.multi_key:
   (key, update_old_pos)
   .position.x = _get_key_time (key) * _get_h_ratio ()
 :
  .position.x = _get_key_time (key_hud) * _get_h_ratio ()
 update_old_pos:
  .old_pos.x = key_hud.position.x

 _update_key_v_position (key_hud: KeyHud, update_old_pos: = True):
 key_hud.get_parent () is KeyCont and key_hud.get_parent ().for_graph:
  c_a: = get_current_animation ()
  _get_key_value (key_hud) is float and c_a:
   ! is_equal_approx (c_a.get_track_modulo (key_hud.po_m, key_hud.input, key_hud.sub_track_idx), 0.0):
    .position.y = _get_v_position (c_a.get_track_value (key_hud.po_m, key_hud.input, key_hud.sub_track_idx, _get_key_time (key_hud)), key_hud.input)
   :
    .position.y = _get_v_position (_get_key_value (key_hud), key_hud.input)
  :
   .position.y = height_offset
  update_old_pos:
   .old_pos.y = key_hud.position.y

 _update_key_bezier (key_hud: KeyHud):
 ! key_hud.get_parent ().for_graph or _get_key_transition_mode (key_hud) != POAnimation.KeyTransitionMode.BEZIER:
  .bezier_handles [0].enabled = False
  .bezier_handles [1].enabled = False
  .queue_redraw ()
  
 .bezier_handles [0].enabled = _is_key_handle_in_visible (key_hud)
 .bezier_handles [1].enabled = _is_key_handle_out_visible (key_hud)
 .bezier_handles [0].position = _get_key_handle_in_position (key_hud)
 .bezier_handles [1].position = _get_key_handle_out_position (key_hud)
 .queue_redraw ()


 _get_value_from_position (new_pos: float, apply_snap: = True, input: InputData = None) -> float:
 new_value: float = (- new_pos + height_offset) / graph_keys_container.size.y / get_zoom () * default_height
 get_current_animation ().input_snap.value and apply_snap:
  tmp = snapped (new_value, get_v_step ())
  tmp2 = tmp - get_v_step ()
  abs (tmp - new_value) < abs (tmp2 - new_value):
   = tmp
  :
   = tmp2
 input is InputColorData:
  /= 255
 new_value

 _get_time_from_position (new_pos: float, apply_snap: = True) -> float:
 new_time: float = (new_pos) / _get_h_ratio ()
 get_current_animation ().input_snap.value and apply_snap:
  tmp = snapped (new_time, get_h_step ())
  tmp2 = tmp - get_h_step ()
  abs (tmp - new_time) < abs (tmp2 - new_time):
   = tmp
  :
   = tmp2
 new_time

 _on_input_track_wrap_value_changed (value: bool):
 get_current_animation ():
  k in get_deepest_key_conts_from_tree_selected ():
   ('set track wrap', k, get_current_animation ().set_track_wrap, value, get_current_animation ().get_track_wrap (k.po_m, k.input, k.sub_track_idx))


 _on_input_track_modulo_value_changed (value: float):
 get_current_animation ():
  k in get_deepest_key_conts_from_tree_selected ():
   ('set track modulo', k, get_current_animation ().set_track_modulo, value, get_current_animation ().get_track_modulo (k.po_m, k.input, k.sub_track_idx))



 _on_button_snap_toggled (button_pressed):
 get_current_animation ():
  ().input_snap.request_set_value (button_pressed)


 _keys_v_scrollbar_scrolling ():
 = True
 tree_v_scrollbar.value != keys_v_scrollbar.value:
  .value = keys_v_scrollbar.value
 _tree_v_scrollbar_scrolling ():
 = True
 tree_v_scrollbar.value != keys_v_scrollbar.value:
  .value = tree_v_scrollbar.value
 _keys_h_scrollbar_scrolling ():
 = True
 ()
 = True





 _on_tree_item_collapsed (item: TreeItem):
 c_a: PixelOverAnimation = get_current_animation ()
 c_a and item.get_metadata (0) is KeyCont:
  item.collapsed != c_a.is_track_collapsed (item.get_metadata (0).po_m, item.get_metadata (0).input):
   .set_track_collapsed (item.get_metadata (0).po_m, item.get_metadata (0).input, item.collapsed)
   = True


 _update_rule ():
 c_a: = get_current_animation ()
 c_a and keys_h_scrollbar:
  factor = c_a.input_fps.get_value () if get_current_animation ().input_unit.get_value () == DbAnimation.Unit.FRAME else 1.0
  .zoom = c_a.input_zoom.value
  .scroll_value = keys_h_scrollbar.value
  .is_integer_value = get_current_animation ().input_unit.get_value () == DbAnimation.Unit.FRAME
  .default_scale = default_width / factor
  .highlighted_range = Vector2 (0, c_a.input_length.get_value ()) * factor
  .update_rule ()
 :
  .is_integer_value = Settings.animation_unit.get_value () == DbAnimation.Unit.FRAME
  .highlighted_range = Vector2.ZERO
  .update_rule ()
 .offset = height_offset
 .default_scale = graph_keys_container.size.y / default_height
 .is_integer_value = True
 .zoom = timeline.zoom
 .update_rule ()
 graph_v_ruler_container.visible = _is_graph_view ()
 k_cont in keys_container.get_children ():
  k_cont is KeyCont:
   .h_scrollbar_value = keys_h_scrollbar.value
   .lines = timeline.lines
   .highlighted_range_computed = timeline.highlighted_range_computed
   .queue_redraw ()
 .h_lines = timeline.lines
 .highlighted_range_computed = timeline.highlighted_range_computed
 .h_scrollbar_value = keys_h_scrollbar.value
 .queue_redraw ()
 .v_lines = graph_v_ruler.lines
 .height_origin = height_offset
 .queue_redraw ()
 k_cont in graph_keys_container.get_children ():
  ! k_cont is KeyCont:
   
  (k_cont)

 _need_update_key_cont_curve (k_cont: KeyCont):
 ! k_cont.for_graph:
  
 ! need_update_curve.has (k_cont):
  .push_back (k_cont)

 _update_key_cont_curve (k_cont: KeyCont):
 ! k_cont.for_graph:
  
 c_a: = get_current_animation ()
 ! c_a:
  
 graph_points: Array [Vector2]
 graph_colors: Array [Color]
 k in k_cont.get_children ():
  (k)
 last_time: = - INF
 pos in range (0, scroll_container.size.x + 1, 1):
  color: = Settings.theme_color_text.get_value ()
  real_pos: = pos + keys_h_scrollbar.value
  time: = real_pos / _get_h_ratio ()
  unlooped_time: = time
  loop_number: = 0
  time < 0.0 or time > c_a.input_length.get_value ():
   = Settings.theme_color_lighter.get_value ()
   c_a.input_loop.get_value ():
    = floor (time / c_a.input_length.get_value ())
    = fmod (time, c_a.input_length.get_value ())
   :
    
  pos != scroll_container.size.x:
   step_time = Global.stepify_custom (time, get_animation_fps (), Global.STEPTYPE.flooring)
   = unlooped_time + step_time - time
   = step_time
   last_time > time and ! is_equal_approx (last_time, c_a.input_length.get_value ()):
    = c_a.input_length.get_value ()
    = time * loop_number
  is_equal_approx (time, last_time):
   
  = unlooped_time * _get_h_ratio ()
  ! _get_keys_selected ().is_empty () and color != Settings.theme_color_lighter.get_value ():
   previous_key_id: = c_a.find_last_or_current_key (k_cont.po_m, k_cont.input, k_cont.sub_track_idx, time)
   next_key_id: = c_a.find_next_key (k_cont.po_m, k_cont.input, k_cont.sub_track_idx, time)
   k in _get_keys_selected ():
    k.po_m == k_cont.po_m and k.input == k_cont.input and k.sub_track_idx == k_cont.sub_track_idx:
     k.id == next_key_id and k.is_selected (KeyHud.Handle.IN):
      = Settings.theme_color_primary.get_value ()
     k.id == previous_key_id and (k.is_selected (KeyHud.Handle.NONE) or k.is_selected (KeyHud.Handle.OUT)):
      = Settings.theme_color_primary.get_value ()
      
  value: Variant = c_a.get_track_value (k_cont.po_m, k_cont.input, k_cont.sub_track_idx, time)
  value is float:
   .push_back (Vector2 (real_pos, _get_v_position (value, k_cont.input)))
   .push_back (color)
  = time
 .graph_points = graph_points
 .graph_colors = graph_colors
 .queue_redraw ()

 _on_input_key_time_value_changed (new_time):
 c_a: = get_current_animation ()
 c_a and input_key_time.visible:
  selected = _get_keys_selected ()
  can_move = True
  k in selected:
   _is_key_valid (k) and c_a.find_key (k.po_m, k.input, k.sub_track_idx, new_time) == -1:
    
   :
    = False
  can_move:
   res: Array [Dictionary] = []
   k in selected:



    data: = _get_key_hud_data (k)
    ['old_value'] = k.key_time
    ['new_value'] = new_time
    ! is_equal_approx (k.key_time, new_time):
     .push_back (data)
   ('set keys time', res, _set_keys_time, False)
  :
   ! input_key_time.input_data.is_editing:
    ! selected.is_empty ():
     k = selected.back ()
     .input_data.set_value_no_signal (_get_key_time (k))

 _set_key_value (animation: PixelOverAnimation, po_manager, input, sub_track_idx: int, key_id: int, value: Variant):
 ! animation:
  
 success: = animation.set_key_value (po_manager, input, sub_track_idx, key_id, value)
 ! success:
  
 k in _get_all_unique_keys ():
  k.po_m == po_manager and k.input == input and k.sub_track_idx == sub_track_idx and k.id == key_id:
   key_value = _get_key_value (k)
   (k)
   .key_value = key_value
   .old_pos.y = k.position.y

 = True

 _set_keys_value (data: Array [Dictionary], is_do: bool):
 keys: = _get_all_unique_keys ()
 key_data in data:
  ! key_data.get ('po_animation'):
   
  success: bool = key_data.get ('po_animation').set_key_value (key_data.get ('po_m'), key_data.get ('input'), key_data.get ('sub_track_idx'), key_data.get ('id'), key_data.get ('new_value') if is_do else key_data.get ('old_value'))
  ! success:
   
  k in keys:
   k.po_m == key_data.get ('po_m') and k.input == key_data.get ('input') and k.sub_track_idx == key_data.get ('sub_track_idx') and k.id == key_data.get ('id'):
    key_value = _get_key_value (k)
    (k)
    .key_value = key_value
    .old_pos.y = k.position.y
    
 = True

 _on_input_key_value_value_changed (value):


 res: Array [Dictionary] = []
 k in _get_keys_selected ():
  data: = _get_key_hud_data (k)
  ['old_value'] = _get_key_value (k)
  ['new_value'] = value
  ! Global.is_values_equal_approx (value, data ['old_value']):
   .push_back (data)
 ('set keys value', res, _set_keys_value, False)

 _on_graph_keys_container_gui_input (event: InputEvent) -> void:
 idx in graph_keys_container.get_child_count ():
  (event, graph_keys_container.get_child (idx), idx == 0)
 event is InputEventMouseButton:
  event.button_index == MOUSE_BUTTON_LEFT:
   event.pressed:
    ! Input.is_key_pressed (KEY_CTRL) and ! Input.is_key_pressed (KEY_SHIFT):
     ! is_key_touched:
      (False)

 _update_graph_keys (new_keys_selected: = []):
 n in graph_keys_container.get_children ():
  .queue_free ()
 ! _is_graph_view ():
  
 c_a: = get_current_animation ()
 ! c_a:
  
 k_cont in get_deepest_key_conts_from_tree_selected ():
  po_m = k_cont.po_m
  input: InputData = k_cont.input










  sub_track_idx: int = k_cont.sub_track_idx
  control: = KeyCont.new (po_m, input, sub_track_idx)

  .mouse_filter = Control.MOUSE_FILTER_IGNORE
  .tree = tree
  .for_graph = True
  .gui_input.connect (_key_cont_gui_input.bind (control))
  .add_child (control)
  key_idx in c_a.get_key_count (po_m, input, sub_track_idx):
   new_key_button: KeyHud = key_button_packed.instantiate ()
   .po_m = po_m
   .input = input
   .sub_track_idx = sub_track_idx
   .id = c_a.get_key_id (new_key_button.po_m, new_key_button.input, new_key_button.sub_track_idx, key_idx)
   .key_time = c_a.get_key_time (new_key_button.po_m, new_key_button.input, new_key_button.sub_track_idx, new_key_button.id)
   .key_value = c_a.get_key_value (new_key_button.po_m, new_key_button.input, new_key_button.sub_track_idx, new_key_button.id)
   .set_anchors_preset (Control.PRESET_TOP_LEFT)
   .add_child (new_key_button)
   (new_key_button)
   key_selected in _get_keys_selected ():
    _is_same_keys (new_key_button, key_selected):
     (new_key_button, True)
 ()


 _update_graph_default_height ():
 c_a: = get_current_animation ()
 ! c_a:
  
 min_value = 10000.0
 max_value = -10000.0
 k_cont in graph_keys_container.get_children ():
  k_cont.is_queued_for_deletion ():
   
  key_hud in k_cont.get_children ():
   key_hud.is_queued_for_deletion ():
    
   key_hud.key_value is float:
    key_val = key_hud.key_value
    ! is_equal_approx (c_a.get_track_modulo (key_hud.po_m, key_hud.input, key_hud.sub_track_idx), 0.0):
     = c_a.get_track_value (key_hud.po_m, key_hud.input, key_hud.sub_track_idx, _get_key_time (key_hud))
    key_in = _get_key_in (key_hud).y + key_val
    key_out = _get_key_out (key_hud).y + key_val
    key_hud.input is InputColorData:
     *= 255
     *= 255
     *= 255
    key_val < min_value:
     = key_val
    key_val > max_value:
     = key_val
    _is_key_handle_in_visible (key_hud):
     key_in < min_value:
      = key_in
     key_in > max_value:
      = key_in
    _is_key_handle_out_visible (key_hud):
     key_out < min_value:
      = key_out
     key_out > max_value:
      = key_out
 min_value > max_value:
  = -1
  = 1
 is_equal_approx (min_value, max_value):
  += -1
  += 1
 = max ((max_value - min_value) * 1.1, 0.001)
 mid_value: float = (max_value + min_value) * 0.5
 = graph_keys_container.size.y * 0.5 + (mid_value / default_height) * graph_keys_container.size.y
 *= get_zoom ()
 ()

 _on_tree_selection_updated (old_selected_items):
 k in old_selected_items:
  m = k.get_metadata (0)
  ! m is KeyCont:
   
  .track_selected = False
 k in tree.get_selected_items ():
  m = k.get_metadata (0)
  ! m is KeyCont:
   
  .track_selected = True

 updating_tree:
  






 po_m_selected: = _get_po_m_from_tree_selected_by_object ()
 updated: = False
 k in old_selected_items:
  m = k.get_metadata (0)
  ! m is KeyCont:
   
  m.po_m and ! po_m_selected.has (m.po_m):
   m.po_m.selected:
    m.po_m is PixelOverNodeManager:
     .po_m.request_selection (False, False)
     = True
 po_m in po_m_selected:
  ! po_m.selected:
   po_m is PixelOverShaderManager:
    .shader_selected (po_m)
    = True
   po_m is PixelOverNodeManager:
    .request_selection (True, False)
    = True




















 ! updated:
  = True


 _on_tree_nothing_selected ():
 Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  ()

 _log_keys_property (action: String, data: Array [Dictionary], callable: Callable, animation_callable: = True):
 data.is_empty ():
  
 .create_action (action, POUndoRedo.MERGE_ENDS)
 animation_callable:
  .add_do_method (_set_keys_property.bind (callable, data, True))
  .add_undo_method (_set_keys_property.bind (callable, data, False))
 :
  .add_do_method (callable.bind (data, True))
  .add_undo_method (callable.bind (data, False))
 .emit ()


 _set_keys_property (callable: Callable, data: Array [Dictionary], is_do: bool):
 keys: = _get_all_unique_keys () if _is_graph_view () else []
 key_data in data:
  .call (key_data.get ('po_m'), key_data.get ('input'), key_data.get ('sub_track_idx'), key_data.get ('id'), key_data.get ('new_value') if is_do else key_data.get ('old_value'))
  _is_graph_view ():
   k in keys:
    k.po_m == key_data.get ('po_m') and k.input == key_data.get ('input') and k.sub_track_idx == key_data.get ('sub_track_idx'):
     (k.get_parent ())
     
 = True
 = True

 _log_track_property (action: String, k_cont: KeyCont, callable: Callable, new_value: Variant, old_value: Variant):
 data: = _get_key_cont_data (k_cont)
 ['action'] = action
 .create_action (action, POUndoRedo.MERGE_CUSTOM, False, data)
 .add_do_method (_set_track_property.bind (callable, k_cont.po_m, k_cont.input, k_cont.sub_track_idx, new_value))
 .add_undo_method (_set_track_property.bind (callable, k_cont.po_m, k_cont.input, k_cont.sub_track_idx, old_value))
 .emit ()

 _set_track_property (callable: Callable, po_m, input: InputData, sub_track_idx: int, value: Variant):
 .call (po_m, input, sub_track_idx, value)
 = True
 = True

 _on_input_track_step_value_changed (value):
 c_a: = get_current_animation ()
 c_a and input_track_step.visible:
  k_cont in get_deepest_key_conts_from_tree_selected ():
   ('set track step', k_cont, c_a.set_track_step, value, c_a.get_track_step (k_cont.po_m, k_cont.input, k_cont.sub_track_idx))

 _on_input_key_handle_mode_value_changed (value: Variant) -> void:
 c_a: = get_current_animation ()

 _on_input_key_in_value_changed (value):
 c_a: = get_current_animation ()
 c_a:
  res: Array [Dictionary] = []
  k in _get_keys_selected ():
   data: = _get_key_hud_data (k)
   ['old_value'] = _get_key_in (k)
   ['new_value'] = value
   .push_back (data)
  ('set keys handle in', res, c_a.set_key_handle_in)

 _on_input_key_out_value_changed (value):
 c_a: = get_current_animation ()
 c_a:
  res: Array [Dictionary] = []
  k in _get_keys_selected ():
   data: = _get_key_hud_data (k)
   ['old_value'] = _get_key_out (k)
   ['new_value'] = value
   .push_back (data)
  ('set keys handle out', res, c_a.set_key_handle_out)

 _on_input_key_transition_value_changed (value):
 c_a: = get_current_animation ()
 c_a:
  res: Array [Dictionary] = []
  k in _get_keys_selected ():
   data: = _get_key_hud_data (k)
   ['old_value'] = _get_key_transition (k)
   ['new_value'] = value
   .push_back (data)
  ('set keys transition', res, c_a.set_key_transition)

 _on_input_key_easing_value_changed (value):
 c_a: = get_current_animation ()
 c_a:
  res: Array [Dictionary] = []
  k in _get_keys_selected ():
   data: = _get_key_hud_data (k)
   ['old_value'] = _get_key_easing (k)
   ['new_value'] = value
   .push_back (data)
  ('set keys easing', res, c_a.set_key_easing)

 _add_track (c_a: PixelOverAnimation, po_manager, input: InputData, sub_track_idx: int, from_track_manager_data: Dictionary = {}, from_po_animation: PixelOverAnimation = None):
 ! c_a:
  
 .add_track (po_manager, input, sub_track_idx, from_track_manager_data, from_po_animation)
 = True
 = True
 = True

 _remove_track (c_a: PixelOverAnimation, po_manager, input: InputData, sub_track_idx: int, really_delete: = False):
 ! c_a:
  
 .remove_track (po_manager, input, sub_track_idx, really_delete)
 = True
 = True
 = True

 _set_track_default_value (c_a: PixelOverAnimation, po_manager, input: InputData, sub_track_idx: int, value: Variant):
 ! c_a:
  
 .set_track_default_value (po_manager, input, sub_track_idx, value)
 = True

 _add_key_from_obj (key_param: PixelOverAnimation.KeyParameter) -> bool:
 ! key_param.po_animation:
  -1
 succeed: = key_param.po_animation.add_key_from_params (key_param)
 succeed:
  = True
 = True
 succeed

 _add_key (c_a: PixelOverAnimation, po_manager, input: InputData, sub_track_idx: = -1, pos: = animation_position, value = None) -> bool:
 key_param: = c_a.get_new_key_parameter (po_manager, input, sub_track_idx, pos)
 .value = value
 _add_key_from_obj (key_param)

 _remove_key (key_parameter: PixelOverAnimation.KeyParameter):
 key_parameter.po_animation:
  .po_animation.remove_key (key_parameter.po_manager, key_parameter.input, key_parameter.sub_track_idx, key_parameter.time)
  = True
  = True

 _on_tree_empty_rmb (_position):
 ()

 _get_stepified_position (pos: Vector2):
 .x = Global.stepify_custom (pos.x, get_h_step () * _get_h_ratio (), Global.STEPTYPE.rounding)
 _is_graph_view ():
  .y = Global.stepify_custom (pos.y - height_offset, get_v_step () * _get_v_ratio (), Global.STEPTYPE.rounding) + height_offset
 pos

 _update_selection ():
 mouse_pos = _get_stepified_position (rect_selection.get_parent ().get_local_mouse_position ())
 .update_selection (mouse_pos)
 rect: Rect2 = rect_selection.get_selection_rect ()
 rect_selection.mode == rect_selection.Mode.SELECTING:
  k in _get_all_keys ():
   k.is_visible_in_tree ():
    i in 3 if _is_graph_view () else [2]:
     .set_to_be_selected (rect.has_point (k.get_global_pos (i)), i)
 ()

 _apply_selection ():
 rect_selection.mode == rect_selection.Mode.SELECTING:
  k in _get_all_keys ():
   i in 3 if _is_graph_view () else [2]:
    k.is_to_be_selected (i):
     (k, True, i)
  keys_count = _get_keys_selected ().size ()
  .grabber_h = keys_count > 0
  .grabber_v = keys_count > 0 and _is_graph_view ()
  .move_v = _is_graph_view ()
  .mode = rect_selection.Mode.HIDDEN if keys_count == 0 else rect_selection.Mode.SELECTED
  rect_selection.size.x < 16 or rect_selection.size.y < 16 or ! Settings.animation_key_advanced_selection.get_value ():
   .mode = rect_selection.Mode.HIDDEN

 _get_active_objects_tracks (selected_tracks_po_m: Array) -> Array:
 c_a: PixelOverAnimation = get_current_animation ()
 tracks: Array = c_a.tracks_ordered
 objects_selected_filtered = main.get_po_objects_selected ().filter (func (po_m): return True if (po_m is PixelOverNodeManager and po_m.animatable) or po_m in tracks else False)
 po_node_selected_filtered = main.selected_po_node_managers.filter (func (po_m): return True if (po_m is PixelOverNodeManager and po_m.animatable) or po_m in tracks else False)
 selected_tracks_po_m_filtered = selected_tracks_po_m.filter (func (po_m): return po_m in objects_selected_filtered)
 Settings.animation_only_selected.get_value ():
  ! selected_tracks_po_m_filtered.is_empty ():
   = selected_tracks_po_m_filtered
  ! po_node_selected_filtered.is_empty () and ! objects_selected_filtered.is_empty ():
   = objects_selected_filtered
 tracks.filter (func (po_m): return False if po_m is PixelOverNodeManager and po_m.deleted else True)

 _get_key_conts_from_tree_selected () -> Array:
 tree.get_selected_items_metadata ().filter (func (e): return e is KeyCont)

 _get_po_m_from_key_conts (key_conts: Array) -> Array:
 res: = []
 k in key_conts.size ():
  kc = key_conts [k]
  kc is KeyCont and kc.po_m != None and res.find (kc.po_m) == -1:
   .push_back (kc.po_m)
 res

 _is_rec () -> bool:
 Settings.animation_auto_add_key.get_value ()

 _on_button_add_track_pressed ():
 .show_add_track_dialog ()


 _po_m_with_transform_changed (_v = None, input = None, po_m = None):





 input and input.is_editing:
  
 ! po_m:
  
 ! get_current_animation ():
  
 input is InputObjectData:

  
 input and get_current_animation ().is_track_modify_input (po_m, input):

  
 ! playing:
  .po_global.defer_call_unique (get_current_animation (), 'update_trail', animation_position)
 get_current_animation ()._need_global_transform (po_m):
  ! po_m.input_particle_static.get_value ():

   .particles_manager = None

 ()._check_update_global_transforms (po_m, input)


 _on_rewind_button_pressed ():
 (0)


 _on_rescale_button_pressed ():
 get_current_animation ():
  dialog = preload ('res://scene/editor/dialog/rescale_dialog.tscn').instantiate ()
  .add_dialog (dialog)
  .call_deferred ('init', get_current_animation ())
  .apply_rescale.connect (_on_apply_rescale.bind (get_current_animation ()))

 _on_apply_rescale (value: float, animation: PixelOverAnimation):
 old_length: float = animation.input_length.get_value ()
 is_equal_approx (old_length, value):
  
 .input_length.request_set_value (value)
 keys_time: Array [Dictionary] = []
 keys_handle_in: Array [Dictionary] = []
 keys_handle_out: Array [Dictionary] = []
 po_m in animation.get_all_po_m ():
  input in animation.get_all_inputs (po_m):
   sub_track_idx in input.get_sub_indexes (-1):
    keys_count: = animation.get_key_count (po_m, input, sub_track_idx)
    key_idx in range (keys_count) if old_length > value else range (keys_count - 1, -1, -1):
     key_id: = animation.get_key_id (po_m, input, sub_track_idx, key_idx)
     old_key_time: = animation.get_key_time (po_m, input, sub_track_idx, key_id)
     data: = {'po_animation': animation, 'po_m': po_m, 'input': input, 'sub_track_idx': sub_track_idx, 'id': key_id}
     ['action'] = 'set key time'

     ['new_value'] = old_key_time * value / old_length
     ['old_value'] = old_key_time
     .push_back (data)

     = {'po_animation': animation, 'po_m': po_m, 'input': input, 'sub_track_idx': sub_track_idx, 'id': key_id}
     ['action'] = 'set key handle in'
     old_key_handle_in: = animation.get_key_handle_in (po_m, input, sub_track_idx, key_id)
     old_key_handle_in != Vector2.ZERO:
      new_key_handle_in: = old_key_handle_in
      .x = new_key_handle_in.x * value / old_length
      ['new_value'] = new_key_handle_in
      ['old_value'] = old_key_handle_in
      .push_back (data)

     = {'po_animation': animation, 'po_m': po_m, 'input': input, 'sub_track_idx': sub_track_idx, 'id': key_id}
     ['action'] = 'set key handle out'
     old_key_handle_out: = animation.get_key_handle_out (po_m, input, sub_track_idx, key_id)
     old_key_handle_out != Vector2.ZERO:
      new_key_handle_out: = old_key_handle_out
      .x = new_key_handle_out.x * value / old_length
      ['new_value'] = new_key_handle_out
      ['old_value'] = old_key_handle_out
      .push_back (data)

 ('set keys time', keys_time, _set_keys_time, False)
 ('set keys handle in', keys_handle_in, animation.set_key_handle_in)
 ('set keys handle out', keys_handle_out, animation.set_key_handle_out)
 .input_zoom.set_value (animation.input_zoom.get_value () * old_length / value)
 animation == get_current_animation ():
  .set_value (animation_position * value / old_length)


 _on_button_unit_pressed ():
 ()

 _update_unit ():
 unit = Settings.animation_unit.get_value ()
 fps = Settings.animation_fps.get_value ()
 get_current_animation ():
  = get_current_animation ().input_unit.get_value ()
  = get_current_animation ().input_fps.get_value ()
 unit == DbAnimation.Unit.FRAME:
  .hud_step = 1.0
  .hud_value_factor = fps
 :
  .hud_step = 0.0
  .hud_value_factor = 1.0
 = True
 = True

 _notification (what):
 what == NOTIFICATION_TRANSLATION_CHANGED:
  ()


 _on_search_track_text_changed (_new_text):
 = True


 _on_tree_drop_tree_item (items, to_item, position):
 c_a = get_current_animation ()
 ! c_a:
  
 key_conts = tree.get_items_metadata (items)
 to_key_cont = tree.get_items_metadata ([to_item]).front ()
 po_ms: = []
 k in key_conts:
  ! k.po_m:
   
  .push_back (k.po_m)
  .tracks_ordered.erase (k.po_m)
 position == -1:
  = 0
 k in po_ms:
  idx = c_a.tracks_ordered.rfind (to_key_cont.po_m) + position
  idx == -1:
   = 0
  idx > c_a.tracks_ordered.size ():
   = c_a.tracks_ordered.size ()
  .tracks_ordered.insert (idx, k)
 = True


 _on_button_open_animations_pressed () -> void:
 get_current_animation ():
  ().request_selection (True, True)


 _on_button_previous_animation_pressed () -> void:
 (-1)

 _on_button_next_animation_pressed () -> void:
 (1)

 _switch_animation (offset: int):
 main:
  anims: = main.get_all_animations ()
  anims.is_empty ():
   
  index: = anims.find (get_current_animation ())
  = posmod (index + offset, anims.size ())
  [index].input_object_visible.request_set_value (True)

 _on_next_key_button_pressed () -> void:
 (True)


 _on_previous_key_button_pressed () -> void:
 (False)

 _set_pos_to_previous_next_key_time (next: bool) -> void:
 c_a: = get_current_animation ()
 ! c_a:
  
 min_next_time: float = animation_position
 k_cont in get_deepest_key_conts_from_tree_selected ():
  time: = c_a.find_next_key_time (k_cont.po_m, k_cont.input, k_cont.sub_track_idx, animation_position, False) if next else c_a.find_previous_key_time (k_cont.po_m, k_cont.input, k_cont.sub_track_idx, animation_position, False)
  is_equal_approx (time, animation_position):
   
  ((time < min_next_time and next) or (time > min_next_time and ! next)) or is_equal_approx (min_next_time, animation_position):
   = time
 ! is_equal_approx (min_next_time, animation_position):
  (min_next_time)

 _on_button_reset_zoom_toggled (toggled_on: bool) -> void:
 ! get_current_animation ():
  
 toggled_on and is_equal_approx (get_current_animation ().input_zoom.get_value (), 1.0):
  button_reset_zoom.set_pressed_no_signal (False)
 ! toggled_on and ! is_equal_approx (get_current_animation ().input_zoom.get_value (), 1.0):
  ().input_zoom.set_value (1)


 _on_timeline_resized () -> void:
 = True

 _is_graph_view () -> bool:
 % input_view.get_value () == 1

 _on_input_view_value_changed (value: Variant) -> void:
 panel_recenter.visible = _is_graph_view ()
 .visible = ! _is_graph_view ()
 .visible = _is_graph_view ()
 .mouse_filter = MOUSE_FILTER_IGNORE if _is_graph_view () else MOUSE_FILTER_PASS
 = True
 .mode = rect_selection.Mode.HIDDEN


 _on_graph_v_ruler_gui_input (event: InputEvent) -> void:
 (event, graph_keys_container, True, True)


 _on_graph_keys_container_resized () -> void:
 = True
 ()

 _on_advanced_selection_rect_selection_transform (grabber: Grabber) -> void:
 offset: = Vector2.ZERO
 new_rect: = Rect2 (rect_selection.current_rect.position, rect_selection.size)
 grabber in rect_selection.grabbers_pos:
  = rect_selection.current_rect.position - rect_selection.start_rect.position
  .position = _get_stepified_position (rect_selection.current_rect.position)
  .end = rect_selection.start_rect.end
 grabber in rect_selection.grabbers_size:
  = rect_selection.current_rect.end - rect_selection.start_rect.end
  .end = _get_stepified_position (rect_selection.current_rect.end)
 :
  = rect_selection.current_rect.position - rect_selection.start_rect.position
  .position = _get_stepified_position (rect_selection.current_rect.position)
 .set_rect (new_rect)
 grabber == None or grabber in rect_selection.grabbers_h:
  (offset.x, grabber)
 _is_graph_view ():
  grabber == None or grabber in rect_selection.grabbers_v:
   (offset.y, grabber)
  (offset, grabber)

 _on_advanced_selection_rect_selection_end_transform (grabber: Variant) -> void:
 ()
 _is_graph_view ():
  ()
 .create_action ('Set animation selection', POUndoRedo.MERGE_ENDS)
 .add_do_method (rect_selection.set_rect.bind (rect_selection.get_rect ()))
 .add_undo_method (rect_selection.set_rect.bind (rect_selection.start_rect))
 .emit ()

 _on_advanced_selection_rect_selection_start_transform (grabber: Variant) -> void:
 k in _get_keys_selected ():
  [k] = k.get_pos (KeyHud.Handle.IN)
  [k] = k.get_pos (KeyHud.Handle.OUT)


 _on_advanced_selection_rect_right_clicked () -> void:
 (True)


 _on_button_recenter_pressed () -> void:
 = True
 ()

 move_temp: = {}

 _rect_selection_flip (horizontaly: bool, verticaly: bool):
 = {}
 k in _get_keys_selected ():
  [k] = k.get_pos (KeyHud.Handle.IN)
  [k] = k.get_pos (KeyHud.Handle.OUT)
 selected: = _get_keys_selected ()
 selected.is_empty ():
  False
 c_a: = get_current_animation ()
 ! c_a:
  False
 rect_center: Vector2 = rect_selection.get_rect ().position + rect_selection.get_rect ().size / 2
 keys_time: Array [Dictionary] = []
 deferred_keys_time: Array [Dictionary] = []
 keys_value: Array [Dictionary] = []
 keys_handle_in: Array [Dictionary] = []
 keys_handle_out: Array [Dictionary] = []
 key in selected:
  pos_flipped = 2 * rect_center - key.position
  key_data: Dictionary = _get_key_hud_data (key)
  key.is_selected (KeyHud.Handle.NONE):
   horizontaly:
    new_time = max (0, _get_time_from_position (pos_flipped.x))
    target_id: = c_a.find_key (key.po_m, key.input, key.sub_track_idx, new_time)
    _is_id_selected (key.po_m, key.input, key.sub_track_idx, target_id):

     ['new_value'] = new_time + 1e-05
     ['old_value'] = key.key_time + 1e-05
     .push_back (key_data)




    :
     ['new_value'] = new_time
     ['old_value'] = key.key_time
     .push_back (key_data)
   verticaly:
    new_value: float = _get_value_from_position (pos_flipped.y, True, key.input)
    = _get_key_hud_data (key)
    ['new_value'] = new_value
    ['old_value'] = _get_key_value (key)
    .push_back (key_data)
  key.is_selected (KeyHud.Handle.IN):
   pos = key_handle_in_starting_pos.get (key, Vector2.ZERO)
   = 2 * rect_center - pos
   final_pos = pos
   horizontaly:
    .x = pos_flipped.x
   verticaly:
    .y = pos_flipped.y
   new_pos: = _get_key_handle_in_from_position (key, final_pos)
   old_pos: = _get_key_in (key)
   ! new_pos.is_equal_approx (old_pos):
    = _get_key_hud_data (key)
    ['new_value'] = new_pos
    ['old_value'] = old_pos
    .push_back (key_data)
  key.is_selected (KeyHud.Handle.OUT):
   pos = key_handle_out_starting_pos.get (key, Vector2.ZERO)
   = 2 * rect_center - pos
   final_pos = pos
   horizontaly:
    .x = pos_flipped.x
   verticaly:
    .y = pos_flipped.y
   new_pos: = _get_key_handle_out_from_position (key, final_pos)
   old_pos: = _get_key_out (key)
   ! new_pos.is_equal_approx (old_pos):
    = _get_key_hud_data (key)
    ['new_value'] = new_pos
    ['old_value'] = old_pos
    .push_back (key_data)


 ('set keys time', keys_time, _set_keys_time, False)
 ('set keys value', keys_value, _set_keys_value, False)
 ('set keys handle in', keys_handle_in, c_a.set_key_handle_in)
 ('set keys handle out', keys_handle_out, c_a.set_key_handle_out)