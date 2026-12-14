extends VBoxContainer

 values_updated ()

 var base_input_data: Resource
 var add_duplicate_last: = True
 var add_default_value: Resource = None

 var inputs_cont = $'%inputs_container'

 loading: = False

 get_inputs () -> Array:
 res: = []
 k in inputs_cont.get_children ():
  k is InputOrderer:
   is_instance_valid (k.get_input ()):
    .push_back (k.get_input ())
 res

 get_selected_inputorders () -> Array:
 res: = []
 k in inputs_cont.get_children ():
  k is InputOrderer:
   ! is_instance_valid (k.get_input ()):
    
   k.get_input () is EditorInputDropDownButton and k.get_input ().is_selected ():

    .push_back (k)
 res

 get_values () -> Array:
 res: = []
 k in get_inputs ():
  .push_back (k.get_value ())
 res

 init (values: Array):
 = True
 k in values.size ():
  inputs_cont.get_child_count () > k and inputs_cont.get_child (k) is InputOrderer:
   inputs_cont.get_child (k).get_input ():
    .get_child (k).get_input ().input_data.request_set_value (values [k])
   .get_child (k).set_removable (values.size () > 1)
  :
   (values [k], values.size () > 1)
 idx in range (values.size (), inputs_cont.get_child_count ()):
  inputs_cont.get_child (idx) is InputOrderer:
   .get_child (idx).queue_free ()
 = False


 _create_input_orderer (value = None, removable = True):
 ! base_input_data:
  
 tmp: = preload ('res://scene/editor/container/input_orderer.tscn').instantiate ()
 .add_child (tmp)
 .move_child (tmp, $'%label_empty'.get_index ())
 new_input: EditorInput = base_input_data.get_packed_hud_input ().instantiate ()

 .set_removable (removable)
 '%button_remove'.disabled = ! removable

 .connect ('value_changed', Callable (self, '_input_value_changed'))
 .connect ('delete', Callable (self, '_input_deleted').bind (tmp))
 .connect ('start_drag', Callable (self, '_start_drag'))
 .connect ('drop', Callable (self, '_drop'))
 .set_input_data (base_input_data.get_script ().new ())
 .set_input (new_input)
 .input_data.can_undo_redo = False
 .input_data.set_default_value (value)

 _start_drag ():
 k in inputs_cont.get_children ():
  k is InputOrderer:
   .get_node ('over_cont').visible = True

 _drop (input: InputOrderer):
 k in inputs_cont.get_children ():
  k is InputOrderer:

   k.over != InputOrderer.OVER.none:

    p = k.get_index ()
    k.over == InputOrderer.OVER.down:
     += 1
    -= 1 if input.get_index () < p else 0

    .move_child (input, p)
   .get_node ('over_cont').visible = False
   .stop_over ()
 ! loading:
  .emit ()

 _input_deleted (input_orderer):
 ! loading:
  .remove_child (input_orderer)
  .emit ()

 _input_value_changed (_v):
 ! loading:
  .emit ()

 _on_button_add_pressed ():
 value = add_default_value
 add_duplicate_last and inputs_cont.get_child_count () > 1:
  child = inputs_cont.get_child (inputs_cont.get_child_count () - 2)
  child is InputOrderer:
   input = child.get_input ()
   input:
    = input.get_value ()
 (value)
 .emit ()


 _on_inputs_container_child_entered_tree (node):
 inputs_cont:
  '%label_empty'.visible = inputs_cont.get_child_count () == 1

 _on_inputs_container_child_exiting_tree (node):
 (None)


 _on_inputs_container_resized ():
 scroll_container.custom_minimum_size.y = clamp ($'%inputs_container'.size.y, 56, 56 * 4)
 scroll_container.size.y = $scroll_container.custom_minimum_size.y



 _on_button_remove_pressed ():
 k in get_selected_inputorders ():
  (k)