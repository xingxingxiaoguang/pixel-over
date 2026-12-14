extends EditorInputDoubleSliderEdit

 EditorInputDoubleSliderEditRatio

 var button_lock_ratio: = right_cont.get_node ('cont/button_lock_ratio')

 _sync_input ():
 ._sync_input ()
 slider_edit_x:
  input_data:
   .set_pressed_no_signal (input_data.is_ratio_locked ())
  ()


 _on_slider_line_editx_value_changed (new_value):
 input_data:
  ({'x': new_value})

 _on_slider_line_edity_value_changed (new_value):
 input_data:
  ({'y': new_value})

 _on_button_lock_ratio_toggled (button_pressed):
 ()
 _get_value ():
  (_get_value ().z != 0 and ! button_pressed) or (_get_value ().z == 0 and button_pressed):
   (Vector3 (_get_value ().x, _get_value ().y, 0 if ! button_pressed else input_data.get_value_ratio ()))

 _update_lock_ratio ():
 ! input_data:
  
 button_lock_ratio:
  button_lock_ratio.button_pressed:
   .icon = (Global.link_icon)
  :
   .icon = (Global.unlink_icon)

 _on_button_lock_ratio_focus_entered ():
 ()


 _on_button_lock_ratio_focus_exited ():
 ()