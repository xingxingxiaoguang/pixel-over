extends POGeometry

 PixelOverGeometry

 xor_rects (rect: Rect2, p_rect: Rect2) -> Array:
 result = []
 intersection = intersect_rects (rect, p_rect)

 intersection.size == Vector2 (0, 0):

  .append (rect)
  .append (p_rect)
  result


 rect.position.y < intersection.position.y:
  .append (Rect2 (rect.position, Vector2 (rect.size.x, intersection.position.y - rect.position.y)))
 rect.position.x < intersection.position.x:
  .append (Rect2 (Vector2 (rect.position.x, intersection.position.y), Vector2 (intersection.position.x - rect.position.x, intersection.size.y)))
 rect.position.x + rect.size.x > intersection.position.x + intersection.size.x:
  .append (Rect2 (Vector2 (intersection.position.x + intersection.size.x, intersection.position.y), Vector2 ((rect.position.x + rect.size.x) - (intersection.position.x + intersection.size.x), intersection.size.y)))
 rect.position.y + rect.size.y > intersection.position.y + intersection.size.y:
  .append (Rect2 (Vector2 (rect.position.x, intersection.position.y + intersection.size.y), Vector2 (rect.size.x, (rect.position.y + rect.size.y) - (intersection.position.y + intersection.size.y))))


 p_rect.position.y < intersection.position.y:
  .append (Rect2 (p_rect.position, Vector2 (p_rect.size.x, intersection.position.y - p_rect.position.y)))
 p_rect.position.x < intersection.position.x:
  .append (Rect2 (Vector2 (p_rect.position.x, intersection.position.y), Vector2 (intersection.position.x - p_rect.position.x, intersection.size.y)))
 p_rect.position.x + p_rect.size.x > intersection.position.x + intersection.size.x:
  .append (Rect2 (Vector2 (intersection.position.x + intersection.size.x, intersection.position.y), Vector2 ((p_rect.position.x + p_rect.size.x) - (intersection.position.x + intersection.size.x), intersection.size.y)))
 p_rect.position.y + p_rect.size.y > intersection.position.y + intersection.size.y:
  .append (Rect2 (Vector2 (p_rect.position.x, intersection.position.y + intersection.size.y), Vector2 (p_rect.size.x, (p_rect.position.y + p_rect.size.y) - (intersection.position.y + intersection.size.y))))

 result


 intersect_rects (rect: Rect2, p_rect: Rect2) -> Rect2:
 new_rect = p_rect
 ! new_rect.intersects (rect):
  Rect2 ()
 .position.x = max (p_rect.position.x, rect.position.x)
 .position.y = max (p_rect.position.y, rect.position.y)
 .size.x = min (p_rect.end.x, rect.end.x) - new_rect.position.x
 .size.y = min (p_rect.end.y, rect.end.y) - new_rect.position.y
 new_rect


 get_points (points: Array, offset: Vector2 = Vector2.ZERO):
 get_polygon_transformed_points (points, Transform2D (0, offset))

 get_uv (uv, texture, scale: = Vector2.ONE):
 get_polygon_transformed_points (uv, Transform2D (0, scale / texture.get_size (), 0, Vector2 (1 if scale.x == -1 else 0, 1 if scale.y == -1 else 0)))


 fill_bones_and_weights (polygon: Polygon2D, bones: Array, weights: Array):
 polygon.get_bone_count () == 0:
  
 skeleton = polygon.get_node_or_null (polygon.skeleton)
 ! skeleton:
  
 size = polygon.polygon.size ()
 k in size * 4:
  .push_back (0)
  .push_back (0)
 i in polygon.get_bone_count ():
  w = polygon.get_bone_weights (i)
  w.size () != size:
   
  bone: Bone2D = skeleton.get_node_or_null (polygon.get_bone_path (i))
  ! bone:
   
  bone_idx = bone.get_index_in_skeleton ()
  j in size:
   w [j] == 0:
    
   k in 4:
    weights [j * 4 + k] < w [j]:
     l in range (3, k, -1):
      [j * 4 + l] = weights [j * 4 + l - 1]
      [j * 4 + l] = bones [j * 4 + l - 1]
     [j * 4 + k] = w [j]
     [j * 4 + k] = bone_idx
 i in size:
  tw = 0.0
  j in 4:
   += weights [i * 4 + j]
  tw == 0.0:
   
  j in 4:
   [i * 4 + j] /= tw;


 func get_spline_resolution (points: Array, index: int, step: float = 6.0, max_split: int = 10) -> int:
 index == 0:
  0
 distance = points [index].distance_to (points [index - 1])
 int (clamp (int (distance / step), 0, max_split))

 func catmull_rom_spline (p0, p1, p2, p3, t):
 t2 = t * t
 t3 = t2 * t
 a = -0.5 * t3 + t2 - 0.5 * t
 b = 1.5 * t3 - 2.5 * t2 + 1.0
 c = -1.5 * t3 + 2.0 * t2 + 0.5 * t
 d = 0.5 * t3 - 0.5 * t2
 a * p0 + b * p1 + c * p2 + d * p3



 func generate_spline_points (points: Array, step: float = 6.0, max_split: int = 10):
 points.size () != 4:
  []
 spline_points: Array = [points [1]]
 resolution: = get_spline_resolution (points, 2, step, max_split)
 resolution > 2:
  last_p = points [1]
  t in range (1, resolution):
   p = catmull_rom_spline (points [0], points [1], points [2], points [3], float (t) / float (resolution)).round ()
   p == last_p:
    
   .push_back (p)
   = p
 .push_back (points [2])
 spline_points