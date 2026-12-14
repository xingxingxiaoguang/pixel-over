extends TemplateInputsDialog

 create_new_project (default_data)

 input_shader_select_items: = []
 input_canvas_size = InputVec2Data.new ('dialog_canvas_max_size', 'db_dialog')
 input_layer_select = InputSelectData.new ('dialog_layer_select', 'db_dialog')
 input_shader_select = InputSelectData.new ('dialog_shader_select', 'db_dialog')

 _init ():
 .push_back (input_canvas_size)
 .push_back (input_layer_select)
 .push_back (input_shader_select)

 _ready ():
 ._ready ()
 '%button_ok'.connect ('pressed', Callable (self, '_create_new_project'))
 .connect ('value_changed', Callable (self, '_canvas_size_value_changed'))

 _canvas_size_value_changed (value):
 .toggle_alert = value.x > 2048 or value.y > 2048

 _create_new_project ():
 .layer_default_type.set_value (input_layer_select.get_value ())
 .canvas_max_size.set_value (input_canvas_size.get_value ())
 default_data: = {
  : input_canvas_size.get_value (),
  : input_shader_select.get_value (),
  : input_layer_select.get_value ()
 
 .emit (default_data)
 ()


 _on_new_project_dialog_about_to_show ():

 .set_items (input_shader_select_items)
 .set_value (Global.default_shader)
 

 _input_shader_select_request_create_new ():
 