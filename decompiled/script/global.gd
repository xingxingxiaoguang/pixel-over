extends Node

 resync_recent_files ()


 pixelover_version: = '0.19.4.1'
 is_free_version: = True
 is_for_steam: = False



 recent_files_settings: = 'user://recent_files.cfg'

 sessions_path: = 'user://sessions'

 resources_path: = 'user://resources'

 export_path: = 'user://export'

 recents: = {}
 favorites: = {}


 add_icon: = preload ('res://asset/icons/add_pa.png')
 load_icon: = preload ('res://asset/icons/folder_open_pa.png')
 folder_icon: = preload ('res://asset/icons/folder_pa.png')
 load_recent_icon: = preload ('res://asset/icons/folder_open_recent_pa.png')
 save_icon: = preload ('res://asset/icons/save_pa.png')
 saveas_icon: = preload ('res://asset/icons/saveas_pa.png')
 export_icon: = preload ('res://asset/icons/download_pa.png')
 import_icon: = preload ('res://asset/icons/upload_pa.png')
 alert_icon: = preload ('res://asset/icons/alert_pa.png')


 undo_icon: = preload ('res://asset/icons/undo_pa.png')
 redo_icon: = preload ('res://asset/icons/redo_pa.png')

 close_icon: = preload ('res://asset/icons/close_pa.png')


 visible_icon: = preload ('res://asset/icons/visible_pa.png')
 visible_hide_icon: = preload ('res://asset/icons/visible_hide_pa.png')
 hide_icon: = preload ('res://asset/icons/hide_pa.png')

 remove_icon: = preload ('res://asset/icons/remove_pa.png')
 spritesheet_icon: = preload ('res://asset/icons/spritesheet_pa.png')
 favorite_icon: = preload ('res://asset/icons/favorite_pa.png')
 img_icon: = preload ('res://asset/icons/image_pa.png')
 shape_icon: = preload ('res://asset/icons/shape_pa.png')
 bezier_shape_icon: = preload ('res://asset/icons/bezier_shape_pa.png')

 line_icon: = preload ('res://asset/icons/animation/bezier.png')
 bezier_handles_none_icon: = preload ('res://asset/icons/bezier_handles_none_pa.png')
 bezier_handles_smooth_icon: = preload ('res://asset/icons/bezier_handles_smooth_pa.png')
 bezier_handles_symetric_icon: = preload ('res://asset/icons/bezier_handles_symetric_pa.png')
 shape_3d_icon: = preload ('res://asset/icons/shape_3d_pa.png')
 cube_icon: = preload ('res://asset/icons/cube_3d_pa.png')
 sphere_icon: = preload ('res://asset/icons/sphere_3d_pa.png')
 cylinder_icon: = preload ('res://asset/icons/cylinder_3d_pa.png')
 prism_icon: = preload ('res://asset/icons/prism_3d_pa.png')
 light_icon: = preload ('res://asset/icons/light_pa.png')
 camera_icon: = preload ('res://asset/icons/camera_pa.png')
 point_light_icon: = preload ('res://asset/icons/point_light_pa.png')
 spot_light_icon: = preload ('res://asset/icons/spot_light_pa.png')
 directional_light_icon: = preload ('res://asset/icons/directional_light_pa.png')
 cont_2d_icon: = preload ('res://asset/icons/container_2d_pa.png')
 cont_3d_icon: = preload ('res://asset/icons/container_3d_pa.png')
 scene_3d_icon: = preload ('res://asset/icons/scene_3d_pa.png')
 mesh_icon: = preload ('res://asset/icons/mesh_pa.png')
 material_icon: = preload ('res://asset/icons/material_pa.png')
 mesh_unsaved_icon: = preload ('res://asset/icons/mesh_unsaved_pa.png')
 bone_icon: = preload ('res://asset/icons/bone_pa.png')
 bone_multi_icon: = preload ('res://asset/icons/bone_multi_pa.png')
 bone_linked_icon: = preload ('res://asset/icons/bone_linked_pa.png')
 bone_unlinked_icon: = preload ('res://asset/icons/bone_unlinked_pa.png')
 skeleton_icon: = preload ('res://asset/icons/skeleton_pa.png')
 skeleton_pose_icon: = preload ('res://asset/icons/skeleton_pose_pa.png')
 aimg_icon: = preload ('res://asset/icons/animated_image_pa.png')
 img_unsaved_icon: = preload ('res://asset/icons/image_unsaved_pa.png')
 pixelover_icon: = preload ('res://asset/icons/pixelover_pa.png')
 pixelover_3d_icon: = preload ('res://asset/icons/pixelover_3d_pa.png')
 pixelover_unsaved_icon: = preload ('res://asset/icons/pixelover_unsaved_pa.png')
 gradient_icon: = preload ('res://asset/icons/gradient_pa.png')
 text_icon: = preload ('res://asset/icons/text_pa.png')
 new_icon: = preload ('res://asset/icons/new_pa.png')
 edit_icon: = preload ('res://asset/icons/edit_pa.png')
 deform_icon: = preload ('res://asset/icons/deform_pa.png')
 weight_icon: = preload ('res://asset/icons/weight_pa.png')
 auto_weight_icon: = preload ('res://asset/icons/point_weight_auto_pa.png')
 path_icon: = preload ('res://asset/icons/path_pa.png')
 animation_icon: = preload ('res://asset/icons/animation_pa.png')
 animation_folder_icon: = preload ('res://asset/icons/animation_folder_pa.png')

 shader_icon: = preload ('res://asset/icons/shader_file_pa.png')
 no_shader_icon: = preload ('res://asset/icons/no_shader_file_pa.png')
 shader_unsaved_icon: = preload ('res://asset/icons/shader_file_unsaved_pa.png')

 grabber_icon: = preload ('res://asset/icons/slider_grabber.png')
 grabber_focus_icon: = preload ('res://asset/icons/slider_grabber_focus.png')
 home_icon: = preload ('res://asset/icons/home_pa.png')


 docks_icon: = preload ('res://asset/icons/docks_pa.png')
 left_top_dock_icon: = preload ('res://asset/icons/left_top_dock_pa.png')
 left_bottom_dock_icon: = preload ('res://asset/icons/left_bottom_dock_pa.png')
 middle_bottom_dock_icon: = preload ('res://asset/icons/middle_bottom_dock_pa.png')
 right_top_dock_icon: = preload ('res://asset/icons/right_top_dock_pa.png')
 right_bottom_dock_icon: = preload ('res://asset/icons/right_bottom_dock_pa.png')
 floating_window_icon: = preload ('res://asset/icons/floating_window_pa.png')

 unsaved_icon: = preload ('res://asset/icons/unsaved_pa.png')
 unsaved_error_icon: = preload ('res://asset/icons/unsaved_error_pa.png')

 pointing_icon: = preload ('res://asset/icons/pointing_pa.png')
 mouse_icon: = preload ('res://asset/icons/mouse_pa.png')

 arrow_up_icon: = preload ('res://asset/icons/arrow_up_pa.png')
 arrow_down_icon: = preload ('res://asset/icons/arrow_down_pa.png')
 arrow_right_icon: = preload ('res://asset/icons/arrow_right_pa.png')
 arrow_left_icon: = preload ('res://asset/icons/arrow_left_pa.png')

 big_arrow_up_icon: = preload ('res://asset/icons/big_arrow_up_pa.png')
 big_arrow_down_icon: = preload ('res://asset/icons/big_arrow_down_pa.png')
 big_arrow_left_icon: = preload ('res://asset/icons/big_arrow_left_pa.png')
 big_arrow_right_icon: = preload ('res://asset/icons/big_arrow_right_pa.png')

 flip_h_icon: = preload ('res://asset/icons/flip_h_pa.png')
 flip_v_icon: = preload ('res://asset/icons/flip_v_pa.png')

 move_up_icon: = preload ('res://asset/icons/move_up_pa.png')
 move_down_icon: = preload ('res://asset/icons/move_down_pa.png')
 move_foreground_icon: = preload ('res://asset/icons/move_foreground_pa.png')
 move_background_icon: = preload ('res://asset/icons/move_background_pa.png')

 sort_icon: = preload ('res://asset/icons/sort_pa.png')
 transitive_icon: = preload ('res://asset/icons/transitive_pa.png')
 settings_icon: = preload ('res://asset/icons/settings_pa.png')
 color_picker_icon: = preload ('res://asset/icons/color_picker_pa.png')

 check_off_icon: = preload ('res://asset/icons/check_off_pa.png')
 check_on_icon: = preload ('res://asset/icons/check_on_pa.png')
 radio_off_icon: = preload ('res://asset/icons/radio_unchecked_pa.png')
 radio_on_icon: = preload ('res://asset/icons/radio_checked_pa.png')
 error_round_icon: = preload ('res://asset/icons/error_round_pa.png')

 play_icon: = preload ('res://asset/icons/play_pa.png')
 pause_icon: = preload ('res://asset/icons/pause_pa.png')
 play_big_icon: = preload ('res://asset/icons/play_big_pa.png')
 pause_big_icon: = preload ('res://asset/icons/pause_big_pa.png')
 canvas_icon: = preload ('res://asset/icons/canvas_pa.png')
 reset_icon: = preload ('res://asset/icons/reset_pa.png')

 mouse_drag_icon: = preload ('res://asset/icons/mouse_drag_pa.png')

 link_icon: = preload ('res://asset/icons/link_pa.png')
 unlink_icon: = preload ('res://asset/icons/unlink_pa.png')

 duplicate_icon: = preload ('res://asset/icons/duplicate_pa.png')
 cut_icon: = preload ('res://asset/icons/cut_pa.png')
 copy_icon: = preload ('res://asset/icons/copy_pa.png')
 paste_icon: = preload ('res://asset/icons/paste_pa.png')

 no_effect_icon: = preload ('res://asset/icons/no_effect_pa.png')
 preview_icon: = preload ('res://asset/icons/preview_pa.png')
 normal_buffer_icon: = preload ('res://asset/icons/normal_buffer_pa.png')
 depth_buffer_icon: = preload ('res://asset/icons/depth_buffer_pa.png')


 cursor_mouse_icon: = preload ('res://asset/icons/cursor_mouse_pa.png')
 cursor_cross_icon: = preload ('res://asset/icons/cursor_cross_pa.png')
 cursor_mouse_add_icon: = preload ('res://asset/icons/cursor_mouse_add_pa.png')
 cursor_mouse_reparent_icon: = preload ('res://asset/icons/cursor_mouse_reparent.png')
 cursor_h_resize_icon: = preload ('res://asset/icons/cursor_h_resize_pa.png')
 cursor_v_resize_icon: = preload ('res://asset/icons/cursor_v_resize_pa.png')
 cursor_m_diag_resize_icon: = preload ('res://asset/icons/cursor_m_diag_resize_pa.png')
 cursor_s_diag_resize_icon: = preload ('res://asset/icons/cursor_s_diag_resize_pa.png')
 cursor_move_icon: = preload ('res://asset/icons/cursor_move_pa.png')
 cursor_ibeam_icon: = preload ('res://asset/icons/cursor_ibeam_pa.png')
 cursor_move_ibeam_icon: = preload ('res://asset/icons/cursor_move_ibeam_pa.png')
 cursor_hand_icon: = preload ('res://asset/icons/cursor_hand_pa.png')
 cursor_pointing_icon: = preload ('res://asset/icons/cursor_pointing_pa.png')
 cursor_color_picker_icon: = preload ('res://asset/icons/cursor_color_picker_pa.png')
 cursor_load_icon: = preload ('res://asset/icons/cursor_load_pa.png')
 cursor_forbidden_icon: = preload ('res://asset/icons/cursor_forbidden_pa.png')
 cursor_rotation_icon: = preload ('res://asset/icons/cursor_rotation_pa.png')

 pivot_top_left_icon: = preload ('res://asset/icons/pivot_top_left_pa.png')
 pivot_top_center_icon: = preload ('res://asset/icons/pivot_top_center_pa.png')
 pivot_top_right_icon: = preload ('res://asset/icons/pivot_top_right_pa.png')

 pivot_center_left_icon: = preload ('res://asset/icons/pivot_center_left_pa.png')
 pivot_center_center_icon: = preload ('res://asset/icons/pivot_center_center_pa.png')
 pivot_center_right_icon: = preload ('res://asset/icons/pivot_center_right_pa.png')

 pivot_bottom_left_icon: = preload ('res://asset/icons/pivot_bottom_left_pa.png')
 pivot_bottom_center_icon: = preload ('res://asset/icons/pivot_bottom_center_pa.png')
 pivot_bottom_right_icon: = preload ('res://asset/icons/pivot_bottom_right_pa.png')

 pivot_none_icon: = preload ('res://asset/icons/pivot_none_pa.png')

 align_h_left_icon: = preload ('res://asset/icons/align_h_left_pa.png')
 align_h_center_icon: = preload ('res://asset/icons/align_h_center_pa.png')
 align_h_right_icon: = preload ('res://asset/icons/align_h_right_pa.png')
 align_h_fill_icon: = preload ('res://asset/icons/align_h_fill_pa.png')

 align_v_top_icon: = preload ('res://asset/icons/align_v_top_pa.png')
 align_v_center_icon: = preload ('res://asset/icons/align_v_center_pa.png')
 align_v_bottom_icon: = preload ('res://asset/icons/align_v_bottom_pa.png')
 align_v_fill_icon: = preload ('res://asset/icons/align_v_fill_pa.png')

 camera_orthogonal_icon: = preload ('res://asset/icons/ortho_pa.png')
 camera_perspective_icon: = preload ('res://asset/icons/perspective_pa.png')


 twitter_icon: = preload ('res://asset/icons/twitter_white.png')
 x_icon: = preload ('res://asset/icons/x_logo.png')
 doc_icon: = preload ('res://asset/icons/doc_pa.png')
 youtube_icon: = preload ('res://asset/icons/youtube_pa.png')
 community_icon: = preload ('res://asset/icons/community_pa.png')
 instagram_icon: = preload ('res://asset/icons/instagram_pa.png')
 discord_icon: = preload ('res://asset/icons/discord_pa.png')


 crop_icon: = preload ('res://asset/icons/crop.png')


 color_modulate_accent: = Color (0.43, 0.85, 1.16)

 TOOL {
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
 


 View {
 ,
 ,
 ,
 ,
 ,
 


 extensions: = {

 : 'PNG Images',
 : 'JPG Images',
 : 'GIF Images',
 : 'JPEG Images',
 : 'BMP Images',
 : 'WEBP Images',
 : 'SVG files',
 : 'DDS Images',
 : 'TGA Images',

 : 'PixelOver projects',

 : 'ASEPRITE files',
 : 'ASEPRITE files',

 : 'GLB 3d scenes',
 : 'GLTF 3d scenes',
 : 'FBX 3d scenes',
 : 'Collada 3d scenes',
 : 'Blender 3d files',

 : 'OBJ 3d models',
 : 'Voxel files',

 : 'Material files',
 : 'Material files',
 : 'PixelOver shader files',
 : 'PixelOver shader files'


 export_ext: = ['png', 'gif', 'aseprite', 'ase']
 img_ext: = ['png', 'jpg', 'jpeg', 'bmp', 'webp', 'svg']
 aimg_ext: = ['gif']
 aseprite_ext: = ['aseprite', 'ase']
 project_ext: = ['pixelover']
 scene_3d_ext: = ['glb', 'gltf', 'fbx', 'dae', 'blend']
 model_3d_ext: = ['obj', 'vox']
 mat_3d_ext: = ['material']
 mats_3d_ext: = ['mtl']
 shader_ext: = ['poshader', 'shadercfg']
 animation_ext: = ['poanimation']

 default_shader: = ''

 po_res_copied: Array = []
 po_node_managers_copied: Array = []
 po_node_tracks_copied: Array = []
 po_inputs_copied: Array = []

 current_session: = ''
 current_session_unix: = 0

 dbs: = []

 po_global: = POGlobal.new ()
 po_image: = PixelOverImages.new ()
 po_geometry: = PixelOverGeometry.new ()
 po_shader: = PixelOverShader.new ()

 need_display_error: = OK

 thread: = Thread.new ()

 expression: = Expression.new ()



 get_active_project () -> SpritesheetEditor:
 main: = get_tree ().get_current_scene ()
 main is Main:
  main.get_active_project ()
 None

 get_all_projects ():
 main: = get_tree ().get_current_scene ()
 main is Main:
  main.get_all_projects ()

 get_tree ().get_nodes_in_group ('pixel_over_project').filter (func (p): return ! p.is_queued_for_deletion ())


 get_db (id: String = ''):
 db
 d in dbs:
  id == '':
   d is Bdd:
    = d
  id in d.get_script ().get_path ():
   = d
 db == None:
  id == '':
   = Bdd.new ()
  :
   = load ('res://script/' + id + '.gd').new ()
  .push_back (db)
  ('_free_db', db)
 db

 _free_db (db):
 .erase (db)

 display_error (err):
 err != OK:
  ('Error : ', err)
  txt: = 'error_default'
  err:
   , ERR_FILE_BAD_PATH:
    = 'error_file_not_found'
   :
    = 'error_file_already_in_use'
   , ERR_FILE_CANT_OPEN:
    = 'error_file_no_permission'
   :
    = 'error_invalid_data'
   :
    = 'error_file_cant_write'
   :
    = 'error_cant_create'
  (txt, 'Warning')

 get_pretty_print_configfile (cf: ConfigFile) -> String:
 res: = ''
 k in cf.get_sections ():
  += '[' + k + ']\n'
  i in cf.get_section_keys (k):
   += i + '=' + str (cf.get_value (k, i)) + '\n'
 res

 is_macos () -> bool:
 OS.get_name () == 'macOS'

 is_windows () -> bool:
 OS.get_name () == 'Windows'



 add_dialog (dialog: Window, prevent_duplicate: bool = True):
 prevent_duplicate:
  dialog_class_name: String = dialog.get_script ().get_global_name () if dialog.get_script () else dialog.get_class ()
  d in get_dialogs (False):
   d_class_name: String = d.get_script ().get_global_name () if d.get_script () else d.get_class ()
   d_class_name == dialog_class_name and d.title == dialog.title:
    .hide ()
 ().add_child (dialog)

 get_dialogs_cont () -> Node:
 canvas_layers = get_tree ().get_nodes_in_group ('canvas_layer_top')
 ! canvas_layers.is_empty ():
  canvas_layers.front ()
 get_tree ().root

 get_dialogs (only_visible: = True) -> Array [Node]:
 dialogs_cont: = get_dialogs_cont ()
 dialogs_cont:
  only_visible:
   dialogs: Array [Node] = []
   d in dialogs_cont.get_children ():
    d is Window and d.visible:
     .push_back (d)
    d is Control and d.visible:
     .push_back (d)
   dialogs
  dialogs_cont.get_children ()
 []

 create_open_files_dialog (filters, title = '', start_path = ''):
 dialog = _create_file_dialog (filters, title, start_path)
 dialog is FileDialog:
  .file_mode = FileDialog.FILE_MODE_OPEN_FILES
 dialog

 create_open_file_dialog (filters, title = '', start_path = ''):
 dialog = _create_file_dialog (filters, title, start_path)
 dialog is FileDialog:
  .file_mode = FileDialog.FILE_MODE_OPEN_FILE
 dialog

 create_save_file_dialog (filters, title = '', start_path = ''):
 dialog = _create_file_dialog (filters, title, start_path)
 dialog is FileDialog:
  .file_mode = FileDialog.FILE_MODE_SAVE_FILE
 dialog

 _create_file_dialog (filters: PackedStringArray, title = '', start_path = ''):
 start_path != '':
  = PixelOverFile.get_abs_path (start_path)
 dialog: FileDialog = _create_window_dialog (FileDialog.new (), title)
 dialog:


  .size = get_window ().size
  .min_size = Vector2 (400, 300)
  .filters = filters
  .use_native_dialog = Settings.interface_native_file_dialog.get_value ()
  .access = FileDialog.ACCESS_FILESYSTEM
  .set_favorite_list (get_paths_favorite ('folders'))
  .set_recent_list (get_paths_recent ('folders'))
  start_path != '':
   start_path.get_extension () != '':
    .current_path = start_path
   :
    .current_dir = start_path
  :
   .current_dir = Settings.files_open_folder.get_value ()
 dialog

 _file_dialog_closing (file_dialog: FileDialog):
 path in get_paths_favorite ('folders'):
  ('folders', path)
 favorite_list: = file_dialog.get_favorite_list ()
 idx in range (favorite_list.size () - 1, -1, -1):
  path: = favorite_list [idx]
  ('folders', path)
  ('folders', path)
 ()

 create_accept_dialog (text, title = ''):
 dialog: Window = _create_window_dialog (AcceptDialog.new (), title)
 dialog:
  .dialog_text = text
  .unresizable = True
 dialog

 create_confirmation_dialog (text, title = ''):
 dialog: Window = _create_window_dialog (ConfirmationDialog.new (), title)
 dialog:
  .dialog_text = text
  .unresizable = True
 dialog

 _create_window_dialog (dialog: Window, title: = '', prevent_duplicate: bool = True):
 dialogs_cont = get_dialogs_cont ()
 dialogs_cont:
  title != '':
   .title = title
  .theme = preload ('res://editor-theme/main_theme.tres')
  .close_requested.connect (dialog.hide)
  .visibility_changed.connect (_dialog_visibility_changed.bind (dialog))
  (dialog, prevent_duplicate)
  .call_deferred ('popup_centered')
  dialog
 None

 _dialog_visibility_changed (dialog: Window):
 ! dialog.visible:
  dialog is FileDialog:
   (dialog)
  .queue_free ()
 :
  Settings.interface_scale.get_value () != 100:
   .sync_scale_to_window (dialog, True)

 _exit_tree ():
 thread.is_alive () or thread.is_started ():
  .wait_to_finish ()



 _init_recent_favorite (key: String):
 ! recents.has (key):
  [key] = []
 ! favorites.has (key):
  [key] = []

 clear_paths_recents (key: String):
 (key)
 [key] = []

 clear_paths_favorites (key: String):
 (key)
 [key] = []

 get_paths_favorite (key: String) -> Array:
 (key)
 favorites [key]

 get_paths_recent (key: String) -> Array:
 (key)
 recents [key]

 get_paths_recent_and_favorite (key: String) -> Array:
 get_paths_favorite (key) + get_paths_recent (key)

 remove_path_recent (key: String, path: String) -> void:
 (key)
 recents.has (key):
  [key].erase (path)

 remove_path_favorite (key: String, path: String) -> void:
 (key)
 favorites.has (key):
  [key].erase (path)

 toggle_recent_favorite (key: String, path: String) -> bool:
 (key)
 recents [key].has (path):
  [key].erase (path)
  [key].erase (path)
  [key].push_back (path)
  True
 favorites [key].has (path):
  [key].erase (path)
  [key].erase (path)
  [key].push_front (path)
  True
 False

 move_recent (key: String, path: String, to_path: String, shift: int):
 from
 (key)
 path in recents [key]:
  = recents [key]
 path in favorites [key]:
  = favorites [key]
 from:
  .erase (path)
 to
 to_path in recents [key]:
  = recents [key]
 to_path in favorites [key]:
  = favorites [key]
 shift > 0:
  .insert (to.rfind (to_path) + 1, path)
 :
  .insert (to.rfind (to_path), path)

 add_path_recents (key: String, path: String):
 (recents, key, path)

 add_path_favorites (key: String, path: String):
 (favorites, key, path)

 add_path (list: Dictionary, key: String, path: String):
 key != 'shaders' and list == recents and favorites.get (key, []).has (path):

  
 path == '':
  
 = path.replace ('\\', '/').trim_suffix ('/')
 = PixelOverFile.get_abs_path (path)
 ! list.has (key):
  [key] = []
 list [key].has (path):
  [key].erase (path)
 ! PixelOverFile.is_path_accessible (path):
  
 [key].push_front (path)
 count_ext: = 0
 last_path: String = ''
 key == 'files':
  recent_path in list [key]:
   (! is_project (path) and ! is_project (recent_path)) or (is_project (path) and is_project (recent_path)):
    = recent_path
    += 1
 :
  ! list [key].is_empty ():
   = list [key].size ()
   = list [key].back ()
 count_ext >= Settings.files_recent_items.get_value ():
  last_path != '':
   [key].erase (last_path)
 key == 'files':
  (recents, 'folders', path.get_base_dir ())

 save_recent_files ():
 .defer_call_unique (self, '_save_recent_files')

 _save_recent_files ():
 .emit ()
 thread.is_alive () or thread.is_started ():
  .wait_to_finish ()

 .start (_thread_save_recent_files)


 _thread_save_recent_files ():
 po_file: POFile = POFile.new ()
 path: = recent_files_settings
 tmp_path: = PixelOverFile.get_tmp_path (path)
 err: = po_file.start_write (tmp_path)
 err != OK:
  
 .insert_section ('pixelover')
 .insert_variable ('version', pixelover_version)
 .insert_variable ('location', PixelOverFile._get_app_folder ())
 .insert_section ('recents')
 k in recents:
  ! recents [k].is_empty ():
   .insert_variable (k, recents [k])
 .insert_section ('favorites')
 k in favorites:
  ! favorites [k].is_empty ():
   .insert_variable (k, favorites [k])
 .insert_section ('default')
 .insert_variable ('shader', default_shader)
 .end_read_write ()
 err == OK:
  .replace_tmp_file (path)

 load_recent_files ():
 (recent_files_settings)

 _load_recent_files (path: String):
 po_file = PixelOverFile.new ()
 po_file_ver = po_file.get_file_version (path)
 po_file_ver == '':
  ()
  
 err = po_file.start_read (path)
 err != OK:
  ()
  
 curr_section: = ''
 old_location: = ''
 = {}
 err != ERR_FILE_EOF:
  section = po_file.get_current_section_name ()
  section != '':
   = section
  curr_var_name = po_file.get_current_var_name ()
  curr_var_value = po_file.get_current_var_value ()
  fixed_var_value = []
  curr_var_value is Array and curr_var_name != '':
   k in curr_var_value.size ():
    p = curr_var_value [k]
    p is String:
     = PixelOverFile.get_fixed_abs_path (p, old_location)
     ! PixelOverFile.is_path_accessible (p):
      
     = p.replace ('\\', '/').trim_suffix ('/')
     curr_section == 'favorites' and curr_var_name != 'shaders':
      recents.has (curr_var_name):
       [curr_var_name].erase (p)
     fixed_var_value.has (p):
      
     .push_back (p)
  curr_section == 'recents':
   ! recents.has (curr_var_name):
    [curr_var_name] = []
   [curr_var_name] = fixed_var_value
  curr_section == 'favorites':
   ! favorites.has (curr_var_name):
    [curr_var_name] = []
   [curr_var_name] = fixed_var_value
  curr_section == 'pixelover':
   curr_var_name == 'location':
    = curr_var_value
  curr_section == 'default':
   curr_var_name == 'shader':
    ! curr_var_value in favorites.get ('shaders', []):
     = PixelOverFile.get_fixed_abs_path (curr_var_value, old_location)
    curr_var_value in favorites.get ('shaders', []):
     = curr_var_value
  ! po_file.is_reading ():
   = ERR_FILE_EOF
  :
   = po_file.parse_next ()
 ()

 _fill_recents_and_favorites ():
 (favorites, 'folders', PixelOverFile._get_app_folder ().path_join ('example'))
 files = PixelOverFile.get_files ('palette', ['png'])
 file in files:
  (recents, 'palettes', file)
 = PixelOverFile.get_files ('shader', shader_ext)
 file in files:
  (favorites, 'shaders', file)
 ()

 get_recent_filtered (allowed_exts: Array, custom_key: = 'files') -> Array:
 res: = []
 path in recents.get (custom_key, []):
  path.get_extension ().to_lower () in allowed_exts:
   .push_back (path)
 res



 get_all_files_extensions_for_dialog () -> Array:
 get_extensions_for_dialog (get_all_files_extensions ())

 get_all_files_extensions () -> Array:
 project_ext + img_ext + aimg_ext + aseprite_ext + model_3d_ext + mat_3d_ext + mats_3d_ext + scene_3d_ext

 is_aimage (path: String) -> bool:
 path.get_extension ().to_lower () in aimg_ext

 is_aseprite_file (path: String) -> bool:
 path.get_extension ().to_lower () in aseprite_ext

 is_file (path: String) -> bool:
 path.get_extension ().to_lower () in get_all_files_extensions ()

 is_image (path: String) -> bool:
 path.get_extension ().to_lower () in img_ext

 is_shader (path: String) -> bool:
 path.get_extension ().to_lower () in shader_ext

 is_scene_3d (path: String) -> bool:
 path.get_extension ().to_lower () in scene_3d_ext

 is_model_3d (path: String) -> bool:
 path.get_extension ().to_lower () in model_3d_ext

 is_material (path: String) -> bool:
 path.get_extension ().to_lower () in mat_3d_ext

 is_materials (path: String) -> bool:
 path.get_extension ().to_lower () in mats_3d_ext

 is_project (path: String) -> bool:
 path.get_extension ().to_lower () in project_ext

 is_animation (path: String) -> bool:
 path.get_extension ().to_lower () in animation_ext

 get_extensions_for_dialog (extensions: Array) -> Array:
 res: = []
 k in extensions:
  extension = '*.' + k + ' ; ' + Global.extensions.get (k, k + ' files')
  .push_back (extension)
 res

 get_extensions (dialog_extensions: Array) -> Array:
 res: = []
 k in dialog_extensions:
  extension = k.split ('*.') [1].split (' ; ') [0]
  .push_back (extension)
 res

 get_file_icon (path: String) -> Texture2D:
 is_project (path):
  pixelover_icon
 is_image (path):
  img_icon
 is_aimage (path) or is_aseprite_file (path):
  aimg_icon
 is_model_3d (path):
  mesh_icon
 is_shader (path):
  shader_icon
 is_scene_3d (path):
  scene_3d_icon
 is_material (path):
  material_icon
 is_materials (path):
  material_icon
 :
  None

 list_files_in_directory (path: String, rec: = False, with_path: = True, skip_hidden: = True) -> PackedStringArray:
 files: PackedStringArray = []
 dir = DirAccess.open (path)
 ! dir:
  files
 err = dir.list_dir_begin ()
 err != OK:
  files
 valid: = True
 valid:
  file = dir.get_next ()
  file == '':
   = False
  :
   with_path:
    = path.path_join (file)
   .push_back (file)
   rec and dir.current_is_dir ():
    += list_files_in_directory (file, True, True, skip_hidden)
 .list_dir_end ()
 files

 delete_dir_rec (path: String):
 ! DirAccess.dir_exists_absolute (path):
  OK
 err: = OK
 files: = list_files_in_directory (path, True, True, False)
 .reverse ()
 file in files:
  = DirAccess.remove_absolute (file)
  err != OK:
   err
 .remove_absolute (path)
 err

 get_current_session_path () -> String:
 sessions_path.path_join (current_session)

 start_session ():
 (resources_path)
 (export_path)

 .make_dir_recursive_absolute (resources_path)
 .make_dir_recursive_absolute (export_path)

 = Time.get_unix_time_from_system ()
 = Time.get_date_string_from_system (False) + '_' + Time.get_time_string_from_system (False).replace (':', '.')
 DirAccess.dir_exists_absolute (sessions_path):
  dir: DirAccess = DirAccess.open (sessions_path)
  .list_dir_begin ()
  valid: = True
  valid:
   file = dir.get_next ()
   file == '':
    = False
   dir.current_is_dir ():
    unix: = string_to_unix (file)
    current_session_unix > unix + Settings.backup_keep.get_value () * 86400:
     (sessions_path.path_join (file))
    list_files_in_directory (sessions_path.path_join (file)).is_empty ():
     (sessions_path.path_join (file))
  .list_dir_end ()
 ! DirAccess.dir_exists_absolute (Global.get_current_session_path ()):
  .make_dir_recursive_absolute (Global.get_current_session_path ())

 end_session () -> int:
 (resources_path)
 (export_path)
 err: = OK
 DirAccess.dir_exists_absolute (get_current_session_path ()):
  file: = FileAccess.open (get_current_session_path ().path_join ('session_duration'), FileAccess.WRITE)
  = file.get_open_error ()
  err == OK:
   .store_string (str (Time.get_unix_time_from_system () - current_session_unix))
  .close ()
 (Global.get_current_session_path ().path_join ('resources'))
 err

 string_to_unix (datetime: String) -> int:
 Time.get_unix_time_from_datetime_string (datetime.replace ('_', 'T').replace ('.', ':'))

 get_session_duration (session_path: String) -> int:
 project_paths: Array = list_files_in_directory (session_path, False, False)
 duration: = 0
 ('session_duration' in project_paths):
  file: FileAccess = FileAccess.open (session_path.path_join ('session_duration'), FileAccess.READ)
  file and file.get_open_error () == OK:
   = int (file.get_as_text ())
 duration

 get_sessions_paths_sorted () -> Array:
 DirAccess.dir_exists_absolute (sessions_path):
  session_paths: Array = list_files_in_directory (sessions_path, False, False)
  .sort_custom (func (a: String, b: String): return string_to_unix (a) > string_to_unix (b))
  session_paths.filter (func (session_path): return session_path != Global.current_session)
 []

 get_last_valid_session_global_path () -> String:
 paths: Array = get_sessions_paths_sorted ()
 session_path in paths:
  session_global_path: = sessions_path.path_join (session_path)
  project_paths: Array = list_files_in_directory (session_global_path, False, False)

  tmp: = []
  project_path in project_paths:
   is_project (project_path) or project_path.get_file () == 'session_duration':
    .push_back (project_path)
  = tmp
  ! project_paths.is_empty ():
   session_global_path
 ''

 _input (event):
 OS.is_debug_build ():
  event is InputEventKey:
   event.keycode == KEY_F and event.is_shift_pressed () and event.pressed:
    ().mode = Window.MODE_EXCLUSIVE_FULLSCREEN if (! ((get_window ().mode == Window.MODE_EXCLUSIVE_FULLSCREEN) or (get_window ().mode == Window.MODE_FULLSCREEN))) else Window.MODE_WINDOWED

 _ready ():
 ('PixelOver v%s - %s\n' % [pixelover_version, Website.get_base_url ()])
 .set_abort_on_missing_resources (False)



 _process (delta):
 .call_deferred ('flush_calls')
 need_display_error != OK:
  (need_display_error)
  = OK

 get_screen_scale ():
 new_scale = max (1.0, DisplayServer.screen_get_dpi () / 96)
 new_size = DisplayServer.screen_get_size () / new_scale
 new_size.x < 1024 or new_size.y < 576:
  = 1.0
 new_scale

 init_cursors ():
 scale: = _get_interface_scale ()
 ()
 ()
 .set_custom_mouse_cursor (_get_resized_cursor (cursor_v_resize_icon), Input.CURSOR_VSPLIT, Vector2 (10, 10) * scale)
 .set_custom_mouse_cursor (_get_resized_cursor (cursor_h_resize_icon), Input.CURSOR_HSIZE, Vector2 (10, 10) * scale)
 .set_custom_mouse_cursor (_get_resized_cursor (cursor_v_resize_icon), Input.CURSOR_VSIZE, Vector2 (10, 10) * scale)
 .set_custom_mouse_cursor (_get_resized_cursor (cursor_m_diag_resize_icon), Input.CURSOR_FDIAGSIZE, Vector2 (10, 10) * scale)
 .set_custom_mouse_cursor (_get_resized_cursor (cursor_s_diag_resize_icon), Input.CURSOR_BDIAGSIZE, Vector2 (10, 10) * scale)
 .set_custom_mouse_cursor (_get_resized_cursor (cursor_move_icon), Input.CURSOR_MOVE, Vector2 (10, 10) * scale)
 .set_custom_mouse_cursor (_get_resized_cursor (cursor_ibeam_icon), Input.CURSOR_IBEAM, Vector2 (10, 10) * scale)
 .set_custom_mouse_cursor (_get_resized_cursor (cursor_move_ibeam_icon), Input.CURSOR_HELP, Vector2 (10, 10) * scale)
 .set_custom_mouse_cursor (_get_resized_cursor (cursor_hand_icon), Input.CURSOR_DRAG, Vector2 (10, 10) * scale)
 .set_custom_mouse_cursor (_get_resized_cursor (cursor_pointing_icon), Input.CURSOR_POINTING_HAND, Vector2 (6, 1) * scale)
 .set_custom_mouse_cursor (_get_resized_cursor (cursor_pointing_icon), Input.CURSOR_CAN_DROP, Vector2 (6, 1) * scale)
 .set_custom_mouse_cursor (_get_resized_cursor (cursor_forbidden_icon), Input.CURSOR_FORBIDDEN, Vector2 (10, 10) * scale)
 .set_custom_mouse_cursor (_get_resized_cursor (cursor_rotation_icon), Input.CURSOR_BUSY, Vector2 (10, 10) * scale)

 set_cursor_arrow ():

 scale: = _get_interface_scale ()
 .set_custom_mouse_cursor (_get_resized_cursor (cursor_mouse_icon), Input.CURSOR_ARROW, Vector2 (4, 1) * scale)

 set_cursor_cross (type = Input.CURSOR_CROSS):
 scale: = _get_interface_scale ()
 .set_custom_mouse_cursor (_get_resized_cursor (cursor_cross_icon), Input.CURSOR_CROSS, Vector2 (10, 10) * scale)

 set_cursor_hand (type = Input.CURSOR_ARROW):
 scale: = _get_interface_scale ()
 .set_custom_mouse_cursor (_get_resized_cursor (cursor_hand_icon), type, Vector2 (10, 10) * scale)

 set_cursor_color_picker (type = Input.CURSOR_ARROW):
 scale: = _get_interface_scale ()
 .set_custom_mouse_cursor (_get_resized_cursor (cursor_color_picker_icon), type, Vector2 (2, 2) * scale)

 set_cursor_add_mouse (type = Input.CURSOR_ARROW):
 scale: = _get_interface_scale ()
 .set_custom_mouse_cursor (_get_resized_cursor (cursor_mouse_add_icon), type, Vector2 (6, 1) * scale)

 set_cursor_reparent (type = Input.CURSOR_ARROW):
 scale: = _get_interface_scale ()
 .set_custom_mouse_cursor (_get_resized_cursor (cursor_mouse_reparent_icon), type, Vector2 (4, 1) * scale)
 set_cursor_loading ():
 scale: = _get_interface_scale ()
 .set_custom_mouse_cursor (_get_resized_cursor (cursor_load_icon), Input.CURSOR_ARROW, Vector2 (10, 10) * scale)

 set_cursor_delete ():
 scale: = _get_interface_scale ()
 .set_custom_mouse_cursor (_get_resized_cursor (cursor_load_icon), Input.CURSOR_ARROW, Vector2 (10, 10) * scale)

 _get_interface_scale () -> float:
 Settings.interface_scale.value / 100.0 if ! is_macos () else 1.0

 _get_resized_cursor (cursor: Texture2D):
 scale: = _get_interface_scale ()
 is_equal_approx (scale, 1.0):
  cursor
 img: Image = cursor.get_image ().duplicate ()
 .resize (img.get_width () * scale, img.get_height () * scale, 0)
 tmp: = ImageTexture.create_from_image (img)
 tmp

 get_pretty_file_name (path: String, with_extension = False, max_length = 0) -> String:
 res: String = path.get_basename ().get_file ()
 max_length > 0:
  = res.substr (0, max_length)
 res.length () == max_length and max_length > 0:
  += '...'
 with_extension and path.get_extension () != '':
  += '.' + path.get_extension ()
 res


 shortcut (key: int, shift = False, control = True, alt = False):
 shortcut = Shortcut.new ()
 inputeventkey = InputEventKey.new ()
 .set_keycode (key)
 is_macos ():
  .meta_pressed = control
 :
  .ctrl_pressed = control
 .shift_pressed = shift
 .alt_pressed = alt
 .events = [inputeventkey]
 shortcut

 shortcut_from_action (action_name: String):
 shortcut = Shortcut.new ()
 inputevent = InputEventAction.new ()
 .action = action_name
 .events = [inputevent]
 shortcut







 func init_filter_menu (f):
 .clear ()
 .hide_on_item_selection = False
 .add_check_item ('Visual 2D', 0)
 .set_item_icon (0, img_icon)
 .set_item_checked (0, True)
 .add_check_item ('Visual 3D', 1)
 .set_item_icon (1, shape_3d_icon)
 .set_item_checked (1, True)
 .add_check_item ('Bones', 2)
 .set_item_icon (2, bone_icon)
 .set_item_checked (2, True)
 .add_check_item ('Other objects', 3)
 .set_item_icon (3, path_icon)
 .set_item_checked (3, True)

 is_mouse_inside (node: Control) -> bool:
 ! is_instance_valid (node) or ! node.is_inside_tree ():
  False
 Rect2 (Vector2 (0, 0), node.size).has_point (node.get_local_mouse_position ())


 rad2degvec3 (v: Vector3) -> Vector3:
 Vector3 (rad_to_deg (v.x), rad_to_deg (v.y), rad_to_deg (v.z))

 deg2radvec3 (v: Vector3) -> Vector3:
 Vector3 (deg_to_rad (v.x), deg_to_rad (v.y), deg_to_rad (v.z))

 update_clipboard ():
 arr: Array in [po_node_managers_copied, po_node_tracks_copied, po_res_copied]:
  k in range (arr.size () - 1, -1, -1):
   ! is_instance_valid (arr [k].po_manager):
    .remove_at (k)

 STEPTYPE {

 ,
 ,
 


 stepify_custom (new_value: float, step: float, step_type: STEPTYPE) -> float:
 is_equal_approx (snapped (new_value, step), new_value):
  snapped (new_value, step)
 step != 0:
  step_type:
   .rounding:
    = snapped (new_value, step)
   .flooring:
    = floor (new_value / step) * step
   .ceiling:
    = ceil (new_value / step) * step
 new_value

 is_values_equal_approx (v1: Variant, v2: Variant, recursion_count: = 0) -> bool:
 typeof (v1) != typeof (v2):
  False
 typeof (v1):
  :
   is_color_equal (v1, v2)
  :
   v1.recursive_equal (v2, recursion_count)
  :
   v1.size () != v2.size ():
    False
   idx in v1.size ():
    ! is_values_equal_approx (v1 [idx], v2 [idx], recursion_count + 1):
     False
   True
  :
   is_equal_approx (v1, v2)
  , TYPE_VECTOR2, TYPE_VECTOR2I, TYPE_VECTOR3, TYPE_VECTOR3I, TYPE_VECTOR4, TYPE_VECTOR4I, TYPE_RECT2, TYPE_RECT2I, TYPE_TRANSFORM2D, TYPE_TRANSFORM3D, TYPE_BASIS, TYPE_PLANE:
   v1.is_equal_approx (v2)
 v1 == v2

 is_color_equal (c1: Color, c2: Color) -> bool:
 abs (c1.r - c2.r) < 0.004 and abs (c1.b - c2.b) < 0.004 and abs (c1.g - c2.g) < 0.004 and abs (c1.a - c2.a) < 0.004

 get_decimal_count (value: float) -> int:
 s: = str (value)
 res: = s.split ('.', True, 1)
 res.size () < 2:
  0
 res [1].replace ('0', '').length () == 0:
  0
 res [1].length ()

 get_bone_color (idx, size) -> Color:
 c = Settings.theme_color_primary.get_value ()


 h = 0.0

















 values: = [0.0, 1.0]
 i = 0
 idx > 0:
  i < values.size () - 1:
   .insert (i + 1, (values [i] + values [i + 1]) / 2)
   = values [i + 1]
   += 2
   -= 1
  :
   = 0
 .h = h
 c

 adjust_camera_from_aabb (scene: Node3D, camera: Camera3D, aabb: AABB):
 .global_transform.origin = Vector3.ZERO
 .position.z = 0
 cam_inv: Transform3D = camera.global_transform.affine_inverse ()
 l_aabb: AABB
 k in 8:
  le: Vector3 = cam_inv * (scene.global_transform * aabb.get_endpoint (k))
  k == 0:
   = AABB (le, Vector3.ZERO)
  :
   = l_aabb.expand (le)
 center: Vector3 = - (l_aabb.position + l_aabb.size / 2)
 goffset: Vector3 = camera.global_transform.basis * (center)
 .global_transform.origin += goffset
 half_size: Vector3 = l_aabb.size / 2

 aspect: float = 1.0
 vp: = camera.get_viewport ()
 vp:
  vp_size: Vector2 = vp.get_visible_rect ().size
  vp_size.y > 0.0:
   = vp_size.x / vp_size.y
 t: = tan (deg_to_rad (camera.fov / 2))
 tan_v: = t
 tan_h: = t
 camera.keep_aspect == Camera3D.KEEP_HEIGHT:
  = t * aspect
 aspect > 0.0:
  = t / aspect

 .position.z = max (max (half_size.y / tan_v, half_size.x / tan_h) + half_size.z, 0.01)
 min_d: = INF
 max_d: = - INF
 = camera.global_transform.affine_inverse ()
 k in 8:
  le: Vector3 = cam_inv * (scene.global_transform * aabb.get_endpoint (k))
  = min (min_d, - le.z)
  = max (max_d, - le.z)
 .near = max (0.01, min_d * 0.5)
 .far = max (camera.near + 0.01, max_d * 1.5)

 get_type_script (type: String) -> String:
 type:
  :
   ('res://scene/custom_nodes/pixel_over_animated_sprite_manager.gd')
  :
   ('res://scene/custom_nodes/pixel_over_sprite_manager.gd')
  :
   ('res://scene/custom_nodes/pixel_over_image3d_manager.gd')
  :
   ('res://scene/custom_nodes/pixel_over_animated_image3d_manager.gd')
  :
   ('res://scene/custom_nodes/pixel_over_gradient2d_manager.gd')
  :
   ('res://scene/custom_nodes/pixel_over_bone2d_manager.gd')
  :
   ('res://scene/custom_nodes/pixel_over_text2d_manager.gd')
  :
   ('res://scene/custom_nodes/pixel_over_canvas_manager.gd')
  :
   ('res://scene/custom_nodes/pixel_over_mesh_manager.gd')
  :
   ('res://scene/custom_nodes/pixel_over_shader_2d_layer_manager.gd')
  :
   ('res://scene/custom_nodes/pixel_over_shader_3d_layer_manager.gd')
  :
   ('res://scene/custom_nodes/pixel_over_shader_manager.gd')
  :
   ('res://scene/custom_nodes/pixel_over_shape3d_manager.gd')
  :
   ('res://scene/custom_nodes/pixel_over_shape_manager.gd')
  :
   ('res://scene/custom_nodes/pixel_over_scene3d_manager.gd')
  :
   ('res://scene/custom_nodes/pixel_over_light2d_manager.gd')
  :
   ('res://scene/custom_nodes/pixel_over_camera2d_manager.gd')
  :
   ('res://scene/custom_nodes/pixel_over_camera3d_manager.gd')
  :
   ('res://scene/custom_nodes/pixel_over_light3d_manager.gd')
  :
   ('res://scene/custom_nodes/pixel_over_node2d_manager.gd')
  :
   ('res://scene/custom_nodes/pixel_over_node3d_manager.gd')
  :
   'res://scene/custom_nodes/pixel_over_material_manager.gd'
  :
   'res://scene/custom_nodes/pixel_over_bone3d_manager.gd'
  :
   ('res://scene/custom_nodes/pixel_over_text3d_manager.gd')
  :
   'res://scene/custom_nodes/pixel_over_bezier_shape_manager.gd'
  :
   'res://scene/custom_nodes/pixel_over_line_manager.gd'
  :
   'res://scene/custom_nodes/pixel_over_animation.gd'
  :
   'res://scene/custom_nodes/pixel_over_animation_folder.gd'
 ''

 get_icon_by_type (type: String) -> Texture:
 type:
  :
   Global.aimg_icon
  :
   Global.img_icon
  :
   Global.img_icon
  :
   Global.aimg_icon
  :
   Global.gradient_icon
  :
   Global.bone_icon
  :
   Global.text_icon
  :
   Global.canvas_icon
  :
   Global.mesh_icon
  :
   Global.pixelover_icon
  :
   Global.pixelover_3d_icon
  :
   Global.shader_icon
  :
   Global.shape_3d_icon
  :
   Global.shape_icon
  :
   Global.scene_3d_icon
  :
   Global.light_icon
  , 'camera3d':
   Global.camera_icon
  :
   Global.light_icon
  :
   Global.cont_2d_icon
  :
   Global.cont_3d_icon
  :
   Global.material_icon
  :
   Global.bone_icon
  :
   Global.text_icon
  :
   Global.bezier_shape_icon
  :
   Global.line_icon
  :
   Global.animation_icon
  :
   Global.animation_folder_icon
  :
   Global.spritesheet_icon
 Global.pixelover_icon

 is_type_2d (type: String) -> bool:
 obj = load (get_type_script (type))
 ! obj:
  True
 obj.is_2d ()

 is_type_animation (type: String) -> bool:
 obj = load (get_type_script (type))
 ! obj:
  False
 obj.is_animation ()

 get_type_allowed_extensions_for_dialog (type: String) -> Array:
 res: Array = get_all_files_extensions ()
 type:
  , 'animatedimage3d':
   = Global.img_ext + Global.aimg_ext + Global.aseprite_ext
  , 'image3d':
   = Global.img_ext
  :
   = Global.model_3d_ext + Global.mats_3d_ext
  :
   = Global.scene_3d_ext
  , 'animationfolder':
   = Global.animation_ext + Global.project_ext
 Global.get_extensions_for_dialog (res)

 is_polyline_in_polygon_2d (polyline, polygon) -> bool:
 res = Geometry2D.intersect_polyline_with_polygon (polyline, polygon)
 res.size () != 1:
  False
 = res.front ()

 res.size () != polyline.size ():
  False

 k in res.size ():
  res [k].distance_to (polyline [k]) > 0.1:



   False
 True

 get_vector3 (value) -> Vector3:
 value is Vector3:
  value
 value is Vector2:
  Vector3 (value.x, value.y, 0)
 value is int or value is float:
  Vector3 (value, value, value)
 Vector3.ZERO

 get_vector2 (value) -> Vector2:
 value is Vector3:
  Vector2 (value.x, value.y)
 value is Vector2:
  value
 value is int or value is float:
  Vector2 (value, value)
 Vector2.ZERO

 get_color (value) -> Color:
 value is Color:
  value
 value is int or value is float:
  Color (value, value, value, value)
 Color.WHITE

 get_float (v: Variant) -> float:
 typeof (v):
  :
   v
  :
   float (v)
  :
   v.x
  :
   v.x
  :
   v.x
  :
   v.to_float ()
  :
   0.0

 set_color_rgb (color: Color, from_color: Color) -> Color:
 .r = from_color.r
 .g = from_color.g
 .b = from_color.b
 color

 get_manager_id (manager, from_project):
 ! from_project:
  manager.get_instance_id ()
 from_project.get_manager_id (manager)

 get_children_rec (node: Node):
 res: = []
 k in node.get_children ():
  .push_back (k)
  += get_children_rec (k)
 res

 set_control_transform (control: Control, transform: Transform2D):
 .position = transform.origin
 .scale = transform.get_scale ()
 .skew = transform.get_skew ()
 .rotation = transform.get_rotation ()

 set_control_global_transform (control: Control, global_transform: Transform2D):
 .global_position = global_transform.origin
 (control, global_transform.get_rotation ())
 (control, global_transform.get_skew ())
 (control, global_transform.get_scale ())

 set_control_global_rotation (control: Control, value: float):
 pi = control.get_parent ()
 pi:
  new_transform: Transform2D = control.get_global_transform ()
  = Transform2D (value, new_transform.get_scale (), new_transform.get_skew (), new_transform.get_origin ())
  = pi.get_global_transform ().affine_inverse () * new_transform
  .rotation = new_transform.get_rotation ()
 :
  .set_skew (value)

 set_control_global_skew (control: Control, value: float):
 pi = control.get_parent ()
 pi:
  new_transform: Transform2D = control.get_global_transform ()
  = Transform2D (new_transform.get_rotation (), new_transform.get_scale (), value, new_transform.get_origin ())
  = pi.get_global_transform ().affine_inverse () * new_transform
  .set_skew (new_transform.get_skew ())
 :
  .set_skew (value)

 set_control_global_scale (control: Control, value: Vector2):
 pi = control.get_parent ()
 pi:
  new_transform: Transform2D = control.get_global_transform ()
  = Transform2D (new_transform.get_rotation (), value, new_transform.get_skew (), new_transform.get_origin ())
  = pi.get_global_transform ().affine_inverse () * new_transform
  .scale = new_transform.get_scale ()
 :
  .scale = value

 get_dict_value (dictionary: Dictionary, key: String, fallback_value: Variant) -> Variant:
 value: Variant = dictionary.get (key, fallback_value)

 value == None:
  fallback_value == None:
   value
  fallback_value

 typeof (value) != typeof (fallback_value):
  fallback_value

 value

 parse_text_to_number (text: String) -> float:
 error = expression.parse (text, [])
 error == OK:
  result = expression.execute ([], None, True)
  ! expression.has_execute_failed ():
   result is String or result is int or result is float:
    float (result)
 float (text)

 get_system_fonts_sorted ():
 system_fonts = OS.get_system_fonts ()
 .sort ()
 system_fonts



 get_sorted_keys (value: Dictionary) -> Array:
 keys: = value.keys ()
 .sort ()
 keys

 get_value_array (value: Variant, sub_idx: = -1) -> Array:
 value == None:
  []
 res: = []
 typeof (value):
  :
   k in value:
    += get_value_array (k)
  :




   k in get_sorted_keys (value):
    += get_value_array (value [k])
  , TYPE_VECTOR2I:
   = [value.x, value.y]
  , TYPE_VECTOR3I:
   = [value.x, value.y, value.z]
  :
   = [value.r, value.g, value.b, value.a]
  :
   = [value]
 sub_idx == -1:
  res
 res.size () <= sub_idx:
  [res [res.size () - 1]]
 [res [sub_idx]]

 get_value_from_array (value_array: Array, default_value: Variant, sub_idx: = -1) -> Variant:
 default_value == None:
  None
 valid_idx: = False
 sub_idx != -1:
  = value_array.size () > sub_idx
 properties: = []
 typeof (default_value):
  , TYPE_VECTOR2I:
   = ['x', 'y']
  , TYPE_VECTOR3I:
   = ['x', 'y', 'z']
  :
   = ['r', 'g', 'b', 'a']
 typeof (default_value):
  :
   default_value_array: = get_value_array (default_value, -1)
   sub_idx != -1:
    value_fixed = value_array [sub_idx] if valid_idx else None
    default_value_fixed = default_value_array [sub_idx] if default_value_array.size () > sub_idx else None
    value_fixed if value_fixed else default_value_fixed
   res: = []
   value_array_duplicated = value_array.duplicate ()
   idx in default_value.size ():
    sub_res: = []
    sub_default_value_array: = get_value_array (default_value [idx], -1)
    sub_sub_idx in sub_default_value_array.size ():
     ! value_array_duplicated.is_empty ():
      .push_back (value_array_duplicated.pop_front ())
    .push_back (get_value_from_array (sub_res, default_value [idx], -1))
   res
  :


   default_value_array: = get_value_array (default_value, -1)
   sub_idx != -1:
    value_fixed = value_array [sub_idx] if valid_idx else None
    default_value_fixed = default_value_array [sub_idx] if default_value_array.size () > sub_idx else None
    value_fixed if value_fixed else default_value_fixed
   res: = {}
   value_array_duplicated = value_array.duplicate ()
   key in get_sorted_keys (default_value):
    sub_res: = []
    sub_default_value_array: = get_value_array (default_value [key], -1)
    sub_sub_idx in sub_default_value_array.size ():
     ! value_array_duplicated.is_empty ():
      .push_back (value_array_duplicated.pop_front ())
    [key] = get_value_from_array (sub_res, default_value [key], -1)
   res
  , TYPE_VECTOR2I, TYPE_VECTOR3, TYPE_VECTOR3I, TYPE_COLOR:
   sub_idx == -1:
    value: = default_value
    idx in properties.size ():
     value_array.size () > idx and value_array [idx] != None:
      properties [idx]:
       :
        .x = value_array [idx]
       :
        .y = value_array [idx]
       :
        .z = value_array [idx]
       :
        .r = value_array [idx]
       :
        .g = value_array [idx]
       :
        .b = value_array [idx]
       :
        .a = value_array [idx]
    value
   valid_idx and value_array [sub_idx] != None:
    value_array [sub_idx]
   properties.size () > sub_idx:
    properties [sub_idx]:
     :
      default_value.x
     :
      default_value.y
     :
      default_value.z
     :
      default_value.r
     :
      default_value.g
     :
      default_value.b
     :
      default_value.a
   None
  :
   sub_idx == -1:
    value_array.is_empty () or value_array [0] == None:
     default_value
    value_array [0]
   valid_idx:
    value_array [sub_idx] if value_array [sub_idx] != None else default_value
   :
    value_array.is_empty () or value_array [value_array.size () - 1] == None:
     default_value
    value_array [value_array.size () - 1]

 get_sub_indexes (value: Variant) -> int:
 typeof (value):
  , TYPE_VECTOR2I:
   2

  , TYPE_VECTOR3I:
   3

  :
   4

  , TYPE_DICTIONARY:

   flat_array = get_value_array (value, -1)

   flat_array.size ()
  :
   1

 get_value_sub_idx (value: Variant, sub_idx: int) -> Variant:

 sub_idx == -1:
  value

 typeof (value):
  , TYPE_VECTOR2I:
   sub_idx == 0:
    value.x

   value.y

  , TYPE_VECTOR3I:
   sub_idx == 0:
    value.x
   sub_idx == 1:
    value.y

   value.z

  :
   sub_idx == 0:
    value.r
   sub_idx == 1:
    value.g
   sub_idx == 2:
    value.b

   value.a

  , TYPE_DICTIONARY:

   flat_array = get_value_array (value, -1)

   flat_array.is_empty ():
    None

   flat_array.size () > sub_idx:
    flat_array [sub_idx]
   :

    flat_array [flat_array.size () - 1]

  :


   value


 replace_value_sub_idx (value: Variant, new_value: Variant, sub_idx: int) -> Variant:

 sub_idx == -1:
  new_value
 = get_value_sub_idx (new_value, sub_idx)
 typeof (value):
  , TYPE_VECTOR2I:
   res = value
   sub_idx == 0:
    .x = new_value
   :
    .y = new_value
   res

  , TYPE_VECTOR3I:
   res = value
   sub_idx == 0:
    .x = new_value
   sub_idx == 1:
    .y = new_value
   :
    .z = new_value
   res

  :
   res = value
   sub_idx == 0:
    .r = new_value
   sub_idx == 1:
    .g = new_value
   sub_idx == 2:
    .b = new_value
   :
    .a = new_value
   res

  :
   flat_array = get_value_array (value, -1)

   flat_array.is_empty ():
    value

   flat_array.size () > sub_idx:
    [sub_idx] = new_value
   :
    [flat_array.size () - 1] = new_value
   flat_array

  :

   new_value


 map_value (value: Variant, callable: Callable, sub_idx: int = -1) -> Variant:
 = get_value_sub_idx (value, sub_idx)
 _map_value (value, callable, sub_idx)

 _map_value (value: Variant, callable: Callable, main_sub_idx: int = -1, current_sub_idx: int = 0) -> Variant:
 value == None:
  None
 typeof (value):
  , TYPE_VECTOR2I:
   res = value
   .x = callable.call (value.x, current_sub_idx + 0)
   .y = callable.call (value.y, current_sub_idx + 1)
   res

  , TYPE_VECTOR3I:
   res = value
   .x = callable.call (value.x, current_sub_idx + 0)
   .y = callable.call (value.y, current_sub_idx + 1)
   .z = callable.call (value.z, current_sub_idx + 2)
   res

  :
   res = value
   .r = callable.call (value.r, current_sub_idx + 0)
   .g = callable.call (value.g, current_sub_idx + 1)
   .b = callable.call (value.b, current_sub_idx + 2)
   .a = callable.call (value.a, current_sub_idx + 3)
   res

  :

   res = value.duplicate ()
   offset: = 0
   i in res.size ():
    [i] = _map_value (res [i], callable, -1, current_sub_idx + offset)
    += get_sub_indexes (value [i])
   res

  :

   res = value.duplicate ()
   offset: = 0
   key in get_sorted_keys (value):
    [key] = _map_value (value [key], callable, -1, current_sub_idx + offset)
    += get_sub_indexes (value [key])
   res
  :

   callable.call (value, current_sub_idx + main_sub_idx)