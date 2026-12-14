extends PixelOverNode2D

 PixelOverCamera2D


 frame_size: = Vector2.ZERO

 frame_rect: = Rect2 ()

 get_local_edges () -> Array:
 frame_rect.has_area ():
  [frame_rect.position, Vector2 (frame_rect.end.x, frame_rect.position.y), frame_rect.end, Vector2 (frame_rect.position.x, frame_rect.end.y)]
 half: = frame_size / 2
 [Vector2 (- half.x, - half.y), Vector2 (half.x, - half.y), Vector2 (half.x, half.y), Vector2 (- half.x, half.y)]