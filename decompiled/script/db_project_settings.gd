class_name DbProjectSettings

 inputs: Dictionary = {


 : {
  : 'Rest pose mode',
  : 0,
  : {

   : False,
   : True,
   : [{'text': 'Rest', 'value': 0, 'icon': Global.skeleton_icon, 'theme_type_variation': 'ButtonLightMenu'}, {'text': 'Pose', 'value': 1, 'icon': Global.skeleton_pose_icon}]
  
 ,
 : {
  : 'Type',
  : '',

  : 'Animation View',
  : 'View',
  : 0,
  : {
   : False,
   : False,
   : [{'text': 'Dopesheet', 'value': 0, 'icon': preload ('res://asset/icons/list_pa.png')},
   'text': 'Graph', 'value': 1, 'icon': preload ('res://asset/icons/animation/bezier.png')}],
   : True
  ,

  : '',

 ,
 : {
  : 'Type',
  : '',

  : 'Main View',
  : 'View',
  : 1,
  : {
   : False,
   : False,
   : 'views',
   : True
  ,

  : '',

 ,
 : {
  : False,
  : 'db_settings',
  : Settings.view_color_theme,
 ,
 : {
  : False,
  : 'db_settings',
  : 'view_background_color',
  : Settings.view_background_color
 ,
 : {
  : False,
  : 'db_settings',
  : 'canvas_checker_enable',
  : Settings.canvas_checker_enable
 ,
 : {
  : False,
  : 'db_settings',
  : Settings.canvas_checker_fit_zoom
 ,
 : {
  : False,
  : 'db_settings',
  : Settings.canvas_checker_size
 , 'canvas_colors_theme': {
  : False,
  : 'db_settings',
  : Settings.canvas_colors_theme
 ,
 : {
  : False,
  : 'db_settings',
  : 'canvas_primary_color',
  : Settings.canvas_primary_color
 ,
 : {
  : False,
  : 'db_settings',
  : 'canvas_secondary_color',
  : Settings.canvas_secondary_color
 ,
 : {
  : False,
  : 'db_settings',
  : 'view_enable_axes',
  : Settings.view_enable_axes
 , 'view_axes_color_theme': {
  : False,
  : 'db_settings',
  : Settings.view_axes_color_theme
 ,
 : {
  : False,
  : 'db_settings',
  : 'view_xaxis_color',
  : Settings.view_xaxis_color
 ,
 : {
  : False,
  : 'db_settings',
  : 'view_yaxis_color',
  : Settings.view_yaxis_color
 ,
 : {
  : False,
  : 'db_settings',
  : 'view_zaxis_color',
  : Settings.view_zaxis_color
 ,

 : {
  : False,
  : 'db_settings',
  : 'view_enable_grid',
  : Settings.view_enable_grid
 ,
 : {
  : False,
  : 'db_settings',
  : 'view_grid_size',
  : Settings.view_grid_size,
 , 'view_grid_color_theme': {
  : False,
  : 'db_settings',
  : Settings.view_grid_color_theme,
 , 'grid_color': {
  : False,
  : 'db_settings',
  : 'view_grid_color',
  : Settings.view_grid_color
 ,

 : {
  : False,
  : 'db_settings',
  : 'view_snap',
  : Settings.view_snap
 , 'snap_grid': {
  : False,
  : 'db_settings',
  : 'view_snap_grid',
  : Settings.view_snap_grid
 , 'snap_axes': {
  : False,
  : 'db_settings',
  : 'view_snap_axes',
  : Settings.view_snap_axes
 , 'show_canvas': {
  : False,
  : 'db_settings',
  : 'view_show_canvas',
  : Settings.view_show_canvas
 , 'show_bones': {
  : False,
  : 'db_settings',
  : 'view_show_bones',
  : Settings.view_show_bones
 , 'show_visual2d': {
  : False,
  : 'db_settings',
  : 'view_show_visual2d',
  : Settings.view_show_visual2d
 , 'show_visual3d': {
  : False,
  : 'db_settings',
  : 'view_show_visual3d',
  : Settings.view_show_visual3d
 , 'show_others': {
  : False,
  : 'db_settings',
  : 'view_show_others',
  : Settings.view_show_others
 , 'select_canvas': {
  : False,
  : 'db_settings',
  : 'view_select_canvas',
  : Settings.view_select_canvas
 , 'select_bones': {
  : False,
  : 'db_settings',
  : 'view_select_bones',
  : Settings.view_select_bones
 , 'select_visual2d': {
  : False,
  : 'db_settings',
  : 'view_select_visual2d',
  : Settings.view_select_visual2d
 , 'select_visual3d': {
  : False,
  : 'db_settings',
  : 'view_select_visual3d',
  : Settings.view_select_visual3d
 , 'select_others': {
  : False,
  : 'db_settings',
  : 'view_select_others',
  : Settings.view_select_others
 , 'collapse_show_and_select': {
  : False,
  : 'db_settings',
  : 'view_collapse_show_and_select',
  : Settings.view_collapse_show_and_select
 , '3d_meter_scale': {
  : False,
  : 'db_settings',
  : 'project_3d_meter_scale',
  : Settings.project_3d_meter_scale
 , 'zorder_low_z_first': {
  : False,
  : 'db_settings',
  : 'project_zorder_low_z_first',
  : Settings.project_zorder_low_z_first
 , 'zorder_mode': {
  : False,
  : 'db_settings',
  : 'project_zorder_mode',
  : Settings.project_zorder_mode
 , 'zorder_autoincrement': {
  : False,
  : 'db_settings',
  : 'project_zorder_autoincrement',
  : Settings.project_zorder_autoincrement
 , 'zorder_arrows_behavior': {
  : False,
  : 'db_settings',
  : 'project_zorder_arrows_behavior',
  : Settings.project_zorder_arrows_behavior
 , 'zorder_arrows_increment': {
  : False,
  : 'db_settings',
  : 'project_zorder_arrows_increment',
  : Settings.project_zorder_arrows_increment
 , 'view_camera_result': {
  : 'Camera result',
  : 'view_camera_result_tooltip',
  : 'Main View',
  : 'View',
  : True,
  : {
   : False,
   : False
  
 , 'compare': {
  : False,
  : 'Enabled',
  : 'compare_tooltip',
  : 'Main View',
  : 'Compare'
 ,
 :
  
  : False,
  : 'view_select',
  : 'Compare',
  : 'Main View',
  : 0},
 :
  
  : False,
  : 'Position',
  : 50,
  : 'Compare',
  : 'Main View',
  : {
   : 0,
   : 100,
   : '0.01',
   : '%'
  },

 : {
  : False,
  : 'db_settings',
  : 'layout_vsplit_left',
  : '',
  : Settings.layout_vsplit_left
 ,
 : {
  : False,
  : 'db_settings',
  : 'layout_vsplit_middle',
  : '',
  : Settings.layout_vsplit_middle
 ,
 : {
  : False,
  : 'db_settings',
  : 'layout_hsplit_left',
  : '',
  : Settings.layout_hsplit_left
 ,
 : {
  : False,
  : 'db_settings',
  : 'layout_hsplit_right',
  : '',
  : Settings.layout_hsplit_right
 ,
 : {
  : False,
  : 'db_settings',
  : 'layout_vsplit_right',
  : '',
  : Settings.layout_vsplit_right
 ,
 : {
  : False,
  : 'db_settings',
  : 'layout_panels',
  : Settings.layout_panels
 ,

 : {
  : False,
  : 'db_settings',
  : 'draw_main_color',
  : Settings.draw_main_color
 ,
 : {
  : False,
  : 'db_settings',
  : 'draw_secondary_color',
  : Settings.draw_secondary_color
 ,
 : {
  : False,
  : 'db_settings',
  : 'draw_secondary_tool',
  : Settings.draw_secondary_tool
 ,
 : {
  : False,
  : 'db_settings',
  : 'draw_selection_shape',
  : Settings.draw_selection_shape
 ,
 : {
  : False,
  : 'db_settings',
  : 'draw_selection_mode',
  : Settings.draw_selection_mode
 ,
 : {
  : False,
  : 'db_settings',
  : 'draw_magic_wand_tolerancy',
  : Settings.draw_magic_wand_tolerancy
 ,
 : {
  : False,
  : 'db_settings',
  : 'draw_pencil_shape',
  : Settings.draw_pencil_shape
 ,
 : {
  : False,
  : 'db_settings',
  : 'draw_selection_rotation_mode',
  : Settings.draw_selection_rotation_mode
 ,
 : {
  : False,
  : 'db_settings',
  : 'draw_pencil_size',
  : Settings.draw_pencil_size
 ,
 : {
  : False,
  : 'db_settings',
  : 'draw_pencil_pixel_perfect',
  : Settings.draw_pencil_pixel_perfect
 ,

 : {
  : False,
  : 'db_settings',
  : 'draw_eraser_shape',
  : Settings.draw_eraser_shape
 ,
 : {
  : False,
  : 'db_settings',
  : 'draw_eraser_opacity',
  : Settings.draw_eraser_opacity
 ,
 : {
  : False,
  : 'db_settings',
  : 'draw_eraser_size',
  : Settings.draw_eraser_size
 ,
 : {
  : False,
  : 'db_settings',
  : 'draw_eraser_pixel_perfect',
  : Settings.draw_eraser_pixel_perfect
 ,
 : {
  : False,
  : 'db_settings',
  : 'draw_color_picker_pick',
  : Settings.draw_color_picker_pick
 ,
 : {
  : False,
  : 'db_settings',
  : 'draw_color_picker_on',
  : Settings.draw_color_picker_on
 ,
 : {
  : False,
  : 'db_settings',
  : 'draw_bucket_tolerancy',
  : Settings.draw_bucket_tolerancy
 ,
 : {
  : False,
  : 'db_settings',
  : 'draw_force_visibility',
  : Settings.draw_force_visibility
 ,
 : {
  : False,
  : 'db_settings',
  : 'mesh_bones_area_enabled',
  : Settings.mesh_bones_area_enabled
 ,
 : {
  : False,
  : 'db_settings',
  : 'mesh_bones_max_enabled',
  : Settings.mesh_bones_max_enabled
 ,
 : {
  : False,
  : 'db_settings',
  : 'mesh_bones_max_number',
  : Settings.mesh_bones_max_number
 ,
 : {
  : False,
  : 'db_settings',
  : 'bezier_handle_constraint',
  : Settings.bezier_handle_constraint
 ,
 : {
  : False,
  : 'db_settings',
  : 'mesh_smooth_enabled',
  : Settings.mesh_smooth_enabled
 ,
 : {
  : False,
  : 'db_settings',
  : 'mesh_smooth_size',
  : Settings.mesh_smooth_size,
  : {'visible': False}
 ,
 : {
  : False,
  : 'db_settings',
  : 'mesh_smooth_transition',
  : Settings.mesh_smooth_transition,
  : {'visible': False}
 ,
 : {
  : False,
  : 'db_settings',
  : 'mesh_smooth_easing',
  : Settings.mesh_smooth_easing,
  : {'visible': False}
 ,

 : {
  : False,
  : 'db_settings',
  : 'animation_track_auto_create',
  : Settings.animation_track_auto_create,
 ,
 : {
  : False,
  : 'db_settings',
  : 'animation_track_step_position',
  : Settings.animation_track_step_position,
 ,
 : {
  : False,
  : 'db_settings',
  : 'animation_track_step_rotation',
  : Settings.animation_track_step_rotation,
 ,
 : {
  : False,
  : 'db_settings',
  : 'animation_track_step_scale',
  : Settings.animation_track_step_scale,
 ,
 : {
  : False,
  : 'db_settings',
  : 'animation_track_step_position_3d',
  : Settings.animation_track_step_position_3d,
 ,
 : {
  : False,
  : 'db_settings',
  : 'animation_track_step_rotation_3d',
  : Settings.animation_track_step_rotation_3d,
 ,
 : {
  : False,
  : 'db_settings',
  : 'animation_track_step_scale_3d',
  : Settings.animation_track_step_scale_3d,
 ,
 : {
  : False,
  : 'db_settings',
  : 'animation_track_rotation_modulo',
  : Settings.animation_track_rotation_modulo,
 ,
 : {
  : False,
  : 'db_settings',
  : 'animation_track_rotation_modulo_3d',
  : Settings.animation_track_rotation_modulo_3d,
 ,
