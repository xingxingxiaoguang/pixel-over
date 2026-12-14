extends PixelOverResource

 PixelOverResourceMesh

 mesh: Mesh

 func get_internal_ext () -> Array:
 ['mesh']

 func get_type () -> String:
 'mesh'

 func get_external_ext () -> Array:
 []

 get_export_ext () -> Array:
 res: Array = super.get_export_ext ()
 ! 'mesh' in res:
  .push_back ('mesh')
 res

 get_mesh () -> Mesh:
 is_resource_ready ():
  mesh
 :
  None

 get_materials () -> Dictionary:
 get_mesh ():
  mats: = {}
  k in mesh.get_surface_count ():
   [mesh.surface_get_name (k)] = mesh.surface_get_material (k)
  mats
 :
  {}

 get_arr_materials () -> Array:
 get_materials ().values ()




 _handle_set_resource_from_data_err (data: Dictionary, err: int):
 k in data:
  d = data [k]
  d is Mesh:
   (d)
   ()
   ()

 _set_resource (new_resource):
 ._set_resource (new_resource)
 = resource

 _is_valid_resource_type (new_res: Variant):
 new_res is Mesh