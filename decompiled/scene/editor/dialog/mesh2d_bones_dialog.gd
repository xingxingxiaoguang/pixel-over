extends POWindowDialog

 var tree_objects: DragTree = $panel_container / v_box_container / panel_container / tree_objects

 main_canvas: Node
 po_node: PixelOverNodeManager

 init (new_main_canvas, new_po_node):
 = new_main_canvas
 = new_po_node
 ! po_node is PixelOverVisual2DManager:
  ()
  
 ()



 _ready ():
 ._ready ()
 ($'%button_close')
 _update_objects ():
 .smart_clear ()
 main_canvas:
  (None, main_canvas)
  search: String = $panel_container / v_box_container / title_scene / search_object.text
  .finish_init (search)
 :
  ()

 _fill_tree_objects (parent_tree: TreeItem, po_m: PixelOverNodeManager):
 ! po_m is PixelOverMultiManager and po_m.tree_item and ! po_m.is_deleted ():
  tree_item: TreeItem = tree_objects.create_item (parent_tree)
  ! tree_item:
   
  .set_selectable (0, po_m == po_node)
  po_m is PixelOverBone2DManager:
   valid = po_node.mesh2d_is_bone_valid (po_m) or po_node.mesh2d_has_bone (po_m)

   .set_cell_mode (0, TreeItem.CELL_MODE_CHECK if valid else TreeItem.CELL_MODE_STRING)
   .set_editable (0, valid)
   .set_selectable (0, valid)
   .set_checked (0, po_node.mesh2d_has_bone (po_m))
  .set_icon (0, po_m.icon)
  .set_text (0, po_m.get_object_name ())
  .set_metadata (0, po_m)
  k in po_m.get_po_children ():
   (tree_item, k)

 _on_button_close_pressed ():
 ()


 _on_search_object_text_changed (_new_text):
 ()

 _apply ():
 ! po_node is PixelOverVisual2DManager:
  
 k in tree_objects.get_all_items ():
  k.is_selectable (0):
   k.is_checked (0):
    .mesh2d_add_bone (k.get_metadata (0))
   :
    .mesh2d_remove_bone (k.get_metadata (0))


 _on_tree_objects_item_edited ():
 ! po_node is PixelOverVisual2DManager:
  
 item = tree_objects.get_selected ()
 ! item:
  
 po_m = item.get_metadata (0)
 item.is_checked (0):
  po_node.mesh2d_is_bone_valid (po_m):
   .mesh2d_add_bone (po_m)
  :
   .create_accept_dialog ('invalid_bone')
   .call_deferred ()
 :
  .mesh2d_remove_bone (po_m)
  ! po_node.mesh2d_is_bone_valid (po_m):
   .call_deferred ()



 _on_button_toggle_all_pressed ():
 all_checked = True
 k in tree_objects.get_all_items ():
  k.get_cell_mode (0) == TreeItem.CELL_MODE_CHECK:
   ! k.is_checked (0):
    = False
 k in tree_objects.get_all_items ():
  k.get_cell_mode (0) == TreeItem.CELL_MODE_CHECK:
   .set_checked (0, ! all_checked)
 ()
 ()