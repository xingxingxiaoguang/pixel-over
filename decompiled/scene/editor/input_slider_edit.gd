extends EditorInput

 EditorInputSliderEdit

 is_editing () -> bool:
 input is SliderEdit:
  input.is_editing
 False




 _metadata_updated ():
 ._metadata_updated ()
 input is SliderEdit:
  input_data:
   input_data is InputNumberData or input_data is InputVec2Data or input_data is InputVec3Data:
    sub_idx == -1 or input_data is InputNumberData:
     .min_value = input_data.min_value
     .max_value = input_data.max_value
    :
     sub_idx:
      :
       .min_value = input_data.min_values.x
       .max_value = input_data.max_values.x
      :
       .min_value = input_data.min_values.y
       .max_value = input_data.max_values.y
      :
       input_data is InputVec3Data:
        .min_value = input_data.min_values.z
        .max_value = input_data.max_values.z
    .step = input_data.step
    .hud_step = input_data.hud_step
    .hud_value_factor = input_data.hud_value_factor
    .hud_value_formater = input_data.hud_value_formater
    .allow_greater = input_data.allow_greater
    .allow_lower = input_data.allow_lower
    .suffix = input_data.suffix
    .with_slider = input_data.with_slider
   input_data is InputColorData:
    .min_value = 0
    .max_value = 1
    .step = 0
    .hud_step = 1
    .hud_value_factor = 255
    .allow_greater = False
    .allow_lower = False
    .with_slider = True
   .set_default ()
   .set_disable_input (input_data.disabled or input_data.external_edit)
  :
   .set_disable_input (True)

 _ready ():
 ._ready ()
 input is SliderEdit:
  .connect ('grabber_focus_entered', Callable (self, '_input_focus_entered'))
  .connect ('grabber_focus_exited', Callable (self, '_input_focus_exited'))
  .connect ('edited', Callable (self, 'resync'))


 _sync_input ():
 ._sync_input ()
 input is SliderEdit:
  input_data:
   .set_value (input_data.get_value (sub_idx))


 _on_slider_line_edit_value_changed (new_value):
 input_data:
  (input_data.format_new_value_sub_idx (new_value, sub_idx))