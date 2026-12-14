extends TemplateInputsDialog

 BezierToMeshDialog

 convert (smoothness)
 ok

 input_smoothness = InputNumberData.new ('bezier_mesh_smoothness', 'db_dialog')

 _init ():
 .value_changed.connect (_input_smoothness_value_changed)
 .push_back (input_smoothness)

 _ready ():
 ._ready ()

 .emit (input_smoothness.get_value ())

 _input_smoothness_value_changed (value):
 .emit (input_smoothness.get_value ())

 _on_button_ok_pressed ():
 .emit ()
 ._on_button_ok_pressed ()