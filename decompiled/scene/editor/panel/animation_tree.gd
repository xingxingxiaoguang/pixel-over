extends DragTree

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