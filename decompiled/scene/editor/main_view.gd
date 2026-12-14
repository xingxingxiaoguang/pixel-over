extends Control

 var canvas_path: NodePath
 var canvas: TextureRect = get_node (canvas_path)

 display_lines: = False
 offset = Vector2.ZERO

 var x_axis_color: Color = Color ('#FF0000'): set = set_x_axis_color
 var y_axis_color: Color = Color ('#00FF00'): set = set_y_axis_color

 _ready ():
 canvas != None:
  .connect ('draw', Callable (self, 'queue_redraw'))

 _draw () -> void:
 display_lines:
  pos = canvas.global_position - global_position
  pos.x > 0 and pos.x < size.x:
   (Vector2 (pos.x, 0), Vector2 (pos.x, size.y), y_axis_color)
  pos.y > 0 and pos.y < size.y:
   (Vector2 (0, pos.y), Vector2 (size.x, pos.y), x_axis_color)

 update_lines (new_offset = offset):
 = new_offset
 ()

 set_x_axis_color (value: Color):
 = value
 ()

 set_y_axis_color (value: Color):
 = value
 ()