extends PixelOverVisual3D

 set_mesh (new_mesh: Mesh):
 ! is_instance_valid (get_mesh ()):
  .set_mesh (new_mesh)
 :
  old_mat = get_mesh ().material
  .set_mesh (new_mesh)
  ().material = old_mat