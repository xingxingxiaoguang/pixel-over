extends InputDictionaryData

 InputBonesWeightData

 set_value_from_imported (new_value, init_default = True, from_project = get_project_node ()):
 = True
 new_value is Dictionary and from_project:
  k in new_value.keys ():
   k is int:
    obj = from_project.get_last_loaded_object_from_id (k)
    obj == None:
     (from_project, new_value, init_default)
    obj is PixelOverBone2DManager:
     [obj] = new_value [k]
     .erase (k)
  .set_value_from_imported (new_value, init_default, from_project)
 :
  .set_value_from_imported (new_value, init_default, from_project)

 copy_from (copied_input: InputData, with_metadata: = False):

 .emit ()

 ('set_default', copied_input.get_value_path (copied_input.default_value))
 ('set_value', copied_input.get_value_path (copied_input.value))




 _init (new_id: String = '', from_db = None):
 (new_id, from_db)
 

 get_value_path (new_value):
 = new_value.duplicate ()
 ! inputs_manager:
  None
 k in new_value.keys ():
  k is Node and k is PixelOverBone2DManager:
   [inputs_manager.get_path_to (k)] = new_value [k]
   .erase (k)
 new_value

 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 ! new_value is Dictionary:
  None
 k in new_value.keys ():
  k is NodePath and inputs_manager:
   [inputs_manager.get_node (k)] = new_value [k]
   .erase (k)
 k in new_value.keys ():
  k is int:

   None
  ! k is Node:
   .erase (k)
  ! k is PixelOverBone2DManager:
   .erase (k)
  k.get_cont () != inputs_manager.get_cont ():
   .erase (k)
 new_value