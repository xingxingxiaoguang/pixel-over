extends InputData

 InputDictionaryData

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:

 load ('res://scene/editor/input.tscn')


 is_values_equal_approx (v1, v2) -> bool:
 = _fix_new_value (v1)
 = _fix_new_value (v2)
 res: bool = super.is_values_equal_approx (v1, v2)
 ! res:
  v1 is Dictionary and v2 is Dictionary:
   = True
   v1.size () != v2.size ():
    False
   k in v1:
    ! super.is_values_equal_approx (v1.get (k, None), v2.get (k, None)):
     False
 res



 _get_a_valid_value ():
 {}

 _init (new_id: String = '', from_db = None):
 (new_id, from_db)
 

 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 new_value is Dictionary:
  new_value