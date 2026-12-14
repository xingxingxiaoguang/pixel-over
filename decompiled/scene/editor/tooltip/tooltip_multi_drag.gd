class_name TooltipMultiDrag extends VPanelContainer

 var max_item: = 3

 add_data (text: String, icon: Texture2D = None):
 tmp = preload ('res://scene/editor/tooltip/tooltip_drag.tscn').instantiate ()

 get_child_count () < max_item:
  (tmp)
  .set_data (text, icon)
 get_child_count () == max_item:
  (tmp)
  .set_data ('...', None)