extends MeshInstance3D

 var cont: Node




















 get_po_children_recursive (nodes = self.get_children ()):
 all_children: = []
 n in nodes:
  n is PixelOverNode3D and n.is_visible_in_tree ():
   .push_back (n)
   n.get_child_count () > 0:
    += get_po_children_recursive (n.get_children ())
 all_children

 update_depth (edges_3d: Array, bauto: bool, bmin, bmax) -> bool:
 cont:
  old_min_depth = material_override.get_shader_parameter ('min_depth')
  old_max_depth = material_override.get_shader_parameter ('max_depth')
  min_depth = INF
  max_depth = - INF
  bauto:
   i in edges_3d:
    edge = get_local (i)
    edge.z < min_depth:
     = edge.z
    edge.z > max_depth:
     = edge.z
  :
   origin = get_local (Vector3.ZERO).z
   = origin - bmax
   = origin - bmin






  .set_shader_parameter ('min_depth', min_depth)
  .set_shader_parameter ('max_depth', max_depth)
  old_min_depth != min_depth or old_max_depth != max_depth
 False


 get_local (pos: Vector3) -> Vector3:
 ! get_viewport ():
  pos
 get_viewport ().get_camera_3d ().to_local (pos)