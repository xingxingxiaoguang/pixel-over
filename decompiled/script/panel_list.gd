class_name PanelList

 DOCK {
 ,
 ,
 ,
 ,
 



 DOCKS: = [
 'id': 'left_top', 'text': 'Left Top', 'side': 'left', 'icon': Global.left_top_dock_icon},
 'id': 'left_bottom', 'text': 'Left Bottom', 'side': 'left', 'icon': Global.left_bottom_dock_icon},
 'id': 'middle_bottom', 'text': 'Middle Bottom', 'side': 'middle', 'icon': Global.middle_bottom_dock_icon},
 'id': 'right_top', 'text': 'Right Top', 'side': 'right', 'icon': Global.right_top_dock_icon},
 'id': 'right_bottom', 'text': 'Right Bottom', 'side': 'right', 'icon': Global.right_bottom_dock_icon},



 PANELS: = [
 'id': 'scene', 'text': 'Scene', 'node': 'Scene', 'dock': DOCK.left_top, 'order': 0},
 'id': 'z_order', 'text': 'Z Order', 'node': 'Z Order', 'dock': DOCK.left_top, 'order': 1},
 'id': 'animations', 'text': 'Animations', 'node': 'Animations', 'dock': DOCK.left_top, 'order': 2},
 'id': 'object', 'text': 'Object', 'node': 'Object', 'dock': DOCK.left_bottom, 'order': 0},
 'id': 'materials', 'text': 'Materials', 'node': 'Materials', 'dock': DOCK.left_bottom, 'order': 1},
 'id': 'particles', 'text': 'Particles', 'node': 'Particles', 'dock': DOCK.left_bottom, 'order': 2},
 'id': 'animation', 'text': 'Animation', 'node': 'Animation', 'dock': DOCK.middle_bottom, 'order': 0},
 'id': 'shader', 'text': 'Shader', 'node': 'Shader', 'dock': DOCK.right_top, 'order': 0},
 'id': 'settings', 'text': 'Settings', 'node': 'Settings', 'dock': DOCK.right_top, 'order': 1},


 func get_dock_items () -> Array:
 res: = []
 k in DOCKS.size ():
  .push_back ({'text': DOCKS [k].text, 'value': k, 'icon': DOCKS [k].icon})
 res

 func get_panel (id: String) -> Dictionary:
 panel in PANELS:
  panel.id == id:
   panel
 {}

 func get_panel_by_node (node_name: String) -> Dictionary:
 panel in PANELS:
  panel.node == node_name:
   panel
 {}

 func get_dock_id (dock: int) -> String:
 dock >= 0 and dock < DOCKS.size ():
  DOCKS [dock].id
 ''





 func get_default_layout () -> Dictionary:
 {'panels': {}, 'docks': {}}


 func get_default_panel_config (panel_id: String) -> Dictionary:
 get_panel_config ({}, panel_id)

 func get_panel_config (layout: Dictionary, panel_id: String) -> Dictionary:
 panel: = get_panel (panel_id)
 panel.is_empty ():
  {}
 config: Dictionary = layout.get ('panels', {}).get (panel_id, {})
 {
  : int (config.get ('dock', panel.dock)),
  : int (config.get ('order', panel.order)),
  : bool (config.get ('float', False)),
  : config.get ('rect', []),

  : bool (config.get ('maximized', False)),

  : int (config.get ('screen', -1))
 

 func get_dock_tab (layout: Dictionary, dock: int, default_tab: int) -> int:
 int (layout.get ('docks', {}).get (get_dock_id (dock), default_tab))