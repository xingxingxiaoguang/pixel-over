class_name PanelLayout




 func get_docks (project) -> Dictionary:
 res: = {}
 project and project.is_inside_tree ():
  d in project.get_tree ().get_nodes_in_group ('panel_dock'):
   project.is_ancestor_of (d):
    [d.dock] = d
 res

 func get_page (project, panel_id: String, docks: = {}):
 panel: = PanelList.get_panel (panel_id)
 panel.is_empty ():
  None
 docks.is_empty ():
  = get_docks (project)
 d in docks.values ():
  page = d.tabs.get_node_or_null (NodePath (panel.node))
  page:
   page
 window: = get_float_window (project, panel_id)
 window:
  window.get_page ()

 project.get_node_or_null (NodePath (panel.node))


 func get_float_windows (project) -> Dictionary:
 res: = {}
 project:
  w in project.get_children ():
   w is PanelFloatWindow:
    [w.panel_id] = w
 res

 func get_float_window (project, panel_id: String) -> PanelFloatWindow:
 get_float_windows (project).get (panel_id, None)



 func update_float_windows_visibility (project):
 project == None:
  
 value: bool = project.is_visible_in_tree ()
 w in get_float_windows (project).values ():
  .visible = value

 func get_layout (project) -> Dictionary:
 manager = _get_manager (project)
 manager == None:
  {}
 layout = manager.layout_panels.get_value ()
 layout if layout is Dictionary else {}

 func apply (project):
 manager = _get_manager (project)
 manager == None:
  
 layout: = get_layout (project)
 docks: = get_docks (project)
 panel in PanelList.PANELS:
  config: Dictionary = PanelList.get_panel_config (layout, panel.id)
  config.get ('float', False):
   (project, docks, panel.id, config)
  :
   (project, panel.id)
   (project, layout, docks, panel.id)
 d in docks.values ():
  (d, layout)
  .update_visibility ()
 (layout, docks)


 func save (project):
 manager = _get_manager (project)
 manager == None:
  
 layout: = get_layout (project)

 panels: = {}
 docks_tabs: = {}
 docks: = get_docks (project)
 dock_idx in docks:
  d = docks [dock_idx]
  ids: Array = d.get_panel_ids ()
  k in ids.size ():
   config: Dictionary = PanelList.get_panel_config (layout, ids [k])
   .dock = dock_idx
   .order = k
   .float = False
   config != PanelList.get_default_panel_config (ids [k]):
    [ids [k]] = config

  tab: int = maxi (d.tabs.current_tab, 0)
  tab != _get_default_tab (d):
   [PanelList.get_dock_id (dock_idx)] = tab

 panel_id in get_float_windows (project):
  config: Dictionary = PanelList.get_panel_config (layout, panel_id)
  window: = get_float_window (project, panel_id)
  .float = True
  .rect = window.get_rect_array ()
  .maximized = window.is_maximized ()
  .screen = window.get_screen ()
  [panel_id] = config
 (project, {'panels': panels, 'docks': docks_tabs})


 func set_layout (project, layout: Dictionary, request: = False):
 manager = _get_manager (project)
 manager == None:
  
 request:
  .layout_panels.request_set_value (layout)
 :
  .layout_panels.set_value (layout)
  Settings.layout_from_project.get_value ():
   .layout_panels.set_value (layout)


 func request_panel_dock (project, panel_id: String, new_dock: int):
 layout: = get_layout (project).duplicate (True)
 panels: Dictionary = layout.get ('panels', {})
 config: Dictionary = PanelList.get_panel_config (layout, panel_id)
 config.is_empty () or int (config.dock) == new_dock:
  
 .dock = new_dock

 target = get_docks (project).get (new_dock, None)
 target:
  .order = target.get_panel_count ()
 [panel_id] = config
 ['panels'] = panels
 (project, layout, True)


 func request_panel_float (project, panel_id: String, value: bool):
 layout: = get_layout (project).duplicate (True)
 panels: Dictionary = layout.get ('panels', {})
 config: Dictionary = PanelList.get_panel_config (layout, panel_id)
 config.is_empty () or bool (config.float) == value:
  
 .float = value
 [panel_id] = config
 ['panels'] = panels
 (project, layout, True)

 func is_panel_selected (project, panel_id: String) -> bool:
 window: = get_float_window (project, panel_id)
 window:
  window.visible
 docks: = get_docks (project)
 page = get_page (project, panel_id, docks)
 page == None:
  False
 d in docks.values ():
  d.tabs == page.get_parent ():
   d.visible and d.tabs.get_current_tab_control () == page
 False

 func select_panel (project, panel_id: String) -> bool:
 window: = get_float_window (project, panel_id)
 window:
  ! project.is_visible_in_tree ():
   False
  .show ()
  .grab_focus ()
  True
 d in get_docks (project).values ():
  d.select_panel (panel_id):
   True
 False



 func _get_manager (project):
 project == None:
  None
 project.get ('po_project_settings_manager')


 func _move_page (project, layout: Dictionary, docks: Dictionary, panel_id: String):
 page = get_page (project, panel_id, docks)
 page == None:
  None
 config: Dictionary = PanelList.get_panel_config (layout, panel_id)
 target = docks.get (int (config.get ('dock', -1)), None)
 target == None:
  None
 from = None
 d in docks.values ():
  d.tabs == page.get_parent ():
   = d
 from == target:
  from
 was_visible: bool = page.visible
 .reparent (target.tabs)
 .visible = was_visible
 from:
  .update_visibility ()
 .update_visibility ()
 from


 func _float_page (project, docks: Dictionary, panel_id: String, config: Dictionary):
 panel: = PanelList.get_panel (panel_id)
 panel.is_empty ():
  
 page = get_page (project, panel_id, docks)
 page == None:
  
 from = None
 d in docks.values ():
  d.tabs == page.get_parent ():
   = d
 rect: Array = config.get ('rect', [])
 rect.size () != 4:

  = _get_page_screen_rect (page)

  rect.size () != 4 and from:
   = _get_page_screen_rect (from.tabs)
 window: = get_float_window (project, panel_id)
 window == None:
  = PanelFloatWindow.new ()
  .request_dock.connect (project._panel_float_dock_requested)
  .rect_updated.connect (project._panel_float_rect_updated)
  .panel_input.connect (project._panel_float_window_input)
  .add_child (window)

  .sync_scale_to_window (window, True)
  .init_panel (panel, rect, config.get ('maximized', False), config.get ('screen', -1))
 .set_page (page)

 .visible = project.is_visible_in_tree ()
 from:
  .update_visibility ()


 func _get_page_screen_rect (page: Control) -> Array:
 ! page.is_inside_tree () or page.size.x <= 0 or page.size.y <= 0:
  []
 pos: Vector2 = page.get_global_rect ().position
 ! page.get_viewport ().gui_embed_subwindows:
  = page.get_screen_position ()
 [int (pos.x), int (pos.y), int (page.size.x), int (page.size.y)]


 func _unfloat_page (project, panel_id: String):
 window: = get_float_window (project, panel_id)
 window == None:
  
 page = window.get_page ()
 page:
  .reparent (project)
 .queue_free ()


 func _sort_dock (d, layout: Dictionary):
 pages: Array = d.get_panel_pages ()
 .sort_custom (func (a, b):
  _get_page_order (layout, a) < _get_page_order (layout, b))
 k in pages.size ():
  .tabs.move_child (pages [k], d.reserved_tabs + k)

 func _get_page_order (layout: Dictionary, page) -> int:
 panel: = PanelList.get_panel_by_node (page.name)
 panel.is_empty ():
  0
 int (PanelList.get_panel_config (layout, panel.id).get ('order', panel.order))

 func _apply_current_tabs (layout: Dictionary, docks: Dictionary):
 dock_idx in docks:
  d = docks [dock_idx]
  tab: int = PanelList.get_dock_tab (layout, dock_idx, _get_default_tab (d))
  tab >= 0 and tab < d.tabs.get_tab_count ():
   .tabs.current_tab = tab


 func _get_default_tab (d) -> int:
 0