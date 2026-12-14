extends InputData

 InputBoolData

 var checkbox_name: = 'On'
 var checkbox_tooltip: = ''



 get_pretty_name () -> String:
 tr (input_name) if checkbox_name == 'On' else tr (input_name) + ' ' + tr (checkbox_name)

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 load ('res://scene/editor/input_checkbox.tscn')

 copy_from (copied_input: InputData, with_metadata: = False):
 with_metadata:
  = copied_input.checkbox_name
  = copied_input.checkbox_tooltip
 .copy_from (copied_input, with_metadata)

 get_dictionary_data (with_metadata: = False) -> Dictionary:
 data: Dictionary = super.get_dictionary_data (with_metadata)
 with_metadata:
  .checkbox_name = checkbox_name
  .checkbox_tooltip = checkbox_tooltip
 data

 set_data_from_dictionary (data: Dictionary):
 data.has ('checkbox_name'):
  = data.checkbox_name
 data.has ('checkbox_tooltip'):
  = data.checkbox_tooltip
 .set_data_from_dictionary (data)


 _get_a_valid_value ():
 False

 _init (new_id: String = '', from_db = None):
 (new_id, from_db)
 

 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 new_value is bool:
  new_value
 new_value is int:
  new_value:
   :
    False
   :
    True
 :
  None