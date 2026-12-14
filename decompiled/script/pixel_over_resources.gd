extends Node

 resource_added (new_resource)
 resources_reloaded ()


 resources: Array:
 :
  _get_alive_resources ()
 _resources_refs: Array [WeakRef] = []
 id_count: int = 0

 resources_loading: Array = []


 offload_check_delay_ms: = 1000
 _offload_candidates: = {}
 _last_offload_check_ms: = 0

 get_all_resources_class ():
 [PixelOverResourceImage, PixelOverResourceImageMap, PixelOverResourceImageFrames, PixelOverResourceImageFramesMap, PixelOverResourceSpriteSheetImageFrames, PixelOverResourceAseprite, PixelOverResourceAsepriteImageFrames, PixelOverResourceMaterial, PixelOverResourceMtl, PixelOverResourceObj, PixelOverResourceVox, PixelOverResourceScene3d]

 get_best_resource_for_path (path: String) -> PixelOverResource:
 ext = path.get_extension ().to_lower ()
 k in get_all_resources_class ():
  ext in k.get_external_ext () + k.get_internal_ext ():
   k.new ()
 None

 get_best_resource_for_data (data: Dictionary) -> PixelOverResource:
 data.has ('type'):
  k in get_all_resources_class ():
   data ['type'] == k.get_type ():
    k.new ()
 data.has ('path'):
  get_best_resource_for_path (data ['path'])
 None

 add_and_get_resource (new_resource: PixelOverResource, from, main: Node = None, make_unique: = False) -> PixelOverResource:
 path: = ''
 from_clipboard: = False
 ! new_resource:
  None
 from is Dictionary:
  = from.get ('clipboard', False)
  from.has ('path'):
   new_path = from ['path']
   new_path is String:
    main:
     = PixelOverFile.get_fixed_abs_path (new_path, main.old_location.get_base_dir (), main.project_save_path.get_base_dir ())
    = new_path
   ['path'] = path
  ['from_project'] = main
 from is PixelOverResource:
  = from.get_path ()
 from is String:
  = from
 from is PackedStringArray:
  ! from.is_empty ():
   = from [0]
 path == '' and from is String:
  None
 ! has_resource_path (new_resource, path) or make_unique:
  make_unique:
   .input_path.prevent_copy = True
  (new_resource)
  (new_resource, main)
  from_clipboard:
   .set_resource_from_clipboard ()
  from is Dictionary:
   .set_resource_from_import (from)
  from is PixelOverResource:
   .set_resource_from_resource (from)
  :
   .set_resource_from_path (path)
 :
  from is PixelOverResource:
   = from
   (new_resource, main)
  from is Dictionary:
   old_res: = get_resource_from_path (new_resource, path)
   = old_res
   (new_resource, main)
   .set_resource_from_import (from)
  :
   old_res: = get_resource_from_path (new_resource, path)
   = old_res
   (new_resource, main)
   .input_saving_mode.set_value (Settings.resource_saving_mode.get_value ())
   .set_resource_from_path (path)
 new_resource


 _init_resource_to_project (new_resource, project_node):
 project_node:
  ._init_inputs_manager (new_resource)

 has_resource_path (new_resource: PixelOverResource, path: String) -> bool:
 get_resource_from_path (new_resource, path) != None

 get_resource_from_path (new_resource: PixelOverResource, path: String) -> PixelOverResource:

 path == '':
  None
 tmp in resources:
  tmp is PixelOverResource:
   (new_resource == None or new_resource.get_script () == tmp.get_script ()) and tmp.input_path.is_values_equal_approx (tmp.input_path.get_value (), path):
    tmp
 None

 delete_resource (resource: PixelOverResource):
 _erase_resource (resource):
  .delete ()

 delete_unused_resources ():
 to_erase: = []
 resource in resources:
  .update_ref_count ()
  resource.get_ref_count_cached () == 0:
   .push_back (resource)
 resource in to_erase:
  (resource)
  .delete ()

 delete_all_resources ():
 resource in resources:
  (resource)
  .delete ()



 request_offload (resource: PixelOverResource):
 resource.has_method ('offload'):
  [resource.get_instance_id ()] = weakref (resource)

 add_resource_loading (resource: PixelOverResource):
 ! resource in resources_loading:
  .push_back (resource)

 add_resource (new_resource: PixelOverResource):
 ! new_resource in resources:
  .push_back (weakref (new_resource))
  .register_dependencies.connect (_register_dependencies)
  .emit (new_resource)

 reload_resources (local_project = None):
 Settings.resource_auto_reload.get_value ():
  valid: = False
  resource in resources:
   is_instance_valid (local_project) and ! local_project.has_manager (resource):
    
   resource.modified_time < FileAccess.get_modified_time (resource.get_path ()):
    .refresh_recent = False
    .set_resource_from_path (resource.get_path ())
    = True
  valid:
   .emit ()


 _get_alive_resources () -> Array:
 res: = []
 idx in range (_resources_refs.size () - 1, -1, -1):
  r = _resources_refs [idx].get_ref ()
  r:
   .push_front (r)
  :
   .remove_at (idx)
 res

 _erase_resource (resource: PixelOverResource) -> bool:
 idx in _resources_refs.size ():
  _resources_refs [idx].get_ref () == resource:
   .remove_at (idx)
   True
 False

 _process (delta: float) -> void:
 idx in range (resources_loading.size () - 1, -1, -1):
  resource: PixelOverResource = resources_loading [idx]
  ! resource.update_loading_resource ():
   .erase (resource)
 ()

 _offload_unused_candidates ():
 _offload_candidates.is_empty () or Time.get_ticks_msec () - _last_offload_check_ms < offload_check_delay_ms:
  
 projects = Global.get_all_projects ()
 projects == None:
  
 used: = {}
 p in projects:
  p.loading:
   
  r in p.get_all_resources (p.get_po_children_recursive (), p.get_all_animations (), False, False):
   [r] = True
 = Time.get_ticks_msec ()
 candidates: = _offload_candidates
 = {}
 w in candidates.values ():
  r = w.get_ref ()
  r and ! used.has (r):
   .offload_async ()

 _notification (what):
 what == MainLoop.NOTIFICATION_APPLICATION_FOCUS_IN:
  ()

 _register_dependencies (paths: PackedStringArray, resource: PixelOverResource):
 res: = []
 k in paths:
  r = add_and_get_resource (get_best_resource_for_path (k), k)
  ! r == None:
   .push_back (r)
 .dependencies = res