extends InputResData

 InputResMaterialsData


 mesh: Mesh

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 load ('res://scene/editor/input_mtl.tscn')

 get_materials () -> Array:
 value is PixelOverResourceMtl:
  ! mesh:
   value.get_arr_materials ()
  mats = value.get_materials ()
  arr_mats = value.get_arr_materials ()
  res: = []
  k in mesh.get_surface_count ():
   mats is Dictionary and mats.has (mesh.surface_get_name (k)):
    .push_back (mats [mesh.surface_get_name (k)])
   arr_mats.size () > k:
    .push_back (arr_mats [k])
  res
 value is PixelOverResource:
  value.get_arr_materials ()
 value is Array:
  res: = []
  v in value:
   v is PixelOverResourceMaterial:
    .push_back (v.material)
  res
 []



 _init (new_id: String = ''):
 (new_id)
 = ['mtl', 'vox']
 = Global.mat_3d_ext + Global.mats_3d_ext + ['vox'] + Global.scene_3d_ext

 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 new_value is PackedStringArray:
  new_value.is_empty ():
   None
  valid = True
  n in new_value:
   ! n.get_extension ().to_lower () in Global.mat_3d_ext:
    = False
  valid:
   res: = []
   n in new_value:
    .push_back (PixelOverResources.add_and_get_resource (PixelOverResourceMaterial.new (), n, get_project_node ()))
   res
  = new_value [0]
 new_value is PixelOverResourceMaterial:
  [new_value]
 new_value is PixelOverResource:
  ! new_value.has_method ('get_arr_materials'):
   None
  new_value
 new_value is Array:
  n in new_value:
   ! n is PixelOverResourceMaterial:
    None
  new_value
 new_value is Dictionary or new_value is String:
  new_res: PixelOverResource
  new_value is String:
   = PixelOverResources.get_best_resource_for_path (new_value)
  new_value is Dictionary:
   = PixelOverResources.get_best_resource_for_data (new_value)
  ! new_res or ! new_res.has_method ('get_arr_materials'):
   None
  tmp: PixelOverResource = PixelOverResources.add_and_get_resource (new_res, new_value, get_project_node ())
  tmp:
   (tmp)

 None