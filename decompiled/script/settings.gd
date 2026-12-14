extends PixelOverInputsManager

 po_theme_changed ()
 changed ()

 _settings_path: = 'user://settings.cfg'

 THEME {
 ,
 ,
 



 var files_open_folder: = InputPathData.new ('files_open_folder', 'db_settings')
 var files_open_folder_last_selected: = InputBoolData.new ('files_open_folder_last_selected', 'db_settings')
 var files_recent_items: = InputNumberData.new ('files_recent_items', 'db_settings')

 var alert_msg_report_quit: = InputBoolData.new ('alert_msg_report_quit', 'db_settings')
 var alert_msg_unsaved_img: = InputBoolData.new ('alert_msg_unsaved_img', 'db_settings')
 var alert_msg_unsaved_project: = InputBoolData.new ('alert_msg_unsaved_project', 'db_settings')

 var backup_enable: = InputBoolData.new ('backup_enable', 'db_settings')
 var backup_actions: = InputNumberData.new ('backup_actions', 'db_settings')

 var backup_keep: = InputNumberData.new ('backup_keep', 'db_settings')

 var app_processor_low: = InputBoolData.new ('app_processor_low', 'db_settings')
 var app_processor_sleep: = InputNumberData.new ('app_processor_sleep', 'db_settings')


 var interface_language: = InputSelectData.new ('interface_language', 'db_settings')
 var interface_scale_select: = InputSelectData.new ('interface_scale_select', 'db_settings')
 var interface_scale: = InputNumberData.new ('interface_scale', 'db_settings')
 var interface_show_pixelover_version: = InputBoolData.new ('interface_show_pixelover_version', 'db_settings')
 var interface_native_file_dialog: = InputBoolData.new ('interface_native_file_dialog', 'db_settings')
 var interface_multi_windows: = InputBoolData.new ('interface_multi_windows', 'db_settings')
 var interface_window: = InputDictionaryData.new ('interface_window', 'db_settings')

 var theme_select: = InputSelectData.new ('theme_select', 'db_settings')
 var theme_color_primary: = InputColorData.new ('theme_color_primary', 'db_settings')
 var theme_color_warning: = InputColorData.new ('theme_color_warning', 'db_settings')
 var theme_color_danger: = InputColorData.new ('theme_color_danger', 'db_settings')
 var theme_color_text: = InputColorData.new ('theme_color_text', 'db_settings')

 var theme_color_lighter: = InputColorData.new ('theme_color_lighter', 'db_settings')
 var theme_color_light: = InputColorData.new ('theme_color_light', 'db_settings')
 var theme_color_normal: = InputColorData.new ('theme_color_normal', 'db_settings')

 var theme_color_dark: = InputColorData.new ('theme_color_dark', 'db_settings')
 var theme_color_darker: = InputColorData.new ('theme_color_darker', 'db_settings')
 var theme_color_darkest: = InputColorData.new ('theme_color_darkest', 'db_settings')

 var theme_tree_vseparation: = InputNumberData.new ('theme_tree_vseparation', 'db_settings')

 var interface_input_autodecimal: = InputBoolData.new ('interface_input_autodecimal', 'db_settings')
 var interface_input_maxdecimal: = InputNumberData.new ('interface_input_maxdecimal', 'db_settings')
 var interface_input_per_axis_reset_button: = InputBoolData.new ('interface_input_per_axis_reset_button', 'db_settings')
 var interface_input_per_axis_animation_button: = InputBoolData.new ('interface_input_per_axis_animation_button', 'db_settings')



 var keybinding_new: = InputKeybindingData.new ('keybinding_new', 'db_settings')
 var keybinding_open: = InputKeybindingData.new ('keybinding_open', 'db_settings')
 var keybinding_open_spritesheet: = InputKeybindingData.new ('keybinding_open_spritesheet', 'db_settings')
 var keybinding_paste: = InputKeybindingData.new ('keybinding_paste', 'db_settings')
 var keybinding_quit: = InputKeybindingData.new ('keybinding_quit', 'db_settings')

 var keybinding_save: = InputKeybindingData.new ('keybinding_save', 'db_settings')
 var keybinding_save_as: = InputKeybindingData.new ('keybinding_save_as', 'db_settings')
 var keybinding_export: = InputKeybindingData.new ('keybinding_export', 'db_settings')
 var keybinding_resize_canvas: = InputKeybindingData.new ('keybinding_resize_canvas', 'db_settings')
 var keybinding_undo: = InputKeybindingData.new ('keybinding_undo', 'db_settings')
 var keybinding_redo: = InputKeybindingData.new ('keybinding_redo', 'db_settings')
 var keybinding_close: = InputKeybindingData.new ('keybinding_close', 'db_settings')

 var keybinding_shader_open: = InputKeybindingData.new ('keybinding_shader_open', 'db_settings')
 var keybinding_shader_save: = InputKeybindingData.new ('keybinding_shader_save', 'db_settings')
 var keybinding_shader_save_as: = InputKeybindingData.new ('keybinding_shader_save_as', 'db_settings')

 var keybinding_tool_mouse: = InputKeybindingData.new ('keybinding_tool_mouse', 'db_settings')
 var keybinding_tool_mouse_hold: = InputKeybindingData.new ('keybinding_tool_mouse_hold', 'db_settings')
 var keybinding_tool_hand: = InputKeybindingData.new ('keybinding_tool_hand', 'db_settings')
 var keybinding_tool_hand_hold: = InputKeybindingData.new ('keybinding_tool_hand_hold', 'db_settings')

 var keybinding_tool_parent: = InputKeybindingData.new ('keybinding_tool_parent', 'db_settings')
 var keybinding_tool_parent_hold: = InputKeybindingData.new ('keybinding_tool_parent_hold', 'db_settings')
 var keybinding_tool_shape: = InputKeybindingData.new ('keybinding_tool_shape', 'db_settings')
 var keybinding_tool_shape_hold: = InputKeybindingData.new ('keybinding_tool_shape_hold', 'db_settings')
 var keybinding_tool_bezier: = InputKeybindingData.new ('keybinding_tool_bezier', 'db_settings')
 var keybinding_tool_bezier_hold: = InputKeybindingData.new ('keybinding_tool_bezier_hold', 'db_settings')
 var keybinding_tool_line: = InputKeybindingData.new ('keybinding_tool_line', 'db_settings')
 var keybinding_tool_line_hold: = InputKeybindingData.new ('keybinding_tool_line_hold', 'db_settings')
 var keybinding_tool_shape3d: = InputKeybindingData.new ('keybinding_tool_shape3d', 'db_settings')
 var keybinding_tool_shape3d_hold: = InputKeybindingData.new ('keybinding_tool_shape3d_hold', 'db_settings')
 var keybinding_tool_container3d: = InputKeybindingData.new ('keybinding_tool_container3d', 'db_settings')
 var keybinding_tool_container3d_hold: = InputKeybindingData.new ('keybinding_tool_container3d_hold', 'db_settings')
 var keybinding_tool_text: = InputKeybindingData.new ('keybinding_tool_text', 'db_settings')
 var keybinding_tool_text_hold: = InputKeybindingData.new ('keybinding_tool_text_hold', 'db_settings')
 var keybinding_tool_bone: = InputKeybindingData.new ('keybinding_tool_bone', 'db_settings')
 var keybinding_tool_bone_hold: = InputKeybindingData.new ('keybinding_tool_bone_hold', 'db_settings')
 var keybinding_tool_transform: = InputKeybindingData.new ('keybinding_tool_transform', 'db_settings')
 var keybinding_tool_transform_hold: = InputKeybindingData.new ('keybinding_tool_transform_hold', 'db_settings')
 var keybinding_tool_deform: = InputKeybindingData.new ('keybinding_tool_deform', 'db_settings')
 var keybinding_tool_deform_hold: = InputKeybindingData.new ('keybinding_tool_deform_hold', 'db_settings')
 var keybinding_tool_draw: = InputKeybindingData.new ('keybinding_tool_draw', 'db_settings')
 var keybinding_tool_draw_hold: = InputKeybindingData.new ('keybinding_tool_draw_hold', 'db_settings')

 var keybinding_transform_lock: = InputKeybindingData.new ('keybinding_transform_lock', 'db_settings')
 var keybinding_transform_lock3d: = InputKeybindingData.new ('keybinding_transform_lock3d', 'db_settings')
 var keybinding_transform_hide_pivot: = InputKeybindingData.new ('keybinding_transform_hide_pivot', 'db_settings')
 var keybinding_transform_center: = InputKeybindingData.new ('keybinding_transform_center', 'db_settings')


 var keybinding_bone_lock_rotation: = InputKeybindingData.new ('keybinding_bone_lock_rotation', 'db_settings')

 var keybinding_subtools_center_selection: = InputKeybindingData.new ('keybinding_subtools_center_selection', 'db_settings')

 var keybinding_camera_viewmode: = InputKeybindingData.new ('keybinding_camera_viewmode', 'db_settings')
 var keybinding_camera_topview: = InputKeybindingData.new ('keybinding_camera_topview', 'db_settings')
 var keybinding_camera_bottomview: = InputKeybindingData.new ('keybinding_camera_bottomview', 'db_settings')
 var keybinding_camera_leftview: = InputKeybindingData.new ('keybinding_camera_leftview', 'db_settings')
 var keybinding_camera_rightview: = InputKeybindingData.new ('keybinding_camera_rightview', 'db_settings')
 var keybinding_camera_frontview: = InputKeybindingData.new ('keybinding_camera_frontview', 'db_settings')
 var keybinding_camera_backview: = InputKeybindingData.new ('keybinding_camera_backview', 'db_settings')

 var keybinding_camera_rotateleft: = InputKeybindingData.new ('keybinding_camera_rotateleft', 'db_settings')
 var keybinding_camera_rotateright: = InputKeybindingData.new ('keybinding_camera_rotateright', 'db_settings')
 var keybinding_camera_rotatetop: = InputKeybindingData.new ('keybinding_camera_rotatetop', 'db_settings')
 var keybinding_camera_rotatebottom: = InputKeybindingData.new ('keybinding_camera_rotatebottom', 'db_settings')

 var keybinding_camera_preset1: = InputKeybindingData.new ('keybinding_camera_preset1', 'db_settings')
 var keybinding_camera_preset2: = InputKeybindingData.new ('keybinding_camera_preset2', 'db_settings')
 var keybinding_camera_preset3: = InputKeybindingData.new ('keybinding_camera_preset3', 'db_settings')

 var keybinding_draw_selection: = InputKeybindingData.new ('keybinding_draw_selection', 'db_settings')
 var keybinding_draw_selection_hold: = InputKeybindingData.new ('keybinding_draw_selection_hold', 'db_settings')
 var keybinding_draw_selection_add: = InputKeybindingData.new ('keybinding_draw_selection_add', 'db_settings')
 var keybinding_draw_selection_substract: = InputKeybindingData.new ('keybinding_draw_selection_substract', 'db_settings')
 var keybinding_draw_selection_intersect: = InputKeybindingData.new ('keybinding_draw_selection_intersect', 'db_settings')
 var keybinding_draw_select_all: = InputKeybindingData.new ('keybinding_draw_select_all', 'db_settings')
 var keybinding_draw_select_used: = InputKeybindingData.new ('keybinding_draw_select_used', 'db_settings')
 var keybinding_draw_deselect: = InputKeybindingData.new ('keybinding_draw_deselect', 'db_settings')
 var keybinding_draw_inverse: = InputKeybindingData.new ('keybinding_draw_inverse', 'db_settings')
 var keybinding_draw_lasso: = InputKeybindingData.new ('keybinding_draw_lasso', 'db_settings')
 var keybinding_draw_lasso_hold: = InputKeybindingData.new ('keybinding_draw_lasso_hold', 'db_settings')
 var keybinding_draw_magic_wand: = InputKeybindingData.new ('keybinding_draw_magic_wand', 'db_settings')
 var keybinding_draw_magic_wand_hold: = InputKeybindingData.new ('keybinding_draw_magic_wand_hold', 'db_settings')
 var keybinding_draw_pencil: = InputKeybindingData.new ('keybinding_draw_pencil', 'db_settings')
 var keybinding_draw_brush_increment_size: = InputKeybindingData.new ('keybinding_draw_brush_increment_size', 'db_settings')
 var keybinding_draw_brush_decrement_size: = InputKeybindingData.new ('keybinding_draw_brush_decrement_size', 'db_settings')
 var keybinding_draw_brush_mouse_wheel_change_size: = InputKeybindingData.new ('keybinding_draw_brush_mouse_wheel_change_size', 'db_settings')
 var keybinding_draw_pencil_hold: = InputKeybindingData.new ('keybinding_draw_pencil_hold', 'db_settings')
 var keybinding_draw_eraser: = InputKeybindingData.new ('keybinding_draw_eraser', 'db_settings')
 var keybinding_draw_eraser_hold: = InputKeybindingData.new ('keybinding_draw_eraser_hold', 'db_settings')
 var keybinding_draw_bucket: = InputKeybindingData.new ('keybinding_draw_bucket', 'db_settings')
 var keybinding_draw_bucket_hold: = InputKeybindingData.new ('keybinding_draw_bucket_hold', 'db_settings')
 var keybinding_draw_color_picker: = InputKeybindingData.new ('keybinding_draw_color_picker', 'db_settings')
 var keybinding_draw_color_picker_hold: = InputKeybindingData.new ('keybinding_draw_color_picker_hold', 'db_settings')
 var keybinding_draw_crop: = InputKeybindingData.new ('keybinding_draw_crop', 'db_settings')
 var keybinding_draw_crop_hold: = InputKeybindingData.new ('keybinding_draw_crop_hold', 'db_settings')
 var keybinding_draw_crop_reset: = InputKeybindingData.new ('keybinding_draw_crop_reset', 'db_settings')
 var keybinding_draw_crop_auto: = InputKeybindingData.new ('keybinding_draw_crop_auto', 'db_settings')

 var keybinding_editor_deselect_all: = InputKeybindingData.new ('keybinding_editor_deselect_all', 'db_settings')
 var keybinding_editor_rest_pose: = InputKeybindingData.new ('keybinding_editor_rest_pose', 'db_settings')
 var keybinding_editor_zoomin: = InputKeybindingData.new ('keybinding_editor_zoomin', 'db_settings')
 var keybinding_editor_zoomout: = InputKeybindingData.new ('keybinding_editor_zoomout', 'db_settings')


 var keybinding_object_add: = InputKeybindingData.new ('keybinding_object_add', 'db_settings')
 var keybinding_object_move: = InputKeybindingData.new ('keybinding_object_move', 'db_settings')
 var keybinding_object_rename: = InputKeybindingData.new ('keybinding_object_rename', 'db_settings')
 var keybinding_object_duplicate: = InputKeybindingData.new ('keybinding_object_duplicate', 'db_settings')
 var keybinding_object_cut: = InputKeybindingData.new ('keybinding_object_cut', 'db_settings')
 var keybinding_object_copy: = InputKeybindingData.new ('keybinding_object_copy', 'db_settings')
 var keybinding_object_paste: = InputKeybindingData.new ('keybinding_object_paste', 'db_settings')
 var keybinding_object_delete: = InputKeybindingData.new ('keybinding_object_delete', 'db_settings')
 var keybinding_select_all: = InputKeybindingData.new ('keybinding_select_all', 'db_settings')


 var keybinding_tool_pipette: = InputKeybindingData.new ('keybinding_tool_pipette', 'db_settings')
 var keybinding_color_add: = InputKeybindingData.new ('keybinding_color_add', 'db_settings')
 var keybinding_color_copy: = InputKeybindingData.new ('keybinding_color_copy', 'db_settings')
 var keybinding_color_paste: = InputKeybindingData.new ('keybinding_color_paste', 'db_settings')
 var keybinding_color_delete: = InputKeybindingData.new ('keybinding_color_delete', 'db_settings')

 var keybinding_input_integer: = InputKeybindingData.new ('keybinding_input_integer', 'db_settings')


 var keybinding_animation_play: = InputKeybindingData.new ('keybinding_animation_play', 'db_settings')
 var keybinding_animation_rewind: = InputKeybindingData.new ('keybinding_animation_rewind', 'db_settings')
 var keybinding_animation_previous_key: = InputKeybindingData.new ('keybinding_animation_previous_key', 'db_settings')
 var keybinding_animation_next_key: = InputKeybindingData.new ('keybinding_animation_next_key', 'db_settings')
 var keybinding_animation_track_cut: = InputKeybindingData.new ('keybinding_animation_track_cut', 'db_settings')
 var keybinding_animation_track_copy: = InputKeybindingData.new ('keybinding_animation_track_copy', 'db_settings')
 var keybinding_animation_track_paste: = InputKeybindingData.new ('keybinding_animation_track_paste', 'db_settings')
 var keybinding_animation_track_delete: = InputKeybindingData.new ('keybinding_animation_track_delete', 'db_settings')
 var keybinding_animation_key_add: = InputKeybindingData.new ('keybinding_animation_key_add', 'db_settings')
 var keybinding_animation_key_add_dclick: = InputBoolData.new ('keybinding_animation_key_add_dclick', 'db_settings')
 var keybinding_animation_key_duplicate: = InputKeybindingData.new ('keybinding_animation_key_duplicate', 'db_settings')
 var keybinding_animation_key_delete: = InputKeybindingData.new ('keybinding_animation_key_delete', 'db_settings')
 var keybinding_animation_rescale_graph: = InputKeybindingData.new ('keybinding_animation_rescale_graph', 'db_settings')



 var layout_from_project: = InputBoolData.new ('layout_from_project', 'db_settings')
 var layout_vsplit_left: = InputNumberData.new ('layout_vsplit_left', 'db_settings')
 var layout_vsplit_middle: = InputNumberData.new ('layout_vsplit_middle', 'db_settings')
 var layout_hsplit_left: = InputNumberData.new ('layout_hsplit_left', 'db_settings')
 var layout_hsplit_right: = InputNumberData.new ('layout_hsplit_right', 'db_settings')
 var layout_vsplit_right: = InputNumberData.new ('layout_vsplit_right', 'db_settings')
 var layout_panels: = InputDictionaryData.new ('layout_panels', 'db_settings')

 var view_select: = InputSelectData.new ('view_select', 'db_settings')
 var view_color_theme: = InputBoolData.new ('view_color_theme', 'db_settings')
 var view_background_color: = InputColorData.new ('view_background_color', 'db_settings')

 var canvas_checker_enable: = InputBoolData.new ('canvas_checker_enable', 'db_settings')
 var canvas_checker_fit_zoom: = InputBoolData.new ('canvas_checker_fit_zoom', 'db_settings')
 var canvas_checker_size: = InputVec2Data.new ('canvas_checker_size', 'db_settings')
 var canvas_colors_theme: = InputBoolData.new ('canvas_colors_theme', 'db_settings')
 var canvas_primary_color: = InputColorData.new ('canvas_primary_color', 'db_settings')
 var canvas_secondary_color: = InputColorData.new ('canvas_secondary_color', 'db_settings')


 var view_enable_axes: = InputBoolData.new ('view_enable_axes', 'db_settings')
 var view_axes_color_theme: = InputBoolData.new ('view_axes_color_theme', 'db_settings')
 var view_xaxis_color: = InputColorData.new ('view_xaxis_color', 'db_settings')
 var view_yaxis_color: = InputColorData.new ('view_yaxis_color', 'db_settings')
 var view_zaxis_color: = InputColorData.new ('view_zaxis_color', 'db_settings')

 var view_enable_grid: = InputBoolData.new ('view_enable_grid', 'db_settings')
 var view_grid_size: = InputVec2Data.new ('view_grid_size', 'db_settings')
 var view_grid_color_theme: = InputBoolData.new ('view_grid_color_theme', 'db_settings')
 var view_grid_color: = InputColorData.new ('view_grid_color', 'db_settings')

 var view_snap: = InputBoolData.new ('view_snap', 'db_settings')
 var view_snap_grid: = InputBoolData.new ('view_snap_grid', 'db_settings')
 var view_snap_axes: = InputBoolData.new ('view_snap_axes', 'db_settings')

 var view_show_canvas: = InputBoolData.new ('view_show_canvas', 'db_settings')
 var view_show_bones: = InputBoolData.new ('view_show_bones', 'db_settings')
 var view_show_visual2d: = InputBoolData.new ('view_show_visual2d', 'db_settings')
 var view_show_visual3d: = InputBoolData.new ('view_show_visual3d', 'db_settings')
 var view_show_others: = InputBoolData.new ('view_show_others', 'db_settings')

 var view_select_canvas: = InputBoolData.new ('view_select_canvas', 'db_settings')
 var view_select_bones: = InputBoolData.new ('view_select_bones', 'db_settings')
 var view_select_visual2d: = InputBoolData.new ('view_select_visual2d', 'db_settings')
 var view_select_visual3d: = InputBoolData.new ('view_select_visual3d', 'db_settings')
 var view_select_others: = InputBoolData.new ('view_select_others', 'db_settings')

 view_collapse_show_and_select: = InputBoolData.new ('view_collapse_show_and_select', 'db_settings')

 project_3d_meter_scale: = InputNumberData.new ('project_3d_meter_scale', 'db_settings')

 project_zorder_low_z_first: = InputBoolData.new ('project_zorder_low_z_first', 'db_settings')
 project_zorder_mode: = InputSelectData.new ('project_zorder_mode', 'db_settings')
 project_zorder_autoincrement: = InputNumberData.new ('project_zorder_autoincrement', 'db_settings')
 project_zorder_arrows_behavior: = InputSelectData.new ('project_zorder_arrows_behavior', 'db_settings')
 project_zorder_arrows_increment: = InputNumberData.new ('project_zorder_arrows_increment', 'db_settings')


 var canvas_size: = InputVec2Data.new ('canvas_size', 'db_settings')
 var canvas_max_size: = InputVec2Data.new ('canvas_max_size', 'db_settings')
 var canvas_fit_children: = InputBoolData.new ('canvas_fit_children', 'db_settings')
 var canvas_pivot: = InputSelectData.new ('canvas_pivot', 'db_settings')
 var canvas_custom_origin: = InputVec2Data.new ('canvas_custom_origin', 'db_settings')
 var canvas_halign: = InputSelectData.new ('canvas_halign', 'db_settings')
 var canvas_valign: = InputSelectData.new ('canvas_valign', 'db_settings')

 var layer_default_type: = InputSelectData.new ('layer_default_type', 'db_settings')
 var layer_render_msaa: = InputSelectData.new ('layer_render_msaa', 'db_settings')
 var layer_camera_projection: = InputSelectData.new ('layer_camera_projection', 'db_settings')
 var layer_camera_fov: = InputNumberData.new ('layer_camera_fov', 'db_settings')
 var layer_camera_rotation3d: = InputVec3Data.new ('layer_camera_rotation3d', 'db_settings')

 var layer2d_ambient_color: = InputColorData.new ('layer2d_ambient_color', 'db_settings')

 var layer_ambient_color: = InputColorData.new ('layer_ambient_color', 'db_settings')
 var layer_ambient_intensity: = InputNumberData.new ('layer_ambient_intensity', 'db_settings')

 var layer_environment_light: = InputBoolData.new ('layer_environment_light', 'db_settings')
 var layer_environment_light_color: = InputColorData.new ('layer_environment_light_color', 'db_settings')
 var layer_environment_light_intensity: = InputNumberData.new ('layer_environment_light_intensity', 'db_settings')
 var layer_environment_light_rotation: = InputVec3Data.new ('layer_environment_light_rotation', 'db_settings')

 var layer_buffer_depth_auto: = InputBoolData.new ('layer_buffer_depth_auto', 'db_settings')
 var layer_buffer_depth_min: = InputNumberData.new ('layer_buffer_depth_min', 'db_settings')
 var layer_buffer_depth_max: = InputNumberData.new ('layer_buffer_depth_max', 'db_settings')

 var animation_name: = InputTextData.new ('animation_name', 'db_settings')
 var animation_unit: = InputSelectData.new ('animation_unit', 'db_settings')
 var animation_length: = InputNumberData.new ('animation_length', 'db_settings')
 var animation_loop: = InputBoolData.new ('animation_loop', 'db_settings')
 var animation_fps: = InputNumberData.new ('animation_fps', 'db_settings')
 var animation_snap: = InputBoolData.new ('animation_snap', 'db_settings')
 var animation_snap_mode: = InputSelectData.new ('animation_snap_mode', 'db_settings')
 var animation_step: = InputNumberData.new ('animation_step', 'db_settings')
 var animation_step_frame: = InputNumberData.new ('animation_step_frame', 'db_settings')
 var animation_value_step: = InputNumberData.new ('animation_value_step', 'db_settings')
 var animation_only_selected: = InputBoolData.new ('animation_only_selected', 'db_settings')
 var animation_track_auto_create: = InputSelectData.new ('animation_track_auto_create', 'db_settings')
 var animation_track_wrap: = InputBoolData.new ('animation_track_wrap', 'db_settings')
 var animation_track_rotation_modulo: = InputNumberData.new ('animation_track_rotation_modulo', 'db_settings')
 var animation_track_rotation_modulo_3d: = InputNumberData.new ('animation_track_rotation_modulo_3d', 'db_settings')
 var animation_track_step_position: = InputNumberData.new ('animation_track_step_position', 'db_settings')
 var animation_track_step_rotation: = InputNumberData.new ('animation_track_step_rotation', 'db_settings')
 var animation_track_step_scale: = InputNumberData.new ('animation_track_step_scale', 'db_settings')
 var animation_track_step_position_3d: = InputNumberData.new ('animation_track_step_position_3d', 'db_settings')
 var animation_track_step_rotation_3d: = InputNumberData.new ('animation_track_step_rotation_3d', 'db_settings')
 var animation_track_step_scale_3d: = InputNumberData.new ('animation_track_step_scale_3d', 'db_settings')
 var animation_key_advanced_selection: = InputBoolData.new ('animation_key_advanced_selection', 'db_settings')
 var animation_auto_add_key: = InputBoolData.new ('animation_auto_add_key', 'db_settings')
 var animation_auto_add_key_replace_only: = InputBoolData.new ('animation_auto_add_key_replace_only', 'db_settings')
 var animation_auto_add_key_track_creation: = InputBoolData.new ('animation_auto_add_key_track_creation', 'db_settings')
 var animation_auto_add_key_non_empty_track_only: = InputBoolData.new ('animation_auto_add_key_non_empty_track_only', 'db_settings')
 var animation_key_transition: = InputSelectData.new ('animation_key_transition', 'db_settings')
 var animation_key_easing: = InputSelectData.new ('animation_key_easing', 'db_settings')
 var animation_key_handle_mode: = InputSelectData.new ('animation_key_handle_mode', 'db_settings')
 var animation_key_in: = InputVec2Data.new ('animation_key_in', 'db_settings')
 var animation_key_out: = InputVec2Data.new ('animation_key_out', 'db_settings')

 var export_output_folder_mode: = InputSelectData.new ('export_output_folder_mode', 'db_settings')
 var export_output_folder: = InputPathData.new ('export_output_folder', 'db_settings')


 var resource_auto_reload: = InputBoolData.new ('resource_auto_reload', 'db_settings')
 var resource_saving_mode: = InputSelectData.new ('resource_saving_mode', 'db_settings')

 var image_max_size: = InputNumberData.new ('image_max_size', 'db_settings')
 var image_fit_canvas: = InputBoolData.new ('image_fit_canvas', 'db_settings')

 var image_detect_pa: = InputBoolData.new ('image_detect_pa', 'db_settings')
 var image_pa_max_colors: = InputNumberData.new ('image_pa_max_colors', 'db_settings')
 var image_pa_max_size: = InputNumberData.new ('image_pa_max_size', 'db_settings')
 var image_pa_default_pixel_scaling: = InputSelectData.new ('image_pa_default_pixel_scaling', 'db_settings')


 var aimage_add_anim_ask: = InputBoolData.new ('aimage_add_anim_ask', 'db_settings')
 var aimage_add_anim: = InputSelectData.new ('aimage_add_anim', 'db_settings')
 var aimage_update_length: = InputSelectData.new ('aimage_update_length', 'db_settings')
 var aimage_update_fps: = InputSelectData.new ('aimage_update_fps', 'db_settings')

 var aseprite_import_type: = InputSelectData.new ('aseprite_import_type', 'db_settings')
 var aseprite_import_mode: = InputSelectData.new ('aseprite_import_mode', 'db_settings')

 var scene3d_blender_location: = InputPathData.new ('scene3d_blender_location', 'db_settings')
 var scene3d_fbx2gltf_location: = InputPathData.new ('scene3d_fbx2gltf_location', 'db_settings')
 var scene3d_create_anim: = InputBoolData.new ('scene3d_create_anim', 'db_settings')

 var draw_main_color: = InputColorData.new ('draw_main_color', 'db_settings')
 var draw_secondary_color: = InputColorData.new ('draw_secondary_color', 'db_settings')
 var draw_secondary_tool: = InputSelectData.new ('draw_secondary_tool', 'db_settings')

 var draw_selection_mode: = InputSelectData.new ('draw_selection_mode', 'db_settings')
 var draw_selection_shape: = InputSelectData.new ('draw_selection_shape', 'db_settings')
 var draw_selection_rotation_mode: = InputSelectData.new ('draw_selection_rotation_mode', 'db_settings')

 var draw_magic_wand_tolerancy: = InputNumberData.new ('draw_magic_wand_tolerancy', 'db_settings')

 var draw_pencil_shape: = InputSelectData.new ('draw_pencil_shape', 'db_settings')
 var draw_pencil_size: = InputNumberData.new ('draw_pencil_size', 'db_settings')
 var draw_pencil_pixel_perfect: = InputBoolData.new ('draw_pencil_pixel_perfect', 'db_settings')

 var draw_eraser_shape: = InputSelectData.new ('draw_eraser_shape', 'db_settings')
 var draw_eraser_size: = InputNumberData.new ('draw_eraser_size', 'db_settings')
 var draw_eraser_opacity: = InputNumberData.new ('draw_eraser_opacity', 'db_settings')
 var draw_eraser_pixel_perfect: = InputBoolData.new ('draw_eraser_pixel_perfect', 'db_settings')

 var draw_color_picker_pick: = InputSelectData.new ('draw_color_picker_pick', 'db_settings')
 var draw_color_picker_on: = InputSelectData.new ('draw_color_picker_on', 'db_settings')

 var draw_bucket_tolerancy: = InputNumberData.new ('draw_bucket_tolerancy', 'db_settings')

 var draw_force_visibility: = InputBoolData.new ('draw_force_visibility', 'db_settings')

 var mesh_bones_area_enabled: = InputBoolData.new ('mesh_bones_area_enabled', 'db_settings')
 var mesh_bones_max_enabled: = InputBoolData.new ('mesh_bones_max_enabled', 'db_settings')
 var mesh_bones_max_number: = InputNumberData.new ('mesh_bones_max_number', 'db_settings')

 var bezier_handle_constraint: = InputSelectData.new ('bezier_handle_constraint', 'db_settings')
 var mesh_smooth_enabled: = InputBoolData.new ('mesh_smooth_enabled', 'db_settings')
 var mesh_smooth_size: = InputNumberData.new ('mesh_smooth_size', 'db_settings')
 var mesh_smooth_transition: = InputSelectData.new ('mesh_smooth_transition', 'db_settings')
 var mesh_smooth_easing: = InputSelectData.new ('mesh_smooth_easing', 'db_settings')

 var tooltip_delay: = 0.4

 medium_panels: = [preload ('res://editor-theme/panel/panel_normal.tres'), preload ('res://editor-theme/panel/panel_normal_container_round.stylebox'), preload ('res://editor-theme/dragndrop/panel.stylebox')]
 dark_panels: = [preload ('res://editor-theme/panel/panel_dark.tres'), preload ('res://editor-theme/panel/panel_dark_round.tres'), preload ('res://editor-theme/panel/panel_dark_round_no_margin.stylebox')]

 set_project_zorder_mode (value):
 .visible = value == 1
 .visible = value == 1
 .resync ()

 set_project_zorder_arrows_behavior (value):
 .visible = value == 1

 set_canvas_pivot (value):
 .visible = ! value is Vector2

 set_animation_key_transition (value):
 .visible = value != -1
 .visible = value == -1
 .visible = value == -1

 set_animation_key_handle_mode (value):
 is_frame: bool = animation_unit.get_value () == DbAnimation.Unit.FRAME
 handle_mode: int = value
 handle_normalized: bool = handle_mode == 2
 .with_slider = handle_normalized
 .with_slider = handle_normalized
 handle_normalized:
  key_handle in [animation_key_in, animation_key_out]:
   .set_suffix ('%')
   .hud_step = 1.0
   .min_values = - Vector2.ONE
   .max_values = Vector2.ONE
 :
  key_handle in [animation_key_in, animation_key_out]:
   .set_suffix_x ('Frame' if is_frame else 's')
   .hud_steps.x = 1.0 if is_frame else 0.0
   .hud_steps.y = 0
   .min_values.x = 0
   .max_values.x = animation_length.get_value ()
   .set_suffix_y ('')
   .min_values.y = 0
   .max_values.y = 1

 set_animation_length (value):
 ()

 set_animation_fps (value):
 ()

 set_animation_unit (value):
 ()

 set_export_output_folder_mode (value):
 .visible = value == 1

 set_animation_snap (value: bool):
 .visible = value
 .resync ()

 set_animation_snap_mode (value: int):
 .visible = value == 1 and animation_unit.get_value () == DbAnimation.Unit.SECOND
 .visible = value == 1 and animation_unit.get_value () == DbAnimation.Unit.FRAME
 .visible = value == 1

 _update_animation_length_hud ():
 .resync ()
 is_frame: bool = animation_unit.get_value () == DbAnimation.Unit.FRAME
 .hud_step = 1.0 if is_frame else 0.0
 .hud_value_factor = animation_fps.get_value () if is_frame else 1.0
 .suffix = 'Frames' if is_frame else 's'
 .metadata_updated.emit ()

 set_interface_show_pixelover_version (_value):
 ()

 set_interface_scale_select (value):
 .set_disabled (value == 0)
 .set_default (snapped (Global.get_screen_scale () * 100.0, 100.0))
 ! interface_scale_select.is_importing:
  value == 0:
   ! interface_scale.is_values_equal_approx (interface_scale.default_value, interface_scale.value):
    .set_value (interface_scale.default_value)
   :
    .resync ()
  :
   .resync ()

 set_interface_scale (value):
 interface_scale.is_editing or interface_scale.is_importing:
  
 ().min_size = Vector2 (1024, 576)
 window in [get_window ()] + Global.get_dialogs ():
  window is SettingsDialog:
   .min_size = Vector2 (400, 450)
  window is Window:
   (window)
 .init_cursors ()
 ()

 set_interface_multi_windows (value):
 ().gui_embed_subwindows = ! value
 .toggle_alert = get_viewport ().gui_embed_subwindows == interface_multi_windows.get_value ()


 save_window_state (window: Window):
 window == None or loading:
  
 maximized: bool = window.mode == Window.MODE_MAXIMIZED
 state: Dictionary = interface_window.get_value ().duplicate ()
 ! maximized and window.mode == Window.MODE_WINDOWED:
  ['rect'] = [window.position.x, window.position.y, window.size.x, window.size.y]
 ['maximized'] = maximized
 ['screen'] = window.current_screen
 .set_value (state)

 apply_window_state (window: Window):
 window == None:
  
 state: Dictionary = interface_window.get_value ()
 state.is_empty ():
  
 screen: int = int (state.get ('screen', -1))

 screen >= 0 and screen < DisplayServer.get_screen_count ():
  .current_screen = screen
 rect: Array = state.get ('rect', [])
 rect.size () == 4:
  .position = Vector2i (int (rect [0]), int (rect [1]))
  .size = Vector2i (maxi (int (rect [2]), window.min_size.x), maxi (int (rect [3]), window.min_size.y))
 bool (state.get ('maximized', False)):
  .mode = Window.MODE_MAXIMIZED

 sync_scale_to_window (window: Window, is_new_window: = False):
 scale: float = interface_scale.get_value ()
 old_size: Vector2i = window.get_size ()
 .min_size = window.min_size * scale / 100.0
 .min_size.x = min (DisplayServer.screen_get_size ().x, window.min_size.x)
 .min_size.y = min (DisplayServer.screen_get_size ().y, window.min_size.y)

 .content_scale_factor = scale / 100.0
 window.mode != Window.MODE_MAXIMIZED:
  new_size: Vector2i = old_size
  pos: Vector2i = window.position
  is_new_window:
   = new_size * scale / 100.0
   .x = min (DisplayServer.screen_get_size ().x, new_size.x)
   .y = min (DisplayServer.screen_get_size ().y, new_size.y)
  :
   .x = max (window.min_size.x, new_size.x)
   .y = max (window.min_size.y, new_size.y)
  new_size != window.get_size ():
   .set_size (new_size)
  new_position: Vector2i = pos + (old_size - window.get_size ()) / 2
  .position = new_position

 set_theme_select (value: int):
 value:
  .blue:
   .set_default_value (Color ('#262b44'))
   .set_default_value (Color ('#1a1c2c'))
   .set_default_value (Color ('#202338'))
   .set_default_value (Color ('#333c57'))
   .set_default_value (Color ('#485673'))
   .set_default_value (Color ('#5a6988'))

   .set_default_value (Color ('#ccced3'))
   .set_default_value (Color ('#41a6f6'))
   .set_default_value (Color ('#ffcb6b'))

  .dark:
   .set_default_value (Color ('#1e2023'))
   .set_default_value (Color ('#222428'))
   .set_default_value (Color ('#2d2f34'))
   .set_default_value (Color ('#36383e'))
   .set_default_value (Color ('#42444b'))
   .set_default_value (Color ('#54565e'))

   .set_default_value (Color ('#e7e7e7'))
   .set_default_value (Color ('#428cff'))
   .set_default_value (Color ('#ffd866'))

  .light:
   .set_default_value (Color ('#bac3d9'))
   .set_default_value (Color ('#cad0e7'))
   .set_default_value (Color ('#d1d9ed'))
   .set_default_value (Color ('#ebeffa'))
   .set_default_value (Color ('#fafbff'))
   .set_default_value (Color ('#fefeff'))

   .set_default_value (Color ('#54565e'))
   .set_default_value (Color ('#428cff'))
   .set_default_value (Color ('#f5c542'))



 set_theme_color_warning (value: Color):
 ! _can_update_theme ():
  False
 ()

 set_theme_color_danger (value: Color):
 ! _can_update_theme ():
  False
 ()

 set_theme_color_darkest (value: Color):

 ! _can_update_theme ():
  False
 theme = preload ('res://editor-theme/main_theme.tres')
 panel = preload ('res://editor-theme/tab/panel_main.tres')
 .bg_color = value
 = preload ('res://editor-theme/tab/tab_selected_main.tres')
 .bg_color = value
 .get ('VScrollBar/styles/scroll').bg_color = value
 .get ('VScrollBar/styles/scroll').bg_color.a = 0.5
 .get ('HScrollBar/styles/scroll').bg_color = value
 .get ('HScrollBar/styles/scroll').bg_color.a = 0.5
 .get ('HSlider/styles/slider').border_color = value
 = preload ('res://editor-theme/button/normal.tres')
 .border_color = value
 = preload ('res://editor-theme/button/hover.tres')
 .border_color = value
 = preload ('res://editor-theme/button/dark_normal.tres')
 .border_color = value
 = preload ('res://editor-theme/button/dark_hover.tres')
 .border_color = value
 = preload ('res://editor-theme/panel/panel_darkest_round_semi_transparent.tres')
 .bg_color = value
 .bg_color.a = 0.5
 = preload ('res://editor-theme/button/darkest_round_semi_transparent.tres')
 .bg_color = value
 .bg_color.a = 0.5
 = preload ('res://editor-theme/panel/darkest.tres')
 .bg_color = value
 = preload ('res://editor-theme/panel/panel_darkest_round.tres')
 .bg_color = value
 ()

 set_theme_color_normal (value: Color):

 ! _can_update_theme ():
  False
 theme = preload ('res://editor-theme/main_theme.tres')

 .set_default_clear_color (value)

 panel in medium_panels:
  .bg_color = value

 panel = preload ('res://editor-theme/window/embedded_border_stylebox.tres')
 .bg_color = value
 .border_color = value

 = preload ('res://editor-theme/button/normal.tres')
 .bg_color = value
 .bg_color.v += 0.05
 = preload ('res://editor-theme/button/hover.tres')
 .bg_color = value
 .bg_color.v += 0.1

 = preload ('res://editor-theme/button/dark_pressed.stylebox')
 .bg_color = value
 ()

 set_theme_color_light (value: Color):

 ! _can_update_theme ():
  False
 valpha = value
 .a = 0.5
 theme = preload ('res://editor-theme/main_theme.tres')
 .get ('PopupMenu/styles/panel').bg_color = value
 .get ('MenuButtonNav/styles/pressed').bg_color = value

 panel = preload ('res://editor-theme/panel/panel_light_round.tres')
 .bg_color = value

 = preload ('res://editor-theme/panel/panel_light_round_semi_transparent.tres')
 .bg_color = valpha

 = preload ('res://editor-theme/popup/popup_panel.stylebox')
 .bg_color = value
 = preload ('res://editor-theme/button/pressed.stylebox')
 .bg_color = value
 = preload ('res://editor-theme/button/light_normal.stylebox')
 .bg_color = value
 ()

 set_theme_color_lighter (value: Color):

 ! _can_update_theme ():
  False
 theme = preload ('res://editor-theme/main_theme.tres')
 .get ('PopupMenu/styles/hover').bg_color = value

 .get ('VScrollBar/styles/grabber').bg_color = value

 panel = preload ('res://editor-theme/dragndrop/panel.stylebox')
 .border_color = value
 ()

 set_theme_color_text (value: Color):

 ! _can_update_theme ():
  False
 valpha = value
 .a = 0.25
 vlight = value
 .v += 0.1
 theme = preload ('res://editor-theme/main_theme.tres')
 .set ('LabelMain/colors/font_color', value)

 .set ('Editor/colors/color_text', value)
 .set ('MenuButton/colors/font_pressed_color', vlight)
 .set ('Button/colors/font_color', value)
 .set ('Button/colors/font_hover_color', vlight)
 .set ('Button/colors/font_focus_color', vlight)
 .set ('Button/colors/icon_hover_color', vlight)
 .set ('Button/colors/icon_normal_color', value)

 .set ('Window/colors/title_color', value)
 .set ('FileDialog/colors/file_icon_color', value)

 .set ('TabContainer/colors/font_selected_color', value)
 .set ('TabContainer/colors/font_disabled_color', valpha)
 .set ('TabContainer/colors/font_hovered_color', value)

 .set ('TabBar/colors/font_selected_color', value)
 .set ('TabBar/colors/font_disabled_color', valpha)

 .set ('Tree/colors/font_color', value)
 .set ('Tree/colors/title_button_color', value)
 .set ('Tree/colors/children_hl_line_color', value)
 .set ('Tree/colors/relationship_line_color', valpha)


 .set ('LineEdit/colors/font_color', value)
 .set ('LineEdit/colors/clear_button_color', value)
 .set ('LineEdit/colors/cursor_color', value)
 .set ('LineEdit/colors/font_selected_color', vlight)

 .set ('PopupMenu/colors/font_color', value)
 .set ('PopupMenu/colors/font_accelerator_color', valpha)
 .set ('PopupMenu/colors/font_disabled_color', valpha)
 .set ('PopupMenu/colors/font_hover_color', value)
 .set ('PopupMenu/colors/font_separator_color', value)
 .set ('PopupMenu/colors/icon_color', value)
 .set ('PopupMenu/colors/icon_disabled_color', valpha)
 .set ('PopupMenu/colors/icon_hover_color', value)
 .get ('PopupMenu/styles/separator').color = valpha
 .get ('PopupMenu/styles/labeled_separator_left').color = valpha
 .get ('PopupMenu/styles/labeled_separator_right').color = valpha


 .get ('TooltipPanel/styles/panel').border_color = value
 .set ('TooltipLabel/colors/font_color', value)

 .set ('RichTextLabel/colors/default_color', value)

 .get ('VScrollBar/styles/grabber_highlight').bg_color = value


 .a = 0.75


 .set ('Button/colors/font_disabled_color', value)
 .set ('Button/colors/icon_disabled_color', value)

 .set ('Label/colors/font_color', value)

 .set ('FileDialog/colors/file_disabled_color', value)

 .set ('TabContainer/colors/font_unselected_color', value)
 .set ('TabBar/colors/font_unselected_color', value)

 .set ('LineEdit/colors/font_uneditable_color', value)
 .set ('LineEdit/colors/read_only', value)

 .get ('VScrollBar/styles/grabber_pressed').bg_color = value

 ()


 set_theme_color_primary (value: Color):

 ! _can_update_theme ():
  False
 valpha = value
 .a = 0.5
 theme = preload ('res://editor-theme/main_theme.tres')
 .set ('Tree/colors/drop_position_color', value)
 .set ('Tree/colors/font_selected_color', value)
 .set ('Tree/colors/parent_hl_line_color', value)

 .set ('Button/colors/font_pressed_color', value)
 .set ('Button/colors/font_hover_pressed_color', value)
 .set ('Button/colors/icon_pressed_color', value)
 .set ('Button/colors/icon_hover_pressed_color', value)
 .get ('Button/styles/focus').border_color = value

 .set ('FileDialog/colors/folder_icon_color', value)

 .get ('HSlider/styles/grabber_area').bg_color = value
 .get ('HSlider/styles/grabber_area_highlight').bg_color = value
 .set ('HSlider/colors/grabber_color', value)

 .set ('LineEdit/colors/clear_button_color_pressed', value)
 .set ('LineEdit/colors/selection_color', valpha)

 value_b = value
 .v = value.v * 1.1
 .set ('Tree/colors/font_hovered_selected_color', value)

 panel
 = preload ('res://editor-theme/input/focused.tres')
 .border_color = value
 = preload ('res://editor-theme/tab/tab_selected_v2.tres')
 .border_color = value
 = preload ('res://editor-theme/button/pressed.stylebox')
 .border_color = value
 = preload ('res://editor-theme/button/dark_pressed.stylebox')
 .border_color = value
 = preload ('res://editor-theme/button/primary_normal.stylebox')
 .bg_color = value
 = preload ('res://editor-theme/button/primary_hover.stylebox')
 .bg_color = value_b
 = preload ('res://editor-theme/panel/primary.tres')
 .bg_color = value
 = preload ('res://editor-theme/panel/primary_alpha.tres')
 .bg_color = value
 .bg_color.a /= 2
 ()

 set_theme_color_darker (value: Color):
 ! _can_update_theme ():
  False
 panel = preload ('res://editor-theme/panel/panel_darker_round.tres')
 .bg_color = value
 = preload ('res://editor-theme/panel/panel_normal_container_round.stylebox')
 .border_color = value

 ()

 set_theme_color_dark (value: Color):

 ! _can_update_theme ():
  False
 theme = preload ('res://editor-theme/main_theme.tres')
 .get ('Panel/styles/panel').bg_color = value
 .get ('Button/styles/disabled').bg_color = value
 .get ('LineEdit/styles/normal').bg_color = value
 .get ('TooltipPanel/styles/panel').bg_color = value

 panel in dark_panels:
  .bg_color = value

 panel = preload ('res://editor-theme/button/dark_normal.tres')
 .bg_color = value
 = preload ('res://editor-theme/button/dark_hover.tres')
 .bg_color = value
 .bg_color.v += 0.05
 ()

 set_app_processor_low (value: bool):
 .low_processor_usage_mode = value

 set_app_processor_sleep (value: int):
 .low_processor_usage_mode_sleep_usec = value

 set_interface_language (new_value: String):
 .set_locale (new_value)




 ()

 set_theme_tree_vseparation (new_value):
 ! _can_update_theme ():
  False
 theme = preload ('res://editor-theme/main_theme.tres')
 .set ('Tree/constants/v_separation', new_value)
 ()

 set_interface_input_maxdecimal (new_value):
 ! _can_update_theme ():
  False
 ()

 set_interface_input_autodecimal (new_value):
 ! _can_update_theme ():
  False
 ()



 _can_update_theme () -> bool:
 input in [theme_color_danger, theme_color_dark, theme_color_darker, theme_color_darkest, theme_color_light, theme_color_lighter, theme_color_normal, theme_color_primary, theme_color_text, theme_color_warning]:
  input.is_editing:
   False
 get_tree ().get_node_count () > 10000:
  .po_global.defer_call_unique (self, '_create_warning_theme_dialog')
  False
 True

 _create_warning_theme_dialog ():
 .create_accept_dialog ('theme_update_warning')

 need_theme_change: = False
 _po_theme_changed ():
 = True

 _process (delta):
 need_theme_change:
  .emit ()
  = False


 _ready ():
 ._ready ()
 .set_setting ('gui/timers/tooltip_delay_sec', tooltip_delay)

 k in [theme_color_darkest, theme_color_darker, theme_color_dark, theme_color_normal, theme_color_light, theme_color_lighter, theme_color_normal, theme_color_primary, theme_color_text, interface_language, animation_key_transition]:
  .resync ()
 k in inputs:
  .connect ('value_changed', Callable (self, '_input_value_changed').bind (k))
  k is InputKeybindingData:
   .alert_tooltip = 'warning_same_shortcut'
   .connect ('value_changed', Callable (self, '_keybinding_value_changed').bind (k))
 ()

 _input_value_changed (_v, input: InputData):
 input.is_editing:
  
 ()

 _keybinding_value_changed (_v, input: InputKeybindingData):
 .toggle_alert = False
 k in inputs:
  k is InputKeybindingData and k != input:
   .toggle_alert = False
   k.is_valid () and input.is_valid () and k.is_values_equal_approx (k.get_value (), input.get_value ()):
    .toggle_alert = True
    .toggle_alert = True

 load_settings ():
 config: = ConfigFile.new ()
 err: = config.load (_settings_path)
 err == OK and config.has_section_key ('pixelover', 'version') and POVersionComparator.is_version_sup_or_equal (config.get_value ('pixelover', 'version'), '0.2'):
  section in config.get_sections ():
   key in config.get_section_keys (section):

    input = get_input (section + '_' + key)
    input:
     .set_value_from_imported (config.get_value (section, key), False)
 = False

 save_settings ():
 loading:
  
 config: = ConfigFile.new ()
 save: = False
 tmp_path: = PixelOverFile.get_tmp_path (_settings_path)
 .set_value ('pixelover', 'version', Global.pixelover_version)
 k in inputs:
  k.get_value_for_export () != None:
   = True
   tmp: Array = k.id.split ('_', False, 1)
   section: String = tmp [0]
   key: String = tmp [1]
   .set_value (section, key, k.get_value_for_export ())
 save:
  err = config.save (tmp_path)
  err != OK:
   ('save settings', err)
  :
   .replace_tmp_file (_settings_path)
 .emit ()

 _init ():
 ()
 = True

 get_hud_inputs (tab: = '', any_tab: = False, uncollapse_all: = False) -> VBoxContainer:
 cont = super.get_hud_inputs (tab, any_tab, uncollapse_all)
 ('_init_hud_inputs', cont, tab)
 cont

 _init_hud_inputs (cont, tab = ''):
 tab == 'Project':
  tmp = preload ('res://scene/editor/panel/info_message.tscn').instantiate ()
  .text = 'default_values_new_project'
  .add_child (tmp)
  .move_child (tmp, 0)
 tab == 'Interface':
  k in cont.get_children ():
   k is Collapse and k.get_display_name () == 'Localization':
    button = Button.new ()
    .theme_type_variation = 'ButtonMenu'
    .text = 'translate_pixelover'
    .container.add_child (button)
    .connect ('pressed', Callable (OS, 'shell_open').bind ('https://crowdin.com/project/pixelover'))