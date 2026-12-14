extends VBoxContainer

 add_layer ()



 _ready ():
 button_add_layer.connect ('pressed', Callable (self, '_add_layer'))

 _add_layer ():
 .emit ()