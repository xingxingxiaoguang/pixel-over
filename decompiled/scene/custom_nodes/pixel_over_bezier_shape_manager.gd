extends PixelOverVisual2DManager

 PixelOverBezierShapeManager

 input_bezier_points: = InputBezierPointsData.new ('bezier_points')



 get_related_dimension_type (po_node_manager):
 is_same_dimension (po_node_manager):
  type
 'shape3d'


 is_bezier_closed () -> bool:
 True




 get_max_size () -> Vector2:
 pts: PackedVector2Array = InputBezierPointsData.tessellate_points (input_bezier_points.get_value (), True)
 pts.is_empty ():
  Vector2 (2.0, 2.0)
 mn: Vector2 = pts [0]
 mx: Vector2 = pts [0]
 p in pts:
  = mn.min (p)
  = mx.max (p)
 extent: Vector2 = mx - mn
 Vector2 (max (2.0, extent.x), max (2.0, extent.y))

 set_bezier_points (_value = None):
 ! is_instance_valid (sprite):
  
 .polygon = input_bezier_points.tessellate (True)

 ()
 ()


 _bbox_min () -> Vector2:
 pts: PackedVector2Array = InputBezierPointsData.tessellate_points (input_bezier_points.get_value (), True)
 pts.is_empty ():
  Vector2.ZERO
 mn: Vector2 = pts [0]
 p in pts:
  = mn.min (p)
 mn


 ARC_KAPPA: = 0.5523







 generate_from_rect (size: Vector2, corner_radius: = 0.0, centered: = False):
 size.x < 1 or size.y < 1:
  = Vector2 (32, 32)
 f: Vector2 = input_object_pivot_percent.get_value ()
 base: Vector2 = - f * size
 frac: float = clamp (corner_radius, 0.0, 100.0) / 100.0
 rx: float
 ry: float
 centered:
  = frac * size.x / 2.0
  = frac * size.y / 2.0
 :
  r: float = frac * min (size.x, size.y) / 2.0
  = r
  = r
 pts: Array
 rx <= 0.0 and ry <= 0.0:
  = [
   .make_point (base),
   .make_point (base + Vector2 (size.x, 0)),
   .make_point (base + size),
   .make_point (base + Vector2 (0, size.y)),
  
 :
  kx: float = ARC_KAPPA * rx
  ky: float = ARC_KAPPA * ry
  tl: Vector2 = base
  tr: Vector2 = base + Vector2 (size.x, 0)
  br: Vector2 = base + size
  bl: Vector2 = base + Vector2 (0, size.y)

  = [
   .make_point (tl + Vector2 (rx, 0), Vector2 (- kx, 0), Vector2.ZERO),
   .make_point (tr + Vector2 (- rx, 0), Vector2.ZERO, Vector2 (kx, 0)),
   .make_point (tr + Vector2 (0, ry), Vector2 (0, - ky), Vector2.ZERO),
   .make_point (br + Vector2 (0, - ry), Vector2.ZERO, Vector2 (0, ky)),
   .make_point (br + Vector2 (- rx, 0), Vector2 (kx, 0), Vector2.ZERO),
   .make_point (bl + Vector2 (rx, 0), Vector2.ZERO, Vector2 (- kx, 0)),
   .make_point (bl + Vector2 (0, - ry), Vector2 (0, ky), Vector2.ZERO),
   .make_point (tl + Vector2 (0, ry), Vector2.ZERO, Vector2 (0, - ky)),
  
 .request_set_value (pts)

 _reanchoring: = False




 _reanchor_to_pivot ():
 _reanchoring or ! is_instance_valid (sprite):
  
 pts: Array = input_bezier_points.get_value ()
 pts.size () < 2:
  
 tess: PackedVector2Array = InputBezierPointsData.tessellate_points (pts, True)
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


 finalize_creation ():
 ()



 set_object_pivot_percent (value: Vector2):
 .set_object_pivot_percent (value)
 ()

 set_object_pivot_preset (new_value):
 .set_object_pivot_preset (new_value)
 ()


 set_object_pivot (new_pivot: Vector2):
 .set_object_pivot (new_pivot)
 ()




 align_points_to_origin (axis: int, frac: float):
 pts: Array = input_bezier_points.get_value ()
 pts.size () < 2:
  
 tess: PackedVector2Array = InputBezierPointsData.tessellate_points (pts, True)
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



 _mesh_seed_tolerance: = 4.0


 func smoothness_to_tolerance (smoothness: float) -> float:
 clamp (60.0 / max (1.0, smoothness), 0.5, 60.0)

 convert_to_mesh (smoothness: float):
 = smoothness_to_tolerance (smoothness)
 ! input_mesh2d.get_value ():
  .request_set_value (True)
 :
  (_mesh_seed_tolerance)

 _seed_mesh_from_curve (tolerance: float):
 seed: Array = get_mesh_seed_points (tolerance)
 seed.size () >= 3:
  .request_set_value (seed)
  .request_set_value ([seed.size ()])




 get_mesh_seed_points (tolerance: = 4.0) -> Array:
 off: Vector2 = po_node.offset if is_instance_valid (po_node) else Vector2.ZERO
 res: = []
 p in InputBezierPointsData.tessellate_points (input_bezier_points.get_value (), True, 5, tolerance):
  .push_back (p + off)
 res

 set_mesh2d (value):
 .set_mesh2d (value)
 value and input_mesh2d_default_points.get_value ().is_empty ():
  (_mesh_seed_tolerance)
 .toggle_alert = value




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

 create_transform_tool (main_node: Node, selected: = False):
 tmp = None
 main_node and selected:
  main_node.tool_selected == Global.TOOL.create_bezier:
   = load ('res://scene/editor/tool/transform_tool_bezier_create_2d.tscn').instantiate ()
   .main_node = main_node
   .linked_po_node = self
  main_node.tool_selected == Global.TOOL.deform and ! input_mesh2d.get_value ():
   = load ('res://scene/editor/tool/transform_tool_bezier_2d.tscn').instantiate ()
   .main_node = main_node
   .linked_po_node = self
 ! tmp:
  = super (main_node, selected)
 tmp



 _triangulate_polygon () -> void:
 

 _point_to_local (p: Dictionary, inv: Transform2D) -> Dictionary:
 {'pos': inv * p ['pos'], 'in': inv.basis_xform (p ['in']), 'out': inv.basis_xform (p ['out'])}

 _init ():
 ()
 

 _before_ready ():
 = tr ('Bezier Shape')
 = 'beziershape'
 = Global.bezier_shape_icon

 _ready ():
 ._ready ()
 ('pixel_over_bezier_shape_manager')
 tmp = input_fill.items.duplicate ()
 .pop_front ()
 .set_items (tmp)
 .set_default_value (1)










 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_bezier_shape.tscn').instantiate ()
 = po_node.get_node ('shape')
 .resync ()
 po_node