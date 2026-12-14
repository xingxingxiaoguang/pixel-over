extends HBoxContainer

 binding_updated

 po_object: ImportAnimationsDialog.POObject
 project_node: SpritesheetEditor

 _ready () -> void:
 po_object:
  button_import_object.text = po_object.path
  button_import_object.icon = Global.get_icon_by_type (po_object.type)
  $input_object.input_data and project_node:
   input = $input_object.input_data
   ! input.request_creation.is_connected (project_node._request_pick_dialog.bind (input)):
    .request_pick_dialog.connect (project_node._request_pick_dialog.bind (input))
   po_object.main_type == 'object':
    input_object.input_data.set_value (po_object.object)
    input_object.input_data.value_changed.connect (_input_object_value_changed)
   po_object.main_type == 'shader':
    input_object.input_data.accept_all_types = False
    input_object.input_data.allowed_object_types = ['pixel_over_shader_manager']
    input_object.input_data.set_value (po_object.object)
    input_object.input_data.value_changed.connect (_input_object_value_changed)
   po_object.main_type == 'resource':
    input_object.input_data.visible = False
    input_resource.input_data.visible = True
    input_resource.input_data.set_value (po_object.object)
    input_resource.input_data.value_changed.connect (_input_object_value_changed)




 _input_object_value_changed (value):
 .object = value
 .emit ()