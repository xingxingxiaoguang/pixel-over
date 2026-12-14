extends InputData

 InputMultiBoolData

 var checkbox_names: = ['On']
 var checkbox_meta: = []

 get_dictionary_data (with_metadata: = False) -> Dictionary:
 data: Dictionary = super.get_dictionary_data (with_metadata)
 with_metadata:
  .checkbox_names = checkbox_names
  .checkbox_meta = checkbox_meta
 data

 set_data_from_dictionary (data: Dictionary):
 data.has ('checkbox_names'):
  = data.checkbox_names
 data.has ('checkbox_meta'):
  = data.checkbox_meta
 .set_data_from_dictionary (data)

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 load ('res://scene/editor/input_multi_checkbox.tscn')

 set_checkboxes (new_names, new_meta = []):
 = new_names
 = new_meta
 .emit ()

 value is Dictionary:
  v = value.duplicate ()
  k in v:
   ! k in checkbox_meta:
    .erase (k)
  (v)

 get_name_from_meta (meta: Variant) -> String:
 k in checkbox_meta:
  typeof (k) == typeof (meta) and k == meta and checkbox_names.size () > k:
   checkbox_names [k]
 ''

 get_names_checked () -> Array:
 names: = []
 value is Dictionary:
  k in checkbox_meta:
   value.get (k, False):
    idx: = checkbox_meta.rfind (k)
    idx > -1 and checkbox_names.size () > idx:
     .push_back (checkbox_names [idx])
 names

 get_metas_checked () -> Array:
 metas: = []
 value is Dictionary:
  k in checkbox_meta:
   value.get (k, False):
    .push_back (k)
 metas

 is_values_equal_approx (v1, v2) -> bool:
 res: bool = super.is_values_equal_approx (v1, v2)
 ! res:
  v1 is Dictionary and v2 is Dictionary:
   ! v1.is_empty () and ! v2.is_empty ():
    = True
    k in v1 if v1.size () > v2.size () else v2:
     ! super.is_values_equal_approx (v1.get (k, None), v2.get (k, None)):
      False
 res



 _get_a_valid_value ():
 False

 _init (new_id: String = '', from_db = None):
 (new_id, from_db)
 checkbox_meta.is_empty ():
  = checkbox_names


 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 curr_value: Dictionary = value.duplicate () if value is Dictionary else {}
 new_value is Dictionary:
  k in checkbox_meta:
   new_value.has (k) and new_value [k] is bool:
    [k] = new_value [k]
  ! curr_value.is_empty ():
   curr_value
 new_value is bool:
  k in checkbox_meta:
   [k] = new_value
  ! curr_value.is_empty ():
   curr_value
 None