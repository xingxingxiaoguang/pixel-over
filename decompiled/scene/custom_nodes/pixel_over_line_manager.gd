extends PixelOverVisual2DManager

 PixelOverLineManager





 input_bezier_points: = InputBezierPointsData.new ('line_bezier_points')
 input_line_width: = InputNumberData.new ('line_width')
 input_line_closed: = InputBoolData.new ('line_closed')
 input_line_width_curve: = InputCurveData.new ('line_width_curve')
 input_line_gradient: = InputGradientData.new ('line_gradient')

 _reanchoring: = False



 get_related_dimension_type (po_node_manager):
 type


 _is_closed () -> bool:
 input_line_closed.get_value ()

 is_bezier_closed () -> bool:
 _is_closed ()

 set_line_closed (_value = None):
 ()
 ()


 get_max_size () -> Vector2:
 pts: PackedVector2Array = InputBezierPointsData.tessellate_points (input_bezier_points.get_value (), _is_closed ())
 pts.is_empty ():
  Vector2 (2.0, 2.0)
 mn: Vector2 = pts [0]
 mx: Vector2 = pts [0]
 p in pts:
  = mn.min (p)
  = mx.max (p)
 extent: Vector2 = mx - mn
 Vector2 (max (2.0, extent.x), max (2.0, extent.y))


 _bbox_min () -> Vector2:
 pts: PackedVector2Array = InputBezierPointsData.tessellate_points (input_bezier_points.get_value (), _is_closed ())
 pts.is_empty ():
  Vector2.ZERO
 mn: Vector2 = pts [0]
 p in pts:
  = mn.min (p)
 mn

 set_line_bezier_points (_value = None):
 ! is_instance_valid (sprite):
  
 ()
 ()
 ()

 set_line_width (value):
 is_instance_valid (sprite):
  .width = value
 ()
 ()

 set_fill_color (new_color: Color):
 .set_fill_color (new_color)
 ()



 set_fill (new_value: int):
 .set_fill (new_value)
 is_instance_valid (sprite) and sprite.material:
  .material.set_shader_parameter ('fill', 0)
 .visible = False
 .visible = new_value == 2
 ()

 set_line_gradient (_value = None):
 ()
 ()

 _apply_color_and_gradient ():
 ! is_instance_valid (sprite):
  
 input_fill.get_value () == 2:
  .gradient = input_line_gradient.get_gradient ()
  .default_color = Color.WHITE
 :
  .gradient = None
  .default_color = input_fill_color.get_value () if input_fill_color else Color.WHITE
 ()




 set_line_width_curve (_value = None):
 ! is_instance_valid (sprite):
  
 interp = input_line_width_curve.get_value ()
 ! interp:
  .width_curve = None
  
 curve: = Curve.new ()
 .min_value = 0.0
 .max_value = 1.0
 n: = 16
 k in n + 1:
  t: = float (k) / n
  .add_point (Vector2 (t, clamp (float (interp.sample (t)), 0.0, 1.0)))
 .width_curve = curve
 ()


 _apply_line ():
 ! is_instance_valid (sprite):
  
 tess: PackedVector2Array = InputBezierPointsData.tessellate_points (input_bezier_points.get_value (), _is_closed ())

 _is_closed () and tess.size () > 1:
  = tess.duplicate ()
  .push_back (tess [0])
 pixel_line = sprite.get_node_or_null ('pixel_line')
 input_line_width.get_value () <= 1:
  .points = PackedVector2Array ()
  pixel_line:
   grad: Gradient = input_line_gradient.get_gradient () if input_fill.get_value () == 2 else None
   .set_line (tess, input_fill_color.get_value () if input_fill_color else Color.WHITE, grad)
 :
  .points = tess
  pixel_line:
   .set_line (PackedVector2Array (), Color.WHITE)


 get_bezier_global_points () -> Array:
 ! is_instance_valid (sprite):
  []
 t: Transform2D = sprite.global_transform
 res: = []
 p in input_bezier_points.get_value ():
  .push_back ({'pos': t * p ['pos'], 'in': t.basis_xform (p ['in']), 'out': t.basis_xform (p ['out'])})
 res

 set_bezier_global_points (data: Dictionary):
 ! is_instance_valid (sprite):
  
 inv: Transform2D = sprite.global_transform.affine_inverse ()
 local: = {}
 key in data.keys ():
  data [key] is Dictionary:
   d: = {}
   idx in data [key].keys ():
    [idx] = _point_to_local (data [key] [idx], inv)
   [key] = d
  data [key] is Array:
   arr: = []
   p in data [key]:
    .push_back (_point_to_local (p, inv) if p is Dictionary else p)
   [key] = arr
  :
   [key] = data [key]
 ['value'] = input_bezier_points.get_value ()
 .request_set_value (local)

 get_bezier_origin_global () -> Vector2:
 ! is_instance_valid (sprite):
  Vector2.ZERO
 sprite.global_transform.origin

 finalize_creation ():
 ()



 align_points_to_origin (axis: int, frac: float):
 pts: Array = input_bezier_points.get_value ()
 pts.size () < 2:
  
 tess: PackedVector2Array = InputBezierPointsData.tessellate_points (pts, _is_closed ())
 tess.is_empty ():
  
 mn: Vector2 = tess [0]
 mx: Vector2 = tess [0]
 p in tess:
  = mn.min (p)
  = mx.max (p)
 target: float = (mn.x + (mx.x - mn.x) * frac) if axis == 0 else (mn.y + (mx.y - mn.y) * frac)
 abs (target) < 0.001:
  
 shifted: Array = []
 p in pts:
  pos: Vector2 = p ['pos']
  axis == 0:
   .x -= target
  :
   .y -= target
  .push_back ({'pos': pos, 'in': p ['in'], 'out': p ['out']})
 .request_set_value (shifted)

 create_transform_tool (main_node: Node, selected: = False):
 tmp = None
 main_node and selected:
  main_node.tool_selected == Global.TOOL.create_line:
   = load ('res://scene/editor/tool/transform_tool_line_create_2d.tscn').instantiate ()
   .main_node = main_node
   .linked_po_node = self
  main_node.tool_selected == Global.TOOL.deform:
   = load ('res://scene/editor/tool/transform_tool_bezier_2d.tscn').instantiate ()
   .main_node = main_node
   .linked_po_node = self
 ! tmp:
  = super (main_node, selected)
 tmp



 _point_to_local (p: Dictionary, inv: Transform2D) -> Dictionary:
 {'pos': inv * p ['pos'], 'in': inv.basis_xform (p ['in']), 'out': inv.basis_xform (p ['out'])}



 _reanchor_to_pivot ():
 _reanchoring or ! is_instance_valid (sprite):
  
 pts: Array = input_bezier_points.get_value ()
 pts.size () < 2:
  
 tess: PackedVector2Array = InputBezierPointsData.tessellate_points (pts, _is_closed ())
 tess.is_empty ():
  
 mn: Vector2 = tess [0]
 mx: Vector2 = tess [0]
 p in tess:
  = mn.min (p)
  = mx.max (p)
 f: Vector2 = input_object_pivot_percent.get_value ()
 pivot_local: Vector2 = mn + (mx - mn) * f
 pivot_local.is_zero_approx ():
  
 pivot_global: Vector2 = sprite.to_global (pivot_local)
 reanchored: Array = []
 p in pts:
  .push_back ({'pos': p ['pos'] - pivot_local, 'in': p ['in'], 'out': p ['out']})
 = True
 .request_set_value (reanchored)
 (pivot_global)
 = False

 set_object_pivot_percent (value: Vector2):
 .set_object_pivot_percent (value)
 ()

 set_object_pivot_preset (new_value):
 .set_object_pivot_preset (new_value)
 ()

 set_object_pivot (new_pivot: Vector2):
 .set_object_pivot (new_pivot)
 ()


 _update_size_and_pivot ():
 ! po_node:
  
 box: Vector2 = get_max_size ()
 input_object_size and input_object_global_scale:
  .set_default (box)
  .set_value_no_signal (box * input_object_global_scale.get_value () / 100)
 new_pivot: Vector2 = - _bbox_min ()
 .set_value_no_signal (new_pivot * get_global_scale ())
 .size = box
 .offset = new_pivot
 is_instance_valid (polygon):
  .position = - po_node.offset
 light_occluder in light_occluders:
  is_instance_valid (light_occluder):
   .position = - po_node.offset

 _init ():
 ()
 

 _before_ready ():
 = tr ('Line')
 = 'line'
 = Global.line_icon

 _ready ():
 ._ready ()
 ('pixel_over_line_manager')
 .visible = False
 .visible = False
 .visible = False
 .visible = False
 tmp = input_fill.items.duplicate ()
 .pop_front ()
 .set_items (tmp)
 .set_default_value (1)
 input_bezier_points.get_value ().is_empty ():
  ('_request_pen_tool')

 _request_pen_tool ():

 ! is_deleted () and ! loading and input_bezier_points.get_value ().is_empty ():
  .emit (Global.TOOL.create_line)

 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_line.tscn').instantiate ()
 = po_node.get_node ('line')
 .resync ()
 po_node