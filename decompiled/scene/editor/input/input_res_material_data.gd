class_name InputResMaterialData extends InputResData

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 load ('res://scene/editor/input_material.tscn')



 _init (new_id: String = ''):
 (new_id)
 = ['material']
 = Global.mat_3d_ext

 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 new_value is PackedStringArray:
  ! new_value.is_empty ():
   = new_value [0]
 new_value is PixelOverResourceMaterial:
  new_value
 new_value is Dictionary or new_value is String:
  tmp: PixelOverResourceMaterial = PixelOverResources.add_and_get_resource (PixelOverResourceMaterial.new (), new_value, get_project_node ())
  tmp:
   (tmp)
 new_value is Material or new_value is PackedByteArray:
  tmp: PixelOverResourceMaterial = PixelOverResources.add_and_get_resource (PixelOverResourceMaterial.new (), {'data': new_value}, get_project_node ())
  tmp:
   (tmp)
 None