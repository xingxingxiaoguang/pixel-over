class_name EditorInput extends PanelContainer

 value_changed (value)
 request_switch_tool (new_tool)
 request_focus (input)
 key_visibility_changed ()

 var cont: = get_node ('v_cont/cont')
 var left_cont: = cont.get_node ('left_cont')
 var right_cont: = cont.get_node ('right_cont')
 var label: Label = left_cont.get_node ('label')
 var label_bg: = left_cont.get_node ('panel')
 var alert_text: = $v_cont / cont / left_cont / alert_text
 var button_reset: = left_cont.get_node ('button_reset')
 var buttons_reset: = [button_reset]
 var buttons_lock: = [% button_lock]
 var button_add_key: = right_cont.get_node ('button_add_key')
 var buttons_add_key: = [button_add_key]
 var input
 var icon_text: = left_cont.get_node ('icon_text')
 var menu_button: = $'%menu_button'
 var popup = menu_button.get_popup ()

 var po_m_path: NodePath
 var po_m: = get_node_or_null (po_m_path)

 var input_data: InputData
 var sub_idx: int = -1

 var id: String
 var from_db: String


 var focusable: = True
 var show_label: = True
 var show_reset: = True
 var force_visible: = False
 var minimize_label: = False
 var verticalize: = False

 var switch_tool: = False
 var switched_tool: int


 need_sync_input: = False
 need_update_metadata: = False



 get_project_node ():
 input_data:
  input_data.get_project_node ()
 None

 get_animated_input_data () -> InputData:
 animated_input: = input_data
 animated_input and animated_input.inputs_manager:
  = animated_input.inputs_manager._get_valid_input_for_animation (animated_input)
 animated_input

 set_input_data (new_input_data):

 input_data and input_data != new_input_data and input_data.is_connected ('update', Callable (self, '__sync_input')):
  .disconnect ('update', Callable (self, '__sync_input'))
  .disconnect ('metadata_updated', Callable (self, '__metadata_updated'))
  .disconnect ('value_changed', Callable (self, '_input_data_value_changed'))
 = new_input_data
 ()


 get_value ():
 input_data:
  input_data.get_value ()

 get_id () -> String:
 input_data:
  input_data.id
 id

 take_focus ():
 input:
  .grab_focus ()




 _get_value ():
 input_data:
  input_data.value

 _ready ():
 input == None and right_cont.get_child_count (True) > 0:
  right_cont.get_child (0, True) == button_add_key:
   sep = Control.new ()
   .size_flags_horizontal = SIZE_EXPAND_FILL
   .add_child (sep)
   .move_child (sep, 0)
  = right_cont.get_child (0, True)
 ()
 input != None and input is Control:
  .set_meta ('input', self)
  .connect ('focus_entered', Callable (self, '_input_focus_entered'))
  .connect ('focus_exited', Callable (self, '_input_focus_exited'))

 .connect ('po_theme_changed', Callable (self, '_po_theme_changed'))
 ()
 ()

 _po_theme_changed ():
 label:
  .set ('theme_override_colors/font_color', Settings.theme_color_text.get_value ())
  .modulate = Settings.theme_color_text.get_value ()


 _init_input_data ():
 ! input_data is InputData:
  = None
 id != '' and po_m and ! input_data:
  = po_m.get_input (id)
 input_data:
  ! input_data.is_connected ('update', Callable (self, '__sync_input')):
   .connect ('update', Callable (self, '__sync_input'))
   .connect ('metadata_updated', Callable (self, '__metadata_updated'))
   .connect ('value_changed', Callable (self, '_input_data_value_changed'))
  input_data.id == '' and id != '':
   .value = None
   .init (id, from_db)
   .call_deferred ('resync')
 ()
 ()


 _input_data_value_changed (value):
 input_data:
  .emit (value)

 __sync_input ():
 = True

 __metadata_updated ():
 = True

 _process (delta):
 need_update_metadata:
  ()
  = False
 need_sync_input:
  ()
  = False

 _metadata_updated ():
 input:
  input is LineEdit:
   .focus_mode = FOCUS_ALL if focusable else FOCUS_CLICK
  :
   .focus_mode = FOCUS_ALL if focusable else FOCUS_NONE
 .clip_text = ! minimize_label
 .text_overrun_behavior = TextServer.OVERRUN_NO_TRIMMING if minimize_label else TextServer.OVERRUN_TRIM_ELLIPSIS
 .size_flags_horizontal = SIZE_FILL if minimize_label else SIZE_EXPAND_FILL
 .visible = True
 .columns = 2
 ! focusable and ! show_label and ! show_reset:
  .visible = False
  .columns = 1
 verticalize:
  .columns = 1
 '%button_external_edit'.visible = input_data != None and input_data.external_edit
 label_bg:
  .self_modulate.a = 0 if input_data == None or input_data.disabled else 1
  ()
 input_data:
  = input_data.visible or force_visible
  label:
   .modulate.a = 1 if input_data.show_label and show_label else 0
   TranslationServer.translate (input_data.tooltip) != input_data.tooltip:
    .set_tooltip_text (input_data.tooltip)
   .set_text (input_data.input_name)
  ()
  idx in buttons_lock.size ():
   b = buttons_lock [idx]
   b:
    .disabled = input_data.disabled
    .visible = input_data.lockable
    .set_pressed_no_signal (input_data.get_lock (idx if buttons_lock.size () > 1 else -1))
    .icon = preload ('res://asset/icons/locked_small_pa.png') if b.button_pressed else preload ('res://asset/icons/unlocked_small_pa.png')
  alert_text:
   .visible = input_data.toggle_alert
   .tooltip_text = input_data.alert_tooltip

 _input_focus_entered ():
 focusable and label_bg:
  .modulate.a = 1
 switch_tool:
  .emit (switched_tool)
 ! is_visible_in_tree () or ! focusable:
  
 i = 0
 parent = get_parent ()
 i < 5 and ! parent is ScrollContainer and parent is Control:
  = parent.get_parent ()
  += 1
 parent is ScrollContainer:
  .ensure_control_visible (self)


 _input_focus_exited ():
 menu_button.button_pressed:
  
 label_bg:
  .modulate.a = 0

 has_input_focused () -> bool:
 label_bg:
  label_bg.modulate.a == 1
 False

 has_focus_rec (node: Control) -> bool:
 k in node.get_children ():
  k is Control:
   k.has_focus ():
    True
   has_focus_rec (k):
    True
 False


 requiert_focus ():
 .emit (self)

 _set_value_from_input_log (new_value):
 input_data:
  .is_editing = is_editing ()
  .request_set_value (new_value)
  .requested_set_value_from_interface.emit ()

 _sync_input ():
 input_data:
  .call_deferred ()
  .call_deferred ()

 

 is_editing () -> bool:
 False

 resync ():
 input_data:
  .is_editing = is_editing ()
  .resync ()



 _update_key_button_color ():
 animated_input: InputData = get_animated_input_data ()
 ! animated_input:
  
 idx in buttons_add_key.size ():
  b = buttons_add_key [idx]
  b:
   animated_input.is_animatable ():
    real_idx: int = idx if buttons_add_key.size () > 1 else -1
    .modulate = Global.set_color_rgb (b.modulate, Settings.theme_color_text.get_value () if animated_input.is_value_same_than_animation_value (real_idx) else Settings.theme_color_warning.get_value ())

 _update_key_button ():
 animated_input: InputData = get_animated_input_data ()
 ! animated_input:
  
 idx in buttons_add_key.size ():
  b = buttons_add_key [idx]
  b:
   .disabled = animated_input.disabled
   .visible = animated_input.can_add_animation_key ()
   animated_input.is_animatable ():
    real_idx: int = idx if buttons_add_key.size () > 1 else -1
    animated_input.has_animation_track (real_idx):
     .icon = preload ('res://asset/icons/key_pa.png')
     .tooltip_text = 'add_anim_key'
     .modulate.a = 1.0 if animated_input.has_animation_track_key_at_curr_position (real_idx) else 0.5
    :
     animated_input.is_auto_creating_animation_track ():
      .icon = preload ('res://asset/icons/timer_auto_pa.png')
      .tooltip_text = 'auto_add_anim_track'
      .modulate.a = 1
     :
      .icon = preload ('res://asset/icons/timer_plus_pa.png')
      .tooltip_text = 'add_anim_track'
      .modulate.a = 0.5

   .emit ()

 _update_reset_button ():
 idx in buttons_reset.size ():
  b = buttons_reset [idx]
  real_idx = idx if buttons_reset.size () > 1 else -1
  animated_input: InputData = get_animated_input_data ()
  input_data and b:
   .disabled = input_data.disabled
   .visible = (input_data.should_show_reset (real_idx) or (animated_input and animated_input.should_show_reset (real_idx))) and show_reset

 _on_button_add_key_pressed (sub_idx: = -1):
 input_data:
  animated_input: InputData = get_animated_input_data ()
  animated_input and animated_input.has_animation_track (sub_idx):
   .add_key (sub_idx)
  :
   .add_track (sub_idx)

 _on_button_reset_pressed (sub_idx: = -1):
 input_data:
  .reset.emit (sub_idx)
  sub_idx == -1:
   (input_data.get_default_value (input_data.current_animation == None, sub_idx))
  :
   res: = []
   idx in input_data.get_sub_indexes (-1):
    idx == sub_idx:
     .push_back (input_data.get_default_value (input_data.current_animation == None, sub_idx))
    :
     .push_back (input_data.get_value (idx))
   (res)

 _on_label_gui_input (event):
 event is InputEventMouseButton:
  event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
   input:
    .grab_focus ()
  event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
   input:
    .grab_focus ()
   .popup (Rect2 (get_screen_transform () * get_local_mouse_position (), Vector2.ONE))

 _exit_tree ():
 input_data:
  .is_editing = False


 _on_menu_button_about_to_show ():
 ()


 _init_menu_button ():
 ! popup:
  
 .connect ('id_pressed', Callable (self, '_menu_button_id_pressed'))

 _update_menu_button ():
 ! popup:
  
 .set_item_disabled (1, Global.po_inputs_copied.is_empty ())

 _menu_button_id_pressed (id: int):
 id:
  :

   .po_inputs_copied = [input_data]

  :
   Global.po_inputs_copied.size () == 1:
    i = Global.po_inputs_copied.front ()
    i is InputData and ! input_data.disabled:
     .request_set_value (i.get_value ())
   :
    k in Global.po_inputs_copied:
     k.id == input_data.id and ! input_data.disabled:
      .request_set_value (k.get_value ())


 _on_button_external_edit_pressed ():
 input_data:
  .request_external_edit.emit ()

 _on_button_lock_toggled (toggled_on: bool, sub_idx: = -1) -> void:
 input_data:
  sub_idx == -1:
   .request_set_lock (toggled_on)
   
  res: = []
  idx in input_data.get_sub_indexes (-1):
   idx == sub_idx:
    .push_back (toggled_on)
   :
    .push_back (input_data.get_lock (idx))
  .request_set_lock (res)