extends EditorInput

 EditorInputMultiCheckBox

 vcont

 checkboxes: = {}





 _metadata_updated ():
 ._metadata_updated ()
 ()

 _ready ():
 ._ready ()
 = input.get_node ('scroll_container/cont')

 _init_checkboxes ():
 input_data:
  k in vcont.get_children ():
   .queue_free ()
  = {}
  k in input_data.checkbox_meta.size ():
   new_name = input_data.checkbox_names [k] if input_data.checkbox_names.size () > k else ''
   new_meta = input_data.checkbox_meta [k]
   new_check: CheckBox = CheckBox.new ()
   .text = new_name
   .connect ('toggled', Callable (self, '_on_check_box_toggled').bind (new_meta))
   .connect ('focus_entered', Callable (self, '_input_focus_entered'))
   .connect ('focus_exited', Callable (self, '_input_focus_exited'))
   [new_meta] = new_check
   .add_child (new_check)
  ()

 _sync_input ():
 ._sync_input ()
 ! checkboxes.is_empty () and input_data:
  .custom_minimum_size.y = min (4, checkboxes.size ()) * (checkboxes.values ().front ().size.y + vcont.get_theme_constant ('separation')) + 4
  .size.y = input.custom_minimum_size.y
  k in checkboxes:
   [k].set_pressed_no_signal (_get_value (k))


 _on_check_box_toggled (button_pressed: bool, new_meta):
 ({new_meta: button_pressed})

 _get_value (k = None):
 k == None or ! input_data:
  super._get_value ()
 input_data.value is Dictionary:
  input_data.value.get (k, False)
 False