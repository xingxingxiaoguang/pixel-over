class_name MenuButtonInput extends MenuButton

 values_updated ()

 var linked_po_m: Node
 var linked_inputs_id: Array
 var linked_inputs_icon: Array
 linked_inputs: Array

 _ready ():
 linked_po_m:
  linked_po_m.ready
 :
  = Settings
 = []
 popup: PopupMenu = get_popup ()
 .hide_on_checkable_item_selection = False
 k in linked_inputs_id.size ():
  linked_inputs_id [k] == '':
   .add_separator ('')
  "'" in linked_inputs_id [k] or '"' in linked_inputs_id [k]:
   .add_item (linked_inputs_id [k].replace ("'", '').replace ('"', ''))
   .set_item_disabled (popup.get_item_count () - 1, True)
  linked_po_m:
   input = linked_po_m.get_input (linked_inputs_id [k])
   input:
    .connect ('value_changed', Callable (self, '_input_value_changed').bind (input))
    .push_back (input)
    .add_icon_check_item (None if linked_inputs_icon.size () <= k else linked_inputs_icon [k], input.get_pretty_name ())
    .set_item_checked (popup.get_item_count () - 1, input.get_value ())
    .set_item_metadata (popup.get_item_count () - 1, input)
    .set_item_tooltip (popup.get_item_count () - 1, input.tooltip if input.tooltip != '' else input.get_pretty_name ())
 .connect ('index_pressed', Callable (self, '_popup_index_pressed'))

 _input_value_changed (value, input):
 k in get_popup ().get_item_count ():
  get_popup ().get_item_metadata (k) == input:
   ().set_item_checked (k, value)
 .emit ()

 _popup_index_pressed (idx):
 input = get_popup ().get_item_metadata (idx)
 input:
  .request_set_value (! get_popup ().is_item_checked (idx))