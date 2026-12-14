extends InputData

 InputMultiObjectData

 var allowed_object_types: = []
 var accept_all_types: = False


 candidates_provider: Callable

 get_candidates () -> Array:
 candidates_provider.is_valid ():
  res = candidates_provider.call ()
  res is Array:
   res
 []

 is_allowed_object (object) -> bool:
 object is Node and object.is_in_group ('pixel_over_inputs_manager'):
  accept_all_types:
   True
  k in allowed_object_types:
   object.is_in_group (k):
    True
 False


 is_object_picked (object) -> bool:
 ! value is Array or ! object is Node:
  False
 node = object
 node is PixelOverInputsManager:
  node in value and ! node.is_deleted ():
   True
  = node.get_parent ()
 False

 is_directly_picked (object) -> bool:
 value is Array and object in value

 copy_from (copied_input: InputData, with_metadata: = False):
 with_metadata:
  = copied_input.allowed_object_types
  = copied_input.accept_all_types
 .emit ()

 get_dictionary_data (with_metadata: = False) -> Dictionary:
 data: Dictionary = super.get_dictionary_data (with_metadata)
 with_metadata:
  .allowed_object_types = allowed_object_types
  .accept_all_types = accept_all_types
 data

 set_data_from_dictionary (data: Dictionary):
 data.has ('allowed_object_types'):
  = data.allowed_object_types
 data.has ('accept_all_types'):
  = data.accept_all_types
 .set_data_from_dictionary (data)

 set_value_from_imported (new_value, init_default = True, from_project = get_project_node ()):
 = True
 new_value is Array:
  res: = []
  missing: = False
  k in new_value:
   k is int and from_project:
    obj = from_project.get_last_loaded_object_from_id (k)
    obj == None:
     = True
    is_allowed_object (obj):
     .push_back (obj)
   is_allowed_object (k):
    .push_back (k)
  missing and from_project:
   (from_project, new_value, init_default)
  :
   .set_value_from_imported (res, init_default, from_project)
 :
  .set_value_from_imported (new_value, init_default, from_project)

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 load ('res://scene/editor/input_multi_object.tscn')



 _get_a_valid_value ():
 []

 _get_value_for_export () -> Variant:
 v = super._get_value_for_export ()
 v is Array:
  res: = []
  k in v:
   is_instance_valid (k) and ! k.is_deleted ():
    .push_back (k)
  res
 v

 _fix_new_value (new_value):
 new_value == None or new_value is Dictionary:

  []
 ! new_value is Array:
  = [new_value]
 res: = []
 k in new_value:
  obj = k
  obj is NodePath and inputs_manager:
   = inputs_manager.get_node_or_null (obj)
  is_allowed_object (obj) and ! (obj in res):
   .push_back (obj)
 res