extends DragTree

 _apply_custom_filter (item: TreeItem, column: int, custom_filters) -> bool:
 item:
  po_m = item.get_metadata (column)
  po_m and custom_filters:
   ! po_m is Node:
    True
   po_m.is_in_group ('pixel_over_visual2d_manager'):
    custom_filters.is_item_checked (0):
     True
   po_m.is_in_group ('pixel_over_node3d_manager'):
    custom_filters.is_item_checked (1):
     True
   po_m.is_in_group ('pixel_over_bone2d_manager'):
    custom_filters.is_item_checked (2):
     True
   ! po_m.is_in_group ('pixel_over_canvas_manager') and ! po_m.is_in_group ('pixel_over_shader_layer_manager'):
    custom_filters.is_item_checked (3)
   :
    True
 False

 _can_drop_data (position, data):
 drop_flags = DROP_MODE_DISABLED
 to_item = get_item_at_position (position)
 to_item:
  to_obj: PixelOverNodeManager = to_item.get_metadata (0)
  to_obj:
   data is DragData:
    items = PixelOverNodeManager.remove_children_from_selected (get_items_metadata (data.items))
    obj in items:
     obj.can_be_parent (to_obj):
      |= DROP_MODE_ON_ITEM
     obj.can_be_brother (to_obj):
      |= DROP_MODE_INBETWEEN
 (drop_flags)
 super._can_drop_data (position, data)