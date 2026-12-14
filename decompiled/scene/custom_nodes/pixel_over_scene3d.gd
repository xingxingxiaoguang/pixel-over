extends PixelOverNode3D

 PixelOverScene3D

 var scene = $scene

 texture_filter: BaseMaterial3D.TextureFilter = BaseMaterial3D.TextureFilter.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
 texture_repeat: bool = True
 mesh_instances: = {}
 skeletons: Array [Skeleton3D] = []
 visual_instances: Array [VisualInstance3D] = []

 update_shape_keys ():
 i in mesh_instances:
  s in i.mesh.get_blend_shape_count ():
   .instance_set_blend_shape_weight (mesh_instances [i].get_instance (), s, i.get ('blend_shapes/' + i.mesh.get_blend_shape_name (s)))


 set_scene (new_scene: Node3D):
 = {}
 = []
 = []
 k in scene.get_children ():
  .queue_free ()
 ! new_scene is Node3D:
  
 (new_scene)
 .add_child (new_scene)

 set_materials (materials: Array):
 (scene, materials)

 _set_materials (node, materials):
 node.is_queued_for_deletion () or ! is_instance_valid (node):
  
 k in node.get_children (True):
  ! k is MeshInstance3D or k.get_meta ('for_normal', False) or ! k.mesh is ArrayMesh:
   (k, materials)
   
  i in k.mesh.get_surface_count ():
   mat = None
   ! materials.is_empty ():
    = materials.pop_front ()
   .mesh.surface_set_material (i, mat)
  (k, materials)

 _init_scene (new_node):
 k in new_node.get_children (True):
  (k)
  k is VisualInstance3D:
   .set_layer_mask_value (1, True)
   .set_layer_mask_value (19, True)
   .set_layer_mask_value (20, True)
   .push_back (k)
  k is Skeleton3D:
   .push_back (k)
  
  ! k is MeshInstance3D or k.get_meta ('for_normal', False):
   
  ! k.mesh is ArrayMesh:
   
  new_mesh = MeshInstance3D.new ()
  .set_meta ('for_normal', True)
  [k] = new_mesh
  .mesh = k.mesh.duplicate ()
  .skin = k.skin
  .skeleton = k.skeleton



  .visible = k.visible
  .transform = Transform3D ()
  i in k.mesh.get_surface_count ():
   nmat = preload ('res://asset/normal_buffer.material')
   mat = k.mesh.surface_get_material (i)
   mat:
    mat is StandardMaterial3D and mat.cull_mode != StandardMaterial3D.CULL_DISABLED:
     = nmat.duplicate ()
     shader = nmat.shader.duplicate ()
     .code = shader.code.replace ('cull_disabled', 'cull_front' if mat.cull_mode == StandardMaterial3D.CULL_FRONT else 'cull_back')
     .shader = shader
    .set_shader_parameter ('texture_normal', mat.normal_texture)
   .mesh.surface_set_material (i, nmat)
  .cast_shadow = 0
  .set_layer_mask_value (1, False)
  .set_layer_mask_value (2, True)
  .set_layer_mask_value (3, True)
  rt = RemoteTransform3D.new ()
  .add_child (rt)
  .get_parent ().add_child (new_mesh)
  .remote_path = rt.get_path_to (new_mesh)

 _update_aabb (node: Node, curr_aabb: AABB) -> AABB:
 n in node.get_children (True):
  = _update_aabb (n, curr_aabb)
  n is GeometryInstance3D:
   new_aabb = n.get_aabb ()
   n is MeshInstance3D:
    skeleton: Skeleton3D = n.get_node_or_null (n.skeleton)
    skeleton is Skeleton3D:
     k in skeleton.get_bone_count ():
      t: Transform3D = skeleton.get_bone_global_pose (k)
      pos: Vector3 = n.to_local (skeleton.to_global (t.origin))
      = new_aabb.expand (pos)
   i in 8:
    pos: Vector3 = new_aabb.get_endpoint (i)

    = curr_aabb.expand (scene.to_local (n.to_global (pos)))
 curr_aabb