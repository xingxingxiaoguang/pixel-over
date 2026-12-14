extends PanelContainer

 FocusPanelContainer

 var bg_color_normal: = Color ('#333c57')
 var bg_color_focus: = Color ('#37405b')

 var border_color_normal: = Color ('#202338')
 var border_color_focus: = Color ('#41a6f6')


 var panel: StyleBox = get ('theme_override_styles/panel')
 tween: Tween

 _ready ():
 ()
 ('theme_override_styles/panel', panel.duplicate ())
 = get ('theme_override_styles/panel')
 (False)
 ('gui_input', Callable (self, '_on_focus_panel_container_gui_input'))
 .connect ('po_theme_changed', Callable (self, '_theme_updated'))

 _theme_updated ():
 = Settings.theme_color_normal.get_value ()
 = Settings.theme_color_normal.get_value ()
 .v += 0.025
 .border_color = Settings.theme_color_darker.get_value ()
 .bg_color = bg_color_normal

 _input (_event):
 is_visible_in_tree ():
  Global.is_mouse_inside (self):
   (True)
  :
   (False)

 _animate (focus: bool):
 tween and tween.is_running ():
  .kill ()
 = create_tween ()
 .tween_property (panel, 'bg_color', bg_color_focus if focus else bg_color_normal, 0.1)


 _on_focus_panel_container_gui_input (event):
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
  event.pressed:
   get_viewport ().gui_get_focus_owner ():
    ().gui_get_focus_owner ().release_focus ()