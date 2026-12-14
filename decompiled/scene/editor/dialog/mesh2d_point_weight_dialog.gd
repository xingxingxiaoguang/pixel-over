extends POWindowDialog

 bones_weight_changed (new_bones_weight)
 auto_bones_weight ()

 var container = $panel_container / v_box_container / panel_container / scroll_container / v_box_container

 inputs: = []

 _ready ():
 ._ready ()
 ($'%button_close')

 get_bones_weight ():
 res: = []
 k in inputs:
  .push_back (k.get_value () / 100)
 res

 get_bones_update_default ():
 res: = []
 k in inputs:
  .update_default_from_value ()
 res

 init (bone_objects: Array, bones_weight: Array):
 k in inputs:
  k.is_editing:
   
 = []
 k in container.get_children ():
  .queue_free ()
 k in bone_objects.size ():
  bones_weight.size () <= k:
   
  bone_objects [k].is_deleted ():
   
  ! bone_objects [k].transform_tooltip:
   
  input = InputNumberData.new ('mesh2d_bone_weight')
  .input_name = bone_objects [k].get_object_name ()
  .set_default_value (bones_weight [k] * 100)
  bone_objects.size () == 1:
   .step = 100
  .connect ('value_changed', Callable (self, '_value_changed').bind (k))
  .push_back (input)
  hud_input = input.get_packed_hud_input ().instantiate ()
  .add_child (hud_input)
  .set_input_data (input)
  .icon_text.texture = Global.bone_icon
  .icon_text.modulate = bone_objects [k].transform_tooltip.get_bone_color ()

 _value_changed (value, idx):
 delta_weight = inputs [idx].default_value - value
 inputs [idx].default_value != 100:
  /= (100 - inputs [idx].default_value)
  k in inputs.size ():
   inputs [k].default_value > 0 and k != idx:
    [k].set_value_no_signal (inputs [k].default_value + inputs [k].default_value * delta_weight)
 .emit (get_bones_weight ())
 ! inputs [idx].is_editing:
  ()


 _on_button_auto_pressed ():
 .emit ()


 _on_button_close_pressed ():
 ()


 _on_button_clear_pressed ():
 input in inputs:
  .set_value_no_signal (0)
 .emit (get_bones_weight ())