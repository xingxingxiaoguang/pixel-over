extends Button

 var linked_po_m_path: NodePath
 var linked_po_m: = get_node (linked_po_m_path)
 var linked_input_id: String
 var inverted: = False
 linked_input: InputData

 _ready ():
 linked_po_m:
  linked_po_m.ready
 :
  = Settings
 = linked_po_m.get_input (linked_input_id)
 linked_input:
  .connect ('value_changed', Callable (self, '_input_value_changed'))
  v = linked_input.value
  inverted:
   = ! v
  (v)
  = linked_input.tooltip if linked_input.tooltip != '' else linked_input.get_pretty_name ()
 .connect ('po_theme_changed', Callable (self, '_po_theme_changed'))









 _input_value_changed (v):
 inverted:
  = ! v
 (v)

 _on_button_input_togle_toggled (button_pressed):
 linked_input:
  inverted:
   .request_set_value (! button_pressed)
   
  .request_set_value (button_pressed)