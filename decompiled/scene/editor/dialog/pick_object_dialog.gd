class_name PickObjectDialog extends POWindowDialog

 pick_po_node (po_node)

 var pick_tree_objects: DragTree = $panel_container / v_box_container / panel_container / tree_objects
 var pick_filter_menu: PopupMenu = $panel_container / v_box_container / title_scene / panel_container3 / pick_filter_objects.get_popup ()

 main_canvas: Node
 allowed_groups: = []
 accept_all_types: = False

 init (new_main_canvas, new_allowed_groups, new_accept_all_types):
 = new_main_canvas
 = new_allowed_groups
 = new_accept_all_types
 'pixel_over_shader_manager' in allowed_groups:
  .columns = 2
 ()



 _ready ():
 ._ready ()
 ($'%button_pick')
 .init_filter_menu (pick_filter_menu)
 .connect ('id_pressed', Callable (self, '_on_filter_menu_item_pressed').bind (), CONNECT_DEFERRED)

 _on_filter_menu_item_pressed (id: int):
 .set_item_checked (id, ! pick_filter_menu.is_item_checked (id))
 ()

 _update_pick_objects ():
 .smart_clear ()
 main_canvas:
  (None, main_canvas)
  search: String = $panel_container / v_box_container / title_scene / pick_search_object.text
  .finish_init (search, pick_filter_menu)
 :
  ()

 _fill_pick_tree_objects (parent_tree: TreeItem, po_m: PixelOverNodeManager):
 ! po_m is PixelOverMultiManager and po_m.tree_item and ! po_m.is_deleted ():
  tree_item: TreeItem = pick_tree_objects.create_item (parent_tree)
  .set_icon (0, po_m.icon)
  .set_text (0, po_m.get_object_name ())
  .set_metadata (0, po_m)
  .set_selectable (0, accept_all_types)
  pick_tree_objects.columns == 2:
   po_m is PixelOverNodeManager and po_m.input_shader_manager.get_value () != None:
    .set_icon (1, po_m.input_shader_manager.get_value ().icon)
    .set_text (1, po_m.input_shader_manager.get_value ().get_object_name ())
    .set_metadata (1, po_m.input_shader_manager.get_value ())
    .set_selectable (1, True)
   :
    .set_tooltip_text (1, 'no_shader_attached')
  k in po_m.get_groups ():
   k in allowed_groups:
    .set_selectable (0, True)
  k in po_m.get_po_children ():
   (tree_item, k)


 _on_pick_search_object_text_changed (_new_text):
 ()


 _on_button_pick_pressed ():
 arr: = pick_tree_objects.get_selected_items_metadata ()
 arr.size () == 1:
  .emit (arr.front ())
 ()

 _on_tree_objects_item_activated ():
 ()


 _on_tree_objects_selection_updated (_old_items):
 arr: = pick_tree_objects.get_selected_items_metadata ()
 panel_container / v_box_container / control / button_pick.disabled = arr.size () == 0