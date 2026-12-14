extends PixelOverResourceMesh

 PixelOverResourceVox

 func get_type () -> String:
 'vox'

 func get_external_ext () -> Array:
 ['vox']




 _init ():
 ._init ()


 _load_resource_from_path (path, path_over: = ''):


 impoter = load ('res://addons/MagicaVoxel_Importer_with_Extensions/vox-importer-common.gd').new ()
 new_res: Variant = impoter.import (path, '', {'Scale': 0.1, 'GreedyMeshGenerator': True, 'SnapToGround': False, 'FirstKeyframeOnly': True}, None, None)
 new_res is Array and ! new_res.is_empty ():
  = new_res [0]
 ! _is_valid_resource_type (new_res):
  ERR_INVALID_DATA
 path_over != '':
  .take_over_path (path_over)
 (new_res)
 OK