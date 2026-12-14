extends InputData

 InputTextData

 var text_area: = False

 get_dictionary_data (with_metadata: = False) -> Dictionary:
 data: Dictionary = super.get_dictionary_data (with_metadata)
 with_metadata:
  .text_area = text_area
 data

 set_data_from_dictionary (data: Dictionary):
 data.has ('text_area'):
  = data.text_area
 .set_data_from_dictionary (data)

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 hud_input_type == HudInputType.WITH_MENU:
  load ('res://scene/editor/input_external_object.tscn')
 text_area:
  load ('res://scene/editor/input_text_area.tscn')
 load ('res://scene/editor/input_text.tscn')



 _get_a_valid_value ():
 ''

 _init (new_id: String = '', from_db = None):
 (new_id, from_db)
 

 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 new_value == None:
  None
 ! new_value is String:
  = str (new_value)
 new_value is String:
  new_value
 None