extends InputResData

 InputResAsepriteData





 _init (new_id: String = '', from_db = None):
 (new_id, from_db)
 = ['aseprite']
 = Global.aseprite_ext




 _set_value (new_value) -> bool:
 changed: bool = super._set_value (new_value)
 changed:
  ()
 changed

 _generate_icon ():
 (get_value ().get_preview_texture () if get_value () is PixelOverResourceAseprite else None)

 __resource_finish_loading (err, was_importing: = False):
 ()
 .__resource_finish_loading (err, was_importing)

 _resource_render_changed ():
 ()
 ._resource_render_changed ()

 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 new_value is PixelOverResourceAseprite:
  new_value
 new_value is Dictionary or new_value is String or new_value is PackedStringArray:
  new_value is PackedStringArray:
   new_value.is_empty ():
    None
   = new_value [0]
  tmp: PixelOverResource = PixelOverResources.add_and_get_resource (PixelOverResourceAseprite.new (), new_value, get_project_node ())
  tmp:
   tmp
 None