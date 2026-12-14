extends InputResData

 InputResMeshData

 icon_mesh: Mesh

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 preload ('res://scene/editor/input_mesh.tscn')

 update_icon (new_icon = None):
 new_icon is Mesh:
  = new_icon
  .emit ()


 _init (new_id: String = ''):
 (new_id)
 = ['obj', 'vox']
 = Global.model_3d_ext

 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 new_value is PackedStringArray:
  new_value.is_empty ():
   None
  model_path: = ''
  k in new_value:
   Global.is_model_3d (k):
    = k
  = model_path
 new_value is PixelOverResourceMesh:

  new_value
 new_value is Dictionary or new_value is String:
  new_res: PixelOverResource
  new_value is String:
   = PixelOverResources.get_best_resource_for_path (new_value)
  new_value is Dictionary:
   = PixelOverResources.get_best_resource_for_data (new_value)
  new_res is PixelOverResourceMesh:
   = PixelOverResources.add_and_get_resource (new_res, new_value, get_project_node ())
   new_res:
    new_res
 new_value is Mesh:
  tmp: PixelOverResourceMesh = PixelOverResources.add_and_get_resource (PixelOverResourceMesh.new (), {'data': new_value}, get_project_node ())
  tmp:
   (tmp)
 None