extends InputCurveData

 InputGradientData


 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 load ('res://scene/editor/input_gradient.tscn')


 get_gradient () -> Gradient:
 ! value is ColorsInterpolator or value.get_point_count () < 1:
  None
 grad: = Gradient.new ()
 offsets: = PackedFloat32Array ()
 colors: = PackedColorArray ()
 k in value.get_point_count ():
  .push_back (value.get_point_position (k))
  .push_back (value.get_point_value (k))
 .offsets = offsets
 .colors = colors
 grad

 is_values_equal_approx (v1, v2) -> bool:
 res: bool = super.is_values_equal_approx (v1, v2)
 ! res:
  v1 is ColorsInterpolator and v2 is ColorsInterpolator:
   = v1 == v2
 res



 _init (new_id: String = '', from_db = None):
 (new_id, from_db)
 

 _generate_texture ():
 ! input_curve_width:
  
 img: Image = Image.create_empty (input_curve_width.value, 1, False, Image.FORMAT_RGBA8)
 .set_step (100.0 / input_curve_width.value)
 value:
  k in img.get_width ():
   .set_pixel (k, 0, value.sample (float (k) / img.get_width ()))
 tex = ImageTexture.create_from_image (img)
 = tex

 _fix_new_value (new_value):
 new_value is ColorsInterpolator:
  new_value
 new_value is Array:
  tmp = ColorsInterpolator.new (new_value)
  tmp
 new_value is Dictionary:
  .set_value_no_signal (new_value.get ('width', 1000))
  ColorsInterpolator.new (new_value.get ('data', []))
 None