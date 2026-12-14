class_name SettingsDialog extends POWindowDialog

 var tab_container = $panel_container / tab_container


 _ready ():
 ()
 (% button_close)
 .select ()
 (0)


 _on_button_pressed ():
 ()

 hide ():
 .save_settings ()
 .deselect ()
 ()

 _on_tab_container_tab_changed (tab):
 hud = Settings.get_hud_inputs (tab_container.get_tab_title (tab))
 curr_tab = tab_container.get_tab_control (tab)
 k in curr_tab.get_children ():
  k is VBoxContainer:
   .queue_free ()
 .add_child (hud)