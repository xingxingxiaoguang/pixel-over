class_name EditorPanel extends Control





 panel_updated ()


 var panel_id: String = ''

 var update_when_hidden: bool = True

 main: SpritesheetEditor

 need_update: bool = False

 _update_queued: bool = False

 _ready ():
 main == None:
  = find_main ()
 .connect (_panel_visibility_changed)
 .po_theme_changed.connect (request_update)
 ()
 ()


 request_update ():
 = True
 ! update_when_hidden and ! is_visible_in_tree ():
  
 _update_queued:
  
 = True
 .call_deferred ()


 update_now ():
 need_update:
  ()

 is_panel_selected () -> bool:
 main and panel_id != '':
  main.is_panel_selected (panel_id)
 False

 select_panel () -> bool:
 main and panel_id != '':
  main.show_panel (panel_id)
 False

 get_dock () -> PanelDock:
 node: Node = get_parent ()
 node:
  node is PanelDock:
   node
  = node.get_parent ()
 None

 find_main () -> SpritesheetEditor:
 owner is SpritesheetEditor:
  owner
 node: Node = get_parent ()
 node:
  node is SpritesheetEditor:
   node
  = node.get_parent ()
 None


 _panel_ready ():
 


 _update_panel ():
 



 _apply_update ():
 = False

 ! update_when_hidden and ! is_visible_in_tree ():
  
 main == None or ! is_instance_valid (main):
  = find_main ()
 = False
 ()
 .emit ()

 _panel_visibility_changed ():
 ! is_visible_in_tree ():
  

 need_update or ! update_when_hidden:
  ()