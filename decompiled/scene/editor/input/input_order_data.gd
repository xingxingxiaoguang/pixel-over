extends InputData

 InputOrderData


 var items = []

 get_item_ids () -> Array:
 res: = []
 k in items:
  k is Dictionary and k.has ('value'):
   .push_back (k ['value'])
 res

 get_item_text (item_value) -> String:
 k in items:
  k is Dictionary and k.get ('value', None) == item_value:
   k.get ('text', '')
 str (item_value)

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 load ('res://scene/editor/input_order.tscn')



 _get_a_valid_value ():
 get_item_ids ()


 _fix_new_value (new_value):
 ! new_value is Array:
  None
 ids: = get_item_ids ()
 res: = []
 k in new_value:
  k in ids and ! (k in res):
   .push_back (k)
 k in ids:
  ! (k in res):
   .push_back (k)
 res