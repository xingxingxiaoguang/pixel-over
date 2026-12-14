class_name ZOrderPanel extends EditorTreePanel



 ZOrderMenu {
 ,
 ,
 ,
 



 var display_button_path: NodePath
 var display_button: Button = get_node_or_null (display_button_path)


 var zorder_label_path: NodePath
 var zorder_label: Control = get_node_or_null (zorder_label_path)


 var key_button_path: NodePath
 var key_button: Button = get_node_or_null (key_button_path)


 var zorder_menu_path: NodePath
 var zorder_menu: PopupMenu = _get_popup (zorder_menu_path)


 var ztree_menu_path: NodePath
 var ztree_menu: PopupMenu = _get_popup (ztree_menu_path)

 animation_has_zlayer_track: = False

 _key_button_queued: = False

 _panel_ready ():
 ()
 display_button:
  .pressed.connect (_on_display_pressed)
 key_button:
  .pressed.connect (_on_key_button_pressed)
 ztree_menu:
  .add_icon_item (Global.move_foreground_icon, 'Move to top', ZOrderMenu.MOVE_TOP)
  .add_icon_item (Global.move_up_icon, 'Move up', ZOrderMenu.MOVE_UP)
  .add_separator ()
  .add_icon_item (Global.move_down_icon, 'Move down', ZOrderMenu.MOVE_DOWN)
  .add_icon_item (Global.move_background_icon, 'Move to bottom', ZOrderMenu.MOVE_BOTTOM)
  .id_pressed.connect (move_zvalue_selected_objects)
 zorder_menu:
  .add_item ('Reapply Z Order', 0)
  .set_item_tooltip (0, 'reapply_z_order_tooltip')
  .id_pressed.connect (_zorder_menu_id_pressed)
 tree:
  .button_clicked.connect (_tree_button_clicked)
  .drop_tree_item.connect (drop_tree_item)
  .item_edited.connect (_tree_item_edited)
  .multi_selected.connect (_tree_multi_selected)
  .nothing_selected.connect (_tree_nothing_selected)
  .show_menu.connect (_tree_show_menu)
  main:
   .item_collapsed.connect (main.tree_item_collapsed)


 update_tree ():
 tree == None or main == None:
  
 settings = main.po_project_settings_manager
 display_button:
  .icon = Global.big_arrow_up_icon if ! settings.input_zorder_low_z_first.get_value () else Global.big_arrow_down_icon
 .smart_clear ()
 mode = settings.input_zorder_mode.get_value ()
 .columns = 1 if mode == 0 else 2
 zorder_label:
  .visible = mode > 0
 .set_column_custom_minimum_width (0, 32)
 tree.columns == 2:
  .set_column_custom_minimum_width (1, 16)
 root: TreeItem = tree.create_item ()
 .set_text (0, 'Object')
 tree.columns == 2:
  .set_text (1, 'Z Layer')
 (root, main.main_canvas)
 .finish_init (get_search_text ())
 .ensure_cursor_is_visible ()

 set_key_button_visible (value: bool):
 key_button:
  .visible = value


 request_key_button_update ():
 _key_button_queued:
  
 = True
 .call_deferred ()

 move_zvalue_selected_objects (move: int):
 main == None:
  
 settings = main.po_project_settings_manager
 move == ZOrderMenu.MOVE_UP or move == ZOrderMenu.MOVE_DOWN:
  swap_behavior: bool = settings.input_zorder_mode.get_value () == 0 or settings.input_zorder_arrows_behavior.get_value () == 0
  offset: int = (-1 if move == ZOrderMenu.MOVE_DOWN else 1) * settings.input_zorder_arrows_increment.get_value ()
  swap_behavior:
   = 1 if move == ZOrderMenu.MOVE_DOWN != settings.input_zorder_low_z_first.get_value () else -1
   selected_items: Array = tree.get_selected_items_by_pos ()
   offset == 1:
    .reverse ()
   selected_item in selected_items:
    switch_item: TreeItem = selected_item
    switch_item in selected_items:
     = switch_item.get_next () if offset == 1 else switch_item.get_prev ()
    switch_item and ! switch_item in selected_items:
     ([selected_item], switch_item, offset)
  :
   k in main.selected_po_node_managers:
    k.get ('input_object_zlayer'):
     .input_object_zlayer.request_set_value (k.input_object_zlayer.get_value () + offset)
 :
  selected_items: Array = tree.get_selected_items_by_pos ()
  move == ZOrderMenu.MOVE_TOP != settings.input_zorder_low_z_first.get_value ():
   .reverse ()
  selected_item in selected_items:
   po_node: PixelOverNodeManager = selected_item.get_metadata (0)
   po_nodes: = main.get_po_nodes_ordered (po_node.get_parent (), False, True)
   ! po_nodes.is_empty () and po_node.get ('input_object_zlayer'):
    .input_object_zlayer.request_set_value (po_nodes.front ().input_object_zlayer.get_value () - 1 if move == ZOrderMenu.MOVE_BOTTOM else po_nodes.back ().input_object_zlayer.get_value () + 1)

 drop_tree_item (items: Array, to_item: TreeItem, position: int) -> void:
 main == None:
  
 settings = main.po_project_settings_manager
 to_po_node: PixelOverNodeManager = to_item.get_metadata (0)
 to_value = to_po_node.input_object_zlayer.get_value ()
 po_nodes: = main.get_po_nodes_ordered (to_po_node.get_parent (), False, True)
 to_pos: = po_nodes.find (to_po_node)
 to_pos == -1:
  
 po_node in po_nodes:
  po_node != to_po_node and po_node.input_object_zlayer.get_value () == to_value:
   (to_po_node.get_parent (), 1)
   
 = to_po_node.input_object_zlayer.get_value ()
 z_up: bool = (position == -1 and ! settings.input_zorder_low_z_first.get_value ()) or (position == 1 and settings.input_zorder_low_z_first.get_value ())

 z_up if ! settings.input_zorder_low_z_first.get_value () else ! z_up:
  .reverse ()
 item in items:
  po_node: PixelOverNodeManager = item.get_metadata (0)
  pos: = po_nodes.find (po_node)
  pos == -1:
   
  value = po_node.input_object_zlayer.get_value ()
  has_node_with_same_value = False
  other_po_node in po_nodes:
   po_node != other_po_node and other_po_node.input_object_zlayer.get_value () == value:
    = True
    
  is_above: bool = value > to_value
  new_value: int = to_value
  is_above and z_up:
   = to_value + 1
  ! is_above and ! z_up:
   = to_value - 1
  .input_object_zlayer.request_set_value (new_value)
  other_po_node in po_nodes:
   po_node == other_po_node:
    
   is_above:
    other_po_node.input_object_zlayer.get_value () < new_value:
     
    ! has_node_with_same_value and other_po_node.input_object_zlayer.get_value () > value:
     
   :
    other_po_node.input_object_zlayer.get_value () > new_value:
     
    ! has_node_with_same_value and other_po_node.input_object_zlayer.get_value () < value:
     
   .input_object_zlayer.request_set_value (other_po_node.input_object_zlayer.get_value () + (1 if is_above else -1))

 reapply_zorder (parent: PixelOverNodeManager = None, custom_increment: = 0):
 main == None:
  
 parent == None:
  = main.main_canvas
 ! parent:
  
 settings = main.po_project_settings_manager
 increment: int = settings.input_zorder_autoincrement.get_value () if settings.input_zorder_mode.get_value () == 1 else 1
 custom_increment != 0:
  = custom_increment
 po_nodes: = main.get_po_nodes_ordered (parent, False, True)
 zlayer: = clamp (RenderingServer.CANVAS_ITEM_Z_MAX - po_nodes.size () * increment, RenderingServer.CANVAS_ITEM_Z_MIN, 0)
 po_node in po_nodes:
  .input_object_zlayer.request_set_value (zlayer)
  += increment
  ! po_node is PixelOverShaderLayerManager:
   
  (po_node, custom_increment)



 _get_popup (path: NodePath) -> PopupMenu:
 node: Node = get_node_or_null (path)
 node is PopupMenu:
  node
 node and node.has_method ('get_popup'):
  node.get_popup ()
 None

 _create_items (parent_item: TreeItem, parent_node: PixelOverNodeManager):
 ! parent_node:
  
 po_nodes: = main.get_po_nodes_ordered (parent_node, ! main.po_project_settings_manager.input_zorder_low_z_first.get_value (), True)
 po_node in po_nodes:
  item: TreeItem = _create_treeitem (parent_item, po_node, po_nodes)
  ! po_node is PixelOverShaderLayerManager:
   
  (item, po_node)

 _create_treeitem (parent: TreeItem, po_node: PixelOverNodeManager, po_nodes: Array) -> TreeItem:
 ! po_node is PixelOverShaderLayerManager and ! po_node is PixelOverVisual2DManager:
  None
 item: TreeItem = tree.create_item (parent)
 .set_text (0, po_node.get_object_name ())
 .set_icon (0, po_node.icon)
 .set_icon_modulate (0, Settings.theme_color_text.get_value ())
 .set_collapsed (po_node.tree_item_collapsed.get_value ())
 po_node.is_selected ():
  .select (0)
  .set_icon_modulate (0, Settings.theme_color_primary.get_value ())
 tree.columns == 2:
  .set_text (1, str (int (po_node.input_object_zlayer.get_value ())))
  .set_editable (1, True)
 .set_metadata (0, po_node)
 disable_up: bool = po_node.input_object_zlayer.get_value () == RenderingServer.CANVAS_ITEM_Z_MAX
 disable_min: bool = po_node.input_object_zlayer.get_value () == RenderingServer.CANVAS_ITEM_Z_MIN
 main.po_project_settings_manager.input_zorder_arrows_behavior.get_value () == 0:
  idx = po_nodes.find (po_node)
  = idx == po_nodes.size () - 1
  = idx == 0
 .add_button (1 if tree.columns == 2 else 0, Global.arrow_up_icon, 0, disable_up)
 .add_button (1 if tree.columns == 2 else 0, Global.arrow_down_icon, 1, disable_min)
 item

 _on_display_pressed ():
 main == None:
  
 input = main.po_project_settings_manager.input_zorder_low_z_first
 .set_value (! input.get_value ())
 ()

 _zorder_menu_id_pressed (id: int):
 id:
  :
   ()

 _tree_item_edited ():
 po_node: PixelOverNodeManager = tree.get_edited ().get_metadata (0)
 new_value: = tree.get_edited ().get_text (1)
 po_node in main.selected_po_node_managers:
  k in main.selected_po_node_managers:
   k.get ('input_object_zlayer'):
    done: bool = k.input_object_zlayer.request_set_value (new_value)
    ! done:
     .input_object_zlayer.resync ()
 :
  done: bool = po_node.input_object_zlayer.request_set_value (new_value)
  ! done:
   .input_object_zlayer.resync ()

 _tree_multi_selected (item: TreeItem, column: int, selected: bool):
 column == 0:
  .treeitem_request_selection (item, 0, selected, False)
  selected:
   selected_po_node_manager in main.selected_po_node_managers.duplicate ():
    ! selected_po_node_manager is PixelOverVisual2DManager and ! selected_po_node_manager is PixelOverShaderLayerManager:
     .po_node_unselected (selected_po_node_manager)
 :
  selected:
   get_tree ().process_frame
   .po_node_selected (item.get_metadata (0))
   .get_tree ().edit_selected ()
   ()

 _tree_nothing_selected ():
 .deselect_all ()

 _tree_show_menu (menu, rect):
 menu:
  .popup (rect)

 _tree_button_clicked (item: TreeItem, column: int, id: int, _mouse_button_index: int) -> void:
 settings = main.po_project_settings_manager
 swap_behavior: bool = settings.input_zorder_mode.get_value () == 0 or settings.input_zorder_arrows_behavior.get_value () == 0
 tree.tree_v_scrollbar and swap_behavior:
  .tree_v_scrollbar.value += 20 if id == 1 else -20
 offset: int = (-1 if (id == 1) != settings.input_zorder_low_z_first.get_value () else 1) * settings.input_zorder_arrows_increment.get_value ()
 po_node: PixelOverNodeManager = item.get_metadata (0)
 move: int = ZOrderMenu.MOVE_DOWN if (id == 1) != settings.input_zorder_low_z_first.get_value () else ZOrderMenu.MOVE_UP
 po_node in main.selected_po_node_managers:
  (move)
 :
  swap_behavior:
   = 1 if id == 1 else -1
   switch_item: = item.get_next () if id == 1 else item.get_prev ()
   ([item], switch_item, offset)
   .deselect_all ()
   .po_node_selected (item.get_metadata (0))
   ()
  :
   .input_object_zlayer.request_set_value (po_node.input_object_zlayer.get_value () + offset)
   .deselect_all ()
   .po_node_selected (item.get_metadata (0))
   ()

 _on_key_button_pressed () -> void:
 k in main.get_all_po_nodes_ordered (main.main_canvas, True):
  animation_has_zlayer_track:
   .input_object_zlayer.add_key ()
  :
   .input_object_zlayer.add_track ()

 _update_key_button ():
 = False
 key_button == None or main == None:
  
 .modulate = Global.set_color_rgb (key_button.modulate, Settings.theme_color_text.get_value ())
 is_all_animation_auto: = True
 animation_has_key: = False
 warned: = False
 k in main.get_all_po_nodes_ordered (main.main_canvas, True):
  zlayer_input: InputData = k.input_object_zlayer
  ! warned and ! zlayer_input.is_value_same_than_animation_value (-1):
   = True
   .modulate = Global.set_color_rgb (key_button.modulate, Settings.theme_color_warning.get_value ())
  (! animation_has_zlayer_track or ! animation_has_key) and zlayer_input.has_animation_track ():
   = True
   ! animation_has_key:
    zlayer_input.has_animation_track_key_at_curr_position (-1):
     = True
  is_all_animation_auto and ! zlayer_input.is_auto_creating_animation_track ():
   = False
 animation_has_zlayer_track:
  .icon = preload ('res://asset/icons/key_pa.png')
  .modulate.a = 1.0 if animation_has_key else 0.5
  .tooltip_text = 'add_anim_key'
 :
  is_all_animation_auto:
   .icon = preload ('res://asset/icons/timer_auto_pa.png')
   .tooltip_text = 'auto_add_anim_track'
   .modulate.a = 1
  :
   .icon = preload ('res://asset/icons/timer_plus_pa.png')
   .tooltip_text = 'add_anim_track'
   .modulate.a = 0.5

 _start_tree_timer ():
 timer = main.get_node_or_null ('timer_tree')
 timer:
  .start ()