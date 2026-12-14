extends Resource

 CollapseData

 var collapsed: = True
 var display_name: = ''
 var visible: = True

 var tab: = ''
 var title: = ''

 inputs: = []

 _init (new_display_name, new_inputs: = []):
 = new_display_name
 = new_inputs

 add_key ():
 k: InputData in inputs:

  animated_input: = k
  k.inputs_manager and k.inputs_manager.has_method ('_get_valid_input_for_animation'):
   = k.inputs_manager._get_valid_input_for_animation (k)
  animated_input and animated_input.has_animation_track (-1):
   .add_key ()

 add_track ():
 k in inputs:
  .add_track ()

 reset ():
 k in inputs:
  k.visible and ! k.disabled and k.show_reset:
   .reset.emit (-1)
   .request_set_value (k.default_value)