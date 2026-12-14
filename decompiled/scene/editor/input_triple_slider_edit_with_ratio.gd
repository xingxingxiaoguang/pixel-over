extends EditorInputTripleSliderEdit

 var button_lock_ratio: = right_cont.get_node ('cont/button_lock_ratio')



 _sync_input ():
 ._sync_input ()
 slider_edit_x:
  input_data and _get_value () is AABB:
   .set_value (_get_value ().position.x)
   .set_value (_get_value ().position.y)
   .set_value (_get_value ().position.z)
   .set_pressed_no_signal (_get_value ().size != Vector3.ZERO)
  ()

 _on_button_lock_ratio_toggled (button_pressed):
 ()
 input_data and _get_value () is AABB:
  max_value = max (_get_value ().position.x, max (_get_value ().position.y, _get_value ().position.z))
  ratio: Vector3 = Vector3.ZERO if ! button_pressed else (_get_value ().position / max_value if max_value != 0.0 else _get_value ().size)
  ([_get_value ().position, ratio])


 _update_lock_ratio ():
 button_lock_ratio:
  button_lock_ratio.button_pressed:
   .icon = (Global.link_icon)
  :
   .icon = (Global.unlink_icon)


 _on_slider_line_editx_value_changed (new_value):
 input_data:
  ({'x': new_value})

 _on_slider_line_edity_value_changed (new_value):
 input_data:
  ({'y': new_value})

 _on_slider_line_editz_value_changed (new_value):
 input_data:
  ({'z': new_value})

 _on_button_lock_ratio_focus_entered ():
 ()


 _on_button_lock_ratio_focus_exited ():
 ()