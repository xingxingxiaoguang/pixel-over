extends POWindowDialog

 open_files (paths, meta)

 var tree_session: Tree = get_node ('panel_container/v_box_container/panel_container/tree_sessions')
 var file_type: = get_node ('panel_container/v_box_container/h_box_container/file_type')
 var search: = get_node ('panel_container/v_box_container/h_box_container/search')
 var no_files_label: = $panel_container / v_box_container / panel_container / no_files_label

 _ready ():
 ._ready ()
 ()





 _fill_tree ():
 .smart_clear ()
 .show ()
 DirAccess.dir_exists_absolute (Global.sessions_path):
  root: = tree_session.create_item (None)
  session_paths: Array = Global.get_sessions_paths_sorted ()
  session_path in session_paths:
   unix: int = Global.string_to_unix (session_path)
   unix > 0:
    session_global_path: String = Global.sessions_path.path_join (session_path)
    project_paths: Array = Global.list_files_in_directory (session_global_path, False, False)
    duration: int = Global.get_session_duration (session_global_path)

    tmp: = []
    project_path in project_paths:
     Global.is_project (project_path):
      .push_back (project_path)
    = tmp
    ! project_paths.is_empty ():
     .hide ()
     session_item: TreeItem = tree_session.create_item (root)
     session_title: = tr ('session_with_date') % [Time.get_date_string_from_unix_time (unix), Time.get_time_string_from_unix_time (unix)]
     .set_text (0, session_title)
     duration > 0:
      .set_tooltip_text (0, tr ('session_duration_with_projects') % [Time.get_time_string_from_unix_time (duration), str (project_paths.size ())])
     :
      .set_tooltip_text (0, tr ('session_crashed_with_projects') % str (project_paths.size ()))
     .set_metadata (0, duration > 0)
     .set_icon (0, Global.unsaved_icon if duration > 0 else Global.unsaved_error_icon)

     project_path in project_paths:
      = session_global_path.path_join (project_path)
      Global.is_project (project_path):
       project_file: String = project_path.get_basename ()
       project_title: = project_file.get_basename ().get_file ()
       project_tooltip = ''
       actions: = int (project_file.get_extension ())
       actions != 0:
        = tr ('with_actions') % str (actions)
       valid: = True
       k in tree_session.get_item_children (session_item):
        k.get_text (0) == project_title:
         tmp_actions: = int (k.get_metadata (0).get_basename ().get_extension ())
         tmp_actions != 0 and tmp_actions < actions:
          = False
         :
          .remove_child (k)
       valid:
        project_item: TreeItem = tree_session.create_item (session_item)
        .set_text (0, project_title)
        .set_tooltip_text (0, project_tooltip)
        .set_metadata (0, project_path)
 .finish_init (search.text, file_type.selected)


 _on_file_type_item_selected (_index):
 ()


 _on_search_text_changed (_new_text):
 ()


 _on_menu_id_pressed (id):

 id:
  :
   ()
  :
   paths: = _get_paths ()
   .reverse ()
   k in paths:
    .remove_absolute (k)
   ()

 _get_paths () -> PackedStringArray:
 paths: PackedStringArray = []
 k in tree_session.get_selected_items_by_pos (True):
  metadata = k.get_metadata (0)
  metadata is String:
   .push_back (metadata)
  :
   i in tree_session.get_item_children (k):
    = i.get_metadata (0)
    metadata is String:
     .push_back (metadata)
 paths

 _on_tree_sessions_item_activated ():
 ()

 _open_files ():
 paths: = _get_paths ()
 .emit (paths, {'from_backup': True})
 ()