extends FocusPanelContainer

 PanelDock


 REARRANGE_GROUP: = 1

 request_panel_dock (panel_id: String, new_dock: int)
 request_panel_float (panel_id: String)
 layout_changed ()


 FLOAT_ID: = 100

 var dock: int = 0
 var tab_container_path: NodePath

 var reserved_tabs: int = 0

 var tabs: TabContainer = _init_tab_container ()

 menu: PopupMenu


 menu_panel_id: String = ''

 _ready ():
 ()
 ('panel_dock')
 .drag_to_rearrange_enabled = True
 .tabs_rearrange_group = REARRANGE_GROUP
 = PopupMenu.new ()
 .name = 'panel_dock_menu'
 .connect ('about_to_popup', Callable (self, '_update_menu'))
 .connect ('id_pressed', Callable (self, '_menu_id_pressed'))

 (menu)
 .set_popup (menu)
 .get_tab_bar ().connect ('gui_input', Callable (self, '_tab_bar_gui_input'))
 .connect ('child_order_changed', Callable (self, '_tabs_child_order_changed'))
 ()

 get_panel_pages () -> Array:
 res: = []
 k in range (reserved_tabs, tabs.get_tab_count ()):
  .push_back (tabs.get_tab_control (k))
 res

 get_panel_ids () -> Array:
 res: = []
 page in get_panel_pages ():
  panel: = PanelList.get_panel_by_node (page.name)
  ! panel.is_empty ():
   .push_back (panel.id)
 res

 get_panel_count () -> int:
 maxi (tabs.get_tab_count () - reserved_tabs, 0)


 has_collapse_tab () -> bool:
 reserved_tabs > 0

 is_collapsed () -> bool:
 has_collapse_tab () and tabs.current_tab < reserved_tabs

 collapse ():
 has_collapse_tab () and tabs.current_tab != 0:
  .current_tab = 0


 get_first_panel_tab () -> int:
 reserved_tabs if get_panel_count () > 0 else -1

 update_visibility ():
 = get_panel_count () > 0


 get_panel_id_at_tab (tab: int) -> String:
 tab < reserved_tabs or tab >= tabs.get_tab_count ():
  ''
 panel: = PanelList.get_panel_by_node (tabs.get_tab_control (tab).name)
 panel.get ('id', '')


 popup_panel_menu (panel_id: String, position: Vector2):
 panel_id == '':
  
 = panel_id
 .popup (Rect2 (position, Vector2.ONE))


 select_panel (panel_id: String) -> bool:
 panel: = PanelList.get_panel (panel_id)
 panel.is_empty ():
  False
 k in range (reserved_tabs, tabs.get_tab_count ()):
  tabs.get_tab_control (k).name == panel.node:
   .current_tab = k
   True
 False



 _init_tab_container () -> TabContainer:
 res: TabContainer = get_node_or_null (tab_container_path)
 res == None:
  = TabContainer.new ()
  .name = 'tab_container'
  .size_flags_horizontal = Control.SIZE_EXPAND_FILL
  .size_flags_vertical = Control.SIZE_EXPAND_FILL
  (res)
 res


 _update_menu ():
 menu_panel_id == '':
  = get_panel_id_at_tab (tabs.current_tab)
 .clear ()
 PanelList.get_panel (menu_panel_id).is_empty ():
  
 side: String = ''
 k in PanelList.DOCKS.size ():
  dock_data: Dictionary = PanelList.DOCKS [k]

  side != '' and dock_data.side != side:
   .add_separator ()
  = dock_data.side
  .add_icon_item (dock_data.icon, tr (dock_data.text), k)
  .set_item_disabled (menu.get_item_count () - 1, k == dock)
 .add_separator ()
 .add_icon_item (Global.floating_window_icon, tr ('Make Floating'), FLOAT_ID)

 _menu_id_pressed (id: int):
 panel_id: = menu_panel_id
 = ''
 panel_id == '':
  
 id == FLOAT_ID:
  .emit (panel_id)
 id >= 0 and id < PanelList.DOCKS.size ():
  .emit (panel_id, id)

 _tab_bar_gui_input (event: InputEvent):
 event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_RIGHT:
  tab_bar: TabBar = tabs.get_tab_bar ()
  panel_id: = get_panel_id_at_tab (tab_bar.get_tab_idx_at_point (event.position))
  panel_id == '':
   
  (panel_id, tab_bar.get_screen_transform () * event.position)
  .accept_event ()

 _tabs_child_order_changed ():
 ()
 .emit ()