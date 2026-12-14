extends Control

 KeyCurve

 var texture_button: = $texture_rect

 selected: = False: set = set_selected
 idx: = -1

 fill_color: = Color.WHITE: set = set_fill_color
 color_normal: = Color.WHITE
 color_pressed: = Color.WHITE
 old_pos: float

 set_fill_color (new_color: Color):
 = new_color
 (selected)


 set_selected (value: bool):

 = value
 (value)

 _update_button (value: bool):
 texture_button:
  .material.set_shader_parameter ('fill_color', color_pressed if value else color_normal)

 _ready ():
 ()
 (False)
 .connect ('po_theme_changed', Callable (self, '_po_theme_changed'))


 _po_theme_changed ():
 = Settings.theme_color_text.get_value ()
 = Settings.theme_color_primary.get_value ()
 .material.set_shader_parameter ('outline_color', Settings.theme_color_darker.get_value ())
 color_rect.color = Settings.theme_color_darker.get_value ()
 (selected)