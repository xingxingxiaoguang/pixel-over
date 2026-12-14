class_name MoveObjectsDialog extends POWindowDialog

 move_po_node_to (po_node, to)

 var input_select_move = $panel_container / v_box_container / input_select_move
 var move_tree_objects: DragTree = $panel_container / v_box_container / panel_container / tree_objects
 var move_filter_menu: PopupMenu = $panel_container / v_box_container / title_scene / panel_container3 / move_filter_objects.get_popup ()

 project_node: Node
 selected_objects: Array

 init (new_project_node, shift):
 = new_project_node
 = PixelOverNodeManager.remove_children_from_selected (project_node.selected_po_node_managers)
 .input_data.set_value (shift)
 .connect ('value_changed', Callable (self, '_on_input_select_move_value_changed'))
 ()



 _ready ():
 ._ready ()
 .init_filter_menu (move_filter_menu)
 .connect ('id_pressed', Callable (self, '_on_filter_menu_item_pressed').bind (), CONNECT_DEFERRED)
 (% button_move)
 _on_filter_menu_item_pressed (id: int):
 .set_item_checked (id, ! move_filter_menu.is_item_checked (id))
 ()



 _update_move_objects ():
 .smart_clear ()
 project_node and project_node.main_canvas and ! selected_objects.is_empty ():
  selected_objects.front ().is_animation ():
   (None, project_node.main_animation_folder)
  :
   (None, project_node.main_canvas)
  search: String = % move_search_object.text
  .finish_init (search, move_filter_menu)
 :
  ()


 _on_input_select_move_value_changed (_value):
 ()

 _fill_move_tree_objects (parent_tree_item: TreeItem, po_m: PixelOverNodeManager):
 po_m and ! po_m is PixelOverMultiManager and po_m.tree_item and ! po_m.is_deleted ():
  tree_item: TreeItem = move_tree_objects.create_item (parent_tree_item)
  .set_icon (0, po_m.icon)
  .set_text (0, po_m.get_object_name ())
  .set_metadata (0, po_m)
  k in selected_objects:
   input_select_move.get_value ():
    :
     ! k.can_be_parent (po_m):
      .set_selectable (0, False)

    :
     ! k.can_be_brother (po_m):
      .set_selectable (0, False)
  k in po_m.get_po_children ():
   (tree_item, k)

 _on_button_move_pressed ():
 arr: = move_tree_objects.get_selected_items_metadata ()
 arr.size () == 1:
  .emit (arr.front (), input_select_move.get_value ())
 ()


 _on_move_search_object_text_changed (_new_text):
 ()


 _on_tree_objects_selection_updated (_old_items = []):
 arr: = move_tree_objects.get_selected_items_metadata ()
 button_move.disabled = arr.size () == 0



 _on_tree_objects_item_activated ():
 ()