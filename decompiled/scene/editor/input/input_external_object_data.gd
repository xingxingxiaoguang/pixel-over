class_name InputExternalObjectData extends InputData

 request_create_new

 allowed_object_types: = []
 can_be_deleted: = True
 input_text_data: InputTextData

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 load ('res://scene/editor/input_external_object.tscn')

 get_fixed_value_from_imported (new_value, from_project = get_project_node ()):
 new_value is int and from_project:
  tmp = from_project.get_last_loaded_object_from_id (new_value, allowed_object_types)
  tmp:
   tmp
 new_value

 get_resources_for_export () -> Array:
 export_val: = _get_value_for_export ()
 export_val is Object:
  export_val.get_resources_for_export ()
 []



 _init (new_id: String = '', from_db = None):
 (new_id, from_db)
 = True

 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 new_value is Object and new_value.get ('type') in allowed_object_types:
  new_value
 None