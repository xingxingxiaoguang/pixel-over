extends PixelOverInputsManager

 PixelOverProjectSettingsManager

 var bg_canvas_path: NodePath
 var bg_canvas: = get_node_or_null (bg_canvas_path)

 var axes_grid_path: NodePath
 var axes_grid: = get_node (axes_grid_path)

 var bone_tool_cont_path: NodePath
 var bone_tool_cont: = get_node (bone_tool_cont_path)

 var vsplit_left_path: NodePath
 var vsplit_left: = get_node (vsplit_left_path)

 var vsplit_middle_path: NodePath
 var vsplit_middle: = get_node (vsplit_middle_path)

 var hsplit_left_path: NodePath
 var hsplit_left: = get_node (hsplit_left_path)

 var hsplit_right_path: NodePath
 var hsplit_right: = get_node (hsplit_right_path)

 var vsplit_right_path: NodePath
 var vsplit_right: = get_node_or_null (vsplit_right_path)

 layout_panels: = InputDictionaryData.new ('layout_panels', 'db_project_settings')

 input_rest_pose_mode: = InputSelectData.new ('rest_pose_mode', 'db_project_settings')

 input_view_select: = InputSelectData.new ('view_select', 'db_project_settings')
 input_view_color_theme: = InputBoolData.new ('view_color_theme', 'db_project_settings')
 input_window_color: = InputColorData.new ('window_color', 'db_project_settings')

 input_enable_canvas_checker: = InputBoolData.new ('enable_canvas_checker', 'db_project_settings')
 input_canvas_checker_fit_zoom: = InputBoolData.new ('canvas_checker_fit_zoom', 'db_project_settings')
 input_canvas_checker_size: = InputVec2Data.new ('canvas_checker_size', 'db_project_settings')
 input_canvas_colors_theme: = InputBoolData.new ('canvas_colors_theme', 'db_project_settings')
 input_canvas_color1: = InputColorData.new ('canvas_color1', 'db_project_settings')
 input_canvas_color2: = InputColorData.new ('canvas_color2', 'db_project_settings')

 input_enable_axes: = InputBoolData.new ('enable_axes', 'db_project_settings')
 input_view_axes_color_theme: = InputBoolData.new ('view_axes_color_theme', 'db_project_settings')
 input_x_axis_color: = InputColorData.new ('x_axis_color', 'db_project_settings')
 input_y_axis_color: = InputColorData.new ('y_axis_color', 'db_project_settings')
 input_z_axis_color: = InputColorData.new ('z_axis_color', 'db_project_settings')

 input_enable_grid: = InputBoolData.new ('enable_grid', 'db_project_settings')
 input_grid_size: = InputVec2Data.new ('grid_size', 'db_project_settings')
 input_view_grid_color_theme: = InputBoolData.new ('view_grid_color_theme', 'db_project_settings')
 input_grid_color: = InputColorData.new ('grid_color', 'db_project_settings')

 input_snap: = InputBoolData.new ('snap', 'db_project_settings')
 input_snap_grid: = InputBoolData.new ('snap_grid', 'db_project_settings')
 input_snap_axes: = InputBoolData.new ('snap_axes', 'db_project_settings')

 input_show_canvas: = InputBoolData.new ('show_canvas', 'db_project_settings')
 input_show_bones: = InputBoolData.new ('show_bones', 'db_project_settings')
 input_show_visual2d: = InputBoolData.new ('show_visual2d', 'db_project_settings')
 input_show_visual3d: = InputBoolData.new ('show_visual3d', 'db_project_settings')
 input_show_others: = InputBoolData.new ('show_others', 'db_project_settings')

 input_select_canvas: = InputBoolData.new ('select_canvas', 'db_project_settings')
 input_select_bones: = InputBoolData.new ('select_bones', 'db_project_settings')
 input_select_visual2d: = InputBoolData.new ('select_visual2d', 'db_project_settings')
 input_select_visual3d: = InputBoolData.new ('select_visual3d', 'db_project_settings')
 input_select_others: = InputBoolData.new ('select_others', 'db_project_settings')

 input_collapse_show_and_select: = InputBoolData.new ('collapse_show_and_select', 'db_project_settings')

 input_3d_meter_scale: = InputNumberData.new ('3d_meter_scale', 'db_project_settings')

 layout_vsplit_left: = InputNumberData.new ('layout_vsplit_left', 'db_project_settings')
 layout_vsplit_middle: = InputNumberData.new ('layout_vsplit_middle', 'db_project_settings')
 layout_hsplit_left: = InputNumberData.new ('layout_hsplit_left', 'db_project_settings')
 layout_hsplit_right: = InputNumberData.new ('layout_hsplit_right', 'db_project_settings')
 layout_vsplit_right: = InputNumberData.new ('layout_vsplit_right', 'db_project_settings')

 input_zorder_low_z_first: = InputBoolData.new ('zorder_low_z_first', 'db_project_settings')
 input_zorder_mode: = InputSelectData.new ('zorder_mode', 'db_project_settings')
 input_zorder_autoincrement: = InputNumberData.new ('zorder_autoincrement', 'db_project_settings')
 input_zorder_arrows_behavior: = InputSelectData.new ('zorder_arrows_behavior', 'db_project_settings')
 input_zorder_arrows_increment: = InputNumberData.new ('zorder_arrows_increment', 'db_project_settings')

 input_view_camera_result: = InputBoolData.new ('view_camera_result', 'db_project_settings')
 input_compare: = InputBoolData.new ('compare', 'db_project_settings')
 input_compare_select: = InputSelectData.new ('compare_select', 'db_project_settings')
 input_compare_position: = InputNumberData.new ('compare_position', 'db_project_settings')

 draw_main_color: = InputColorData.new ('draw_main_color', 'db_project_settings')
 draw_secondary_color: = InputColorData.new ('draw_secondary_color', 'db_project_settings')
 draw_secondary_tool: = InputSelectData.new ('draw_secondary_tool', 'db_project_settings')

 draw_selection_mode: = InputSelectData.new ('draw_selection_mode', 'db_project_settings')
 draw_selection_shape: = InputSelectData.new ('draw_selection_shape', 'db_project_settings')
 draw_selection_rotation_mode: = InputSelectData.new ('draw_selection_rotation_mode', 'db_project_settings')

 draw_magic_wand_tolerancy: = InputNumberData.new ('draw_magic_wand_tolerancy', 'db_project_settings')

 draw_pencil_shape: = InputSelectData.new ('draw_pencil_shape', 'db_project_settings')
 draw_pencil_size: = InputNumberData.new ('draw_pencil_size', 'db_project_settings')
 draw_pencil_pixel_perfect: = InputBoolData.new ('draw_pencil_pixel_perfect', 'db_project_settings')

 draw_eraser_shape: = InputSelectData.new ('draw_eraser_shape', 'db_project_settings')
 draw_eraser_size: = InputNumberData.new ('draw_eraser_size', 'db_project_settings')
 draw_eraser_opacity: = InputNumberData.new ('draw_eraser_opacity', 'db_project_settings')
 draw_eraser_pixel_perfect: = InputBoolData.new ('draw_eraser_pixel_perfect', 'db_project_settings')

 draw_color_picker_pick: = InputSelectData.new ('draw_color_picker_pick', 'db_project_settings')
 draw_color_picker_on: = InputSelectData.new ('draw_color_picker_on', 'db_project_settings')

 draw_bucket_tolerancy: = InputNumberData.new ('draw_bucket_tolerancy', 'db_project_settings')

 draw_force_visibility: = InputBoolData.new ('draw_force_visibility', 'db_project_settings')

 mesh_bones_area_enabled: = InputBoolData.new ('mesh_bones_area_enabled', 'db_project_settings')
 mesh_bones_max_enabled: = InputBoolData.new ('mesh_bones_max_enabled', 'db_project_settings')
 mesh_bones_max_number: = InputNumberData.new ('mesh_bones_max_number', 'db_project_settings')

 bezier_handle_constraint: = InputSelectData.new ('bezier_handle_constraint', 'db_project_settings')
 mesh_smooth_enabled: = InputBoolData.new ('mesh_smooth_enabled', 'db_project_settings')
 mesh_smooth_size: = InputNumberData.new ('mesh_smooth_size', 'db_project_settings')
 mesh_smooth_transition: = InputSelectData.new ('mesh_smooth_transition', 'db_project_settings')
 mesh_smooth_easing: = InputSelectData.new ('mesh_smooth_easing', 'db_project_settings')

 animation_track_auto_create: = InputSelectData.new ('animation_track_auto_create', 'db_project_settings')

 animation_track_step_position: = InputNumberData.new ('animation_track_step_position', 'db_project_settings')
 animation_track_step_rotation: = InputNumberData.new ('animation_track_step_rotation', 'db_project_settings')
 animation_track_step_scale: = InputNumberData.new ('animation_track_step_scale', 'db_project_settings')
 animation_track_step_position_3d: = InputNumberData.new ('animation_track_step_position_3d', 'db_project_settings')
 animation_track_step_rotation_3d: = InputNumberData.new ('animation_track_step_rotation_3d', 'db_project_settings')
 animation_track_step_scale_3d: = InputNumberData.new ('animation_track_step_scale_3d', 'db_project_settings')

 animation_track_rotation_modulo: = InputNumberData.new ('animation_track_rotation_modulo', 'db_project_settings')
 animation_track_rotation_modulo_3d: = InputNumberData.new ('animation_track_rotation_modulo_3d', 'db_project_settings')

 set_zorder_mode (value):
 .visible = value == 1
 .visible = value == 1
 .resync ()

 set_zorder_arrows_behavior (value):
 .visible = value == 1

 set_mesh_smooth_enabled (value):
 .visible = value
 .visible = value
 .visible = value

 set_collapse_show_and_select (value):
 project_node:
  .get_node ('%collapsed_show_and_select_container').visible = value
  .get_node ('%uncollapsed_show_and_select_container').visible = ! value

 set_show_canvas (value):
 project_node:
  ._canvas_show_updated (value)

 set_show_visual2d (_value):
 project_node and project_node.main_canvas:
  .main_canvas.update_visibility ()


 set_show_visual3d (_value):
 project_node and project_node.main_canvas:
  .main_canvas.update_visibility ()

 set_layout_vsplit_left (value):
 .split_offset = value

 set_layout_vsplit_middle (value):
 .split_offset = value

 set_layout_hsplit_left (value):
 .split_offset = value

 set_layout_hsplit_right (value):
 .split_offset = value

 set_layout_vsplit_right (value):
 vsplit_right:
  .split_offset = value

 set_view_camera_result (_value):
 project_node:
  .update_layer_cameras ()

 set_compare (value):
 .visible = value
 .visible = False

 _update_grid_color ():
 input_view_grid_color_theme:
  input_view_grid_color_theme.value:
   col = Settings.theme_color_normal.get_value ()
   .a = 0.5
   .material.set_shader_parameter ('grid_color', col)
  :
   .material.set_shader_parameter ('grid_color', input_grid_color.value)
  .visible = ! input_view_grid_color_theme.value


 set_grid_color (_value):
 ()

 set_view_grid_color_theme (_value):
 ()

 set_grid_size (value):
 axes_grid:
  .material.set_shader_parameter ('grid_size', value)

 set_enable_grid (value):
 axes_grid:
  .material.set_shader_parameter ('enable_grid', value)

 set_x_axis_color (_value):
 ()

 set_y_axis_color (_value):
 ()

 set_z_axis_color (_value):
 ()

 set_view_axes_color_theme (_value):
 ()

 _update_view_axes_color ():
 input_view_axes_color_theme:
  input_view_axes_color_theme.value:
   col = Settings.theme_color_lighter.get_value ()
   .material.set_shader_parameter ('x_axis_color', col)
   .material.set_shader_parameter ('z_axis_color', col)
   .a = 0.5
   .material.set_shader_parameter ('y_axis_color', col)
  :
   .material.set_shader_parameter ('x_axis_color', input_x_axis_color.value)
   .material.set_shader_parameter ('z_axis_color', input_z_axis_color.value)
   .material.set_shader_parameter ('y_axis_color', input_y_axis_color.value)
  .visible = ! input_view_axes_color_theme.value
  .visible = ! input_view_axes_color_theme.value
  .visible = ! input_view_axes_color_theme.value


 set_enable_axes (value):
 axes_grid:
  .material.set_shader_parameter ('enable_axes', value)

 set_enable_canvas_checker (value):
 bg_canvas:
  .visible = value

 set_canvas_checker_fit_zoom (value):
 bg_canvas:
  .material.set_shader_parameter ('fit_zoom', value)

 set_canvas_checker_size (value):
 bg_canvas:
  .material.set_shader_parameter ('size', value)

 set_canvas_colors_theme (_value):
 ()

 set_canvas_color1 (_value):
 ()

 set_canvas_color2 (_value):
 ()

 _update_checkered_background_colors ():
 bg_canvas:
  input_canvas_colors_theme.value:
   .material.set_shader_parameter ('color1', Settings.theme_color_darkest.get_value ())
   .material.set_shader_parameter ('color2', Settings.theme_color_darker.get_value ())
  :
   .material.set_shader_parameter ('color1', input_canvas_color1.value)
   .material.set_shader_parameter ('color2', input_canvas_color2.value)
  .visible = ! input_canvas_colors_theme.value
  .visible = ! input_canvas_colors_theme.value

 set_view_color_theme (_value):
 ()

 set_window_color (_value):
 ()

 _update_main_view ():
 project_node and project_node.main_view_container:
  input_view_color_theme.value:
   .main_view_container.get ('theme_override_styles/panel').bg_color = Settings.theme_color_dark.get_value ()
  :
   .main_view_container.get ('theme_override_styles/panel').bg_color = input_window_color.value
  .visible = ! input_view_color_theme.value

 _init ():
 ()
 ()

 init_inputs ():
 inputs == []:
  .init_inputs ()

  input in inputs:
   .value_requested.connect (_input_value_requested)
  = False

 set_layout_panels (_value):
 project_node:
  .apply (project_node)


 _input_value_requested (input, value):
 Settings.layout_from_project.get_value ():
  input.is_editing:
   input.value_changed
   input.is_editing:
    
  db = DbProjectSettings.new ()
  settings_input = db.inputs [input.id].get ('default_value', None)
  settings_input is InputData:
   .request_set_value (value)

 get_hud_inputs (tab: = '', any_tab: = False, uncollapse_all: = False) -> VBoxContainer:
 cont = super.get_hud_inputs (tab, True, uncollapse_all)
 tmp = preload ('res://scene/editor/panel/info_message.tscn').instantiate ()
 .text = 'custom_values_project'
 .details = 'custom_values_project_details'
 .add_child (tmp)
 .move_child (tmp, 0)
 cont

 _ready ():
 ._ready ()
 .connect ('po_theme_changed', Callable (self, '_po_theme_changed'))
 ()


 _po_theme_changed ():
 ()
 ()
 ()
 ()