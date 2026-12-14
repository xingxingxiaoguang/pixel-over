extends PixelOverNode2DManager

 PixelOverGradient2DManager

 input_fill_gradient: = InputGradientData.new ('fill_gradient')
 input_fill_gradient_type: = InputSelectData.new ('fill_gradient_type')
 input_fill_gradient_repeat: = InputSelectData.new ('fill_gradient_repeat')

 input_gradient2d_length: = InputNumberData.new ('gradient2d_length')

 gradient_sprite: Sprite2D

 get_tip_position () -> Vector2:
 Vector2.RIGHT * input_gradient2d_length.get_value ()

 create_transform_tool (main_node: Node, selected: = False) -> TransformTool:
 selected:
  None
 = load ('res://scene/editor/tool/gradient_tool.tscn').instantiate ()
 .rescaley = False
 .main_node = main_node
 .linked_po_node = self
 .input_length = input_gradient2d_length
 .selectionable = True
 transform_tooltip

 set_gradient2d_length (new_value):
 po_node is PixelOverGradient2D:
  .default_length = new_value
 ()

 set_fill_gradient (_new_value):
 ()

 set_fill_gradient_type (_new_value: int):
 ()

 set_fill_gradient_repeat (_new_value: int):
 ()

 get_tooltip_texture ():
 input_fill_gradient.get_texture ()



 _init ():
 ()
 

 _before_ready ():
 = tr ('Gradient')
 = Global.gradient_icon
 = 'gradient2d'

 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_gradient2d.tscn').instantiate ()


 .resync ()
 po_node

 _ready ():
 ._ready ()
 ('pixel_over_gradient2d_manager')
 .resync ()