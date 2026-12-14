@@tool
 EditorPlugin

 pluginToMesh
 pluginToMeshLibrary

 _enter_tree ():
 = preload ('vox-importer-mesh.gd').new ()
 = preload ('vox-importer-meshLibrary.gd').new ()
 (pluginToMesh)
 (pluginToMeshLibrary)
 ('FramedMeshInstance', 'MeshInstance3D',
   ('framed_mesh_instance.gd'), preload ('framed_mesh_instance.png'))

 _exit_tree ():
 (pluginToMesh)
 (pluginToMeshLibrary)
 = None
 = None
 ('FramedMeshInstance')

 _get_priority () -> float:
 1.0