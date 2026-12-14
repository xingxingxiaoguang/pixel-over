extends InputData

 InputArrayData


 deletable: = True

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 load ('res://scene/editor/input.tscn')


 is_values_equal_approx (v1, v2) -> bool:
 = _fix_new_value (v1)
 = _fix_new_value (v2)
 res: bool = super.is_values_equal_approx (v1, v2)
 ! res:
  v1 is Array and v2 is Array:
   = True
   v1.size () != v2.size ():
    False
   k in v1.size ():
    ! super.is_values_equal_approx (v1 [k], v2 [k]):
     False
 res

 can_add_animation_key () -> bool:
 super.can_add_animation_key () and ! value.is_empty ()





 request_set_default (new_value) -> bool:
 new_value is Dictionary:
  = _apply_value (new_value)
 super.request_set_default (new_value)

 set_default (new_value, update_base_default: = False) -> void:
 new_value is Dictionary:
  = _apply_value (new_value)
 .set_default (new_value, update_base_default)

 get_sub_idx_name (sub_idx: int) -> String:
 sub_idx:
  :
   ''
 str (sub_idx)



 _set_value (new_value) -> bool:
 old_value = value
 = _apply_value (new_value)
 changed: bool = super._set_value (new_value)


 changed and old_value is Array and new_value is Array and (old_value.is_empty () or value.is_empty ()):

  .emit ()
 changed

 _get_a_valid_value ():
 []

 _init (new_id: String = '', from_db = None):
 (new_id, from_db)
 

 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 new_value is Array:
  new_value
 new_value is Dictionary:
  new_value
 :
  None

 _apply_value (new_value):
 new_value is Array:
  new_value
 ! new_value is Dictionary:
  None
 res: Array = new_value.get ('value', value).duplicate ()
 new_value.has ('edit_idxs'):
  k in new_value ['edit_idxs'].keys ():
   res.size () > k:
    [k] = new_value ['edit_idxs'] [k]
 new_value.has ('insert_idxs'):
  k in new_value ['insert_idxs'].keys ():
   res.size () >= k:
    .insert (k, new_value ['insert_idxs'] [k])
 new_value.has ('remove_idxs'):
  k in new_value ['remove_idxs']:
   res.size () > k:
    .remove_at (k)
 new_value.has ('push_back_idxs'):
  k in new_value ['push_back_idxs']:
   .push_back (k)
 res