class_name EditorInputObjectSelect extends EditorInputSelect




 ACTION_NEW: = 'new'

 _items: = []

 _ready ():
 ._ready ()
 input is OptionButton:

  .get_popup ().about_to_popup.connect (_refresh_items)

 _get_items () -> Array:
 _items

 _init_items ():
 = _build_items ()
 ._init_items ()

 _sync_input ():
 ()
 ._sync_input ()


 _select_value_item ():
 input is OptionButton and input_data:
  idx: = 0
  v = _get_value ()
  k in _items.size ():
   _items [k].has ('value') and _items [k].value != None and is_same (_items [k].value, v):
    = k
  .selected = idx

 _build_items () -> Array:
 items: = [{'text': 'None', 'value': None}]
 input_data is InputObjectData:
  k in input_data.get_allowed_objects (_get_objects_project ()):
   .append ({'text': k.get_object_name (), 'icon': k.icon, 'value': k, 'translate': False})

  input_data.allow_create_new and is_instance_valid (input_data.inputs_manager):
   .append ({'text': 'separator'})
   .append ({'text': 'New', 'icon': Global.add_icon, 'action': ACTION_NEW})
 items


 _get_objects_project ():
 is_instance_valid (input_data.inputs_manager):
  input_data.get_project_node ()
 n: = get_parent ()
 n and not n is SpritesheetEditor:
  = n.get_parent ()
 n if n else input_data.get_project_node ()


 _refresh_items ():
 ! input is OptionButton or ! input_data:
  
 new_items: = _build_items ()
 new_items != _items:
  = new_items
  ._init_items ()
 ()

 _on_option_button_item_selected (index):
 index < _items.size () and _items [index].get ('action', '') == ACTION_NEW:

  ()
  input_data is InputObjectData:
   ._on_dropdown_item_pressed (0)
  
 ._on_option_button_item_selected (index)