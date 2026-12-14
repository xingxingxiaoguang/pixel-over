class_name MultiToggleButtonManager

 selected (button)

 buttons: = []

 cont: Container



 _init (new_cont: Container):
 = new_cont
 init_children ():
 k in buttons:
  .disconnect ('toggled', Callable (self, '_button_toggled'))
 = []
 no_selected = True
 k in cont.get_children ():
  k is Button:
   .toggle_mode = True
   .push_back (k)
   k.button_pressed:
    = False
   .connect ('toggled', Callable (self, '_button_toggled').bind (k))
 no_selected and ! buttons.is_empty ():
  .front ().button_pressed = True

 _button_toggled (value: bool, button: Button):
 value:
  k in buttons:
   k.button_pressed and k != button:
    .button_pressed = False
  .emit (button)
 :
  valid: = False
  k in buttons:
   k.button_pressed:
    = True
  ! valid:
   .button_pressed = True