extends SubViewport

 PixelOverCanvas


 area_position: Vector2 = Vector2.ZERO: set = set_area_position
 area_size: Vector2

 var root: = $root
 var cont: = root.get_node ('cont')

 _update_viewport ():
 

 set_visible (_value):
 

 get_edges () -> Array:
 pos = area_position
 [pos, pos + Vector2 (area_size.x, 0), pos + area_size, pos + Vector2 (0, area_size.y)]

 get_rect () -> Rect2:
 Rect2 (get_position (), Vector2.ZERO)
 Rect2 (get_position (), area_size)

 set_area_position (new_pos: Vector2):
 = new_pos


 set_position (new_pos: Vector2):
 .offset = new_pos

 get_position ():

 root.offset