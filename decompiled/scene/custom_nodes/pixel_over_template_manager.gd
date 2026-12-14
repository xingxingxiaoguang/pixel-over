class_name PixelOverTemplateManager extends PixelOverNodeManager




 _init ():
 ()
 

 _before_ready ():
 = tr ('Template')
 = Global.pixelover_icon
 = 'template'

 _ready ():
 ._ready ()
 ('pixel_over_template_manager')

 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_node2d.tscn').instantiate ()
 po_node

 create_transform_tool (main_node: Node, selected: = False) -> TransformTool:
 selected:
  None
 = preload ('res://scene/editor/tool/transform_tool_visual_2d.tscn').instantiate ()
 .main_node = main_node
 .linked_po_node = self
 transform_tooltip