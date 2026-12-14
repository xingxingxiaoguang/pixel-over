extends EditorInput

 EditorInputMultiObject

 tree: Tree

 updating: = False



 _ready ():
 ._ready ()
 input:
  = input.get_node ('tree')
 tree:
  .hide_root = True
  .connect ('item_edited', Callable (self, '_on_tree_item_edited'))

 _metadata_updated ():
 ._metadata_updated ()
 ()

 _sync_input ():
 ._sync_input ()
 ()

 _init_tree ():
 ! input_data or ! tree:
  
 = True
 .clear ()
 root: TreeItem = tree.create_item ()
 k in input_data.get_candidates ():
  (root, k)
 = False

 _fill_tree (parent_item: TreeItem, po_m):
 ! is_instance_valid (po_m) or po_m.is_deleted ():
  
 item: TreeItem = tree.create_item (parent_item)
 ! item:
  
 picked: bool = input_data.is_directly_picked (po_m)
 implied: bool = ! picked and input_data.is_object_picked (po_m)
 .set_cell_mode (0, TreeItem.CELL_MODE_CHECK)
 .set_checked (0, picked or implied)
 .set_editable (0, ! implied)
 .set_selectable (0, ! implied)
 po_m.icon:
  .set_icon (0, po_m.icon)
 .set_text (0, po_m.get_object_name ())
 .set_metadata (0, po_m)
 k in po_m.get_po_children ():
  (item, k)

 _on_tree_item_edited ():
 updating or ! input_data:
  
 item: TreeItem = tree.get_edited ()
 ! item:
  
 po_m = item.get_metadata (0)
 res: Array = input_data.value.duplicate () if input_data.value is Array else []
 item.is_checked (0):
  ! (po_m in res):
   .push_back (po_m)
 :
  .erase (po_m)
 (res)

 _on_button_toggle_all_pressed ():
 ! input_data:
  
 candidates: Array = input_data.get_candidates ()
 all_picked: = True
 k in candidates:
  ! input_data.is_object_picked (k):
   = False
   
 ([] if all_picked else candidates.duplicate ())