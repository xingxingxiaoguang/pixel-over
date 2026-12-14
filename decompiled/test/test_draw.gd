extends Control


 var dsize: = Vector2.ONE * 256
 var dscale: = 1.0
 var shader_mat: ShaderMaterial

 draw_image: Image = Image.new ()

 init_points = []
 points: = []

 brush_points: = []
 brush_image: Image = Image.new ()
 brush_texture: Texture2D

 selected_mask: Image

 cubic_bezier (P0: Vector2, P1: Vector2, P2: Vector2, P3: Vector2, num_points: int = 100) -> PackedVector2Array:
 points: = PackedVector2Array ()
 i in range (num_points + 1):
  t: = float (i) / num_points
  x: = pow (1 - t, 3) * P0.x + 3 * pow (1 - t, 2) * t * P1.x + 3 * (1 - t) * pow (t, 2) * P2.x + pow (t, 3) * P3.x
  y: = pow (1 - t, 3) * P0.y + 3 * pow (1 - t, 2) * t * P1.y + 3 * (1 - t) * pow (t, 2) * P2.y + pow (t, 3) * P3.y
  .append (Vector2 (x, y))
 points

 _draw ():
 P0: = Vector2 (50, 400)
 P1: = Vector2 (150, 100)
 P2: = Vector2 (300, 100)
 P3: = Vector2 (400, 400)

 bezier_points: = cubic_bezier (P0, P1, P2, P3)

 i in range (bezier_points.size () - 1):
  (bezier_points [i], bezier_points [i + 1], Color (1, 1, 1), 2)


 (P0, 5, Color (1, 0, 0))
 (P1, 5, Color (1, 0, 0))
 (P2, 5, Color (1, 0, 0))
 (P3, 5, Color (1, 0, 0))
 (P0, P1, Color (1, 0, 0), 1)
 (P2, P3, Color (1, 0, 0), 1)

 generate_long_curve ():
 res: = []
 center_x = 256
 center_y = 256
 radius = 250
 num_points = 400
 angle_step = 2 * PI / num_points

 i in range (num_points):
  angle = i * angle_step
  x = center_x + radius * cos (angle)
  y = center_y + radius * sin (angle)
  .append (Vector2 (x, y).floor ())
 res

 _ready ():

 ()
 = generate_long_curve ()
 texture_rect.custom_minimum_size = size * scale
 texture_rect.size = size * scale
 selected_texture_rect.custom_minimum_size = size * scale
 selected_texture_rect.size = size * scale

 color_rect.material.set_shader_parameter ('grid_size', Vector2.ONE * scale)

 ($spin_box.value)
 time = Time.get_unix_time_from_system ()
 (init_points, Color.RED)
 ('generation normal line : ', Time.get_unix_time_from_system () - time, ' msec')
 k in 4:
  = Time.get_unix_time_from_system ()
  = [init_points.pop_front ()]
  p in init_points:
   .push_back (p)
   points.size () > 4:
    .pop_front ()
   (PixelOverGeometry.generate_spline_points (points))
  ('generation curved line : ', Time.get_unix_time_from_system () - time, ' msec')




 rid = get_canvas_item ()
 .canvas_item_add_circle (rid, Vector2.ZERO, 64, Color.RED)
 ()
 _reset_image ():
 = Image.create_empty (size.x, size.y, False, Image.FORMAT_RGBA8)
 texture = ImageTexture.create_from_image (draw_image)
 texture_rect.texture = texture
 = None
 selected_texture_rect.texture = None

 _on_test_draw_gui_input (event):
 texture_rect.queue_redraw ()
 event is InputEventMouseButton:
  event.pressed:
   event.button_index == MOUSE_BUTTON_LEFT:
    $option_button.selected == 2:
     ()
     
    (True, Input.is_key_pressed (KEY_SHIFT))
   event.button_index == MOUSE_BUTTON_RIGHT:
    = None
    selected_texture_rect.texture = None
   event.button_index == MOUSE_BUTTON_MIDDLE:
    ()
  :
   event.button_index == MOUSE_BUTTON_LEFT:
    ()
 event is InputEventMouseMotion and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  ()

 _select ():
 pos = get_global_mouse_position () / scale
 selected_mask == None:
  = Global.po_image.bucket_fill (draw_image, pos, Color.WHITE, 0)
 :
  tmp_image = Global.po_image.bucket_fill (draw_image, pos, Color.WHITE, 0)
  .po_image.merge (selected_mask, tmp_image, Vector2.ZERO)
 texture = ImageTexture.create_from_image (selected_mask)
 selected_texture_rect.texture = texture
 ('selected', selected_mask)
 _apply_bucket ():
 pos = get_global_mouse_position () / scale
 time = Time.get_unix_time_from_system ()
 tmp_image = Global.po_image.bucket_fill (draw_image, pos, $color_picker_button.color, 0)
 .po_image.merge (draw_image, tmp_image, Vector2.ZERO, POImage.BLEND, selected_mask)
 ('bucket fill : ', Time.get_unix_time_from_system () - time, ' msec')

 texture = ImageTexture.create_from_image (draw_image)
 texture_rect.texture = texture

 last_already_draw: = False
 _apply_draw (reset: = False, line: = False):
 $option_button.selected == 2:
  
 pos = get_global_mouse_position () / scale
 = pos.floor ()
 last_pos = points.back () if ! points.is_empty () else pos
 pos == last_pos and ! reset:
  
 reset:
  = True
  ! line:
   = pos
  = [last_pos]
 .push_back (pos)
 points.size () > 4:
  .pop_front ()

 ! last_already_draw:

  (PixelOverGeometry.generate_spline_points (points))
 reset or PixelOverGeometry.get_spline_resolution (points, points.size () - 1) <= 2:
  ([last_pos, pos])
  = True
 :
  = False

 old_color: Color
 _draw_lines (ppoints: Array, color = $color_picker_button.color):
 ! old_color.is_equal_approx (color):
  .po_image.replace_color (brush_image, old_color, color)
  = color

 mode = POImage.BLEND
 $option_button.selected == 1:
  = POImage.ERASE
 .po_image.draw_brush_line (draw_image, brush_image, ppoints, mode, selected_mask)
 texture = ImageTexture.create_from_image (draw_image)
 texture_rect.texture = texture










 _is_pixel_inside (p, size):
 p.x >= 0 and p.y >= 0 and p.x < size.x and p.y < size.y




 _on_button_clear_pressed ():
 ()


 _on_spin_box_value_changed (value):
 = get_ellipse_points_filled (Vector2.ZERO, Vector2.ONE * value)

 = $color_picker_button.color
 = Image.create_empty (value, value, False, Image.FORMAT_RGBA8)
 pp in brush_points:
  .set_pixelv (pp, old_color)

 = ImageTexture.create_from_image (brush_image)
 texture_rect.brush_texture = brush_texture
 texture_rect.scale = scale

 _on_color_picker_button_color_changed (color):
 ($spin_box.value)











 pixel_circle (radius: int, origin: Vector2) -> Array:
 vertices = []

 cx = origin.x
 cy = origin.y

 x = radius
 y = 0
 dx = 1 - 2 * radius
 dy = 1

 rerr = 0

 x >= y:

  .append (Vector2 (cx + x, cy + y))
  .append (Vector2 (cx - x, cy + y))
  .append (Vector2 (cx - x, cy - y))
  .append (Vector2 (cx + x, cy - y))
  .append (Vector2 (cx + y, cy + x))
  .append (Vector2 (cx - y, cy + x))
  .append (Vector2 (cx - y, cy - x))
  .append (Vector2 (cx + y, cy - x))

  += 1
  += dy
  += 2
  2 * rerr + dx > 0:
   -= 1
   += dx
   += 2

 vertices

 pixel_filled_circle (p_radius, p_origin):
 p_radius < 0:
  []

 vertices = []

 cx = p_origin.x
 cy = p_origin.y

 x = p_radius
 y = 0
 dx = 1 - 2 * p_radius
 dy = 1

 rerr = 0

 x >= y:

  i in range (cx - x, cx + x + 1):
   .append (Vector2 (i, cy + y))
   .append (Vector2 (i, cy - y))
  i in range (cx - y, cx + y + 1):
   .append (Vector2 (i, cy + x))
   .append (Vector2 (i, cy - x))

  += 1
  += dy
  += 2
  2 * rerr + dx > 0:
   -= 1
   += dx
   += 2

 vertices


 regular_polygon (p_edge_count, p_size):
 p_edge_count < 3:
  []

 polygon = []

 i in range (p_edge_count):
  phi = (PI * 2 / p_edge_count) * i
  v = Vector2 (cos (phi), sin (phi)) * p_size
  .append (v)

 polygon

 circle (p_radius, p_max_error):
 p_radius < 0.0:
  []
 p_max_error < 0.0:
  []

 vertex_count = ceil (PI / acos (1.0 - p_max_error / p_radius))
 edge_count = max (vertex_count, 3)

 regular_polygon (edge_count, p_radius)

 _process (delta):
 texture_rect3.position = get_global_mouse_position ()


 get_ellipse_points_filled (pos: Vector2, size: Vector2, thickness: = 1) -> Array:
 offsetted_size: = size + Vector2.ONE * (thickness - 1)
 border: = get_ellipse_points (pos, offsetted_size)
 filling: Array = []

 x in range (1, ceil (offsetted_size.x / 2.0)):
  fill: = False
  prev_is_true: = False
  y in range (0, ceil (offsetted_size.y / 2.0)):
   top_l_p: = Vector2 (x, y)
   bit: = border.has (pos + top_l_p)

   bit and not fill:
    = True
    

   not bit and (fill or prev_is_true):
    .append (pos + top_l_p)
    .append (pos + Vector2 (x, offsetted_size.y - y - 1))
    .append (pos + Vector2 (offsetted_size.x - x - 1, y))
    .append (pos + Vector2 (offsetted_size.x - x - 1, offsetted_size.y - y - 1))

    prev_is_true:
     = True
     = False
   bit and fill:
    

 border + filling


 get_ellipse_points (pos: Vector2, size: Vector2) -> Array:
 array: Array = []
 x0: = int (pos.x)
 x1: = int (pos.x + (size.x - 1))
 y0: = int (pos.y)
 y1: = int (pos.y + (size.y - 1))
 a: = int (abs (x1 - x0))
 b: = int (abs (y1 - y0))
 b1: = b & 1
 dx: = 4 * (1 - a) * b * b
 dy: = 4 * (b1 + 1) * a * a
 err: = dx + dy + b1 * a * a
 e2: = 0

 x0 > x1:
  = x1
  += a

 y0 > y1:
  = y1

 += (b + 1) / 2
 = y0 - b1
 *= 8 * a
 = 8 * b * b

 x0 <= x1:
  v1: = Vector2 (x1, y0)
  v2: = Vector2 (x0, y0)
  v3: = Vector2 (x0, y1)
  v4: = Vector2 (x1, y1)
  .append (v1)
  .append (v2)
  .append (v3)
  .append (v4)

  = 2 * err
  e2 <= dy:
   += 1
   -= 1
   += a
   += dy

  e2 >= dx or 2 * err > dy:
   += 1
   -= 1
   += b1
   += dx

 y0 - y1 < b:
  v1: = Vector2 (x0 - 1, y0)
  v2: = Vector2 (x1 + 1, y0)
  v3: = Vector2 (x0 - 1, y1)
  v4: = Vector2 (x1 + 1, y1)
  .append (v1)
  .append (v2)
  .append (v3)
  .append (v4)
  += 1
  -= 1

 array


 polygon_to_pixels (p_points):
 p_points.size () < 3:
  []

 polygon = []

 points = []

 i in range (p_points.size ()):
  p = p_points [i].round ()
  points.size () > 0 and p.is_equal_approx (points [points.size () - 1]):
   
  .append (p)


 i in range (points.size ()):
  line = Global.po_image.get_pixel_line (points [i], points [(i + 1) % points.size ()])
  j in range (line.size () - 1):
   .append (line [j])

 polygon

 func get_rectangle_points (pos: Vector2, size: Vector2) -> Array:
 result: Array = []
 start: = pos - Vector2.ONE * (size / 2).floor ()
 end: = start + Vector2.ONE * size
 y in range (start.y, end.y):
  x in range (start.x, end.x):
   .append (Vector2 (x, y))
 result