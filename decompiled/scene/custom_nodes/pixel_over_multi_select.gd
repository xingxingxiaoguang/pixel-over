extends Node2D


 PixelOverMultiSelect

 size: Vector2 = Vector2.ZERO

 po_node_remote: Dictionary = {}

 pivot: Vector2 = Vector2.ZERO

 pivot_node: Node2D

 draw_edges = []

 get_edges () -> Array:
 [to_global (- pivot), to_global (Vector2 (size.x, 0) - pivot), to_global (size - pivot), to_global (Vector2 (0, size.y) - pivot)]

 get_rect () -> Rect2:
 Rect2 (to_global (- pivot), size * global_scale)






 update_draw ():
 ()