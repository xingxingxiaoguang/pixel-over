extends EditorInputResource

 EditorInputMesh


 update_icon (new_icon = None):
 input_data and input_data.value and input_data.icon_mesh is Mesh and input_data.value.get_mesh ():
  mesh = input_data.icon_mesh
  meshinstance: = $viewport / mesh_instance
  .mesh = mesh




  .adjust_camera_from_aabb (meshinstance, $viewport / camera_cont / camera, mesh.get_aabb ())
  .update_icon ($viewport.get_texture ())
 :
  .update_icon (None)