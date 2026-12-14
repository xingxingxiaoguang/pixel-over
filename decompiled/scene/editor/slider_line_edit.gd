extends LineEdit

 SliderEdit

 value_changed (new_value)
 grabber_focus_entered ()
 grabber_focus_exited ()
 edited ()

 var slider: HSlider = $h_slider
 var slider_grabber: TextureRect = slider.get_node ('slider_grabber')
 var focus_label: Control = $focus_label
 var spin_cont: Control = $spin_cont

 var min_value: = 2.0
 var max_value: = 4000.0
 var value: = 2.0
 var step: = 1.0
 var hud_step: = 0.0: set = set_hud_step
 var hud_value_factor: = 1.0: set = set_hud_value_factor
 var hud_value_formater: Callable: set = set_hud_value_formater
 var hud_value_deformater: Callable


 var disable_input: = False: set = set_disable_input

 var allow_greater: = False
 var allow_lower: = False

 var suffix: = '': set = set_suffix
 var suffix_separator: = ' '

 var with_slider: = True

 var approx_type: int = 1

 mouse_in: = False

 grabber_focused: = False

 is_editing: = False: set = _set_is_editing
 send_is_editing_signal: = True

 curr_hud_step: = hud_step

 tween: Tween



 set_value (new_value):
 new_value != None:
  (new_value, False)

 set_hud_value_formater (new_value: Callable):
 = new_value
 ()

 set_hud_value_factor (new_value: float):
 = new_value
 ()

 set_hud_step (new_value):
 = max (step * hud_value_factor, new_value)
 (new_value)

 _set_hud_step (new_value, reset = False):
 max_decimals: = 6
 auto: bool = Settings.interface_input_autodecimal.get_value ()
 auto:
  = Global.get_decimal_count (_hud_format (value))
 ! auto or reset:
  = hud_step
 = min (max_decimals, Settings.interface_input_maxdecimal.get_value ())
 s: = 1.0 / pow (10, max_decimals)
 ms: = 1.0 / pow (10, Settings.interface_input_maxdecimal.get_value ())
 = max (step * hud_value_factor, clamp (curr_hud_step, ms, s))
 spin_cont:
  .visible = curr_hud_step > 0 and ! with_slider and ! disable_input
 ()



 set_disable_input (new_value: bool):
 disable_input != new_value:
  focus_label:
   .visible = ! new_value
  = ! new_value
  = ! new_value
  = Control.FOCUS_ALL if ! new_value else Control.FOCUS_NONE
  = new_value
  (hud_step)
 slider:
  .visible = ! new_value and with_slider

 set_default ():
 slider:
  .min_value = min_value
  .max_value = (max_value)
  .step = step
  .value = value
  .visible = with_slider
  (hud_step, True)


 set_max_value (new_max_value, setvalue = False):
 slider != None:
  = new_max_value
  .max_value = max_value
  setvalue or (value > new_max_value and ! allow_greater):
   (new_max_value)
  ()

 set_min_value (new_min_value, setvalue = False):
 slider != None:
  = new_min_value
  .min_value = min_value
  setvalue or (value < new_min_value and ! allow_lower):
   (new_min_value)
  ()

 set_suffix (new_suffix: String):
 = new_suffix
 ()



 _ready ():
 .material = slider_grabber.material.duplicate ()
 ()
 ()
 .connect ('po_theme_changed', Callable (self, '_po_theme_changed'))
 ()

 _po_theme_changed ():
 (hud_step, True)
 slider_grabber:
  .material.set_shader_parameter ('color', Settings.theme_color_primary.get_value ())
  .material.set_shader_parameter ('color2', Settings.theme_color_text.get_value ())

 _set_is_editing (new_is_editing: bool):
 = new_is_editing
 ! is_editing and send_is_editing_signal:
  .emit ()

 _on_scrollbar_edit_focus_entered ():
 (True)
 .hide ()
 (slider_grabber, 0)
 .mouse_filter = Control.MOUSE_FILTER_IGNORE
 get_tree ().process_frame
 get_tree ().process_frame
 (True)
 ()
 .mouse_filter = Control.MOUSE_FILTER_IGNORE


 _on_scrollbar_edit_focus_exited ():
 = hud_step
 old_value = value
 (Global.parse_text_to_number (text), False)
 = ! is_equal_approx (value, old_value)
 (False)
 = True
 with_slider:
  .show ()
 .mouse_filter = Control.MOUSE_FILTER_IGNORE
 .mouse_filter = Control.MOUSE_FILTER_STOP
 ()

 _input (event):
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
  event.pressed:
   grabber_focused:
    ! _is_mouse_inside (event):
     .emit ()
     = False

 _is_mouse_inside (event) -> bool:
 evLocal = make_input_local (event)
 Rect2 (Vector2 (0, 0), size).has_point (evLocal.position)

 slide_pos: = 0
 slide: = False
 focus_label_pressed = False
 _on_focus_label_gui_input (event):
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
  ! has_focus ():
   ! event.pressed:
    = False

    ! slide:
     ()
    :
     (False)
     focus_label:
      .mouse_default_cursor_shape = Control.CURSOR_HELP
     mouse_in and ! slider.editable:
      (slider_grabber, 0.5)
   :
    = True
    (True)
    = False
    = event.position.x
    focus_label:
     .mouse_default_cursor_shape = Control.CURSOR_HELP
 focus_label_pressed and event is InputEventMouseMotion and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  abs (slide_pos - event.position.x) > 4:
   = True
  ! slide:
   
  old_value: = value
  new_value: float = value - (slide_pos - event.position.x) * (max_value - min_value) / size.x
  Settings.keybinding_input_integer.is_shortcut_pressed ():
   = round (new_value)
  new_value < min_value and ! allow_lower:
   focus_label:
    .mouse_default_cursor_shape = Control.CURSOR_FORBIDDEN
  new_value > max_value and ! allow_greater:
   focus_label:
    .mouse_default_cursor_shape = Control.CURSOR_FORBIDDEN
  :
   focus_label:
    .mouse_default_cursor_shape = Control.CURSOR_HSIZE
  (_hud_format (new_value))
  ! is_equal_approx (old_value, value):
   = event.position.x

  (slider_grabber, 0)

 replace_slider_grabber ():
 slider != None and slider_grabber != None:
  (slider.max_value - slider.min_value) != 0:
   .position.x = clamp (slider.value - slider.min_value, 0, slider.max_value - slider.min_value) / (slider.max_value - slider.min_value) * (slider.size.x) - 8
  :
   .position.x = 0

 _on_slider_grabber_mouse_entered ():


 (slider_grabber, 1)


 _on_slider_grabber_mouse_exited ():


 (slider_grabber, 0)


 _on_scrollbar_edit_text_entered (new_text: String):
 ()

 _change_value_from_hud (new_value: float, with_step = True):
 with_step and curr_hud_step != 0.0:
  = Global.stepify_custom (new_value, curr_hud_step, approx_type)
 = _hud_deformat (new_value)
 (new_value)

 _change_value (new_value: float, emit_signal = True):
 slider != None:
  = _fix_value (new_value)

  ! is_equal_approx (new_value, value):
   = new_value
   .value = value
   ()
   emit_signal:
    .emit (value)
  (hud_step)

 _fix_value (new_value: float):
 ! allow_greater and ! allow_lower:
  = (clamp (new_value, min_value, max_value))
 ! allow_lower:
  = (max (new_value, min_value))
 ! allow_greater:
  = (min (new_value, min_value))
 = Global.stepify_custom (new_value, step, approx_type)
 new_value

 _hud_format (val: float):
 hud_value_formater and hud_value_formater.is_valid ():
  hud_value_formater.call (val)
 :
  val * hud_value_factor

 _hud_deformat (val: float):
 hud_value_deformater and hud_value_deformater.is_valid ():
  hud_value_deformater.call (val)
 :
  hud_value_factor != 1.0 and hud_value_factor != 0.0:
   val / hud_value_factor
  val

 _on_h_slider_resized ():
 ()


 _on_focus_label_mouse_entered ():
 (True)
 = True
 ! slider.editable:
  (slider_grabber, 0.5)


 _on_focus_label_mouse_exited ():
 (False)
 = False
 ! slider.editable:
  (slider_grabber, 0)


 focus_grabber ():
 .grab_focus ()
 .emit ()
 = True



 _on_h_slider_item_rect_changed ():
 .po_global.defer_call_unique (self, 'replace_slider_grabber')

 mouse_offset: = Vector2.ZERO
 _on_slider_grabber_gui_input (event):
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
  ! event.pressed:

   (False)
  :
   (True)
   = slider_grabber.get_local_mouse_position () - Vector2.ONE * 8

   .emit ()
   = True
 event is InputEventMouseMotion and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT) and grabber_focused:
  new_value: float = clamp ((slider.get_local_mouse_position ().x - mouse_offset.x) / slider.size.x, 0, 1)
  = remap (new_value, 0, 1, _hud_format (slider.min_value), _hud_format (slider.max_value))
  Settings.keybinding_input_integer.is_shortcut_pressed ():
   = round (new_value)
  (new_value)

 _animate (grab, target: float):
 tween and tween.is_running ():
  .kill ()
 = create_tween ()
 .tween_property (grab.material, 'shader_parameter/time', target, 0.1)

 _animate_spin (enable: bool):
 ! spin_cont:
  
 tween and tween.is_running ():
  .kill ()
 = create_tween ()
 .tween_property (spin_cont, 'scale', Vector2.ONE if enable else Vector2.ZERO, 0.1)

 _update_text (exact_value = False):

 display_val: = str (_hud_format (value))
 ! exact_value:
  d = Global.get_decimal_count (curr_hud_step)
  Settings.interface_input_autodecimal and Settings.interface_input_autodecimal.get_value ():
   = min (d, Global.get_decimal_count (_hud_format (value)))
  = min (d, 6)
  = display_val.pad_decimals (d)
 :

  step == 0:
   = display_val.pad_decimals (6)
  :
   d = Global.get_decimal_count (step * hud_value_factor)
   = display_val.pad_decimals (d)
 has_focus ():
  = display_val
 :
  = display_val + suffix_separator + tr (suffix)

 _notification (what):
 what == NOTIFICATION_TRANSLATION_CHANGED:
  ()


 _on_slider_line_edit_gui_input (event):
 event is InputEventKey:
  event.is_pressed () and event.keycode == KEY_ESCAPE:
   ()
   ()


 _on_button_spin_up_pressed () -> void:
 s = curr_hud_step if curr_hud_step != 0.0 else (step if step != 0.0 else 1.0)
 (_hud_format (value) + s)


 _on_button_spin_down_pressed () -> void:
 s = curr_hud_step if curr_hud_step != 0.0 else (step if step != 0.0 else 1.0)
 (_hud_format (value) - s)