class_name TransformToolCamera2D extends TransformToolVisual2D



 _ready ():
 ()
 ()

 display (new_selected = True, new_multi_selected = False):
 (new_selected, new_multi_selected)
 ()

 _draw () -> void:
 ()
 ()
 ()

 _get_box_color (is_selected: bool) -> Color:
 _get_camera_box_color (super (is_selected))

 _disable_scale_skew_inputs ():
 linked_scale_input:
  .disabled = True
 linked_skew_input:
  .disabled = True

 _hide_scale_skew_grabbers ():
 resize_cont:
  .visible = False
 grab_skew:
  .visible = False