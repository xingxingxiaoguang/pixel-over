extends Control

 var offset: = Vector2.ZERO

 control_input

 _ready ():
 texture_rect.position += offset
 .connect ('po_theme_changed', Callable (self, '_po_theme_changed'))
 ()
 ('_after_ready')
 _after_ready ():
 = get_parent ()
 control_input is MenuButtonInput:
  .connect ('values_updated', Callable (self, '_update_badge').bind (control_input.linked_inputs))
  (control_input.linked_inputs)
 _po_theme_changed ():
 texture_rect.modulate = Settings.theme_color_danger.get_value ()

 _update_badge (inputs):
 texture_rect.visible = False
 k in inputs:
  ! k.get_value ():
   texture_rect.visible = True