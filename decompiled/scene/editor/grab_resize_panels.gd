extends Control

 GrabResizePanel

 var main_panel_path: NodePath
 var main_panel: Control = get_node_or_null (main_panel_path)

 var panel_to_resize_path: NodePath
 var panel_to_resize: Control = get_node_or_null (panel_to_resize_path)

 var parent_container: BoxContainer = get_parent ()

 var _main_min_size: Vector2 = get_viewport_rect ().size / 2

 var grab_visual: Control = get_child (0)

 _grab_tab = Vector2 ()

 _ready ():
 _is_horizontale ():
  .custom_minimum_size.x = min (200, size.x / 2)
 :
  .custom_minimum_size.y = min (200, size.y / 2)
 .size = grab_visual.custom_minimum_size

 ().get_root ().connect ('size_changed', Callable (self, '_window_size_changed'))

 _window_size_changed ():
 = get_viewport_rect ().size / 2
 ()

 _on_grab_tab_container_mouse_entered ():
 .visible = _is_panels_visible ()



 _on_grab_tab_container_mouse_exited ():
 .visible = False

 _is_panels_visible () -> bool:
 panel_to_resize and main_panel:
  panel_to_resize.visible and main_panel.visible
 :
  False

 _is_horizontale ():
 size.y < size.x




 _on_grab_tab_container_gui_input (event):
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
  event.pressed:
   = True
  event.is_action_released ('ui_click'):
   = False
 event is InputEventMouseMotion and _grab_tab and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  _is_panels_visible ():
   mouse = get_global_mouse_position ()

   _is_horizontale ():
    
   :
    old_width: int = panel_to_resize.size.x
    new_width: int
    panel_to_resize.global_position.x < global_position.x:
     = mouse.x - panel_to_resize.global_position.x - size.x / 2
    :
     = panel_to_resize.size.x + panel_to_resize.global_position.x - mouse.x + size.x / 2
    old_strech = panel_to_resize.size_flags_stretch_ratio
    .size_flags_stretch_ratio = new_width / old_width * old_strech























 _resize_above_main_min_size ():
 _is_horizontale ():
  new_height: float = 0
  .custom_minimum_size.y = new_height
  .size.y = new_height
  
 :
  new_width: float = 0
  .custom_minimum_size.x = new_width
  .size.x = new_width

 _on_color_rect_visibility_changed ():
 grab_visual.visible:
  _is_horizontale ():
   = Control.CURSOR_VSIZE
  :
   = Control.CURSOR_HSIZE
 :
  = Control.CURSOR_ARROW