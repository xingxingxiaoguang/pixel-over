extends PixelOverResource

 PixelOverResourceAseprite

 ase_file: AsepriteImporter.AsepriteFile

 func get_type () -> String:
 'aseprite'

 func get_external_ext () -> Array:
 Global.aseprite_ext

 func get_internal_ext () -> Array:
 []

 get_ase_file () -> AsepriteImporter.AsepriteFile:
 ! is_resource_ready ():
  None
 ase_file

 get_layer_images (layer_index: int) -> Array:
 res: = []
 ase_file == None:
  res
 frame_idx in ase_file.frames.size ():
  .push_back (ase_file.get_layer_image (layer_index, frame_idx))
 res

 get_flat_images () -> Array:
 res: = []
 ase_file == None:
  res
 frame_idx in ase_file.frames.size ():
  .push_back (ase_file.get_flat_image (frame_idx))
 res

 get_frame_durations () -> PackedInt32Array:
 ase_file == None:
  PackedInt32Array ()
 ase_file.get_frame_durations ()



 set_resource_from_resource (po_resource: PixelOverResource):
 (po_resource)
 po_resource is PixelOverResourceAseprite and po_resource != self:
  = po_resource.ase_file
  ()

 get_preview_texture () -> Texture2D:
 ase_file == None or ase_file.frames.is_empty ():
  None
 ImageTexture.create_from_image (ase_file.get_flat_image (0))



 _load_resource_from_path (path, path_over: String = ''):
 parsed: = AsepriteImporter.parse (path)
 parsed == None:
  ERR_FILE_CANT_OPEN
 parsed.error != OK:
  parsed.error
 = parsed
 ()
 OK

 _handle_set_resource_from_data_err (data: Dictionary, err: int):
 k in data:
  ! k is String:
   
  data [k] is PackedByteArray and k.get_extension ().to_lower () in Global.aseprite_ext:
   parsed: = AsepriteImporter.parse_buffer (data [k])
   parsed != None and parsed.error == OK:
    = parsed
    ()


 synchronize_res (res: Resource = get_resource ()):
 ()
 source: = get_path ()
 source == '' or ! FileAccess.file_exists (source):
  ERR_FILE_NOT_FOUND
 DirAccess.copy_absolute (source, _get_backup_path (source))

 _init ():
 ._init ()
 = True