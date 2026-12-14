@@tool
 Node3D

 var refresh: bool: set = set_refresh

 set_refresh (_v):
 
 plane = $sprite_3d3
 mesh = PlaneMesh.new ()
 .subdivide_depth = 99
 .subdivide_width = 99
 .orientation = PlaneMesh.FACE_Z

 arrays = mesh.get_mesh_arrays ()

 tex = plane.material_override.get_shader_parameter ('texture_albedo')
 img: Image = tex.get_image ()
 i = 0
 remove_vertex: = []
 idx in range (arrays [ArrayMesh.ARRAY_VERTEX].size () - 1, -1, -1):
  v = arrays [ArrayMesh.ARRAY_VERTEX] [idx]
  p: Vector2 = (Vector2 (v.x, v.y) + mesh.size / 2) / mesh.size * img.get_size ()
  = p.floor ()
  += 1
  img.get_pixelv (p).a == 0.0:

   .push_back (idx)





  i == 150:
   
 indexes = arrays [ArrayMesh.ARRAY_INDEX]
 (indexes.size ())
 remove_indexes = []
 idx in range (0, indexes.size (), 3):
  triangle = [indexes [idx]]
  indexes.size () + 1 > idx:
   .push_back (indexes [idx + 1])
  indexes.size () + 2 > idx:
   .push_back (indexes [idx + 2])
  ti in triangle.size ():
   r in remove_vertex:
    r == triangle [ti]:
     .push_front (idx + ti)
    r < triangle [ti]:
     [idx + ti] -= 1

 idx in remove_indexes:
  .remove_at (idx)
 idx in remove_vertex:
  [ArrayMesh.ARRAY_VERTEX].remove (idx)
  [ArrayMesh.ARRAY_NORMAL].remove (idx)
  [ArrayMesh.ARRAY_TANGENT].remove (idx)
  [ArrayMesh.ARRAY_TEX_UV].remove (idx)
 (indexes.size ())
 arr_mesh = ArrayMesh.new ()
 .add_surface_from_arrays (Mesh.PRIMITIVE_TRIANGLES, arrays)
 .mesh = arr_mesh