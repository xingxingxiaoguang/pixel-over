extends EditorInputCurve

 _init_key_value ():
 = preload ('res://scene/editor/input_color_picker.tscn').instantiate ()
 .set_input_data (InputColorData.new ('gradient_key_color'))



 _on_dropdown_item_pressed (id: int):
 ._on_dropdown_item_pressed (id)
 ! input_data:
  
 id:
  :
   val = ColorsInterpolator.new ()
   .add_point (0, Color.BLACK)
   .add_point (1, Color.WHITE)
   .request_set_value (val)
  :
   _get_value () is ColorsInterpolator:
    .clipboard_set (JSON.stringify ({'width': input_data.input_curve_width.value, 'data': _get_value ().get_for_clipboard ()}))