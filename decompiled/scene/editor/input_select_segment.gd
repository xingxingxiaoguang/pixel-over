extends EditorInput

 EditorInputSelectSegment

 var flat: = False
 var normal_borders: = 9.0
 var inside_borders: = 0.0

 button_group = ButtonGroup.new ()

 _ready ():
 ._ready ()
 input is HPanelContainer:
  .normal_borders = normal_borders
  .inside_borders = inside_borders
 .pressed.connect (_button_group_pressed)
 ()

 _sync_input ():
 ._sync_input ()
 ! input is HPanelContainer:
  
 input_data == None:
  
 k in input_data.items.size ():
  item_v = input_data.items [k].get ('value', None)
  input.get_child_count () > k:
   .get_child (k).tooltip_text = input_data.tooltip
   input_data.is_values_equal_approx (_get_value (), item_v):
    .get_child (k).set_pressed (True)

 _init_items ():
 ! input is HPanelContainer:
  
 input_data == None:
  
 c in input.get_children ():
  .queue_free ()
 tmp_items = input_data.items
 item in tmp_items:
  text: String = item.get ('text', '')
  text == 'separator':
   
  button: Button = Button.new ()
  .button_group = button_group
  .icon = item.get ('icon', None)
  .text = text
  .size_flags_horizontal = Control.SIZE_EXPAND_FILL
  .disabled = item.get ('disabled', False)
  .flat = flat
  .focus_mode = Control.FOCUS_NONE
  .toggle_mode = True
  .theme_type_variation = item.get ('theme_type_variation', 'ButtonPrimaryMenu')
  .tooltip_text = input_data.tooltip
  .add_child (button)
 ()

 _button_group_pressed (button: Button):
 index: int = button.get_index ()
 input_data:
  tmp_items = input_data.items
  tmp_items.size () > index and tmp_items [index].has ('value'):
   (tmp_items [index].get ('value', None))