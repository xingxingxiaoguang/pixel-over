extends Node2D



 _process (delta):
 AlakazamPa2 / skeleton_2d / bone_2d / bone_2d2.global_position = get_local_mouse_position ()
 ()
 _ready ():




 k in range (0, 10):
  ('idx ', k, ' : ', Global.get_bone_color (k, 0).h)
 res = Geometry2D.intersect_polyline_with_polygon ([Vector2.ZERO, Vector2.ONE * 128], [Vector2.ONE * 32, Vector2 (32, 64), Vector2.ONE * 64])
 ('intersect', res)







 ()

 _draw ():
 poly: PackedVector2Array = [Vector2 (64, 64), Vector2 (0, 64), Vector2 (0, 0), Vector2 (64, 0)]
 uv: = []
 k in poly.size ():
  .push_back (poly [k] / 64)
 (Rect2 (- uv [0] / 2, uv [0]), Color.WHITE, False)
 (poly, Color.WHITE, uv, preload ('res://icon.png'))


 _test_poly ():
 polygon = $AlakazamPa2
 .queue_redraw ()
 polygon.draw
 pog = PixelOverGeometry.new ()
 uv = pog.get_uv (polygon.uv, polygon.texture, Vector2 (1, 1))
 points = pog.get_points (polygon.polygon, Vector2 (0, 0))
 bones: = []
 weights: = []
 .fill_bones_and_weights (polygon, bones, weights)
 indices = pog.get_polygons_indices (polygon.polygons, points)
 ! indices.is_empty ():
  .canvas_item_add_triangle_array (polygon.get_canvas_item (), indices, points, polygon.vertex_colors, uv, bones, weights, polygon.texture.get_rid ())