class_name ScenePanel extends EditorTreePanel



 _panel_ready ():
 ()
 filter_menu:
  .hide_on_checkable_item_selection = False
  .init_filter_menu (filter_menu)
  .id_pressed.connect (_filter_menu_item_pressed, CONNECT_DEFERRED)

 get_root_manager ():
 main:
  main.main_canvas
 None



 _filter_menu_item_pressed (id: int):
 .set_item_checked (id, ! filter_menu.is_item_checked (id))
 ()