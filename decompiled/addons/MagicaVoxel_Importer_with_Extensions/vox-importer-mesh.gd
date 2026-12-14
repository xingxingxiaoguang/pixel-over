@@tool
 EditorImportPlugin

 VoxImporterCommon = preload ('./vox-importer-common.gd');

 _init ():
 ('MagicaVoxel Mesh Importer: Ready')

 _get_importer_name ():
 'MagicaVoxel.With.Extensions.To.Mesh'

 _get_visible_name ():
 'MagicaVoxel Mesh'

 _get_recognized_extensions ():
 ['vox']

 _get_resource_type ():
 'Mesh'

 _get_save_extension ():
 'mesh'

 _get_preset_count ():
 0

 _get_preset_name (_preset):
 'Default'

 _get_import_order ():
 0

 _get_priority () -> float:
 1.0

 _get_import_options (path, preset):
 [
  
   : 'Scale',
   : 0.1
  ,
  
   : 'GreedyMeshGenerator',
   : True
  ,
  
   : 'SnapToGround',
   : False
  ,
  
   : 'FirstKeyframeOnly',
   : True
  
 

 _get_option_visibility (path, option, options):
 True

 _import (source_path, destination_path, options, _platforms, _gen_files):
 meshes = VoxImporterCommon.new ().import (source_path, destination_path, options, _platforms, _gen_files);
 full_path = '%s.%s' % [destination_path, _get_save_extension ()]
 (meshes [0])
 ResourceSaver.save (meshes [0], full_path)