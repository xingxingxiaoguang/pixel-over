extends Bone2D

 PixelOverBone2D

 get_local_edges () -> Array:
 [Vector2.ZERO, Vector2.RIGHT * get_length (), Vector2.ZERO, Vector2.ZERO]

 get_edges () -> Array:
 res: = get_local_edges ()
 k in res.size ():
  [k] = to_global (res [k])
 res

 get_rect () -> Rect2:
 edges: Array = get_local_edges ()
 Rect2 (to_global (edges [0]), (edges [2] - edges [0]) * global_scale)