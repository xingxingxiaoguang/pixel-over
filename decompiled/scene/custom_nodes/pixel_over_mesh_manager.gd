extends PixelOverVisual3DManager

 PixelOverMeshManager

 input_mesh: = InputResMeshData.new ('mesh')

 input_filter: = InputBoolData.new ('filter')
 input_mipmaps: = InputBoolData.new ('mipmaps')
 input_repeat: = InputBoolData.new ('repeat')
 input_mtls: = InputResMaterialsData.new ('mtls')

 need_set_mesh_and_mats: = False



 init_resources (meta: Dictionary):
 .set_value_from_imported (meta.get ('resource_data', None))
 mat_paths: Array = meta.get ('mat_paths', [])
 ! mat_paths.is_empty ():
  .set_value_from_imported (PackedStringArray (mat_paths))
  
 mat_path: String = meta.get ('mat_path', '')
 mat_path == '' and input_mesh.get_value () is PixelOverResource:
  path: String = input_mesh.get_value ().get_path ()
  path.get_extension ().to_lower () == 'obj':
   = ObjParse.search_mtl_path (path)
  path.get_extension ().to_lower () == 'vox':
   = path
 mat_path != '':
  .set_value_from_imported (mat_path)

 set_repeat (value: bool):
 ()
 
 input_mtls.get_value () is Array:
  k in input_mtls.get_value ():
   .input_repeat.request_set_value (value)

 set_mipmaps (value: bool):
 ()
 
 input_mtls.get_value () is Array:
  k in input_mtls.get_value ():
   .input_mipmaps.request_set_value (value)

 set_filter (value: bool):
 ()
 
 input_mtls.get_value () is Array:
  k in input_mtls.get_value ():
   .input_filter.request_set_value (value)

 set_fill_color (new_value: Color):
 po_node and po_node.get_mesh ():
  k in po_node.get_mesh ().get_surface_count ():
   .get_mesh ().surface_get_material (k).albedo_color = new_value
  ()



 _calc_flags ():
 input_mtls.get_value () is Array:
  
 filters: = Global.po_image.compute_filter (input_filter, input_mipmaps, input_repeat)
 po_node:
  mesh = get_mesh ()
  ! mesh:
   
  s in mesh.get_surface_count ():
   mat: Material = mesh.surface_get_material (s)
   mat is BaseMaterial3D:
    .texture_filter = filters.material_texture_filter
    .texture_repeat = filters.repeat
  ()

 _init ():
 ()
 

 _before_ready ():
 = tr ('Mesh')
 = 'mesh'
 = Global.mesh_icon

 _ready ():
 ._ready ()
 ('pixel_over_mesh_manager')

 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_mesh.tscn').instantiate ()

 po_node

 set_mesh (resource: PixelOverResourceMesh):
 resource:
  resource.is_resource_ready ():
   = True



 set_mtls (resource):
 = True






 _set_materials (new_mats: Dictionary):
 is_instance_valid (po_node):
  .set_materials (new_mats)
  ()
  ()

 _update_icon ():
 input_mesh and po_node:
  .update_icon (po_node.get_mesh ())

 _set_mesh_and_mats ():
 new_mesh: Mesh
 input_mesh.value and input_mesh.value.is_resource_ready ():
  = input_mesh.value.get_mesh ()
 .mesh = new_mesh
 new_mats = input_mtls.get_materials ()
 .visible = ! input_mtls.value is Array
 .visible = input_mipmaps.visible
 .visible = input_mipmaps.visible
 is_instance_valid (po_node) and new_mesh is Mesh:
  .set_mesh (new_mesh.duplicate ())
  .set_materials (new_mats)
  ()
  ()
  .emit ()
  ()

 _process (delta: float) -> void:
 need_set_mesh_and_mats:
  ()
  = False
 (delta)