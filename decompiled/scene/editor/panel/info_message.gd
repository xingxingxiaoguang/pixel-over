extends PanelContainer

 var text: = ''
 var details: = ''

 _ready ():
 h_box_container / label.text = text
 .connect ('po_theme_changed', Callable (self, '_po_theme_changed'))
 ()
 details != '':
  popup = $h_box_container / icon_details.get_popup ()
  .add_item (details)
  .set_item_disabled (0, True)

 :
  h_box_container / icon_details.hide ()

 _po_theme_changed ():
 h_box_container / texture_rect.modulate = Settings.theme_color_text.get_value ()
 h_box_container / label.set ('theme_override_colors/font_color', Settings.theme_color_text.get_value ())
 h_box_container / icon_details.get_popup ().set ('theme_override_colors/font_disabled_color', Settings.theme_color_text.get_value ())