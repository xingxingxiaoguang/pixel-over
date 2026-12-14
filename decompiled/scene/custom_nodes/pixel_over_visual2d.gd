extends PixelOverNode2D


 PixelOverVisual2D

 size: Vector2 = Vector2.ZERO

 offset: Vector2 = Vector2.ZERO

 sprite: CanvasItem

 var trail: Node2D = $trail

 _ready ():
 ('_after_ready')

 _after_ready ():
 sprite and trail:
  .material = sprite.material











 get_offset ():
 offset

 get_local_edges () -> Array:
 [- offset, Vector2 (size.x, 0) - offset, size - offset, Vector2 (0, size.y) - offset]

 baabbs = []
 get_polygon_local_edges () -> Array:
 polygon: Polygon2D = get_node_or_null ('polygon')
 ! polygon or ! polygon.visible:
  get_local_edges ()
 rect = Rect2 (0, 0, 0, 0)
 = []


 skeleton = get_node_or_null (polygon.skeleton)
 point_no_weight: Array = polygon.polygon
 skeleton and polygon.get_bone_count () > 0:
  k in polygon.get_bone_count ():
   bone_aabb = Rect2 (0, 0, 0, 0)
   weights: = polygon.get_bone_weights (k)
   i in weights.size ():
    weights [i] > 0 and polygon.polygon.size () > i:
     .erase (polygon.polygon [i])
     bone_aabb.size == Vector2.ZERO:
      = Rect2 (polygon.polygon [i] - offset, Vector2 (1e-05, 1e-05))
     :
      = bone_aabb.expand (polygon.polygon [i] - offset)
   bone = get_node_or_null (polygon.get_bone_path (k))
   bone:
    mtx = RenderingServer.skeleton_bone_get_transform_2d (skeleton.get_skeleton (), bone.get_index_in_skeleton ())
    baabb = mtx * (bone_aabb)
    .push_back (baabb)

    rect.size == Vector2.ZERO:
     = baabb
    :
     = rect.merge (baabb)

 ! point_no_weight.is_empty ():
  po_geo = POGeometry.new ()
  tmp = po_geo.bounding_rect (point_no_weight)
  .position -= offset
  rect.size == Vector2.ZERO:
   = tmp
  :
   = rect.merge (tmp)









 [rect.position, Vector2 (rect.size.x, 0) + rect.position, rect.end, Vector2 (0, rect.size.y) + rect.position]





 get_edges () -> Array:
 res: = get_polygon_local_edges ()
 k in res.size ():
  [k] = to_global (res [k])
 res