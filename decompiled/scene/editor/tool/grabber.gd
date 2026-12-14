extends Control
 Grabber




 selection_updated

 var grabber: = $grabber

 GrabberType {
 ,
 

 var grabber_type: GrabberType
 var disabled: = False: set = set_disabled
 var selected: = False: set = set_selected
 var corner_radius: float = 0: set = set_corner_radius
 var grabber_scale: float = 0.5: set = set_grabber_scale

 prepared_selection: = False

 old_global_position: Vector2
 mouse_offset: = Vector2.INF

 tween: Tween

 set_grabber_scale (value: float):
 = value
 ! grabber:
  
 mat = grabber.material
 mat:
  .set_shader_parameter ('scale', value)

 set_corner_radius (value: float):
 = clamp (value, 0, 0.999)
 ! grabber:
  
 mat = grabber.material
 mat:
  .set_shader_parameter ('corner_radius', corner_radius)

 prepare_selection (value: bool):
 selected or disabled:
  = False
  
 = value
 value:
  (1)
 :
  (0)

 update_mouse_offset ():
 = global_position
 selected:
  = get_global_mouse_position () - global_position
 :
  = Vector2.INF

 get_global_mouse_with_offset ():
 get_global_mouse_position () - mouse_offset

 set_selected (value):
 = False
 disabled:
  = False
 selected != value:
  = value
  value:
   (1)
  grabber and ! Global.is_mouse_inside (grabber):
   (0)
  .emit ()

 set_disabled (value):
 = value
 value:
  (0)
 grabber and Global.is_mouse_inside (grabber):
  (1)

 _ready ():
 grabber_type == GrabberType.CROSS:
  .material.gdshader = preload ('res://shader/grabber_position.gdshader')
 .mouse_filter = mouse_filter
 .mouse_default_cursor_shape = mouse_default_cursor_shape
 grabber:
  .connect ('mouse_entered', Callable (self, '_grabber_mouse_hover').bind (1))
  .connect ('mouse_exited', Callable (self, '_grabber_mouse_hover').bind (0))
  .connect ('gui_input', Callable (self, '_grabber_gui_input'))
  .connect ('minimum_size_changed', Callable (self, '_on_grabber_minimum_size_changed'))
 (corner_radius)
 (grabber_scale)
 .connect ('po_theme_changed', Callable (self, '_po_theme_changed'))
 ()

 _po_theme_changed ():
 .material.set_shader_parameter ('color', Settings.theme_color_primary.get_value ())
 .material.set_shader_parameter ('color_accent', Settings.theme_color_text.get_value ())

 _on_grabber_minimum_size_changed ():
 grabber:
  .size = grabber.custom_minimum_size
  .material.set_shader_parameter ('ratio', grabber.size.x / grabber.size.y if grabber.size.y > 0 else 0)
  .position = - grabber.size / 2









 _grabber_mouse_hover (value: int):
 Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  
 (value)

 _grabber_gui_input (event: InputEvent):
 






 old_target: float
 _animate (target: float):
 target >= 1 and disabled:
  
 target == 0 and selected:
  
 ! grabber:
  
 mat = grabber.material
 mat and mat.get_shader_parameter ('time') != None and target != old_target:
  tween and tween.is_running ():
   .kill ()
  = create_tween ()
  .tween_property (mat, 'shader_parameter/time', target, 0.1)
  = target