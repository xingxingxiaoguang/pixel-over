class_name InputCurveData extends InputData

 input_curve_width: = InputNumberData.new ('curve_width')
 input_key_position: = InputNumberData.new ('curve_key_position')

 icon_texture: Texture2D
 var hide_curve_width_input: = False: set = set_hide_curve_width_input
 var curve_default_width: = 1000: set = set_curve_default_width
 var is_manageable: = True
 var can_be_deleted: = False



 var curve_min_value: = -1.0
 var curve_max_value: = 1.0

 set_hide_curve_width_input (value):
 = value
 .visible = ! value

 set_curve_default_width (value):
 = value
 .set_default_value (value)

 copy_from (copied_input: InputData, with_metadata: = False):
 with_metadata:
  = copied_input.hide_curve_width_input
 .copy_from (copied_input, with_metadata)

 get_dictionary_data (with_metadata: = False) -> Dictionary:
 data: Dictionary = super.get_dictionary_data (with_metadata)
 with_metadata:
  .hide_curve_width_input = hide_curve_width_input
 data

 set_data_from_dictionary (data: Dictionary):
 data.has ('hide_curve_width_input'):
  = data.hide_curve_width_input
 .set_data_from_dictionary (data)

 get_fixed_value_for_export (for_project = get_project_node (), v: Variant = None):
 = _fix_new_value (v)
 ! v is PointsInterpolator:
  None
 {'width': input_curve_width.get_value (), 'data': v.get_for_export ()}

 is_values_equal_approx (v1, v2) -> bool:
 res: bool = super.is_values_equal_approx (v1, v2)
 ! res:
  v1 is PointsInterpolator and v2 is PointsInterpolator:
   = v1 == v2
 res

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 load ('res://scene/editor/input_curve.tscn')

 get_texture ():
 icon_texture



 _set_value (new_value) -> bool:
 changed: bool = super._set_value (new_value)
 ()
 changed

 _init (new_id: String = '', from_db = None):
 (new_id, from_db)
 = True
 ()

 _get_a_valid_value ():
 None

 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 new_value is PointsInterpolator:
  new_value
 new_value is Array:
  tmp = PointsInterpolator.new (new_value)
  tmp
 new_value is Dictionary:
  .set_value_no_signal (new_value.get ('width', 1))
  PointsInterpolator.new (new_value.get ('data', []))

 _generate_texture ():
 ! input_curve_width:
  
 ! value:
  
 img: Image = Image.create_empty (input_curve_width.value, input_curve_width.value, False, Image.FORMAT_RGBA8)
 tex: ImageTexture = ImageTexture.create_from_image (img)
 curve_tex: = CurveTexture.new ()
 .width = input_curve_width.value
 curve = Curve.new ()
 .min_value = curve_min_value
 .max_value = curve_max_value
 k in input_curve_width.value:
  pos = float (k) / input_curve_width.value
  .add_point (Vector2 (pos, value.sample (pos)))
 .curve = curve
 = curve_tex