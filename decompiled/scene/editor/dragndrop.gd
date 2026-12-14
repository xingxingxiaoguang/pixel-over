extends PanelContainer

 var text_button: = ''
 var disabled: = False: set = set_disabled

 open_file_dialog ()

 set_disabled (value: bool):
 = value
 button_open_files.disabled = value

 _ready ():
 text_button != '':
  button_open_files.text = tr (text_button)
 .connect ('po_theme_changed', Callable (self, '_po_theme_changed'))
 ()

 _on_button_open_files_pressed ():
 .emit ()

 _po_theme_changed ():
 v_box_container / texture_rect.modulate = Settings.theme_color_text.get_value ()