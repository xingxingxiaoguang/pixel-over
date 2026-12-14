extends InputResData

 InputResScene3DData

 icon_aabb: AABB

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 load ('res://scene/editor/input_scene3d.tscn')

 update_icon (new_icon = None):
 new_icon is AABB:
  = new_icon
  .emit ()


 _init (new_id: String = ''):
 (new_id)
 = ['scene3d']
 = Global.scene_3d_ext

 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 new_value is PixelOverResourceScene3d:
  new_value
 new_value is Dictionary or new_value is String or new_value is PackedStringArray:
  new_res: PixelOverResource

  new_value is PackedStringArray and ! new_value.is_empty ():
   = new_value [0]


  = PixelOverResourceScene3d.new ()
  new_res:
   tmp: PixelOverResource = PixelOverResources.add_and_get_resource (new_res, new_value, get_project_node ())
   tmp:
    (tmp)
 None