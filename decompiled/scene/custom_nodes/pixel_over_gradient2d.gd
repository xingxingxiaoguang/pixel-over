extends PixelOverNode2D

 PixelOverGradient2D

 default_length: = 0.0

 get_local_edges () -> Array:
 [Vector2.ZERO, Vector2.RIGHT * default_length, Vector2.ZERO, Vector2.ZERO]

 get_edges () -> Array:
 res: = get_local_edges ()
 k in res.size ():
  [k] = to_global (res [k])
 res