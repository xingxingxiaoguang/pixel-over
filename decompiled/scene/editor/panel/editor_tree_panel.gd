class_name EditorTreePanel extends EditorPanel




 var tree_path: NodePath
 var tree: DragTree = get_node_or_null (tree_path)


 var search_path: NodePath
 var search: LineEdit = get_node_or_null (search_path)


 var filter_menu_path: NodePath
 var filter_menu: PopupMenu = _get_filter_menu ()


 need_update_tree: bool:
 :
  need_update
 (value):
  value:
   ()
  :
   = False

 _panel_ready ():
 search:
  .connect ('text_changed', Callable (self, '_search_text_changed'))

 _update_panel ():
 ()

 update_tree ():
 tree == None:
  
 root = get_root_manager ()
 root == None:
  
 .smart_clear ()
 .create_item (tree, None)
 .finish_init (get_search_text (), filter_menu, get_selected_metadata ())

 get_search_text () -> String:
 search:
  search.text
 ''

 get_selected_metadata () -> Array:
 main:
  main.selected_po_node_managers
 []


 get_root_manager ():
 None

 get_tree_right_click_menu () -> PopupMenu:
 tree is DragTree:
  tree.menu
 None



 _get_filter_menu () -> PopupMenu:
 node: Node = get_node_or_null (filter_menu_path)
 node is PopupMenu:
  node
 node and node.has_method ('get_popup'):
  node.get_popup ()
 None

 _search_text_changed (_text: String):
 ()