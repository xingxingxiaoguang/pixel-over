extends EditorInput


 EditorInputTripleSliderEdit

 var slider_edit_x: SliderEdit = right_cont.get_node ('cont/input_container/sliderx_container/slider_line_editx')

 var slider_edit_y: SliderEdit = right_cont.get_node ('cont/input_container/slidery_container/slider_line_edity')

 var slider_edit_z: SliderEdit = right_cont.get_node ('cont/input_container/sliderz_container/slider_line_editz')

 var slider_edits: = [slider_edit_x, slider_edit_y, slider_edit_z]

 is_editing () -> bool:
 slider_edits:
  i in slider_edits:
   i.is_editing:
    True
 False

 _ready ():
 Settings.interface_input_per_axis_animation_button.get_value ():
  = [% button_add_key_x, % button_add_key_y, % button_add_key_z]
  button_add_key_x.pressed.connect (_on_button_add_key_pressed.bind (0))
  button_add_key_y.pressed.connect (_on_button_add_key_pressed.bind (1))
  button_add_key_z.pressed.connect (_on_button_add_key_pressed.bind (2))
 Settings.interface_input_per_axis_reset_button.get_value ():
  = [% button_reset_x, % button_reset_y, % button_reset_z]
  button_reset_x.pressed.connect (_on_button_reset_pressed.bind (0))
  button_reset_y.pressed.connect (_on_button_reset_pressed.bind (1))
  button_reset_z.pressed.connect (_on_button_reset_pressed.bind (2))
 = [% button_lock_x, % button_lock_y, % button_lock_z]
 button_lock_x.toggled.connect (_on_button_lock_toggled.bind (0))
 button_lock_y.toggled.connect (_on_button_lock_toggled.bind (1))
 button_lock_z.toggled.connect (_on_button_lock_toggled.bind (2))
 ._ready ()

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
 input_data.hud_value_formater.call (Vector3 (value, slider_edit_y.value, slider_edit_z.value)).x

 _value_formater_y (value: float):
 ! input_data:
  value
 ! input_data.hud_value_formater or ! input_data.hud_value_formater.is_valid ():
  value
 input_data.hud_value_formater.call (Vector3 (slider_edit_x.value, value, slider_edit_z.value)).y

 _value_formater_z (value: float):
 ! input_data:
  value
 ! input_data.hud_value_formater or ! input_data.hud_value_formater.is_valid ():
  value
 input_data.hud_value_formater.call (Vector3 (slider_edit_x.value, slider_edit_y.value, value)).z

 _value_deformater_x (value: float):
 ! input_data:
  value
 ! input_data.hud_value_deformater or ! input_data.hud_value_deformater.is_valid ():
  value
 input_data.hud_value_deformater.call (Vector3 (value, _value_formater_y (slider_edit_y.value), _value_formater_z (slider_edit_z.value))).x

 _value_deformater_y (value: float):
 ! input_data:
  value
 ! input_data.hud_value_deformater or ! input_data.hud_value_deformater.is_valid ():
  value
 input_data.hud_value_deformater.call (Vector3 (_value_formater_x (slider_edit_x.value), value, _value_formater_z (slider_edit_z.value))).y

 _value_deformater_z (value: float):
 ! input_data:
  value
 ! input_data.hud_value_deformater or ! input_data.hud_value_deformater.is_valid ():
  value
 input_data.hud_value_deformater.call (Vector3 (_value_formater_x (slider_edit_x.value), _value_formater_y (slider_edit_y.value), value)).y

 _metadata_updated ():
 ._metadata_updated ()
 input_data and slider_edits:
  i in slider_edits:

   .min_value = input_data.min_values.x if i == slider_edit_x else (input_data.min_values.y if i == slider_edit_y else input_data.min_values.z)
   .max_value = input_data.max_values.x if i == slider_edit_x else (input_data.max_values.y if i == slider_edit_y else input_data.max_values.z)
   .step = input_data.step
   input_data.hud_value_formater:
    i == slider_edit_x:
     .hud_value_formater = _value_formater_x
    i == slider_edit_y:
     .hud_value_formater = _value_formater_y
    i == slider_edit_z:
     .hud_value_formater = _value_formater_z
   input_data.hud_value_deformater:
    i == slider_edit_x:
     .hud_value_deformater = _value_deformater_x
    i == slider_edit_y:
     .hud_value_deformater = _value_deformater_y
    i == slider_edit_z:
     .hud_value_deformater = _value_deformater_z
   .hud_value_factor = input_data.hud_value_factors.x if i == slider_edit_x else (input_data.hud_value_factors.y if i == slider_edit_y else input_data.hud_value_factors.z)
   .hud_step = input_data.hud_steps.x if i == slider_edit_x else (input_data.hud_steps.y if i == slider_edit_y else input_data.hud_steps.z)
   .allow_greater = input_data.allow_greater
   .allow_lower = input_data.allow_lower
   .suffix = input_data.suffix_x if i == slider_edit_x else (input_data.suffix_y if i == slider_edit_y else input_data.suffix_z)
   .with_slider = input_data.with_slider
   .set_default ()
   .set_disable_input (input_data.disabled or input_data.external_edit)
 _sync_input ():
 ._sync_input ()
 slider_edit_x:
  input_data and _get_value () is Vector3:
   .set_value (_get_value ().x)
   .set_value (_get_value ().y)
   .set_value (_get_value ().z)


 _on_slider_line_editx_value_changed (new_value):
 input_data:
  (Vector3 (new_value, _get_value ().y, _get_value ().z))

 _on_slider_line_edity_value_changed (new_value):
 input_data:
  (Vector3 (_get_value ().x, new_value, _get_value ().z))

 _on_slider_line_editz_value_changed (new_value):
 input_data:
  (Vector3 (_get_value ().x, _get_value ().y, new_value))