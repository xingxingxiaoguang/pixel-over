extends DragTree


 _custom_metadata_check (a, b):
 ! a is KeyCont or ! b is KeyCont:
  False
 a.po_m == b.po_m and a.input == b.input and a.sub_track_idx == b.sub_track_idx

 _can_drop_data (position, data):
 drop_flags = DROP_MODE_DISABLED
 to_item = get_item_at_position (position)
 to_item:
  to_key_cont: KeyCont = to_item.get_metadata (0)
  to_key_cont and to_key_cont.input == None and to_key_cont.po_m != None and ! to_key_cont in get_items_metadata (data.items):
   = DROP_MODE_INBETWEEN
 (drop_flags)
 super._can_drop_data (position, data)

 can_drag_data (items):
 key_cont in get_items_metadata (items):
  ! key_cont is KeyCont or key_cont.input != None or key_cont.po_m == None:
   False
 super.can_drag_data (items)