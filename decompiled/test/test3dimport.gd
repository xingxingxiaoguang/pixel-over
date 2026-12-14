extends Node3D

 config_dict = {
 : 0


 materials: = []
 new_res: Resource

 _on_button_import_pressed ():
 path: = 'C:/Users/vince/Downloads/untitled.dae'
 importer: = POImporter.new ()
 err = importer.import (path, path.get_basename (), config_dict)
 = None
 = ResourceLoader.load (path, '', True)


 i in materials:
  (i)
 = []
 scene = new_res.instantiate ()
 root.add_child (scene)
 (scene)
 (new_res, new_res._bundled)

 _init_scene (node, duplicate: = False):
 k in node.get_children ():
  ! k is MeshInstance3D:
   (k, duplicate)
   
  ! k.mesh is Mesh:
   (k, duplicate)
   
  .mesh = k.mesh.duplicate ()
  i in k.mesh.get_surface_count ():
   mat: Material = k.mesh.surface_get_material (i).duplicate ()
   .mesh.surface_set_material (i, mat)
   mat:
    .push_back (mat)
  (k, duplicate)