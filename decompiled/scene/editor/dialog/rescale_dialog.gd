extends POWindowDialog

 apply_rescale (new_length)

 var input_rescale: = % input_rescale


 init (animation: PixelOverAnimation):
 .input_data.set_default_value (animation.input_length.get_value ())
 .input_data.hud_value_factor = animation.input_length.hud_value_factor
 .input_data.hud_step = animation.input_length.hud_step
 .input_data.suffix = animation.input_length.suffix

 _ready ():
 ()
 (% button_apply_rescale)

 _on_button_apply_rescale_pressed ():
 ()
 .emit (input_rescale.get_value ())