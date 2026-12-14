extends PanelContainer

 Collapse

 var collapse_button: = $collapse_container / button_cont / collapse_button
 var icon_button: = $collapse_container / button_cont / control / icon_button
 var container: = $collapse_container / container
 var button_add_key: = $'%button_add_key'
 var button_reset: = $'%button_reset'
 var menu_button: = $'%menu_button'
 var popup = menu_button.get_popup ()

 var collapse_data: Resource
 var collapsed: = True
 var display_name: = ''
 var show_reset: = True

 tween: Tween
 inputs: = []
 focused: = False

 loaded: = False
 need_sync_input: = False
 need_update_metadata: = False
 animation_has_track: = False

 get_display_name () -> String:
 collapse_data:
  collapse_data.display_name != '':
   collapse_data.display_name
 display_name

 _ready ():
 ! collapse_data is CollapseData:
  = None
 .text = get_display_name ()
 collapse_data:
  ()
 :
  ('reorder')
 ('set_loaded')

 set_loaded ():
 = True

 _init_inputs ():
 k in collapse_data.inputs:
  .metadata_updated.connect (func (): need_update_metadata = True)
  .request_focus.connect (_input_focus)
  .update.connect (func (): need_sync_input = True)
 ()
 ()
 ()
 ()
 .button_pressed = ! collapse_data.collapsed

 _init_menu_button ():
 ! popup:
  
 .connect ('id_pressed', Callable (self, '_menu_button_id_pressed'))

 _update_menu_button ():
 ! popup:
  
 .set_item_disabled (1, Global.po_inputs_copied.is_empty ())

 _menu_button_id_pressed (id: int):
 id:
  :
   .po_inputs_copied = []

   collapse_data:
    .po_inputs_copied = collapse_data.inputs
   :
    k in container.get_children ():
     k is EditorInput and k.input_data:
      .po_inputs_copied.push_back (k.input_data)
  :

   k in Global.po_inputs_copied:
    ! k is InputData:
     
    collapse_data:
     i in collapse_data.inputs:
      k.id == i.id and ! i.disabled and i.visible:
       .request_set_value (k.get_value ())
    :
     c in container.get_children ():
      c is EditorInput and c.input_data and ! c.input_data.disabled and c.input_data.visible and c.input_data.id == k.id:
       .input_data.request_set_value (k.get_value ())

 _metadata_updated ():
 ()
 ()
 ()

 _sync_input ():
 .call_deferred ()
 .call_deferred ()

 _update_reset_button ():
 .visible = False
 ! show_reset:
  
 collapse_data:
  k in collapse_data.inputs:
   k.should_show_reset (-1):
    .visible = True
 :
  k in container.get_children ():
   k is EditorInput and k.input_data and k.input_data.should_show_reset (-1):
    .visible = True

 reorder ():
 tmp: Array = []
 k in get_child_count (False):
  node = get_child (k, False)
  node is Control and node.owner != self:
   .push_back (node)
 node in tmp:
  (node)
  .add_child (node)
 (container)
 ()
 ()
 ()
 .button_pressed = ! collapsed

 get_animated_input_data (input_data: InputData) -> InputData:
 animated_input: = input_data
 animated_input and animated_input.inputs_manager:
  = animated_input.inputs_manager._get_valid_input_for_animation (animated_input)
 animated_input

 _update_key_button_color ():
 .modulate = Global.set_color_rgb (button_add_key.modulate, Settings.theme_color_text.get_value ())
 collapse_data:
  k in collapse_data.inputs:
   animated_input: InputData = get_animated_input_data (k)
   ! animated_input:
    
   animated_input.is_animatable ():
    ! animated_input.is_value_same_than_animation_value (-1):
     .modulate = Global.set_color_rgb (button_add_key.modulate, Settings.theme_color_warning.get_value ())
     

 _update_key_button ():
 .visible = False
 = False
 animation_has_key = False
 is_all_animation_auto = True
 collapse_data:
  k in collapse_data.inputs:
   animated_input: = get_animated_input_data (k)
   animated_input.can_add_animation_key ():
    .visible = True
    (! animation_has_track or ! animation_has_key) and animated_input.has_animation_track ():
     = True
     ! animation_has_key:
      animated_input.has_animation_track_key_at_curr_position (-1):
       = True
    is_all_animation_auto and ! k.is_auto_creating_animation_track ():
     = False
  animation_has_track:
   .icon = preload ('res://asset/icons/key_pa.png')
   .modulate.a = 1.0 if animation_has_key else 0.5
   .tooltip_text = 'add_anim_key'
  :
   is_all_animation_auto:
    .icon = preload ('res://asset/icons/timer_auto_pa.png')
    .tooltip_text = 'auto_add_anim_track'
    .modulate.a = 1
   :
    .icon = preload ('res://asset/icons/timer_plus_pa.png')
    .tooltip_text = 'add_anim_track'
    .modulate.a = 0.5

 :

  k in container.get_children ():
   k is EditorInput and k.button_add_key.visible:
    .visible = True

 get_all_shader_input (node):
 n in node.get_children ():
  n is Control:
   n is EditorInput:
    .push_back (n)
    .connect ('visibility_changed', Callable (self, '_update_visibility'))
    .connect ('focus_entered', Callable (self, '_update_focus'))
    .connect ('focus_exited', Callable (self, '_update_focus'))
    .connect ('request_focus', Callable (self, '_input_focus'))
    .connect ('key_visibility_changed', Callable (self, '_update_key'))
    .connect ('value_changed', Callable (self, '_input_value_update'))
   n.get_child_count () > 0:
    (n)

 _update_focus ():
 n in inputs:
  n.has_input_focused ():
   = True

 _input_focus (input):
 collapse_data:
  collapse_data.collapsed:
   .button_pressed = True
 :
  collapsed:
   .button_pressed = True
 input is InputData:
  k in container.get_children ():
   k.input_data == input:
    (k)
 is_inside_tree ():
  get_tree ().process_frame
  .input.grab_focus ()
  input.input.has_method ('focus_grabber'):
   .input.focus_grabber ()

 _on_button_icon_toggled (button_pressed):
 collapse_button and icon_button:
  collapse_button.button_pressed != button_pressed:
   .button_pressed = button_pressed
  target: float = PI / 2.0 if button_pressed else 0.0
  loaded:
   tween and tween.is_running ():
    .kill ()
   = create_tween ()
   .tween_property (icon_button, 'rotation', target, 0.1)
  :
   .rotation = target

 _on_tool_button_toggled (button_pressed):
 container and collapse_button and icon_button:
  icon_button.button_pressed != button_pressed:
   .button_pressed = button_pressed
  .visible = button_pressed
  collapse_data:
   .collapsed = ! button_pressed
  :
   = ! button_pressed
  ()




  button_pressed and is_visible_in_tree ():
   i = 0
   parent = get_parent ()
   i < 4 and ! parent is ScrollContainer and parent is Control:
    = parent.get_parent ()
    += 1
   parent is ScrollContainer:
    .ensure_control_visible (self)
 _update_inputs_hud ():
 collapse_data:
  k in container.get_children ():
   .queue_free ()
  ! collapse_data.collapsed:
   k in collapse_data.inputs:
    input_hud_packed = k.get_packed_hud_input ()
    input_hud_packed:
     input_hud = input_hud_packed.instantiate ()
     ! input_hud:
      
     .input_data = k
     .add_child (input_hud)
     .connect ('focus_entered', Callable (self, '_update_focus'))
     .connect ('focus_exited', Callable (self, '_update_focus'))

 get_collapse_node (node_path: NodePath) -> Node:
 container.get_node (node_path)

 _update_visibility ():
 v = False
 collapse_data and collapse_data.visible:
  k in collapse_data.inputs:
   k.visible:
    = True
 :
  node in container.get_children ():
   node is EditorInput and node.visible:
    = True
 = v




 _on_button_add_key_pressed ():
 collapse_data:
  animation_has_track:
   .add_key ()
  :
   .add_track ()
 :
  k in container.get_children ():
   k is EditorInput and k.input_data:
    .input_data.add_key ()


 _on_button_reset_pressed ():
 collapse_data:
  .reset ()
 :
  k in container.get_children ():
   k is EditorInput and k.visible:
    ._on_button_reset_pressed ()


 _on_menu_button_about_to_show ():
 ()


 _on_collapse_gui_input (event):
 event is InputEventMouseButton:
  event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
   .popup (Rect2 (get_screen_transform () * event.position, Vector2.ONE))


 _on_collapse_mouse_entered ():
 ! menu_button or ! collapse_data:
  
 .show ()


 _on_collapse_mouse_exited ():
 ! menu_button or ! collapse_data:
  
 .visible = menu_button.button_pressed


 _on_menu_button_toggled (button_pressed):
 ! menu_button or ! collapse_data:
  
 .visible = button_pressed


 _on_separator_pressed ():
 .button_pressed = ! collapse_button.button_pressed

 _process (delta):
 need_update_metadata:
  ()
  = False
 need_sync_input:
  ()
  = False