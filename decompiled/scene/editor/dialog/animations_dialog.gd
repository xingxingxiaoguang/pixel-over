class_name AnimationsDialog extends POWindowDialog

 project_node: SpritesheetEditor

 var tree_animations: DragTree = % tree_animations
 var tree_menu: MenuButton = % tree_menu
 var search_animation: = % search_animation

 need_update_tree_animations: = False

 MENU {
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 


 _process (delta: float) -> void:
 need_update_tree_animations:
  ()
  = False

 _ready ():
 ._ready ()
 .drop_tree_item.connect (_drop_tree_item)
 .button_clicked.connect (project_node.tree_button_pressed)
 .item_collapsed.connect (project_node.tree_item_collapsed)
 = True
 ()

 init_menus ():
 add_button_popup: PopupMenu = % button_add_animation.get_popup ()
 .id_pressed.connect (_add_menu_id_pressed)

 popup = tree_menu.get_popup ()
 add_submenu: PopupMenu = PopupMenu.new ()
 .set_name ('add_submenu')
 .add_child (add_submenu)
 add_popup in [add_button_popup, add_submenu]:
  .add_icon_item (Global.folder_icon, 'Folder', 0)
  .add_icon_item (Global.animation_icon, 'Animation', 1)
 .add_submenu_item ('Add', 'add_submenu', MENU.add)
 .set_item_icon (popup.get_item_count () - 1, Global.add_icon)
 .id_pressed.connect (_add_menu_id_pressed)

 .add_separator ()
 .add_icon_item (Global.arrow_down_icon, 'Toggle collapse', MENU.collapse)
 .set_item_tooltip (popup.get_item_count () - 1, 'toggle_collapse_tooltip')
 .add_separator ()
 .add_icon_item (Global.move_foreground_icon, 'Move', MENU.move)
 .set_item_tooltip (popup.get_item_count () - 1, 'move_objects_tooltip')
 .add_separator ()
 .add_icon_item (Global.duplicate_icon, 'Duplicate', MENU.duplicate)
 .set_item_tooltip (popup.get_item_count () - 1, 'duplicate_objects_tooltip')
 .add_icon_item (Global.cut_icon, 'Cut', MENU.cut)

 .set_item_tooltip (popup.get_item_count () - 1, 'cut_objects_tooltip')
 .add_icon_item (Global.copy_icon, 'Copy', MENU.copy)
 .set_item_tooltip (popup.get_item_count () - 1, 'copy_objects_tooltip')
 .add_icon_item (Global.paste_icon, 'Paste', MENU.paste)
 .set_item_tooltip (popup.get_item_count () - 1, 'paste_objects_tooltip')
 .add_separator ()
 .add_icon_item (Global.remove_icon, 'Delete', MENU.delete)
 .set_item_tooltip (popup.get_item_count () - 1, 'delete_objects_tooltip')
 .id_pressed.connect (_tree_menu_id_pressed)

 _tree_menu_id_pressed (id: int):
 id:
  .collapse:
   .toggle_collapse_selected ()
  .cut, MENU.copy:
   
  .delete:
   ()

 _delete ():
 new_selected_po_node_managers = tree_animations.get_selected_items_metadata_by_column (0, True)
 new_selected_po_node_managers.is_empty ():
  False
 .undo_redo.create_action ('delete animations', POUndoRedo.MERGE_ALL)
 .undo_redo.add_do_method (do_delete_po_nodes.bind (new_selected_po_node_managers))
 .undo_redo.add_undo_method (undo_delete_po_nodes.bind (new_selected_po_node_managers))
 ._start_commit_undo_redo ()

 _add_menu_id_pressed (id: int):
 type: String = 'animation'
 new_name: String = 'New Animation'
 id:
  :
   = 'animationfolder'
   = 'New Folder'

 = True

 _update_tree_animations ():
 .smart_clear ()
 node in project_node.animation_manager_cont.get_children ():
  .create_item (tree_animations, None)

 .finish_init (search_animation.text, None)

 _drop_tree_item (items: Array, to_item: TreeItem, shift: int):
 child_of: PixelOverNodeManager
 to_item:
  = to_item.get_metadata (0)
 ordered_items: Array = tree_animations.get_ordered_items (items)
 (child_of, shift, tree_animations.get_items_metadata (ordered_items, 0))

 _move_po_node_to (child_of: PixelOverNodeManager, shift: int, po_nodes: Array):
 po_nodes.is_empty ():
  False
 valid_target = ! child_of in po_nodes
 params_do: = []
 params_undo: = []
 before_child = child_of
 child_of != None:
  shift != 0 and child_of.get_parent () is PixelOverNodeManager:
   = child_of.get_parent ()
  shift == 0:
   = None
  shift == 1:
   before_child.get_index () + 1 < child_of.get_child_count ():
    = child_of.get_child (before_child.get_index () + 1)
   :
    = None
 s_po_node_m_without_children = PixelOverNodeManager.remove_children_from_selected (po_nodes)
 selected_po_node_manager in po_nodes:
  child_of == None and shift == 0 and selected_po_node_manager is PixelOverNode2DManager:
   = selected_po_node_manager.get_layer ()
   = None
  valid_target and selected_po_node_manager != child_of and selected_po_node_manager in s_po_node_m_without_children:
   (shift == 0) or shift == 1 or shift == -1:
    selected_po_node_manager.can_be_parent (child_of):
     .push_back ({'po_node': selected_po_node_manager, 'parent_po_node': child_of, 'before_child': before_child})
     after_child = selected_po_node_manager
     after_child.get_index () + 1 < selected_po_node_manager.get_parent ().get_child_count ():
      = selected_po_node_manager.get_parent ().get_child (after_child.get_index () + 1)
     :
      = None
     .push_front ({'po_node': selected_po_node_manager, 'parent_po_node': selected_po_node_manager.get_parent (), 'before_child': after_child})

 params_do.size () > 0 and project_node:


  .undo_redo.create_action ('move animations')
  .undo_redo.add_do_method (do_move_po_nodes.bind (params_do.duplicate ()))
  .undo_redo.add_undo_method (do_move_po_nodes.bind (params_undo.duplicate ()))
  ._start_commit_undo_redo ()

 do_move_po_nodes (params: Array):
 k in params:
  k.get ('parent_po_node') != None:
   .parent_po_node.po_move_child_before_child (k.po_node, k.before_child)
 ()

 do_delete_po_nodes (po_nodes: Array):
 po_node in po_nodes:
  po_node != None and ! po_node.deleted:
   .delete ()
 ()
 ._refresh_current_animation ()

 undo_delete_po_nodes (po_nodes: Array):
 undeleted: = False
 po_node in po_nodes:
  po_node != None and po_node.deleted:
   .undelete ()
   = True
 undeleted:
  ()

 _on_button_close_pressed () -> void:
 ()


 _on_search_animation_text_changed (_new_text: String) -> void:
 = True


 _on_tree_animations_item_activated () -> void:
 selected_item = tree_animations.get_last_selected ()
 selected_item:
  selected_anim = selected_item.get_metadata (0)
  selected_anim is PixelOverAnimation:
   .input_object_visible.request_set_value (True)
   ()