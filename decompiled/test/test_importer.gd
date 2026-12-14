extends Node

 path_dae = 'res://test/3d/3DS - The Legend of Zelda Ocarina of Time 3D - Grave/grave.dae'


 _ready ():
 importer = POImporter.new ()
 resource = Resource.new ()
 .take_over_path (path_dae)
 (ResourceLoader.exists (path_dae))
 (ResourceLoader.load (path_dae))
 
 (importer.import_and_load (path_dae))
 

 path = 'C:\\Users\\vince\\Documents\\projects\\assets\\cube_with_normal.glb'

 = 'C:\\Users\\vince\\Documents\\projects\\assets\\Fast Run.fbx'

 = 'C:\\Users\\vince\\Documents\\projects\\godot\\masiki\\src\\asset\\2d\\mat\\rocube\\rocube.tres'

 = 'C:\\Users\\vince\\Documents\\projects\\assets\\bamboo.gltf'
 = 'user://resources/12785/12785.scn'
 = 'C:\\Users\\vince\\Documents\\projects\\assets\\cube_with_normal.obj'
 = 'C:\\Users\\vince\\Documents\\projects\\assets\\mixamo_default_pa3_Preview.png'
 = 'C:\\Users\\vince\\Documents\\projects\\assets\\cube_with_normal.mtl'
 (ResourceLoader.has_cached (path))

 (path)
 tmp = importer.import (path, 'user://resources')
 (tmp)
 res = ResourceLoader.load (path)
 (ResourceLoader.get_dependencies (path))
 (res)

 ! res is PackedScene:
  
 (res.instantiate ())