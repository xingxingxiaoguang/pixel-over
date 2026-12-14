extends EditorInput

 EditorInputOrder



 _metadata_updated ():
 ._metadata_updated ()
 ()

 _sync_input ():
 ._sync_input ()
 ()

 _get_order () -> Array:
 order = input_data.get_value ()
 ! order is Array or order.is_empty ():
  = input_data.get_item_ids ()
 order

 _init_rows ():
 ! input_data or ! input:
  
 k in input.get_children ():
  .queue_free ()
 order: Array = _get_order ()
 idx in order.size ():
  row: = HBoxContainer.new ()
  label: = Label.new ()
  .text = input_data.get_item_text (order [idx])
  .size_flags_horizontal = SIZE_EXPAND_FILL
  .add_child (label)
  button_up: = Button.new ()
  .icon = Global.arrow_up_icon
  .flat = True
  .disabled = idx == 0
  .connect ('pressed', Callable (self, '_move').bind (idx, -1))
  .add_child (button_up)
  button_down: = Button.new ()
  .icon = Global.arrow_down_icon
  .flat = True
  .disabled = idx == order.size () - 1
  .connect ('pressed', Callable (self, '_move').bind (idx, 1))
  .add_child (button_down)
  .add_child (row)

 _move (idx: int, delta: int):
 ! input_data:
  
 order: Array = _get_order ().duplicate ()
 to: int = idx + delta
 to < 0 or to >= order.size ():
  
 tmp = order [idx]
 [idx] = order [to]
 [to] = tmp
 (order)