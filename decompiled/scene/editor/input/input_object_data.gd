class_name InputObjectData extends InputData

 request_creation (type)
 request_pick_dialog ()

 var allowed_object_types: = []
 var accept_all_types: = False
 var main_type: = ''
 var allow_create_new: = True
 var select_object_on_click: = True
 var auto_set_to_child: = True

 var clear_on_object_deleted: = True

 var input_as_select: = False


 NULL_ID: = -1

 get_value_path (new_value):
 ! inputs_manager:
  None
 ! new_value is Node:
  None
 inputs_manager.get_path_to (new_value)

 copy_from (copied_input: InputData, with_metadata: = False):
 with_metadata:
  = copied_input.allowed_object_types
  = copied_input.main_type
  = copied_input.auto_set_to_child
  = copied_input.clear_on_object_deleted
  = copied_input.input_as_select

 .emit ()

 ! inputs_manager:
  (copied_input.default_value)
  (copied_input.value)
  

 ('set_default', copied_input.get_value_path (copied_input.default_value))
 ('set_value', copied_input.get_value_path (copied_input.value))




 copy_remapped_from (copied_input: InputData, map: Dictionary, snapshot: Dictionary = {}):
 ! copied_input is InputObjectData:
  
 copied_default = copied_input.get_object_from_path (snapshot.default_value) if snapshot.has ('default_value') else copied_input.default_value
 copied_value = copied_input.get_object_from_path (snapshot.value) if snapshot.has ('value') else copied_input.value
 (_get_remapped_object (copied_input, copied_default, map))
 (_get_remapped_object (copied_input, copied_value, map))


 get_object_from_path (path):
 ! path is NodePath or path.is_empty () or ! inputs_manager:
  None
 inputs_manager.get_node_or_null (path)

 get_dictionary_data (with_metadata: = False) -> Dictionary:
 data: Dictionary = {'default_value': get_value_path (default_value), 'value': get_value_path (value)}
 with_metadata:
  .allowed_object_types = allowed_object_types
  .main_type = main_type
  .auto_set_to_child = auto_set_to_child
  .clear_on_object_deleted = clear_on_object_deleted
  .input_as_select = input_as_select
 data

 set_data_from_dictionary (data: Dictionary):
 data.has ('allowed_object_types'):
  = data.allowed_object_types
 data.has ('main_type'):
  = data.main_type
 data.has ('auto_set_to_child'):
  = data.auto_set_to_child
 data.has ('clear_on_object_deleted'):
  = data.clear_on_object_deleted
 data.has ('input_as_select'):
  = data.input_as_select
 .set_data_from_dictionary (data)


 get_value_for_export (for_project = get_project_node ()) -> Variant:
 export_value = _get_value_for_export ()
 export_value == None:
  None
 get_fixed_value_for_export (for_project, export_value)

 get_fixed_value_for_export (for_project = get_project_node (), v: Variant = None) -> Variant:
 v == None:
  NULL_ID
 super (for_project, v)

 get_fixed_value_from_imported (new_value, from_project = get_project_node ()):
 new_value is int and new_value == NULL_ID:
  None
 new_value is int and from_project:
  obj = from_project.get_last_loaded_object_from_id (new_value)
  obj == None:
   None
  is_allowed_object (obj):
   obj
 new_value

 set_value_from_imported (new_value, init_default = True, from_project = get_project_node ()):
 = True
 new_value is int and new_value == NULL_ID:
  = None
 new_value is int and from_project:
  obj = from_project.get_last_loaded_object_from_id (new_value)
  obj == None:
   (from_project, new_value, init_default)
  is_allowed_object (obj):
   .set_value_from_imported (obj, init_default, from_project)
 :
  .set_value_from_imported (new_value, init_default, from_project)

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 input_as_select:
  load ('res://scene/editor/input_object_select.tscn')
 load ('res://scene/editor/input_object.tscn')


 get_allowed_objects (project = get_project_node ()) -> Array:
 res: = []
 project and 'main_canvas' in project and is_instance_valid (project.main_canvas):
  (project.main_canvas, res)
 res

 is_allowed_object (object) -> bool:
 accept_all_types:
  True
 object is Node:
  ! object.is_in_group ('pixel_over_inputs_manager'):
   False
  inputs_manager and object.get_cont () != inputs_manager.get_cont () and object.get_project_node () != inputs_manager.get_project_node ():
   False
  k in allowed_object_types:
   object.is_in_group (k):
    True
 False



 _add_allowed_objects (po_m: PixelOverNodeManager, res: Array) -> void:
 po_m.is_deleted ():
  
 ! po_m is PixelOverMultiManager and is_allowed_object (po_m):
  .append (po_m)
 k in po_m.get_po_children ():
  (k, res)

 _get_a_valid_value ():
 None

 _set_value (new_value) -> bool:
 old_value = value
 changed: bool = super._set_value (new_value)
 changed:

  (old_value)


  inputs_manager and is_instance_valid (value) and value is PixelOverNodeManager:
   not value.deletion_updated.is_connected (_object_deleted):
    .deletion_updated.connect (_object_deleted)
   not value.transform_changed.is_connected (resync):
    .transform_changed.connect (resync)
 changed

 _disconnect_object (object):
 ! is_instance_valid (object) or ! object is PixelOverNodeManager:
  
 object.deletion_updated.is_connected (_object_deleted):
  .deletion_updated.disconnect (_object_deleted)
 object.transform_changed.is_connected (resync):
  .transform_changed.disconnect (resync)

 _object_deleted (val: bool):
 ! clear_on_object_deleted:

  ()
 val:

  project = get_project_node ()
  project and project.has_method ('is_po_node_deleting') and project.is_po_node_deleting (inputs_manager):
   



  deleted_object = value
  (None)
  is_instance_valid (deleted_object) and deleted_object.has_method ('add_cleared_reference'):
   .add_cleared_reference (self)

 _get_remapped_object (copied_input: InputObjectData, object, map: Dictionary):
 ! is_instance_valid (object):
  None
 map.has (object):
  map [object]
 is_allowed_object (object):
  object

 _fix_new_value (copied_input.get_value_path (object))

 _init (new_id: String = '', from_db = None):
 (new_id, from_db)
 = True

 = POAnimation.TYPE_VALUE

 _fix_new_value (new_value):
 new_value is NodePath and inputs_manager:
  = inputs_manager.get_node_or_null (new_value)
 is_allowed_object (new_value):
  new_value
 None

 _on_dropdown_item_pressed (id: int):
 id:
  :
   .emit (main_type)
  :
   .emit ()
  :
   (None)