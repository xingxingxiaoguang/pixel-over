extends EditorInputDropDownButton

 EditorInputArrayVec2List






 _rows: = []
 button_add: Button



 _sub_specs () -> Array:
 []

 _element_to_values (_element) -> Dictionary:
 {}

 _values_to_element (_values: Dictionary):
 None

 _new_element ():
 None



 is_editing () -> bool:
 row in _rows:
  w in row ['widgets'].values ():
   is_instance_valid (w) and w.is_editing ():
    True
 False

 _ready ():
 ._ready ()
 = Button.new ()
 .text = 'Add'
 .icon = Global.add_icon
 .focus_mode = FOCUS_NONE
 .pressed.connect (_on_button_add_pressed)
 .add_child (button_add)
 .visible = _is_deletable ()
 ()

 _is_deletable () -> bool:
 input_data == None or input_data.get ('deletable') != False

 _sync_input ():
 ._sync_input ()
 ! input_data or is_editing ():
  
 arr: Array = input_data.get_value ()
 _rows.size () > arr.size ():
  .pop_back () ['root'].queue_free ()
 _rows.size () < arr.size ():
  (_rows.size ())
 idx in arr.size ():
  [idx] ['root'].collapse_button.text = str (idx + 1)
  values: Dictionary = _element_to_values (arr [idx])
  key in values:
   [idx] ['datas'] [key].set_value_no_signal (values [key])
 input:
  .text = str (arr.size ()) + ' ' + tr ('Points')

 _build_row (idx: int):
 collapse: Collapse = preload ('res://scene/editor/collapse.tscn').instantiate ()
 .show_reset = False
 .set ('theme_override_styles/panel', preload ('res://editor-theme/panel/panel_darkest_round.tres'))
 .display_name = str (idx + 1)
 .add_child (collapse)
 .move_child (collapse, idx)
 datas: = {}
 widgets: = {}
 spec in _sub_specs ():
  data: = InputVec2Data.new (spec ['id'])
  .disabled = False
  widget = data.get_packed_hud_input ().instantiate ()
  .show_reset = False
  .input_data = data
  .container.add_child (widget)
  .value_changed.connect (_on_row_value_changed.bind (collapse))
  [spec ['key']] = data
  [spec ['key']] = widget
 _is_deletable ():
  remove: = Button.new ()
  .text = tr ('delete_point')
  .icon = Global.remove_icon
  .focus_mode = FOCUS_NONE
  .pressed.connect (_on_row_remove_pressed.bind (collapse))
  .container.add_child (remove)
 .push_back ({'root': collapse, 'datas': datas, 'widgets': widgets})

 _row_idx (root: Control) -> int:
 idx in _rows.size ():
  _rows [idx] ['root'] == root:
   idx
 -1

 _on_row_value_changed (_v, root: Control):
 ! input_data:
  
 idx: = _row_idx (root)
 idx < 0 or idx >= input_data.get_value ().size ():
  
 values: = {}
 key in _rows [idx] ['datas']:
  [key] = _rows [idx] ['datas'] [key].get_value ()
 .request_set_value ({'edit_idxs': {idx: _values_to_element (values)}})

 _on_row_remove_pressed (root: Control):
 ! input_data:
  
 idx: = _row_idx (root)
 idx < 0:
  
 .request_set_value ({'remove_idxs': [idx]})

 _on_button_add_pressed ():
 ! input_data:
  
 .request_set_value ({'push_back_idxs': [_new_element ()]})