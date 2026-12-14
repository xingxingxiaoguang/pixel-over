extends ColorPickerButton


 var border_color_normal: = Color ('#262b4400')
 var border_color_pressed: = Color ('#41a6f6')
 var bg_color: Color = Color ('262b44')
 var dark_bg: = True
 var with_border: = True

 _ready ():

 .connect ('po_theme_changed', Callable (self, '_po_theme_changed'))

 ('button_down', Callable (self, '_change_color').bind (border_color_pressed))
 ('button_up', Callable (self, '_change_color').bind (border_color_normal))
 ('focus_entered', Callable (self, '_change_color').bind (border_color_pressed))
 ('focus_exited', Callable (self, '_change_color').bind (border_color_normal))
 ()

 _change_color (color: Color):
 panel.get ('theme_override_styles/panel').set ('border_color', color)

 _po_theme_changed ():
 = Settings.theme_color_darker.get_value ()
 ! with_border:
  .a = 0
 = Settings.theme_color_primary.get_value ()
 dark_bg:
  = Settings.theme_color_dark.get_value ()
 :
  = Settings.theme_color_normal.get_value ()
  .v += 0.05
 rounded_corner.material.set_shader_parameter ('fill_color', bg_color)
 ('_change_color', border_color_normal)