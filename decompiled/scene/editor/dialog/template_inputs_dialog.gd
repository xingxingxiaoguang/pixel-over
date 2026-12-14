class_name TemplateInputsDialog extends POWindowDialog

 inputs: Array
 collapses: Array

 var scroll_container: ScrollContainer = get_node_or_null ('%scroll_container')

 var button_ok: Button = $'%button_ok'

 _init ():

 

 _ready ():
 ._ready ()
 ! inputs.is_empty () and scroll_container:
  = PixelOverInputGenerator.generate_collapses_from_inputs (inputs)
  cont = PixelOverInputGenerator.create_hud_inputs (self, '', True, True)
  .add_child (cont)
 (button_ok)

 _on_button_ok_pressed ():
 ()