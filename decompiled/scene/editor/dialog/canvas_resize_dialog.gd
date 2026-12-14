extends TemplateInputsDialog

 input_canvas_new_position = InputVec2Data.new ('canvas_new_position', 'db_canvas')
 input_canvas_new_size = InputVec2Data.new ('canvas_new_size', 'db_canvas')
 input_canvas_new_offset_preset = InputSelectData.new ('canvas_new_offset_preset', 'db_canvas')
 input_canvas_new_offset = InputVec2Data.new ('canvas_new_offset', 'db_canvas')

 new_rect: Rect2

 _init ():
 .push_back (input_canvas_new_position)
 .push_back (input_canvas_new_size)
 .push_back (input_canvas_new_offset_preset)
 .push_back (input_canvas_new_offset)

 i in inputs:
  i == input_canvas_new_position:
   
  i and ! i.is_connected ('value_changed', Callable (self, '_input_value_changed')):
   .connect ('value_changed', Callable (self, '_input_value_changed').bind (i))

 _on_button_ok_pressed ():
 ._on_button_ok_pressed ()

 _input_value_changed (new_value, input):
 input != input_canvas_new_offset:
  valid: = input_canvas_new_offset_preset.get_value () is Vector2
  valid:
   .set_value_no_signal (input_canvas_new_offset_preset.get_value () * input_canvas_new_size.get_value ())
  .visible = ! valid

 ! input_canvas_new_offset.default_value:
  
 new_pos = input_canvas_new_offset.default_value - input_canvas_new_offset.get_value ()
 = Rect2 (new_pos, input_canvas_new_size.get_value ())
 .set_value (new_pos)