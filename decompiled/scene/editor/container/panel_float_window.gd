class_name PanelFloatWindow extends Window



 request_dock (panel_id: String)
 rect_updated (panel_id: String)

 panel_input (event: InputEvent)

 min_window_size: = Vector2i (220, 160)
 default_window_size: = Vector2i (320, 420)
 content_margin: = 4

 panel_id: String = ''


 restore_rect: Array = []


 container: MarginContainer

 _init ():
 = min_window_size
 = default_window_size
 background: = PanelContainer.new ()
 .name = 'background'
 .set_anchors_preset (Control.PRESET_FULL_RECT)
 (background)
 = MarginContainer.new ()
 .name = 'container'
 constant in ['margin_left', 'margin_top', 'margin_right', 'margin_bottom']:
  .add_theme_constant_override (constant, content_margin)
 .add_child (container)
 .connect (_window_input)
 .connect (_close_requested)
 .connect (_rect_updated)
 .connect (_rect_updated)

 init_panel (panel: Dictionary, rect: Array, maximized: = False, screen: = -1):
 = panel.id
 = 'float_' + panel.id
 = tr (panel.text)

 screen >= 0 and screen < DisplayServer.get_screen_count ():
  = screen
 rect.size () == 4:
  = Vector2i (int (rect [0]), int (rect [1]))
  new_size: = Vector2i (int (rect [2]), int (rect [3]))

  = Vector2i (mini (min_window_size.x, new_size.x), mini (min_window_size.y, new_size.y))
  = new_size
  = [position.x, position.y, size.x, size.y]
 maximized:
  = Window.MODE_MAXIMIZED


 set_page (page: Control):
 page.get_parent () == container:
  
 page.is_inside_tree ():
  .reparent (container)
 :
  .add_child (page)
 .visible = True

 get_page () -> Control:
 c in container.get_children ():
  c is Control:
   c
 None


 get_rect_array () -> Array:
 is_maximized () and restore_rect.size () == 4:
  restore_rect
 [position.x, position.y, size.x, size.y]

 is_maximized () -> bool:
 mode == Window.MODE_MAXIMIZED

 get_screen () -> int:
 current_screen



 _window_input (event: InputEvent):
 .emit (event)


 _unhandled_key_input (event: InputEvent):
 ! event.is_pressed () or event.is_echo ():
  
 project = get_parent ()
 project and project.has_method ('handle_panel_shortcut'):
  project.handle_panel_shortcut (event):
   ()

 _close_requested ():
 .emit (panel_id)

 _rect_updated ():

 mode == Window.MODE_WINDOWED:
  = [position.x, position.y, size.x, size.y]
 panel_id != '':
  .emit (panel_id)