extends InputData

 InputSelectData

 var items = []: set = set_items
 var flat: = False
 var no_icon: = False
 var items_from_bdd: = ''
 var input_with_dialog: = False
 var fonts: = False

 get_dictionary_data (with_metadata: = False) -> Dictionary:
 data: Dictionary = super.get_dictionary_data (with_metadata)
 with_metadata:
  .items = items
  .flat = flat
  .no_icon = no_icon
  .items_from_bdd = items_from_bdd
  .input_with_dialog = input_with_dialog
  .fonts = fonts
 data

 set_data_from_dictionary (data: Dictionary):
 data.has ('items'):
  = data.items
 data.has ('flat'):
  = data.flat
 data.has ('no_icon'):
  = data.no_icon
 data.has ('items_from_bdd'):
  = data.items_from_bdd
 data.has ('input_with_dialog'):
  = data.input_with_dialog
 data.has ('fonts'):
  = data.fonts
 .set_data_from_dictionary (data)

 get_selected_item ():
 k in items:
  is_values_equal_approx (k.get ('value', None), value):
   k
 None

 get_value_by_text (text: String):
 k in items:
  k.get ('text', '') == text:
   k.get ('value', None)
 None

 set_items (new_items: Array):
 = _fix_items (new_items)
 ()
 .emit ()

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 input_with_dialog:
  load ('res://scene/editor/input_select_with_dialog.tscn')
 load ('res://scene/editor/input_select.tscn')



 _get_a_valid_value ():
 None if items.is_empty () else items.front ().get ('value', None)

 _init (new_id: String = '', from_db = None):
 ._init (new_id, from_db)
 = POAnimation.TYPE_VALUE
 


 _load_from_database (from_db) -> Dictionary:
 data: Dictionary = super._load_from_database (from_db)
 items_from_bdd != '':
  bdd: DbItems = DbItems.new ()
  = bdd.items.get (items_from_bdd, []) + items
 = None
 data

 _fix_items (items: Array):
 ! items is Array:
  []
 new_items: = []
 k in items.size ():
  items [k] is String:
   .push_back ({'text': items [k], 'value': items [k]})
  items [k] is Dictionary:
   .push_back (items [k])
 new_items

 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 k in items:
  typeof (k.get ('value', None)) == TYPE_INT and typeof (new_value) == TYPE_FLOAT:
   = int (round (new_value))
  typeof (k.get ('value', None)) == TYPE_FLOAT and typeof (new_value) == TYPE_INT:
   = float (new_value)
  is_values_equal_approx (k.get ('value', None), new_value):
   new_value
 None