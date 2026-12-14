extends PixelOverNode3D

 PixelOverVisual3D

 var meshes: MultiMeshInstance3D = $multi_mesh_instance
 var meshes_normal: MultiMeshInstance3D = $multi_mesh_normal

 trail_values: = []

 set_trail (new_trail_values: Array):
 = new_trail_values

 set_mesh (new_mesh: Mesh):
 ! is_instance_valid (meshes):
  
 ! is_instance_valid (meshes_normal):
  
 ! is_instance_valid (new_mesh):
  
 .multimesh.mesh = new_mesh
 .multimesh.mesh = new_mesh.duplicate ()

 set_materials (mats: Array):
 mesh: Mesh = get_mesh ()
 normal_mesh: Mesh = get_normal_mesh ()

 ! mesh:
  
 k in mesh.get_surface_count ():
  mat: = StandardMaterial3D.new ()
  mats.size () > k:
   = mats [k]
  nmat = preload ('res://asset/normal_buffer.material')
  .surface_set_material (k, mat)
  
  mat is StandardMaterial3D:
   mat.cull_mode != StandardMaterial3D.CULL_DISABLED:
    = nmat.duplicate ()
    shader = nmat.shader.duplicate ()
    .code = shader.code.replace ('cull_disabled', 'cull_front' if mat.cull_mode == StandardMaterial3D.CULL_FRONT else 'cull_back')
    .shader = shader
   .set_shader_parameter ('texture_normal', mat.normal_texture)
  normal_mesh and normal_mesh.get_surface_count () > k:
   .surface_set_material (k, nmat)









 get_mesh () -> Mesh:
 ! is_instance_valid (meshes):
  None
 ! is_instance_valid (meshes.multimesh.mesh):
  None
 meshes.multimesh.mesh

 get_normal_mesh () -> Mesh:
 ! is_instance_valid (meshes_normal):
  None
 ! is_instance_valid (meshes_normal.multimesh.mesh):
  None
 meshes_normal.multimesh.mesh


 get_aabb_draw () -> AABB:
 trail_values.is_empty ():
  get_aabb ()
 tmp = meshes.multimesh.get_aabb ()
 k in $mesh_cont.get_children ():
  = tmp.merge (k.get_aabb ())
 tmp.merge (get_aabb ())