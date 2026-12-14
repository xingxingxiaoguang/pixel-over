extends Node3D


 PixelOverMulti3DSelect

 aabb: AABB = AABB (Vector3.ZERO, Vector3.ZERO)

 root: Node3D

 po_node_remote: Dictionary = {}

 get_camera_3d () -> Camera3D:
 get_viewport ().get_camera_3d ()

 get_aabb () -> AABB:
 aabb

 get_unprojected (pos: Vector3) -> Vector2:
 camera: Camera3D = get_viewport ().get_camera_3d ()
 PixelOverGeometry3D.get_unprojected (camera, pos)

 get_edges_3d () -> PackedVector3Array:
 res: PackedVector3Array = []
 k in 8:
  .push_back (get_aabb ().get_endpoint (k))
 res

 get_global_edges_3d () -> PackedVector3Array:
 res: PackedVector3Array = get_edges_3d ()
 k in res.size ():
  [k] = global_transform * (res [k])
 res

 get_edges () -> PackedVector2Array:
 res: PackedVector2Array = []
 k in get_global_edges_3d ():
  .push_back (get_unprojected (k))
 res

 get_rect () -> Rect2:
 POGeometry.new ().bounding_rect (get_edges ())

 get_edges_for_multiline () -> PackedVector2Array:
 res: PackedVector2Array = []
 edges: PackedVector2Array = get_edges ()
 k in [0, 1, 1, 3, 3, 2, 2, 0, 4, 5, 5, 7, 7, 6, 6, 4, 0, 4, 1, 5, 2, 6, 3, 7]:
  .push_back (edges [k])
 res

 get_aabb_intersect_ray (from: Vector3, dir: Vector3) -> Array:
 res: = []
 curr_aabb: AABB = get_aabb ()
 ! curr_aabb.intersects_segment (from, from + dir):
  res
 :
  tmp: = [Vector3.UP, Vector3.RIGHT, Vector3.BACK]
  n in tmp:
   arr: Array = [curr_aabb.position * n, curr_aabb.end * n]
   d in arr:
    = d.x + d.y + d.z
    p: = Plane (n, d).intersects_ray (from, dir)
    p:
     aabb_has_point (p):
      .push_back (p)
 res

 aabb_has_point (p_point: Vector3, e: float = 0.001):
 curr_aabb: AABB = get_aabb ()
 position = curr_aabb.position
 size = curr_aabb.size
 (p_point.x + e < position.x):
  False

 (p_point.y + e < position.y):
  False

 (p_point.z + e < position.z):
  False

 (p_point.x > position.x + size.x + e):
  False

 (p_point.y > position.y + size.y + e):
  False

 (p_point.z > position.z + size.z + e):
  False


 True

 get_edges_polygon () -> PackedVector2Array:
 Geometry2D.convex_hull (get_edges ())