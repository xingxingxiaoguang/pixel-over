extends EditorInput


 EditorInputDoubleSliderEdit

 var linearize: bool = False

 var slider_edit_x: SliderEdit = right_cont.get_node ('cont/input_container/sliderx_container/slider_line_editx')

 var slider_edit_y: SliderEdit = right_cont.get_node ('cont/input_container/slidery_container/slider_line_edity')

 var slider_edits: = [slider_edit_x, slider_edit_y]

 is_editing () -> bool:
 slider_edits:
  i in slider_edits:
   i.is_editing:
    True
 False

 _ready ():
 ._ready ()
 input_data and (input_data.linearize or linearize):
  Settings.interface_input_per_axis_animation_button.get_value ():
   = [% button_linear_add_key_x, % button_linear_add_key_y]
   button_linear_add_key_x.pressed.connect (_on_button_add_key_pressed.bind (0))
   button_linear_add_key_y.pressed.connect (_on_button_add_key_pressed.bind (1))
  Settings.interface_input_per_axis_reset_button.get_value ():
   = [% button_linear_reset_x, % button_linear_reset_y]
   button_linear_reset_x.pressed.connect (_on_button_reset_pressed.bind (0))
   button_linear_reset_y.pressed.connect (_on_button_reset_pressed.bind (1))
  = [% button_linear_lock_x, % button_linear_lock_y]
  button_linear_lock_x.toggled.connect (_on_button_lock_toggled.bind (0))
  button_linear_lock_y.toggled.connect (_on_button_lock_toggled.bind (1))
  add_keys_container.visible = False
  resets_container.visible = False
  locks_container.visible = False
 :
  Settings.interface_input_per_axis_animation_button.get_value ():
   = [% button_add_key_x, % button_add_key_y]
   button_add_key_x.pressed.connect (_on_button_add_key_pressed.bind (0))
   button_add_key_y.pressed.connect (_on_button_add_key_pressed.bind (1))
  Settings.interface_input_per_axis_reset_button.get_value ():
   = [% button_reset_x, % button_reset_y]
   button_reset_x.pressed.connect (_on_button_reset_pressed.bind (0))
   button_reset_y.pressed.connect (_on_button_reset_pressed.bind (1))
  = [% button_lock_x, % button_lock_y]
  button_lock_x.toggled.connect (_on_button_lock_toggled.bind (0))
  button_lock_y.toggled.connect (_on_button_lock_toggled.bind (1))
 button_swap.pressed.connect (_on_button_swap_pressed)

 ()
 ()

 set_sliders ():
 slider_edits:
  i in slider_edits:
   .connect ('focus_entered', Callable (self, '_input_focus_entered'))
   .connect ('focus_exited', Callable (self, '_input_focus_exited'))
   .connect ('grabber_focus_entered', Callable (self, '_input_focus_entered'))
   .connect ('grabber_focus_exited', Callable (self, '_input_focus_exited'))
   .connect ('edited', Callable (self, 'resync'))

 _value_formater_x (value: float):
 ! input_data:
  value
 ! input_data.hud_value_formater or ! input_data.hud_value_formater.is_valid ():
  value
 ! slider_edit_y:
  value
 input_data.hud_value_formater.call (Vector2 (value, slider_edit_y.value)).x

 _value_formater_y (value: float):
 ! input_data:
  value
 ! input_data.hud_value_formater or ! input_data.hud_value_formater.is_valid ():
  value
 ! slider_edit_x:
  value
 input_data.hud_value_formater.call (Vector2 (slider_edit_x.value, value)).y

 _value_deformater_x (value: float):
 ! input_data:
  value
 ! input_data.hud_value_deformater or ! input_data.hud_value_deformater.is_valid ():
  value
 ! slider_edit_y:
  value
 input_data.hud_value_deformater.call (Vector2 (value, _value_formater_y (slider_edit_y.value))).x

 _value_deformater_y (value: float):
 ! input_data:
  value
 ! input_data.hud_value_deformater or ! input_data.hud_value_deformater.is_valid ():
  value
 ! slider_edit_x:
  value
 input_data.hud_value_deformater.call (Vector2 (_value_formater_x (slider_edit_x.value), value)).y

 _metadata_updated ():
 ._metadata_updated ()
 ! input_data:
  
 '%input_container'.columns = 2 if input_data.linearize or linearize else 1
 slider_edits:
  i in slider_edits:

   .min_value = input_data.min_values.x if i == slider_edit_x else input_data.min_values.y
   .max_value = input_data.max_values.x if i == slider_edit_x else input_data.max_values.y
   .step = input_data.step
   input_data.hud_value_formater:
    i == slider_edit_x:
     .hud_value_formater = _value_formater_x
    i == slider_edit_y:
     .hud_value_formater = _value_formater_y
   input_data.hud_value_deformater:
    i == slider_edit_x:
     .hud_value_deformater = _value_deformater_x
    i == slider_edit_y:
     .hud_value_deformater = _value_deformater_y
   .hud_value_factor = input_data.hud_value_factors.x if i == slider_edit_x else input_data.hud_value_factors.y
   .hud_step = input_data.hud_steps.x if i == slider_edit_x else input_data.hud_steps.y
   .allow_greater = input_data.allow_greater
   .allow_lower = input_data.allow_lower
   .suffix = input_data.suffix_x if i == slider_edit_x else input_data.suffix_y
   .with_slider = input_data.with_slider
   .set_default ()
   .set_disable_input (input_data.disabled or input_data.external_edit)
  '%label_x'.custom_minimum_size.x = 0
  '%label_y'.custom_minimum_size.x = 0
  '%label_x'.text = input_data.label_x
  '%label_y'.text = input_data.label_y
  '%label_x'.custom_minimum_size.x = max ($'%label_x'.size.x, $'%label_y'.size.x)
  '%label_y'.custom_minimum_size.x = max ($'%label_x'.size.x, $'%label_y'.size.x)
 button_swap.visible = input_data.get ('with_swap') == True
 button_swap.disabled = input_data.disabled or input_data.external_edit

 _sync_input ():
 ._sync_input ()
 slider_edit_x:
  input_data:
   _get_value () != None:
    .set_value (_get_value ().x)
    .set_value (_get_value ().y)



 _on_button_swap_pressed ():
 input_data and input_data.has_method ('swap_values'):
  .is_editing = is_editing ()
  .swap_values ()
  .requested_set_value_from_interface.emit ()

 _on_slider_line_editx_value_changed (new_value):
 input_data:
  ({'x': new_value})

 _on_slider_line_edity_value_changed (new_value):
 input_data:
  ({'y': new_value})