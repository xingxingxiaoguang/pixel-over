extends InputData

 InputColorData

 var edit_alpha: = True

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 sub_idx != -1:
  load ('res://scene/editor/input_slider_edit.tscn')
 preload ('res://scene/editor/input_color_picker.tscn')

 is_values_equal_approx (v1, v2) -> bool:
 res: bool = super.is_values_equal_approx (v1, v2)
 ! res:
  v1 is Color and v2 is Color:
   = Global.is_color_equal (v1, v2)
 res

 _get_any_val (val: Variant, sub_idx: int = -1) -> Variant:
 ! val is Color:
  = Color.BLACK
 sub_idx:
  :
   val.r
  :
   val.g
  :
   val.b
  :
   val.a
 val if sub_idx == -1 else 0.0

 copy_from (copied_input: InputData, with_metadata: = False):
 with_metadata:
  = copied_input.edit_alpha
 .copy_from (copied_input, with_metadata)

 get_dictionary_data (with_metadata: = False) -> Dictionary:
 data: Dictionary = super.get_dictionary_data (with_metadata)
 with_metadata:
  .edit_alpha = edit_alpha
 data

 set_data_from_dictionary (data: Dictionary):
 data.has ('edit_alpha'):
  = data.edit_alpha
 .set_data_from_dictionary (data)

 format_new_value_sub_idx (new_value: Variant, sub_idx: int) -> Variant:
 sub_idx:
  :
   {'r': new_value}
  :
   {'g': new_value}
  :
   {'b': new_value}
  :
   {'a': new_value}
 new_value

 get_sub_idx_name (sub_idx: int) -> String:
 sub_idx:
  :
   'r'
  :
   'g'
  :
   'b'
  :
   'a'
 ''



 _get_a_valid_value ():
 Color.WHITE

 _init (new_id: String = '', from_db = None):
 = 4
 (new_id, from_db)
 

 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 new_value is Array:
  new_value.size () == 4:
   new_col = Color.BLACK
   idx in new_value.size ():
    v = new_value [idx]
    v is float or v is int:
     idx:
      :
       .r = v
      :
       .g = v
      :
       .b = v
      :
       .a = v
   = new_col
 new_value is Dictionary:
  = Color (new_value.get ('r', value.r), new_value.get ('g', value.g), new_value.get ('b', value.b), new_value.get ('a', value.a))
 new_value is String and new_value.is_valid_html_color ():
  Color (new_value)
 new_value is Color:
  new_value
 :
  None