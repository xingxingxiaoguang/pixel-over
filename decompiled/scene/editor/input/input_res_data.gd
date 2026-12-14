extends InputData

 InputResData

 render_changed ()

 var can_be_deleted: = False
 var only_allow_pick: = False
 var is_manageable: = True
 var allowed_types: = []
 var accept_all_types: = False

 icon_texture: Texture2D

 flags: = 5: set = set_flags

 save_ext_filters: = []
 load_ext_filters: = []
 additional_items: = []



 set_flags (new_value):
 = new_value
 .emit ()

 update_icon (new_icon = None):
 = None
 new_icon is Texture2D:
  = new_icon
 .emit ()

 get_resources_for_export () -> Array:
 res: = []
 export_val: = _get_value_for_export ()
 export_val is Array:
  k in export_val:
   k is PixelOverResource:
    = k.get_resources_for_export () + res
  res
 export_val is PixelOverResource:
  = export_val.get_resources_for_export () + res
  res
 []

 get_fixed_value_from_imported (new_value, from_project = get_project_node ()):
 new_value is int and from_project:
  res = from_project.get_last_loaded_res_from_id (new_value)
  res is PixelOverResource:
   res
 new_value is Array:
  tmp: = []
  k in new_value:
   k is int and from_project:
    res = from_project.get_last_loaded_res_from_id (k)
    res is PixelOverResource:
     .push_back (res)
   k is PixelOverResource:
    .push_back (k)
  tmp
 new_value

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 load ('res://scene/editor/input_resource.tscn')

 get_dictionary_data (with_metadata: = False) -> Dictionary:
 data: Dictionary = super.get_dictionary_data (with_metadata)
 .icon_texture = icon_texture
 with_metadata and data.has ('flags'):
  .flags = flags
 data

 set_data_from_dictionary (data: Dictionary):
 data.has ('icon_texture'):
  (data.icon_texture)
 data.has ('flags'):
  = data.flags
 .set_data_from_dictionary (data)



 _init (new_id: String = '', from_db = None):
 (new_id, from_db)
 = can_be_deleted
 = POAnimation.TYPE_VALUE

 _set_value (new_value) -> bool:
 old_values = value if value is Array else [value]
 changed: bool = super._set_value (new_value)
 ! changed:
  changed
 new_values = value if value is Array else [value]

 r in old_values:
  ! r is PixelOverResource:
   
  r.is_connected ('finish_loading', Callable (self, '_resource_finish_loading')):
   .disconnect ('finish_loading', Callable (self, '_resource_finish_loading'))
  r.is_connected ('render_changed', Callable (self, '_resource_render_changed')):
   .disconnect ('render_changed', Callable (self, '_resource_render_changed'))
  r.is_editable ():
   .update_ref_count ()
  .request_offload (r)


 r in new_values:
  ! r is PixelOverResource:
   
  get_project_node ():
   ()._init_inputs_manager (r)
  ! r.is_connected ('finish_loading', Callable (self, '_resource_finish_loading')):
   is_importing:
    .connect ('finish_loading', Callable (self, '_resource_finish_loading').bind (is_importing), CONNECT_ONE_SHOT)
   :
    .connect ('finish_loading', Callable (self, '_resource_finish_loading'))
  ! r.is_connected ('render_changed', Callable (self, '_resource_render_changed')):
   .connect ('render_changed', Callable (self, '_resource_render_changed'))

  r.is_editable ():
   .update_ref_count ()
 ()
 ()
 changed

 _auto_update_icon ():
 icon_texture == None and get_value () is PixelOverResource:
  (await get_value ().get_preview_texture ())

 _resource_finish_loading (err, was_importing: = False):
 .po_global.defer_call_unique (self, '__resource_finish_loading', err, was_importing)


 __resource_finish_loading (err, was_importing: = False):
 was_importing:
  = True
  value is PixelOverResource:
   ! value.is_connected ('finish_loading', Callable (self, '_resource_finish_loading')):
    .connect ('finish_loading', Callable (self, '_resource_finish_loading'))
  value is Array:
   r in value:
    ! r is PixelOverResource:
     
    ! r.is_connected ('finish_loading', Callable (self, '_resource_finish_loading')):
     .connect ('finish_loading', Callable (self, '_resource_finish_loading'))
 ()
 = False
 ()

 _resource_render_changed ():
 .emit ()
 .emit ()

 _update_save_ext_filters ():
 = []
 value is PixelOverResource:
  = value.get_export_ext ()
 value is Array and ! value.is_empty ():
  ! value.front () is PixelOverResource:
   
  = value.front ().get_export_ext ()

 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 new_value is Array:
  valid: = True
  k in new_value:
   ! k is String:
    = False
    
  valid:
   = PackedStringArray (new_value)
 new_value is PixelOverResource:
  manager = inputs_manager
  manager and ! manager is Node:
   manager == new_value:

    None
   = inputs_manager.get ('inputs_manager')
 new_value