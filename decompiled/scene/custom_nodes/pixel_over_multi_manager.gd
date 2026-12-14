extends PixelOverNodeManager

 PixelOverMultiManager

 selected_po_managers: Array

 last_selected: PixelOverNodeManager

 reset_next_value: bool = False
 multi_inputs: = []



 has_transform_in_selected_po_manager_inputs () -> bool:
 get_last_selected_po_manager ():
  k in selected_po_managers:
   k.is_in_group ('pixel_over_shader_layer_manager'):
    False
  get_last_selected_po_manager ().transform_tooltip != None
 False


 _ready ():
 ._ready ()
 ('pixel_over_multi_manager')

 update_selected_po_managers (new_selected_po_managers: Array, new_last_selected: PixelOverNodeManager = None):
 res: = []
 = None
 k in new_selected_po_managers:
  ! k is PixelOverCanvasManager:
   .push_back (k)
 ! new_last_selected is PixelOverCanvasManager:
  = new_last_selected
 = res


 get_last_selected_po_manager () -> PixelOverInputsManager:
 last_selected:
  last_selected
 ! selected_po_managers.is_empty ():
  selected_po_managers.back ()
 None

 get_selected_po_manager_inputs () -> Array:
 ! selected_po_managers.is_empty ():
  get_last_selected_po_manager ().inputs
 []

 init_inputs ():
 = None
 .init_inputs ()
 ()

 init_multi_inputs ():
 = []
 input in (get_selected_po_manager_inputs ()):

  .push_back (input)
  .push_back (input)


  input.is_animatable ():
   .connect ('request_add_key', Callable (self, '_add_key'))
  .connect ('custom_signal', Callable (self, '_input_custom_signal').bind (input))
 += get_last_selected_po_manager ().collapses
 .sort_custom (PixelOverInputGenerator.sort_input)
 _change_input_visibility (input, new_input):
 .visible = input.visible

 init ():


 input in inputs:
  input in multi_inputs:
   .requested_set_value_from_interface.connect (_multi_input_requested_set_value_from_interface.bind (input))
   .reset.connect (_multi_input_request_reset)








 _init ():
 ()
 


 _update_transform (_default = False):
 

 _multi_input_requested_set_value_from_interface (input: InputData):
 selected_po_manager in selected_po_managers:
  selected_po_manager_input = selected_po_manager.get_input (input.id)
  selected_po_manager_input and input != selected_po_manager_input and ! selected_po_manager_input.disabled:
   reset_next_value:
    .reset.emit (-1)
    .request_set_value (selected_po_manager_input.default_value)
    = False
   :
    .request_set_value (input.get_value ())

 _multi_input_request_reset (sub_idx: = -1):
 = True

 _add_key (input, sub_idx: = -1, create_track: bool = True):
 inputs_id: = []

 input in multi_inputs:
  .push_back (input.id)
 :
  += get_linked_inputs_id (input)
 selected_po_manager in selected_po_managers:
  input_id in inputs_id:
   selected_po_manager_input = selected_po_manager._get_valid_input_for_animation (selected_po_manager.get_input (input_id))
   selected_po_manager_input:
    .emit (selected_po_manager, selected_po_manager_input, sub_idx, create_track)

 _add_track (input, sub_idx: = -1):
 inputs_id: = []

 input in multi_inputs:
  .push_back (input.id)
 :
  += get_linked_inputs_id (input)
 selected_po_manager in selected_po_managers:
  input_id in inputs_id:
   selected_po_manager_input = selected_po_manager._get_valid_input_for_animation (selected_po_manager.get_input (input_id))
   selected_po_manager_input:
    .emit (selected_po_manager, selected_po_manager_input, sub_idx)

 _get_valid_input_for_animation (input: InputData) -> InputData:
 input_id: String
 input in multi_inputs:
  = input.id
 :
  linked_inputs = get_linked_inputs_id (input)
  ! linked_inputs.is_empty ():
   = linked_inputs.front ()
 last_selected_po_manager = get_last_selected_po_manager ()
 last_selected_po_manager:
  new_input = last_selected_po_manager._get_valid_input_for_animation (last_selected_po_manager.get_input (input_id))
  new_input:
   new_input
 super (input)

 get_linked_inputs_id (_input, _global = True) -> Array:
 []

 _selected_input_value_changed (_value, _input):
 = True

 _input_custom_signal (key, data, input):
 input in multi_inputs:
  selected_po_manager in selected_po_managers:
   selected_po_manager == get_last_selected_po_manager ():
    
   selected_po_manager_input = selected_po_manager.get_input (input.id)
   selected_po_manager_input:
    .custom_signal.emit (key, data)