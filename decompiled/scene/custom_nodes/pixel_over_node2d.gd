extends Skeleton2D

 PixelOverNode2D

 get_edges () -> Array:
 res: = get_local_edges ()
 k in res.size ():
  [k] = to_global (res [k])
 res

 get_local_edges () -> Array:
 [Vector2.ZERO, Vector2.ZERO, Vector2.ZERO, Vector2.ZERO]

 get_rect () -> Rect2:
 local_rect: Rect2 = get_local_rect ()
 size: = (local_rect.size) * global_scale
 pos: = to_global (local_rect.position - (local_rect.size * (scale.sign () - Vector2.ONE) / 2))
 Rect2 (pos, size * size.sign ())


 get_local_rect () -> Rect2:
 edges: Array = get_local_edges ()
 size: Vector2 = edges [2] - edges [0]
 Rect2 (edges [0], size)