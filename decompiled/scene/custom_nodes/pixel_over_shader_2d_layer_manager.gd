extends PixelOverShaderLayerManager

 PixelOverShader2DLayerManager

 input_environment_ambient_color: = InputColorData.new ('environment2d_ambient_color', 'db_layer')

 get_global_transform () -> Transform2D:
 Transform2D.IDENTITY



 _init ():
 ()
 

 _before_ready ():
 = tr ('Layer')
 = 'shader2dlayer'
 = Global.pixelover_icon

 _ready ():
 ._ready ()
 .allowed_object_types = ['pixel_over_camera2d_manager']
 .main_type = 'camera2d'
 ('pixel_over_shader_2d_layer_manager')


 _apply_camera_to_po_node (camera) -> void:
 ! is_instance_valid (po_node) or ! po_node.is_node_ready ():
  
 view = None
 camera is PixelOverCamera2DManager and project_node:
  = camera.compute_view_transform (project_node.get_camera_frame_rect ())

 po_node.set_view_transform (view) and project_node:
  .redraw_transform_tools ()
 (self)


 func _apply_view_to_object_sub_layers (node: Node) -> void:
 child in node.get_children ():
  child is PixelOverShaderLayerManager or ! child is PixelOverNodeManager:
   
  .apply_layer_view_to_sub_layer ()
  (child)

 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_shader_layer.tscn').instantiate ()
 .connect ('layer_size_changed', Callable (self, 'po_node_size_changed'))
 .connect ('layer_viewports_updated', Callable (self, 'po_node_viewports_updated'))
 po_node

 set_environment2d_ambient_color (value: Color):
 po_node.has_node ('%canvas_modulate'):
  .get_node ('%canvas_modulate').color = value
  .update_all_viewports ()