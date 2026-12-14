extends DragTree

 _can_drop_data (position, data):
 drop_flags = DROP_MODE_DISABLED
 to_item = get_item_at_position (position)
 to_item:
  to_obj: PixelOverNodeManager = to_item.get_metadata (0)
  to_obj:
   data is DragData:
    = DROP_MODE_INBETWEEN
    items = get_items_metadata (data.items)
    obj in items:
     obj == to_obj:
      = DROP_MODE_DISABLED
     obj.get_parent () != to_obj.get_parent () and (obj.get_layer () != to_obj.get_layer () or obj.get_layer () == obj or to_obj.get_layer () == to_obj):
      = DROP_MODE_DISABLED
 (drop_flags)
 super._can_drop_data (position, data)