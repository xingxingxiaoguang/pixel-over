@@tool
 EditorImportPlugin

 VoxImporterCommon = preload ('./vox-importer-common.gd');

 _init ():
 ('MagicaVoxel MeshLibrary Importer: Ready')

 _get_importer_name ():
 'MagicaVoxel.With.Extensions.To.MeshLibrary'

 _get_visible_name ():
 'MagicaVoxel MeshLibrary'

 _get_recognized_extensions ():
 ['vox']

 _get_resource_type ():
 'MeshLibrary'

 _get_save_extension ():
 'meshlib'

 _get_preset_count ():
 0

 _get_preset_name (_preset):
 'Default'

 _get_import_order ():
 0

 _get_priority () -> float:
 1.0

 _get_import_options (path, preset_index):
 [
  
   : 'Scale',
   : 0.1
  ,
  
   : 'GreedyMeshGenerator',
   : True
  ,
  
   : 'SnapToGround',
   : False
  
 

 _get_option_visibility (path, option, options):
 True

 _import (source_path, destination_path, options, _platforms, _gen_files):
 meshes = VoxImporterCommon.new ().import (source_path, destination_path, options, _platforms, _gen_files);
 meshLib = MeshLibrary.new ()
 mesh in meshes:
  itemId = meshLib.get_last_unused_item_id ()
  .create_item (itemId)
  .set_item_mesh (itemId, mesh)
 full_path = '%s.%s' % [destination_path, _get_save_extension ()]
 ResourceSaver.save (meshLib, full_path)