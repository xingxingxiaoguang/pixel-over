class_name Main extends Control


 var file_menu: = $'%file_menu'
 var shader_menu: = $'%shader_menu'
 var project_menu: = $'%project_menu'

 var tabs: TabBar = $v_box_container / tabs
 var tab_container: = $v_box_container / tab_container

 var button_new_version: = $'%button_new_version'

 var button_pixelover_version: = $'%pixelover_button'


 var recent_files_list: DragTree = $'%recent_files_list'
 var recent_folder_list: DragTree = $'%recent_folder_list'

 var recent_lists: = [recent_files_list, recent_folder_list]

 var news_list: DragTree = $'%news_list'
 var news_cont: = $'%news_cont'

 var label_dragndrop_file_path: NodePath
 var label_dragndrop_file: RichTextLabel = get_node (label_dragndrop_file_path)

 spritesheet_editor_packed: PackedScene = load ('res://scene/spritesheet_editor.tscn')


 input_shader_select_items: = []

 spritesheet_dialog = None

 aseprite_dialog = None

 queue_import: Array

 awaiting_for_closing_app: = False

 request_for_closing_app: = False

 var thread = Thread.new ()
 var mutex = Mutex.new ()

 MENU {
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 


 TABS_MENU {
 ,
 ,
 


 tabs_menu: PopupMenu

 tabs_menu_project: Node = None

 closing_projects_queue: Array = []

 var po_spritesheet_image: PixelOverResourceSpriteSheetImageFrames = PixelOverResourceSpriteSheetImageFrames.new ()

 _exit_tree ():
 thread.is_alive () or thread.is_started ():
  .wait_to_finish ()

 _ready ():

 .connect ('po_theme_changed', Callable (self, '_po_theme_changed'))
 .load_settings ()
 .start_session ()

 ._po_theme_changed ()
 .connect ('resync_recent_files', Callable (self, 'set_recent_files_items').bind (), CONNECT_DEFERRED)
 ()
 .offset_bottom += 1
 ().set_auto_accept_quit (False)
 ().connect ('files_dropped', Callable (self, '_files_dropped'))

 .call_deferred ()
 .add_tab ('Home', Global.home_icon)
 ()
 .gui_input.connect (_on_tabs_gui_input)
 '%button_manual'.tooltip_text = Website.get_docs_url ().path_join ('manual')
 '%button_tutorial'.tooltip_text = Website.get_docs_url ().path_join ('tutorials')
 .tooltip_text = Website.get_roadmap_url ()
 '%report_issue_button'.tooltip_text = 'https://steamcommunity.com/app/1762550' if Global.is_for_steam or OS.has_feature ('steam') else 'https://itch.io/board/1070789/report-a-bug'
 button in [$'%button_manual', $'%button_tutorial', button_new_version, button_pixelover_version, $'%report_issue_button']:
  .connect ('pressed', Callable (self, '_on_button_open_url_pressed').bind (button))

 .connect ('current_po_version_updated', Callable (self, '_update_current_po_version'))
 .connect ('current_news_updated', Callable (self, '_update_current_news'))
 ()
 ()
 ()
 .request_roadmap_data ()
 ()
 .connect ('changed', Callable (self, '_settings_updated'))
 get_tree ().create_timer (0.1).timeout
 ! OS.is_debug_build ():
  (OS.get_cmdline_args ())
 sessions_paths: Array = Global.get_sessions_paths_sorted ()
 ! sessions_paths.is_empty ():
  Global.get_session_duration (Global.get_last_valid_session_global_path ()) == 0:
   ! OS.is_debug_build ():
    get_tree ().create_timer (0.5).timeout
    ()
   :
    ('previous session crashed')
 Global.is_free_version or OS.has_feature ('demo'):
  get_tree ().create_timer (0.5).timeout
  ()


 _update_current_po_version ():
 Website.current_po_version != '' and button_new_version:
  link: = 'https://itch.io/my-purchases'
  Global.is_for_steam or OS.has_feature ('steam'):
   = 'https://store.steampowered.com/app/1762550/PixelOver/'
  Global.is_free_version:
   = 'https://deakcor.itch.io/pixelover#purchase'
  .tooltip_text = link
  '%new_version_container'.visible = POVersionComparator.is_version_inf (Global.pixelover_version, Website.current_po_version)
  .text = 'new_prerelease_version_available' if POVersionComparator.is_version_prerelease (Website.current_po_version) else 'new_version_available'

 _update_current_news ():
 ! Website.current_news.is_empty ():
  (Website.current_news.duplicate ())

 set_news_list (news: Array):
 child in news_cont.get_children ():
  .queue_free ()
 .push_front ({'title': 'check_roadmap', 'url': Website.get_roadmap_url ()})
 k in news.size ():
  n: Dictionary = news [k]
  news_panel = preload ('res://scene/editor/panel/news_panel.tscn').instantiate ()
  .add_child (news_panel)
  .set_news (n)
 .smart_clear ()
 root: TreeItem = news_list.create_item ()
 k in news.size ():
  n: Dictionary = news [k]
  item: TreeItem = news_list.create_item (root)
  .set_text (0, n.get ('title', ''))
  n.has ('version'):
   .set_icon (0, Global.new_icon if POVersionComparator.is_version_inf (Global.pixelover_version, n.version) else None)
  Global.is_for_steam or OS.has_feature ('steam') or n.get ('url', '') == '':
   n.has ('version'):
    .set_metadata (0, Website.get_roadmap_url () + '#' + n.version)
    .set_tooltip_text (0, Website.get_roadmap_url () + '#' + n.version)
  n.has ('url'):
   .set_metadata (0, n.url)
   .set_tooltip_text (0, n.url)
 .finish_init ()

 set_menu_items ():
 ()
 ()
 ()
 k in recent_lists:
  .connect ('empty_tree_button_pressed', Callable (self, '_recent_lists_empty_tree_button_pressed'))
  popup in k.get_children ():
   popup is PopupMenu:
    .clear ()
    .add_icon_item (Global.load_icon, 'Open in a new project', 0)
    .add_icon_item (Global.folder_icon, 'Reveal in file explorer', 2)
    .add_separator ()
    .add_icon_item (Global.remove_icon, 'Remove from recent list', 1)

 _recent_lists_empty_tree_button_pressed ():
 ({'new_project': True, 'start_path': ('example')})


 project_items ():
 ! project_menu:
  
 popup: PopupMenu = project_menu.get_popup ()
 .add_icon_item (Global.save_icon, 'Save', MENU.save)
 .set_item_tooltip (0, 'save_project_tooltip')
 .add_icon_item (Global.saveas_icon, 'Save As', MENU.save_as)
 .set_item_tooltip (1, 'save_project_as_tooltip')
 .add_icon_item (Global.saveas_icon, 'Save As to old version', MENU.save_as_old)
 .set_item_tooltip (2, 'save_project_as_old_tooltip')
 .add_separator ()
 .add_icon_item (Global.export_icon, 'Export...', MENU.export)
 .set_item_tooltip (popup.get_item_count () - 1, 'export_project_tooltip')
 .add_separator ()
 .add_icon_item (Global.crop_icon, 'Resize Canvas...', MENU.resize_canvas)
 .add_separator ()
 .add_icon_item (Global.undo_icon, 'Undo', MENU.undo)
 .add_icon_item (Global.redo_icon, 'Redo', MENU.redo)
 .add_separator ()
 .add_icon_item (Global.close_icon, 'Close', MENU.close)
 .set_item_tooltip (popup.get_item_count () - 1, 'close_project_tooltip')

 .connect ('id_pressed', Callable (self, '_on_project_item_pressed'))

 to_ver: String = Global.pixelover_version
 _on_project_item_pressed (id: int):
 id:
  .save:
   ()
  .save_as:
   = Global.pixelover_version
   ()
  .save_as_old:

   tmp: = preload ('res://scene/editor/dialog/target_version_dialog.tscn').instantiate ()
   .add_dialog (tmp)
   .connect ('targeted_version', Callable (self, '_save_as_old').bind (), CONNECT_ONE_SHOT)

  .export:
   Global.is_free_version or OS.has_feature ('demo'):
    ()
   get_active_project () is SpritesheetEditor:
    ().file_export_popup ()
  .undo:
   get_active_project () is SpritesheetEditor:
    ().undo ()
  .redo:
   get_active_project () is SpritesheetEditor:
    ().redo ()
  .close:
   ()
  .resize_canvas:
   active_project = get_active_project ()
   active_project is SpritesheetEditor:
    ._on_resize_canvas_button_pressed ()

 _save_as_old (version):
 = version
 ()


 shader_items ():
 ! shader_menu:
  
 popup: PopupMenu = shader_menu.get_popup ()
 .hide ()
 .clear ()
 get_active_project () != None:
  .add_icon_item (Global.load_icon, 'Open', MENU.shader_open)
  .set_item_tooltip (popup.get_item_count () - 1, 'open_shader_tooltip')



  recent_submenu = PopupMenu.new ()
  .hide_on_item_selection = False
  .set_name ('recent')
  .add_child (recent_submenu)
  .add_submenu_item ('Open Recent', 'recent', MENU.shader_open_recent)
  .set_item_icon (popup.get_item_count () - 1, Global.load_recent_icon)
  .connect ('id_pressed', Callable (self, '_recent_shader_item_pressed'))

  .add_separator ('')

  .add_icon_item (Global.save_icon, 'Save', MENU.shader_save)
  .set_item_tooltip (popup.get_item_count () - 1, 'save_shader_tooltip')

  .add_icon_item (Global.saveas_icon, 'Save As', MENU.shader_save_as)
  .set_item_tooltip (popup.get_item_count () - 1, 'save_shader_as_tooltip')

  .add_separator ('')


 default_submenu = PopupMenu.new ()
 .hide_on_item_selection = False
 .set_name ('default')
 .add_child (default_submenu)
 .add_submenu_item ('Favorites', 'default')
 idx = popup.get_item_count () - 1
 .set_item_icon (idx, Global.favorite_icon)
 .connect ('id_pressed', Callable (self, '_favorite_shader_item_pressed'))
 ()
 ! popup.is_connected ('id_pressed', Callable (self, '_on_shader_item_pressed')):
  .connect ('id_pressed', Callable (self, '_on_shader_item_pressed'))


 _on_shader_item_pressed (id: int):
 id:
  .shader_open:
   get_active_project ():
    ()
  .shader_save:
   PixelOverFile.is_path_accessible (get_active_project ().get_current_shader_path ()):
    ('_on_file_exportshader_file_selected', get_active_project ().get_current_shader_path ())
   :
    ()
  .shader_save_as:
   ()



 set_recent_shader_items ():
 recents = Global.get_paths_recent ('shaders')
 shader_menu.get_popup ().has_node ('recent'):
  recent_submenu: PopupMenu = shader_menu.get_popup ().get_node ('recent')
  .clear ()
  k in recents:
   .add_item (k.get_file ())
   .set_item_tooltip (recent_submenu.get_item_count () - 1, k)
   .set_item_icon (recent_submenu.get_item_count () - 1, Global.shader_icon)
  ! recents.is_empty ():
   .add_separator ('')
  recent_submenu.get_item_count () > 0:
   .add_icon_item (Global.remove_icon, 'Clear Recent Shaders')
   .set_item_tooltip (recent_submenu.get_item_count () - 1, 'remove_recent_shaders_tooltip')
  :
   .add_icon_item (Global.load_icon, 'Open Example Shaders')
   .set_item_tooltip (recent_submenu.get_item_count () - 1, 'empty_recent_list')

 favorite_submenu: PopupMenu = shader_menu.get_popup ().get_node ('default')
 .clear ()
 = DbDialog.new ().inputs ['dialog_shader_select'] ['custom'] ['items']
 k in Global.get_paths_favorite ('shaders'):
  tmp = k.get_basename ().get_file ()
  favorite_submenu.has_node (tmp):
   .remove_child (favorite_submenu.get_node (tmp))
  submenu: = PopupMenu.new ()

  .push_back ({'text': tmp, 'value': k, 'icon': Global.shader_icon})

  .set_name (tmp)
  .add_icon_item (Global.radio_off_icon if Global.default_shader != k else Global.radio_on_icon, 'Default')
  .set_item_tooltip (0, 'default_shader_tooltip')
  get_active_project () != None:
   .add_icon_item (Global.play_icon, 'Apply')
   .set_item_tooltip (1, 'apply_shader_tooltip')
  .add_separator ()
  .add_icon_item (Global.remove_icon, 'Remove')
  idx = submenu.get_item_count () - 1
  .set_item_tooltip (idx, 'remove_shader_tooltip')
  .connect ('id_pressed', Callable (self, '_on_favorite_submenu_item_pressed').bind (k))

  .add_child (submenu)
  .add_submenu_item (tmp, tmp)
  = favorite_submenu.get_item_count () - 1
  .set_item_icon (idx, Global.radio_off_icon if Global.default_shader != k else Global.radio_on_icon)
  .set_item_tooltip (idx, k)

 Global.get_paths_favorite ('shaders').size () > 0:
  .add_separator ('')
 .add_icon_item (Global.add_icon, 'Add Favorite Shader')
 .add_icon_item (Global.remove_icon, 'Clear Favorite Shaders')
 .set_item_tooltip (favorite_submenu.get_item_count () - 1, 'remove_favorite_shaders_tooltip')

 _on_favorite_submenu_item_pressed (id: int, path: String):
 id:
  :
   PixelOverFile.is_paths_equal (Global.default_shader, path):
    .default_shader = ''
   :
    = path.replace ('\\', '/')
    .default_shader = path
   .save_recent_files ()
  :
   get_active_project ():
    (path)
  :
   ! get_active_project ():
    (path)
  :
   get_active_project ():
    (path)

 remove_path_favorite_shader (path: String):
 .remove_path_favorite ('shaders', path)
 .save_recent_files ()

 _favorite_shader_item_pressed (id: int):
 id == shader_menu.get_popup ().get_node ('default').get_item_count () - 2:
  ()
 id == shader_menu.get_popup ().get_node ('default').get_item_count () - 1:
  .clear_paths_favorites ('shaders')
  .add_path_favorites ('shaders', Global.default_shader)
  .save_recent_files ()

 _recent_shader_item_pressed (id: int):
 recent_popup = shader_menu.get_popup ().get_node ('recent')
 id == recent_popup.get_item_count () - 1:
  Global.get_paths_recent ('shaders').is_empty ():
   (('shader'))
  :
   .clear_paths_recents ('shaders')
   .save_recent_files ()
 :
  idx = recent_popup.get_item_index (id)
  (recent_popup.get_item_tooltip (idx))


 file_items ():
 ! file_menu:
  
 popup = file_menu.get_popup ()
 .add_icon_item (Global.add_icon, 'New...', MENU.new)
 .set_item_tooltip (popup.get_item_count () - 1, 'create_new_project_tooltip')
 new_button.pressed.connect (_on_file_item_pressed.bind (MENU.new))

 .add_icon_item (Global.load_icon, 'Open...', MENU.open)
 .set_item_tooltip (popup.get_item_count () - 1, 'open_files_tooltip')
 open_button.pressed.connect (_on_file_item_pressed.bind (MENU.open))

 recent_file_submenu = PopupMenu.new ()
 .set_name ('recent_files')
 .add_child (recent_file_submenu)
 .add_submenu_item ('Recent Files', 'recent_files', MENU.open_recent_files)
 .set_item_icon (popup.get_item_count () - 1, Global.load_recent_icon)
 .connect ('id_pressed', Callable (self, '_recent_item_pressed').bind (recent_file_submenu))

 recent_folder_submenu = PopupMenu.new ()
 .set_name ('recent_folders')
 .add_child (recent_folder_submenu)
 .add_submenu_item ('Recent Folders', 'recent_folders', MENU.open_recent_folders)
 .set_item_icon (popup.get_item_count () - 1, Global.load_recent_icon)
 .connect ('id_pressed', Callable (self, '_recent_item_pressed').bind (recent_folder_submenu))

 .add_separator ('')

 .add_icon_item (Global.paste_icon, 'Paste', MENU.paste)

 .set_item_tooltip (popup.get_item_count () - 1, 'paste_image_tooltip')

 .add_separator ('')

 .add_icon_item (Global.spritesheet_icon, 'Open Sprite Sheet', MENU.open_spritesheet)

 .set_item_tooltip (popup.get_item_count () - 1, 'open_spritesheet_tooltip')

 .add_separator ('')

 .add_icon_item (Global.close_icon, 'Exit PixelOver', MENU.quit)

 .set_item_tooltip (popup.get_item_count () - 1, 'exit_tooltip')

 .connect ('id_pressed', Callable (self, '_on_file_item_pressed').bind (), CONNECT_DEFERRED)
 .load_recent_files ()

 _on_file_item_pressed (id: int):
 id:
  .new:

   tmp: = preload ('res://scene/editor/dialog/new_project_dialog.tscn').instantiate ()
   .input_shader_select_items = input_shader_select_items
   .add_dialog (tmp)
   .connect ('create_new_project', Callable (self, '_on_button_create_new_project_pressed').bind (), CONNECT_DEFERRED)
  .open:
   ({'new_project': True})
  .open_spritesheet:
   ({'new_project': True})
  .paste:
   ('_paste_file')

  .quit:
   ()

 _on_file_about_to_show ():
 ()
 _update_disabled_file_items ():
 file_menu:
  menu = file_menu.get_popup ()
  k in menu.get_item_count ():
   menu.get_item_id (k):
    .paste:
     .set_item_shortcut_disabled (k, get_active_project () != None)
     .set_item_disabled (k, Global.po_node_managers_copied.is_empty () && ! DisplayServer.clipboard_has_image ())

 _paste_file ():
 get_active_project () == None:
  _new_project: Node = await create_project ()
 project = get_active_project ()
 project == None:
  
 ._paste ()


 _recent_item_pressed (id: int, recent_popup):
 type = 'files' if recent_popup == file_menu.get_popup ().get_node ('recent_files') else 'folders'
 id == recent_popup.get_item_count () - 1:
  Global.get_paths_recent (type).is_empty ():
   ({'new_project': True, 'start_path': ('example')})
  :
   .clear_paths_recents (type)
   .save_recent_files ()
 :
  idx = recent_popup.get_item_index (id)
  path = recent_popup.get_item_tooltip (idx)
  type == 'files':
   ([path], {'new_project': True})
  :
   ({'start_path': path})
 _recent_files_item_button_pressed (item: TreeItem, column: int, id: int, mouse_button_index: int, list: Tree):
 item != None and id == 0:
  k in list.selected_items if item in list.selected_items else [item]:
   list == recent_folder_list:
    .toggle_recent_favorite ('folders', k.get_metadata (column))
   :
    .toggle_recent_favorite ('files', k.get_metadata (column))
  .save_recent_files ()

 _recent_files_drop_tree_item (items: Array, on_item: TreeItem, shift: int, is_folder: = False):
 on_item and ! (on_item in items):
  = shift if shift > 0 else 0
  k in items:
   path: String = k.get_metadata (0)
   is_folder:
    .move_recent_folder (path, on_item.get_metadata (0), shift)
   :
    .move_recent_file (path, on_item.get_metadata (0), shift)

 .save_recent_files ()

 _recent_id_pressed (id: int, list: Tree):
 id:
  :
   (list)
  :
   res: = []
   k in list.get_selected_items_metadata ():
    path: String = k
    list != recent_folder_list:
     = k.get_base_dir ()
    res.rfind (path) == -1:
     .push_back (path)
   k in res:
    .shell_open (k)
  :
   k in list.get_selected_items_metadata ():
    list == recent_folder_list:
     .remove_path_recent ('folders', k)
    :
     .remove_path_recent ('files', k)
   .save_recent_files ()
 set_recent_files_items ():
 recent_files_submenu: PopupMenu = file_menu.get_popup ().get_node ('recent_files')
 recent_folders_submenu: PopupMenu = file_menu.get_popup ().get_node ('recent_folders')
 ! recent_files_submenu or ! recent_folders_submenu:
  
 recent_submenus: = [recent_files_submenu, recent_folders_submenu]
 k in recent_submenus:
  .clear ()
 k in recent_lists:
  .clear ()
 root_files: TreeItem = recent_files_list.create_item (None)
 root_folder: TreeItem = recent_folder_list.create_item (None)
 ! recent_files_list.is_connected ('button_clicked', Callable (self, '_recent_files_item_button_pressed')):
  k in recent_lists:
   .connect ('button_clicked', Callable (self, '_recent_files_item_button_pressed').bind (k))
   .connect ('drop_tree_item', Callable (self, '_recent_files_drop_tree_item').bind (k == recent_folder_list))
   .menu.connect ('id_pressed', Callable (self, '_recent_id_pressed').bind (k))
   .connect ('item_activated', Callable (self, '_recent_item_activated').bind (k))
 i = 0
 path in Global.get_paths_recent_and_favorite ('folders'):
  recent_folders_submenu.get_item_count () < 10:
   .add_item (Global.get_pretty_file_name (path, True))
   .set_item_tooltip (recent_folders_submenu.get_item_count () - 1, path)
   .set_item_icon (recent_folders_submenu.get_item_count () - 1, Global.folder_icon)

  item: = recent_folder_list.create_item (root_folder)
  .set_text (0, Global.get_pretty_file_name (path, True))
  .set_icon (0, Global.folder_icon)
  .set_tooltip_text (0, path)
  .set_metadata (0, path)
  .add_button (0, Global.favorite_icon, 0, False, 'Favorite')
  .set_button_toggle_mode (0, 0, True)
  .set_button_toggled (0, 0, i < Global.get_paths_favorite ('folders').size ())
  ._item_button_pressed (item, 0, 0, 0)
  += 1
 = 0
 .finish_init ()
 path in Global.get_paths_recent_and_favorite ('files'):
  recent_files_submenu.get_item_count () < 10:
   .add_item (Global.get_pretty_file_name (path, True))
   .set_item_tooltip (recent_files_submenu.get_item_count () - 1, path)
  list: Tree = recent_files_list
  root: TreeItem = root_files
  icon: Texture2D = Global.get_file_icon (path)
  Global.is_file (path):
   .set_item_icon (recent_files_submenu.get_item_count () - 1, icon)
   item: = list.create_item (root)
   .set_text (0, Global.get_pretty_file_name (path, True))
   .set_icon (0, icon)
   .set_tooltip_text (0, path)
   .set_metadata (0, path)
   .add_button (0, Global.favorite_icon, 0, False, 'Favorite')
   .set_button_toggle_mode (0, 0, True)
   .set_button_toggled (0, 0, i < Global.get_paths_favorite ('files').size ())
   ._item_button_pressed (item, 0, 0, 0)
  += 1
 k in recent_lists:
  .finish_init ()
 ! Global.get_paths_recent ('files').is_empty ():
  .add_separator ('')
  .add_icon_item (Global.remove_icon, 'Clear Recent Files')
  .set_item_tooltip (recent_files_submenu.get_item_count () - 1, 'remove_recent_files_tooltip')
 ! Global.get_paths_recent ('files').is_empty ():
  .add_separator ('')
  .add_icon_item (Global.remove_icon, 'Clear Recent Folders')
  .set_item_tooltip (recent_folders_submenu.get_item_count () - 1, 'remove_recent_folders_tooltip')

 k in recent_submenus:
  k.get_item_count () == 0:
   .add_icon_item (Global.load_icon, 'Open examples')
   .set_item_tooltip (k.get_item_count () - 1, 'empty_recent_list')
 ()

 _recent_item_activated (list: DragTree):
 list == recent_folder_list:
  meta: = {}
  metadata: = list.get_selected_items_metadata ()
  ! metadata.is_empty ():
   = {'start_path': metadata.front ()}
  (meta)

 :
  tmp: = []
  k in list.get_selected_items_metadata ():
   .push_back (k)
  (tmp, {'new_project': True})


 shader_import_popup (start_path: String = get_active_project_shader_path ()):
 dialog = Global.create_open_file_dialog (Global.get_extensions_for_dialog (Global.shader_ext), 'Open a shader', start_path)
 dialog:
  .connect ('file_selected', Callable (self, '_on_file_importshader_file_selected'))

 favorite_shader_import_popup ():
 dialog = Global.create_open_file_dialog (Global.get_extensions_for_dialog (Global.shader_ext), 'Open a shader', get_active_project_shader_path ())
 dialog:
  .connect ('file_selected', Callable (self, '_on_file_import_favorite_shader_file_selected'))

 shader_export_popup ():
 get_active_project () != None:
  exts: Array = Global.shader_ext
  .erase ('shadercfg')
  dialog = Global.create_save_file_dialog (Global.get_extensions_for_dialog (exts), 'Save the shader', get_active_project_shader_path ())
  dialog:
   .connect ('file_selected', Callable (self, '_on_file_exportshader_file_selected'))

 get_active_project_shader_path () -> String:
 path: = ''
 get_active_project () != None:
  = get_active_project ().get_current_shader_path ()
 path == '':
  = ('shader')
 path

 _on_file_import_favorite_shader_file_selected (path: String):
 (path)
 PixelOverFile.is_path_accessible (path):
  = path.replace ('\\', '/')
  .add_path_favorites ('shaders', path)
  .save_recent_files ()
 :
  ()

 _on_file_importshader_file_selected (path: String):
 ([path])

 project_import_shader (path):
 get_active_project () != None:
  ().load_shader (path)
  .add_path_recents ('shaders', path)
  .save_recent_files ()


 _on_file_exportshader_file_selected (path: String):
 get_active_project () != None:
  ().save_current_shader (path)
  get_active_project ().project_loaded
  .add_path_recents ('shaders', path)
  .save_recent_files ()



 _on_drag_and_drop_open_file_dialog ():
 ()

 _files_dropped (files: PackedStringArray):
 (files, {'new_project': get_global_mouse_position ().y < 64})



 handle_files_queued (new_paths: PackedStringArray = [], meta: = {}):
 next: = True
 in_new_project: bool = meta.get ('new_project', False)
 ! new_paths.is_empty ():
  k in new_paths:
   .push_back ({'path': k, 'meta': meta})
 ! is_any_project_loading () and ! queue_import.is_empty ():
  path: String = queue_import [0].get ('path', '')
  = queue_import [0].get ('meta', {})
  .remove_at (0)
  Settings.files_open_folder_last_selected.get_value ():
   ! path.get_base_dir ().begins_with ('user://'):
    .files_open_folder.set_value (path.get_base_dir ())
  .set_cursor_loading ()
  Global.is_project (path):
   type: String = meta.get ('type', '')
   type == '':
    _load_project (path, meta)
   :
    project = get_active_project ()
    project == None or in_new_project:
     = await create_project (path)
    ['path'] = path
    Global.is_type_animation (type):
     .create_po_animation_from_file (path, meta)
    :
     .create_po_object (type, True, meta)
















  Global.is_aseprite_file (path):
   .set_cursor_arrow ()
   ! is_instance_valid (aseprite_dialog):
    (meta)
   .set_aseprite (path)
   import = await aseprite_dialog.close_import
   aseprite_dialog_meta: Dictionary = aseprite_dialog.meta
   import != None:
    project = get_active_project ()
    project == None or in_new_project:
     = await create_project (path)
    .create_po_objects_from_aseprite (import, path, aseprite_dialog_meta)
  Global.is_image (path) and is_instance_valid (spritesheet_dialog):
   .set_cursor_arrow ()
   .set_spritesheet (path)
   import: PixelOverResourceSpriteSheetImageFrames = await spritesheet_dialog.close_import
   spritesheet_dialog_meta: Dictionary = spritesheet_dialog.meta
   import != None:
    project = get_active_project ()
    project == None or in_new_project:
     = await create_project (path)
    .create_po_images_from_spritesheet (import, path, spritesheet_dialog_meta)
  Global.is_aimage (path):
   project = get_active_project ()
   project == None or in_new_project:
    = await create_project (path)
   ['path'] = path
   type: String = meta.get ('type', 'animatedsprite' if Settings.layer_default_type.get_value () == 0 else 'animatedimage3d')
   .create_po_object (type, True, meta)

  Global.is_image (path):
   paths: PackedStringArray = [path]
   ! queue_import.is_empty () and Global.is_image (queue_import [0].get ('path', '')) and queue_import [0].get ('meta', {}) == meta:
    next_path: String = queue_import [0].get ('path', '')
    .push_back (next_path)
    .remove_at (0)
   project = get_active_project ()
   project == None or in_new_project:
    = await create_project (path)
   paths.size () > 1 or 'animated' in meta.get ('type', ''):
    .call_deferred ('create_po_images', paths, meta)
   :
    ['path'] = path
    type: String = meta.get ('type', 'sprite' if Settings.layer_default_type.get_value () == 0 else 'image3d')
    .create_po_object (type, True, meta)

  Global.is_shader (path):
   get_active_project () == None:
    dialog = Global.create_confirmation_dialog (tr ('add_favorite_shader') % Global.get_pretty_file_name (path))
    dialog:
     .connect ('confirmed', Callable (self, '_on_file_import_favorite_shader_file_selected').bind (path))
   :
    (path)
  Global.is_scene_3d (path):
   project = get_active_project ()
   project == None or in_new_project:
    = await create_project (path)
   ['path'] = path
   .create_po_object ('scene3d', True, meta)

  Global.is_animation (path):
   project = get_active_project ()
   project == None or in_new_project:
    = await create_project (path)
   ['path'] = path
   .create_po_animation_from_file (path, meta)
  Global.is_model_3d (path):
   project = get_active_project ()
   project == None or in_new_project:
    = await create_project (path)
   mat_path: = ''
   mat_paths: = []
   remove_queue = []
   next_import in queue_import:
    next_path: String = next_import.get ('path', '')
    next_meta: Dictionary = next_import.get ('meta', {})
    meta == next_meta and (Global.is_materials (next_path) or Global.is_material (next_path)):
     Global.is_material (next_path):
      .push_back (next_path)
     Global.is_materials (next_path):
      = next_path
     .push_back (next_import)
   k in remove_queue:
    .erase (k)
   ['path'] = path
   ['mat_path'] = mat_path
   ['mat_paths'] = mat_paths
   .create_po_object ('mesh', True, meta)
  Global.is_material (path) or Global.is_materials (path):
   finished: = False

   next_import in queue_import:
    ! finished and Global.is_model_3d (next_import.get ('path', '')):
     .push_back ({'path': path, 'meta': meta})
     = True
   ! finished:
    dialog = Global.create_accept_dialog ('material_with_mesh', 'Warning')
    dialog:
     .tree_exited.connect (_handle_next_file)
    = False
  :
   = False
   ! (is_any_project_loading ()):
    .set_cursor_arrow ()
   ()
 next:
  ()
 ! (is_any_project_loading ()):
  .set_cursor_arrow ()
 file_import_popup (meta: Dictionary = {}):
 meta.get ('spritesheet', False):
  (meta)
  
 res: Array = Global.get_type_allowed_extensions_for_dialog (meta.get ('type', ''))
 filters: = []
 k in res:
  filters.rfind (k) == -1:
   .push_back (k)

 dialog = Global.create_open_files_dialog (filters, '', meta.get ('start_path', ''))
 dialog:
  .connect ('files_selected', Callable (self, '_on_file_open_dialog_files_selected').bind (meta))
 dialog

 aseprite_import_popup (meta: = {}):
 = preload ('res://scene/editor/dialog/aseprite_dialog.tscn').instantiate ()
 .meta = meta
 .add_dialog (aseprite_dialog)


 spritesheet_import_popup (meta: = {}):
 = preload ('res://scene/editor/dialog/spritesheet_dialog.tscn').instantiate ()
 .meta = meta
 .open_file_dialog.connect (file_import_popup)
 .files_dropped.connect (_files_dropped)
 .po_sp_img = po_spritesheet_image
 .add_dialog (spritesheet_dialog)

 _on_file_open_dialog_files_selected (paths: PackedStringArray, meta: = {}):
 (paths, meta)

 is_project_loading_or_backingup (project) -> bool:
 ! project is SpritesheetEditor:
  False
 project.loading or project.backingup

 is_project_loading (project) -> bool:
 project is SpritesheetEditor and project.loading

 is_any_project_loading_or_backingup () -> bool:
 loading: = False
 project in tab_container.get_children ():
  is_project_loading_or_backingup (project):
   = True
 loading

 is_any_project_loading () -> bool:
 loading: = False
 project in tab_container.get_children ():
  is_project_loading (project):
   = True
 loading


 _on_tabs_reposition_active_tab_request (idx_to: int):
 idx_from: int = tabs.get_current_tab ()
 idx_from == 0:
  .move_tab (idx_to, idx_from)
 idx_to < 1:
  .move_tab (0, idx_from)
  get_tree ().process_frame
  .set_current_tab (idx_from)
 :
  .move_child (tab_container.get_tab_control (idx_from), idx_to)

 _on_tabs_tab_close (tab: int):
 (tab)

 _init_tabs_menu ():
 = PopupMenu.new ()
 .name = 'tabs_menu'
 .add_item ('Close Project', TABS_MENU.close)
 .add_item ('Close Other Projects', TABS_MENU.close_others)
 .add_item ('Close All Projects', TABS_MENU.close_all)
 .id_pressed.connect (_on_tabs_menu_id_pressed)
 (tabs_menu)

 _on_tabs_gui_input (event: InputEvent):
 event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_RIGHT:
  tab: int = tabs.get_tab_idx_at_point (event.position)
  tab < 1:
   
  project = tabs.get_tab_metadata (tab)
  ! (project is SpritesheetEditor) or ! is_instance_valid (project):
   
  = project
  alone: bool = get_all_projects ().size () <= 1
  .set_item_disabled (tabs_menu.get_item_index (TABS_MENU.close_others), alone)
  .get_node ('tooltip_image').hide ()
  .popup (Rect2 (tabs.get_screen_transform () * event.position, Vector2.ONE))
  .accept_event ()

 _on_tabs_menu_id_pressed (id: int):
 project = tabs_menu_project
 = None
 ! is_instance_valid (project):
  
 id:
  .close:
   ([project])
  .close_others:
   others: = get_all_projects ()
   .erase (project)
   (others)
  .close_all:
   (get_all_projects ())


 close_projects (projects: Array):
 = projects.duplicate ()
 ()

 _close_next_queued_project ():
 ! closing_projects_queue.is_empty ():
  project = closing_projects_queue.pop_front ()
  is_instance_valid (project) and project is SpritesheetEditor and ! project.is_queued_for_deletion ():
   (project)
   (project)
   


 _on_tabs_tab_changed (tab):
 .set_current_tab (tab)
 .get_node ('tooltip_image').hide ()

 _on_tab_container_tab_changed (_tab):
 ()



 save_project (project = get_active_project ()):
 is_instance_valid (project) and PixelOverFile.is_path_accessible (project.project_save_path):
  (project.project_save_path)
 :
  ()

 file_save_project_popup ():
 get_active_project () != None and ! get_active_project ().loading:
  start_path = get_active_project ().project_save_path.get_basename ()
  start_path == '':
   = get_active_project ().resource_path.get_basename ()
  start_path == '':
   = get_active_project ().get_name_for_tab ()
  ! POVersionComparator.is_version_equal (to_ver, Global.pixelover_version):
   = start_path + '_' + to_ver
  += '.pixelover'
  dialog = Global.create_save_file_dialog (Global.get_extensions_for_dialog (Global.project_ext), 'Save the project', start_path)
  dialog:
   .connect ('file_selected', Callable (self, '_on_file_save_project_file_selected'))

 _on_file_save_project_file_selected (path):
 get_active_project () != None and path != '':
  ().call_deferred ('save_project', path, to_ver)


 create_project (new_path = '', default_data: = {}) -> Node:
 tmp: Node = spritesheet_editor_packed.instantiate ()

 new_path == '':
  = tr ('New project')
 .name = Global.get_pretty_file_name (new_path, False)
 .add_child (tmp, True)
 ! default_data.is_empty ():
  shader_path: String = default_data.get ('shader_path', '')

  .create_canvas ()

  .main_canvas.input_canvas_max_size.set_value (default_data.get ('canvas_size', None))

  layer_type: = 'shader2dlayer'
  default_data.get ('layer_type', 0):
   :
    = 'shader3dlayer'
  layer = tmp._create_po_object (layer_type, True, {'path': shader_path})
  ._create_po_object ('animationfolder', False, {'name': 'Animations'})





 .add_tab (tmp.get_name_for_tab (), Global.pixelover_icon)
 .set_tab_metadata (tabs.tab_count - 1, tmp)
 (tmp)


 .update_project_saved.connect (_project_saved, CONNECT_DEFERRED)
 .project_error.connect (_project_error)
 .project_loaded.connect (_project_loaded, CONNECT_DEFERRED)
 .request_file_import.connect (file_import_popup)
 .undo_redo.version_changed.connect (_project_undo_redo_updated)
 get_tree ().process_frame
 get_tree ().process_frame
 tmp

 _project_loaded (project: SpritesheetEditor):
 ()
 awaiting_for_closing_app:
  ()
 project.close_requested:
  (project)

 _handle_next_file ():
 ! (is_any_project_loading ()):
  queue_import.size () > 0:
   ()
  :
   .set_cursor_arrow ()


 _project_error (project: SpritesheetEditor, path: String):
 (project)
 .remove_path_recent ('files', path)
 .save_recent_files ()
 .create_accept_dialog ('project_error', 'Warning')

 _project_undo_redo_updated ():
 project_menu:
  menu = project_menu.get_popup ()
  curr_proj = get_active_project ()
  curr_proj:
   k in menu.get_item_count ():
    id: int = menu.get_item_id (k)
    id:
     .undo:
      .set_item_disabled (k, ! curr_proj.undo_redo.has_undo ())
      curr_proj.undo_redo.has_undo ():
       .set_item_tooltip (k, tr ('Undo') + ' ' + tr (curr_proj.undo_redo.get_current_action_name ()))
      :
       .set_item_tooltip (k, tr ('No undo'))
     .redo:
      .set_item_disabled (k, ! curr_proj.undo_redo.has_redo ())
      curr_proj.undo_redo.has_redo ():
       .set_item_tooltip (k, tr ('Redo') + ' ' + tr (curr_proj.undo_redo.get_redo_action_name ()))
      :
       .set_item_tooltip (k, tr ('No redo'))
 _project_saved (project: SpritesheetEditor, value: bool):
 idx: int = get_project_tab_idx (project)
 idx == -1:
  
 project_name: = project.get_name_for_tab ()
 project_name != '':
  .set_tab_title (idx, project_name)
 project.project_save_path != '':
  .set_tab_icon (idx, Global.pixelover_icon if value else Global.pixelover_unsaved_icon)
 :
  .set_tab_icon (idx, project.resource_icon if value else project.resource_icon_unsaved)
 value:
  .add_path_recents ('files', project.project_save_path)
  .save_recent_files ()
  .set_tab_icon (idx, Global.pixelover_icon)

 update_active_project ():
 value = get_active_project ()
 value:
  .drag_to_rearrange_enabled = True
  .set_tab_close_display_policy (TabBar.CLOSE_BUTTON_SHOW_ACTIVE_ONLY)

  ()
  .show ()
  ()
 :
  .drag_to_rearrange_enabled = False
  .set_tab_close_display_policy (TabBar.CLOSE_BUTTON_SHOW_NEVER)

  ()
  .hide ()
  ()

 '%topbar_menu_center'.visible = value == None
 ()
 ()

 get_project_tab_idx (project: SpritesheetEditor) -> int:
 idx in tabs.tab_count:
  tabs.get_tab_metadata (idx) == project:
   idx
 -1

 get_active_project () -> SpritesheetEditor:
 active_project = tab_container.get_current_tab_control ()
 active_project if active_project is SpritesheetEditor and is_instance_valid (active_project) and ! active_project.is_queued_for_deletion () else None

 set_project_active (project: SpritesheetEditor):
 tab_idx: int = get_project_tab_idx (project)
 tab_idx == -1:
  = tabs.tab_count - 1
 tab_idx >= 0:
  .current_tab = tab_idx

 get_all_projects () -> Array:
 res: = []
 k in tab_container.get_tab_count ():
  control: Control = tab_container.get_tab_control (k)
  control is SpritesheetEditor and is_instance_valid (control) and ! control.is_queued_for_deletion ():
   .push_back (control)
 res





 close_project (project):
 ! is_instance_valid (project):
  
 ! project is SpritesheetEditor:
  
 project.project_saved:
  (project)
  
 project.project_save_path == '':
  Settings.alert_msg_unsaved_img:
   (project)
  :
   (project)
 Settings.alert_msg_unsaved_project:
  (project)
 :
  (project)

 _create_unsaved_project_dialog (project):
 dialog = Global.create_accept_dialog ('project_not_saved')
 dialog:
  .get_ok_button ().text = 'Cancel'
  .add_button ("Don't save", False, 'close')
  button = dialog.add_button ('Save and close', False, 'save_close')
  .call_deferred ('grab_focus')
  .connect ('custom_action', Callable (self, '_on_unsave_project_dialog_custom_action').bind (project, dialog))
  .connect ('confirmed', Callable (self, '_on_unsave_project_dialog_cancelled'))
  .close_requested.connect (_on_unsave_project_dialog_cancelled)

 _on_unsave_project_dialog_cancelled ():
 = False
 .clear ()

 _on_unsave_project_dialog_custom_action (action: String, project, dialog):
 action == 'save_close':
  (project)
  project.project_saved
  (project)
  .hide ()
 action == 'close':
  (project)
  .hide ()

 _close_project (project):
 ! is_instance_valid (project):
  
 ! project is SpritesheetEditor:
  
 .close_requested = True
 closing_project = preload ('res://scene/editor/dialog/project_loading_dialog.tscn').instantiate ()
 .for_closing = True
 .add_dialog (closing_project)
 get_tree ().process_frame
 get_tree ().process_frame
 ! is_project_loading_or_backingup (project):
  tab_idx: = get_project_tab_idx (project)
  .free ()
  tab_idx != -1:
   .remove_tab (tab_idx)
  tabs.get_tab_count () > 0:
   .current_tab = tabs.current_tab
  closing_project:
   .for_closing = False
  request_for_closing_app:
   ()
  :
   .call_deferred ()
   ! closing_projects_queue.is_empty ():
    .call_deferred ()
  ()

 _update_resources ():
 .delete_unused_resources ()
 .update_clipboard ()
 ()



 close_active_project (tab = tab_container.current_tab):
 tmp: Control = tab_container.get_tab_control (tab)
 tmp == get_active_project ():
  ('close_project', tmp)
 :
  .current_tab = tab


 handle_shortcut (event: InputEvent) -> bool:
 menu in [file_menu, project_menu, shader_menu]:
  ! menu or ! menu.visible:
   
  popup: PopupMenu = menu.get_popup ()
  k in popup.get_item_count ():
   popup.is_item_disabled (k) or popup.is_item_shortcut_disabled (k):
    
   shortcut: Shortcut = popup.get_item_shortcut (k)
   shortcut and shortcut.matches_event (event):
    .id_pressed.emit (popup.get_item_id (k))
    True
 False


 _init_window_state ():
 window: = get_window ()
 .borderless = False

 .interface_scale_select.resync ()
 Settings.interface_window.get_value ().is_empty ():

  ! OS.is_debug_build ():
   .mode = Window.MODE_MAXIMIZED
 :
  .apply_window_state (window)
 .size_changed.connect (_window_state_changed)
 .focus_exited.connect (_window_state_changed)

 _window_state_changed ():
 .save_window_state (get_window ())


 _on_about_pressed ():
 tmp: = preload ('res://scene/editor/dialog/about_dialog.tscn').instantiate ()
 .add_dialog (tmp)

 _on_settings_pressed ():
 tmp: = preload ('res://scene/editor/dialog/settings_dialog.tscn').instantiate ()
 .add_dialog (tmp)

 _settings_updated ():
 ! file_menu:
  
 menu = file_menu.get_popup ()
 k in menu.get_item_count ():
  id: int = menu.get_item_id (k)
  id:
   .new:
    .set_item_shortcut (k, Settings.keybinding_new.get_value (), True)
   .open:
    .set_item_shortcut (k, Settings.keybinding_open.get_value (), True)
   .paste:
    .set_item_shortcut (k, Settings.keybinding_paste.get_value (), True)
   .open_spritesheet:
    .set_item_shortcut (k, Settings.keybinding_open_spritesheet.get_value (), True)
   .quit:
    .set_item_shortcut (k, Settings.keybinding_quit.get_value (), True)
 = project_menu.get_popup ()
 k in menu.get_item_count ():
  id: int = menu.get_item_id (k)
  id:
   .save:
    .set_item_shortcut (k, Settings.keybinding_save.get_value (), True)
   .save_as:
    .set_item_shortcut (k, Settings.keybinding_save_as.get_value (), True)
   .export:
    .set_item_shortcut (k, Settings.keybinding_export.get_value (), True)
   .undo:
    .set_item_shortcut (k, Settings.keybinding_undo.get_value (), True)
   .redo:
    .set_item_shortcut (k, Settings.keybinding_redo.get_value (), True)
   .close:
    .set_item_shortcut (k, Settings.keybinding_close.get_value (), True)
   .resize_canvas:
    .set_item_shortcut (k, Settings.keybinding_resize_canvas.get_value (), True)
 = shader_menu.get_popup ()
 k in menu.get_item_count ():
  id: int = menu.get_item_id (k)
  id:
   .shader_open:
    .set_item_shortcut (k, Settings.keybinding_shader_open.get_value (), True)
   .shader_save:
    .set_item_shortcut (k, Settings.keybinding_shader_save.get_value (), True)
   .shader_save_as:
    .set_item_shortcut (k, Settings.keybinding_shader_save_as.get_value (), True)
 _notification (what):
 what == NOTIFICATION_WM_CLOSE_REQUEST:
  ()
 what == MainLoop.NOTIFICATION_APPLICATION_FOCUS_IN:
  ('_update_disabled_file_items')
 what == MainLoop.NOTIFICATION_TRANSLATION_CHANGED:
  ()
 what == MainLoop.NOTIFICATION_CRASH:
  (what)

 _update_translation ():
 ()
 label_dragndrop_file:
  .text = ' ' + tr ('or_dragndrop_files') % ('[color=#' + Settings.theme_color_text.get_value ().to_html (False) + '][img]res://asset/icons/download_pa.png[/img][/color]')
 button_pixelover_version:
  .text = tr ('Version') + ' ' + POVersionComparator.pretty_print (Global.pixelover_version)

 _po_theme_changed ():

 '%open_button_color_rect'.color = Settings.theme_color_dark.get_value ()
 ('queue_redraw')
 ()





 get_unsaved_projects ():
 res: = []
 k in tab_container.get_tab_count ():
  tmp = tab_container.get_tab_control (k)
  tmp is SpritesheetEditor:
   ! tmp.project_saved:
    .push_back (tmp)
 res

 quit ():
 .save_window_state (get_window ())
 can_quit: = True
 k in get_unsaved_projects ():
  k.project_save_path == '':
   Settings.alert_msg_unsaved_img.get_value ():
    = False
  :
   Settings.alert_msg_unsaved_project.get_value ():
    = False
 can_quit:
  ('_wait_and_close_app')
 :
  = True
  k in get_unsaved_projects ():
   (k)
   (k)
   






 _create_alert_file_dialog ():
 dialog = Global.create_accept_dialog ('file_not_found', 'Warning')
 dialog:
  .tree_exited.connect (handle_files_queued)
 _create_free_dialog ():
 dialog = Global.create_accept_dialog ('free_version', 'Demo version')
 dialog:
  button = dialog.add_button ('Get full version', False, 'buy')
  .call_deferred ('grab_focus')
  .connect ('custom_action', Callable (self, '_on_free_dialog_custom_action'))

 _wait_and_close_app ():
 ! is_any_project_loading_or_backingup ():
  _err: int = Global.end_session ()
  ().quit ()
 :
  = True



 _on_news_list_items_clicked ():
 k in news_list.get_selected_items_metadata ():
  k is String and k != '':
   .shell_open (k)




 _on_free_dialog_custom_action (_action):
 .shell_open ('https://store.steampowered.com/app/1762550/PixelOver/' if Global.is_for_steam or OS.has_feature ('steam') else 'https://deakcor.itch.io/pixelover#purchase')


 _on_tabs_tab_hover (tab):
 project = tab_container.get_tab_control (tab)
 tooltip_image = tabs.get_node ('tooltip_image')
 project is SpritesheetEditor and project != tab_container.get_current_tab_control () and project.get_tooltip_image ():
  pos = tabs.get_tab_rect (tab).position
  .y += 32
  .init (project.get_tooltip_image ())
  .position = pos
  .show ()
 :
  .hide ()

 _on_tabs_mouse_exited ():
 .get_node ('tooltip_image').hide ()


 _on_button_create_new_project_pressed (default_data: Dictionary):
 .save_settings ()
 ('', default_data)





 _on_main_resized ():
 







 _on_input_language_value_changed (value):
 .set_locale (value)





 _load_project (path: String, meta: = {}):
 new_project: Node = await create_project (path if ! meta.get ('from_backup', False) else path.rsplit ('.', True, 2) [0])
 .load_project (path, meta)

 _finish_loading ():
 thread.is_alive () or thread.is_started ():
  .wait_to_finish ()


 _on_recover_files_button_pressed ():
 tmp = preload ('res://scene/editor/dialog/recover_files_dialog.tscn').instantiate ()
 .connect ('open_files', Callable (self, 'handle_files_queued'))
 .add_dialog (tmp)


 _on_news_list_empty_tree_button_pressed ():
 .request_roadmap_data ()


 _on_button_open_url_pressed (button: Button):
 button.tooltip_text != '':
  .shell_open (button.tooltip_text)


 _on_button_example_pressed ():
 example_folder = PixelOverFile.get_abs_path ('example/')
 ! PixelOverFile.is_path_accessible (example_folder):
  dialog = Global.create_accept_dialog ('example_folder_not_found', 'Warning')
  dialog:
   .tree_exited.connect (handle_files_queued)
  
 ({'start_path': example_folder})

 _input (event):
 control = get_viewport ().gui_get_focus_owner ()
 control is LineEdit:
  event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
   event.pressed:
    ! Global.is_mouse_inside (control):
     .release_focus ()