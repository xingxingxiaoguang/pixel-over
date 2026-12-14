class_name PickResourceDialog extends POWindowDialog

 pick_po_resource (po_resource)

 var pick_tree_resources: DragTree = % tree_resources
 var pick_filter_menu: PopupMenu = % pick_filter_resources.get_popup ()

 project_node: Node
 allowed_types: = []
 accept_all_types: = False

 init (new_project_node, new_allowed_types, new_accept_all_types):
 = new_project_node
 = new_allowed_types
 = new_accept_all_types
 ()



 _ready ():
 ._ready ()
 ($'%button_pick')
 .init_filter_menu (pick_filter_menu)
 .connect ('id_pressed', Callable (self, '_on_filter_menu_item_pressed').bind (), CONNECT_DEFERRED)

 _on_filter_menu_item_pressed (id: int):
 .set_item_checked (id, ! pick_filter_menu.is_item_checked (id))
 ()

 _update_pick_resources ():
 .smart_clear ()
 project_node:
  search: String = % pick_search_resource.text
  root: = pick_tree_resources.create_item ()
  resource: PixelOverResource in PixelOverResources.resources:
   accept_all_types or resource.get_type () in allowed_types:
    tree_item: TreeItem = pick_tree_resources.create_item (root)
    icon: = await resource.get_preview_texture ()
    .set_icon (0, icon)
    .set_icon_max_width (0, 48)
    .set_text (0, resource.get_object_name ())
    .set_tooltip_text (0, resource.get_path ())
    .set_metadata (0, resource)
  .finish_init (search, pick_filter_menu)
 :
  ()


 _on_pick_search_resource_text_changed (_new_text: String) -> void:
 ()


 _on_button_pick_pressed () -> void:
 arr: = pick_tree_resources.get_selected_items_metadata ()
 arr.size () == 1:
  .emit (arr.front ())
 ()


 _on_tree_resources_item_activated () -> void:
 ()


 _on_tree_resources_selection_updated (_old_items: Variant) -> void:
 arr: = pick_tree_resources.get_selected_items_metadata ()
 button_pick.disabled = arr.size () == 0