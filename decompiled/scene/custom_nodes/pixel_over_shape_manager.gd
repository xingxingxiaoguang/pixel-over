extends PixelOverVisual2DManager

 PixelOverShapeManager

 input_shape_size: = InputVec2Data.new ('shape_size')
 input_shape_corner_radius: = InputNumberData.new ('shape_corner_radius')
 input_shape_center_radius: = InputBoolData.new ('shape_center_radius')




 get_related_dimension_type (po_node_manager):
 is_same_dimension (po_node_manager):
  type
 'shape3d'

 set_mesh2d (value):
 .set_mesh2d (value)
 is_instance_valid (sprite):
  .material.set_shader_parameter ('shape_square', ! value)
 is_instance_valid (polygon):
  .texture_scale = Vector2.ONE / get_max_size ()


 .toggle_alert = value
 .toggle_alert = value
 .toggle_alert = value


 get_max_size () -> Vector2:
 input_shape_size.get_value ()

 set_shape_size (_value):
 ()

 update_max_size ():
 input_object_size:
  size: Vector2 = input_object_size.get_value ()
  .x = max (2, size.x)
  .y = max (2, size.y)
  pos: Vector2 = input_object_global_position.get_value ()
  .set_value (Vector2.ONE * 100 * input_object_size.get_value () / size)
  .set_default_value (size)
  .set_value (pos)



 _triangulate_polygon () -> void:
 

 _init ():
 ()
 

 _before_ready ():
 = tr ('Shape')
 = Global.shape_icon
 = 'shape'

 _ready ():
 ._ready ()
 ('pixel_over_shape_manager')
 tmp = input_fill.items.duplicate ()
 .pop_front ()
 .set_items (tmp)
 .set_default_value (1)

 init ():

 .scale = get_max_size ()
 is_instance_valid (polygon):
  .texture_scale = Vector2.ONE / get_max_size ()

 .init ()


 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_shape.tscn').instantiate ()
 = po_node.get_node ('shape')
 is_instance_valid (sprite):
  .material.set_shader_parameter ('shape_square', True)
 ()
 .resync ()
 po_node


 _update_size_and_pivot ():
 is_instance_valid (sprite):
  .material.set_shader_parameter ('shape_size', get_max_size () * get_global_scale ())
 ._update_size_and_pivot ()
 is_instance_valid (po_node) and is_instance_valid (sprite) and sprite is Sprite2D:


  .offset = - po_node.offset / input_shape_size.get_value ()

 set_shape_color (new_color: Color):
 sprite:
  .material.set_shader_parameter ('shape_color', new_color)
  ()
 set_shape_corner_radius (new_value: float):
 sprite:
  .material.set_shader_parameter ('corner_radius', new_value)
  ()
 set_shape_center_radius (new_value: bool):
 sprite:
  .material.set_shader_parameter ('symetric_radius', ! new_value)
  ()