extends Control

 SpritesheetEditor

 update_project_saved (project, value)
 project_error (project, path, shader_only)
 project_loaded (project)
 request_file_import (meta)
 updated_po_nodes_selected ()
 canvas_max_size_updated ()
 update_comparison ()
 current_animation_changed (current_animation)

 var main_container: = $main_container
 var po_project_settings_manager: = $po_project_settings_manager
 var po_exporter: PixeloverExportManager = $po_export_manager
 var scroll_container: ScrollViewContainer = $'%scroll_view_container'

 var main_view_container_path: NodePath
 var main_view_container: = get_node (main_view_container_path)

 var scene_panel: ScenePanel = % Scene
 var animations_panel: AnimationsPanel = % Animations
 var zorder_panel: ZOrderPanel = % 'Z Order'


 var img_cont = scroll_container.canvas_cont

 var animation_panel: AnimationHudPanel = % Animation

 animation_hud: Control:
 :
  animation_panel.hud if animation_panel else None

 var compare_tooltip: = $'%compare_tooltip'

 var left_panels: = % left_panels

 var right_panels: = % right_panels

 var panels: = [left_panels, right_panels]




 var object_panel: ObjectInputsPanel = % Object
 var materials_panel: ObjectInputsPanel = % Materials
 var particles_panel: ObjectInputsPanel = % Particles
 var object_panels: = [object_panel, materials_panel, particles_panel]



 var object_tree: DragTree = scene_panel.tree
 var animation_tree: DragTree = animations_panel.tree
 var scene_trees: = [object_tree, animation_tree]

 var tree_menu: PopupMenu = scene_panel.get_tree_right_click_menu ()

 var object_menu_path: NodePath
 var object_menu: PopupMenu = get_node (object_menu_path).get_popup ()









 var shader_panel: ShaderPanel = % Shader
 var settings_panel: EditorInputsPanel = % Settings


 var bottom_tab_container: TabContainer = $'%bottom_tab_container'
 var bottom_dock: PanelDock = bottom_tab_container.get_parent ()

 var loading_bar: = $'%loading_bar'



 var zoom_slider_edit_path: NodePath
 var zoom_slider_edit: = get_node (zoom_slider_edit_path)

 var button_reset_zoom_path: NodePath
 var button_reset_zoom: = get_node (button_reset_zoom_path)


 var tools_container: = $'%tools_container'
 var button_parent: = $'%button_parent'
 var button_create_shape: = $'%button_create_shape'
 var button_create_bezier: = $'%button_create_bezier'
 var button_create_line: = $'%button_create_line'
 var button_create_shape_3d: ButtonToolbar = $'%button_create_shape_3d'
 var button_create_container_3d: = $'%button_create_container_3d'
 var button_create_bone: = $'%button_create_bone'
 var button_deform: = $'%button_deform'
 var button_transform: = $'%button_transform'
 var button_draw: = $'%button_draw'
 var button_create_text: = $'%button_create_text'
 tools_button_group: ButtonGroup = ButtonGroup.new ()

 var compare_panel: = $'%compare_panel'


 var selection_subtool_cont: = $'%selection_subtool_cont'
 var selection_cont: = selection_subtool_cont.get_node ('selection_cont')

 var transform_subtool_cont: = $'%transform_subtool_cont'

 var canvas_area_panel: = $'%canvas_area_panel'
 var mesh_point_panel: = % mesh_point_panel
 var mesh_smooth_panel: = % mesh_smooth_panel

 var draw_subtool_cont: = $'%draw_subtool_cont'
 var draw_subtool_panel: = $'%draw_subtool_panel'
 var draw_colors_panel: = $'%draw_colors_panel'
 var draw_subtool_group: ButtonGroup = $'%pencil_button'.button_group
 var pencil_button = $'%pencil_button'
 var eraser_button = $'%eraser_button'
 var color_picker_button = $'%color_picker_button'

 var pivot_align_cont: = transform_subtool_cont.get_node ('pivot_align_cont')
 var pivot_button: = transform_subtool_cont.get_node ('pivot_align_cont/cont/pivot_button')
 var alignment_button: = transform_subtool_cont.get_node ('pivot_align_cont/cont/alignment_button')
 var resize_canvas_button: = $'%resize_canvas_button'
 var move_button: = transform_subtool_cont.get_node ('move_cont/move_button')
 var tools_3d_cont: = transform_subtool_cont.get_node ('3d_tools_cont')
 var move_3d_button: = tools_3d_cont.get_node ('cont/move')
 var rotate_3d_button: = tools_3d_cont.get_node ('cont/rotate')
 var scale_3d_button: = tools_3d_cont.get_node ('cont/scale')
 var camera_cont: = $'%camera_cont'
 var camera3d_cont: = $'%camera3d_cont'
 var layer_camera_select: = $'%layer_camera_select'
 var view_button: = $'%camera_view_button'
 var preset_button: = $'%camera_preset_button'
 var more_option_buttons: = [transform_subtool_cont.get_node ('more_option_cont/cont/more_option_button'), selection_subtool_cont.get_node ('more_option_cont/cont/more_option_button')]
 var key_cont: = transform_subtool_cont.get_node ('key_cont')
 var deform_subtool_cont: = $'%deform_subtool_cont'
 var bezier_subtool_cont: = $'%bezier_subtool_cont'
 var bezier_menu_button: = $'%bezier_menu_button'
 var main_deform_tool_button: OptionButton = deform_subtool_cont.get_node ('tools_cont/main_deform_tool_button')


 var transform_tooltips_cont_path: NodePath
 var transform_tooltips_cont: = get_node (transform_tooltips_cont_path)
 var bone_tool_cont_path: NodePath
 var bone_tool_cont: = get_node (bone_tool_cont_path)
 var selected_tool_cont_path: NodePath
 var selected_tool_cont: = get_node (selected_tool_cont_path)

 var bg_canvas: = $'%bg_canvas'

 var axes_grid: = $'%axes_grid'

 var rect_selection_path: NodePath
 var rect_selection: = get_node (rect_selection_path)

 var input_rest_pose_mode_data: InputData = % input_rest_pose_mode.input_data
 var rest_pose_mode_dropdown: = % rest_pose_mode_dropdown

 var thread = Thread.new ()
 var thread_backup = Thread.new ()
 var mutex = Mutex.new ()

 project_saved: = True
 project_save_path: = ''

 last_tool_selected: int = Global.TOOL.mouse

 tool_selected: int = last_tool_selected: set = set_tool_selected

 zooms: = [0.5, 1, 2, 4, 8]

 resource_path: = ''
 resource_icon: Texture2D = Global.img_icon
 resource_icon_unsaved: Texture2D = Global.img_unsaved_icon

 old_location: = ''

 filters: = {0: True, 1: True}

 grab_scrolling: bool = False
 grab_scroll: Vector2 = Vector2.ZERO

 undo_redo: = POUndoRedo.new ()

 var po_node_manager_cont: = $po_node_manager_cont
 var shader_manager_cont: = $shader_manager_cont
 var animation_manager_cont: = $animation_manager_cont

 main_canvas: PixelOverCanvasManager
 main_animation_folder: PixelOverAnimationFolder

 loading: = False
 backingup: = False
 close_requested: = False

 selected_po_node_managers: Array
 selected_managers_shader: Array

 po_multi_select_manager: PixelOverMultiManager

 object_managers_id: = {}
 res_managers_id: = {}

 last_res_loaded: = {}
 last_objects_loaded: = {}

 selection_start_pos: Vector2
 selection_end_pos: Vector2

 last_undo_redo_ver: = 1
 last_saved_undo_redo_ver: = 1


 project_settings_changed: = False
 last_backup_undo_redo_ver: = 1

 _po_nodes_deleting: Array = []

 need_reload_resources: = False

 tween_loading: Tween
 tween_loading_scale: Tween

 drawer: Drawer

 current_animation: PixelOverAnimation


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
 



 MORE_OPTION_SPLIT_BONES: = 1



 get_last_loaded_object_from_id (id: int, type: = []):
 _get_from_id (last_objects_loaded, id, type)

 get_last_loaded_res_from_id (id: int):
 _get_from_id (last_res_loaded, id)

 set_manager_id_last_loaded (manager, id):
 manager is PixelOverInputsManager:
  [manager] = id
  
 manager is PixelOverResource:
  [manager] = id
  

 get_object_from_id (id: int):
 _get_from_id (object_managers_id, id)

 get_res_from_id (id: int):
 _get_from_id (res_managers_id, id)

 _get_from_id (dic_ids: Dictionary, id: int, type: = []):
 key in dic_ids:
  dic_ids [key] != id:
   
  manager = instance_from_id (key) if key is int else key
  manager and (type.is_empty () or manager.type in type):
   manager
 None

 get_manager_path (manager) -> NodePath:
 ! has_manager (manager):
  NodePath ('')
 manager is PixelOverAnimation or manager is PixelOverAnimationFolder:
  animation_manager_cont.get_path_to (manager)
 manager is PixelOverNodeManager:
  po_node_manager_cont.get_path_to (manager)
 NodePath (manager.get_object_name ())

 get_manager_from_path (path: NodePath):
 path.is_empty ():
  None
 po_node_manager_cont.get_node_or_null (path)

 get_animation_from_path (path: NodePath):
 path.is_empty ():
  None
 animation_manager_cont.get_node_or_null (path)

 has_manager (manager) -> bool:
 manager is PixelOverInputsManager:
  object_managers_id.has (manager)
 manager is PixelOverResource:
  res_managers_id.has (_get_id_key (manager))
 False

 get_manager_id (manager, register: = True):
 ! manager is Object:
  None
 register:
  (manager)
 manager is PixelOverInputsManager:
  _get_id (object_managers_id, manager)
 manager is PixelOverResource:
  _get_id (res_managers_id, manager)
 manager.get_instance_id ()

 _get_id (dic_ids: Dictionary, manager):
 dic_ids.get (_get_id_key (manager), manager.get_instance_id ())


 _get_id_key (manager):
 manager.get_instance_id () if manager is RefCounted else manager

 register_manager_id (manager, id: = -1):
 manager is PixelOverInputsManager:
  (object_managers_id, manager, id)
  
 manager is PixelOverResource:
  (res_managers_id, manager, id)
  

 _register_id (dic_ids: Dictionary, manager, id):
 key = _get_id_key (manager)
 dic_ids.has (key) and id == -1:
  
 .erase (key)
 ids: = dic_ids.values ()
 .sort ()
 k in ids:
  id == -1 or id == k:
   = k + 1
 id == -1:
  = 0
 [key] = id

 get_po_children_recursive () -> Array [PixelOverNodeManager]:
 ! main_canvas:
  []
 res: Array [PixelOverNodeManager] = []
 .push_back (main_canvas as PixelOverNodeManager)
 res + main_canvas.get_po_children_recursive ()

 get_tooltip_image () -> Image:
 scroll_container.texture:
  img: Image = scroll_container.texture.get_image ()
  img and img.get_size () != Vector2i.ZERO:
   main_canvas:
    main_canvas.input_canvas_fit_childs.get_value ():
     img.get_used_rect () != Rect2i (0, 0, 0, 0):
      = img.get_region (img.get_used_rect ())
    :
     = img.get_region (main_canvas.get_export_area_rect ())
   img
 None

 _exit_tree ():
 thread.is_alive () or thread.is_started ():
  .wait_to_finish ()
 thread_backup.is_alive () or thread_backup.is_started ():
  .wait_to_finish ()

 _notification (what):

 what == NOTIFICATION_PREDELETE and is_instance_valid (undo_redo):
  .free ()

 get_all_po_layers () -> Array:
 res: = []
 main_canvas:
  k in main_canvas.get_po_children ():
   k is PixelOverShaderLayerManager and ! k.is_deleted ():
    .push_back (k)
 res

 get_all_po_layers_recursive () -> Array:
 res: = []
 main_canvas:
  k in main_canvas.get_po_children_recursive ():
   k is PixelOverShaderLayerManager and ! k.is_deleted ():
    .push_back (k)
 res

 get_po_layer_when_active_shader ():
 k in get_all_po_layers_recursive ():
  k.input_shader_manager.get_value () != None and k.input_shader_manager.get_value ().is_selected ():
   k
 None

 get_all_resources (po_managers: Array, animations: Array = [], doublon: = False, only_tree_objects: = False) -> Array:
 resources: = []
 objects: Array = po_managers
 ! only_tree_objects:
  += animations + [po_project_settings_manager, po_exporter]
 k in objects:
  k is PixelOverNodeManager and k.is_deleted ():
   
  k is PixelOverMultiManager:
   
  resource in k.get_resources_for_export ():
   ! resources.has (resource) or doublon:
    .push_back (resource)
 resources

 init_tool_buttons (node: Control):
 n in node.get_children ():
  n is ButtonToolbar:
   .button_group = tools_button_group
  n.get_child_count () > 0:
   (n)

 is_rest_mode () -> bool:
 input_rest_pose_mode_data.get_value () == 0

 _ready ():
 loading_dialog: = preload ('res://scene/editor/dialog/project_loading_dialog.tscn').instantiate ()
 .add_dialog (loading_dialog)

 ('pixel_over_project')
 .init_hud ()
 .merge_wait_ms = 400
 .connect ('zoom_changed', Callable (self, '_zoom_changed'))
 .set ('theme_override_styles/tab_selected', bottom_tab_container.get ('theme_override_styles/tab_selected').duplicate ())
 .get ('theme_override_styles/tab_selected').set ('border_width_bottom', 0)
 .hide ()
 .show ()
 .hide ()
 .hide ()
 .hide ()
 .hide ()
 .hide ()
 .hide ()
 .hide ()
 .project_node = self
 .hide ()
 bezier_popup: PopupMenu = bezier_menu_button.get_popup ()
 .add_item (tr ('convert_to_mesh'), 0)
 bezier_align_popup: = PopupMenu.new ()
 .hide_on_item_selection = False
 .name = 'bezier_align'
 .add_item ('Align Horizontally')
 .set_item_disabled (0, True)
 .add_icon_item (Global.align_h_left_icon, 'Left', 0)
 .add_icon_item (Global.align_h_center_icon, 'Center', 1)
 .add_icon_item (Global.align_h_right_icon, 'Right', 2)
 .add_separator ()
 .add_item ('Align Vertically')
 .set_item_disabled (5, True)
 .add_icon_item (Global.align_v_top_icon, 'Top', 3)
 .add_icon_item (Global.align_v_center_icon, 'Center', 4)
 .add_icon_item (Global.align_v_bottom_icon, 'Bottom', 5)
 .id_pressed.connect (_bezier_align_pressed)
 .add_child (bezier_align_popup)
 .add_submenu_item (tr ('align_to_origin'), 'bezier_align')
 .id_pressed.connect (_bezier_menu_pressed)
 (tools_container)
 .pressed.connect (_on_button_toolbar_toggled)
 .connect ('main_mode_updated', Callable (self, '_deform_subtool_main_mode_updated'))
 .get_child (0).m.connect ('selected', Callable (self, '_3d_tool_selected'))
 ().get_root ().connect ('size_changed', Callable (self, '_window_size_changed'))
 ()
 .set_icon (None)
 tree in scene_trees:
  .drop_tree_item.connect (_drop_tree_item)
  .show_menu.connect (_show_menu)
  .multi_selected.connect (treeitem_request_selection.bind (False))
  .button_clicked.connect (tree_button_pressed)
  .item_collapsed.connect (tree_item_collapsed)
 .tree.menu = scene_panel.get_tree_right_click_menu ()
 ()
 .connect ('update_compare', Callable (self, '_update_comparison'))
 .value_changed.connect (_input_rest_pose_mode_data_value_changed)
 .version_changed.connect (update_saved, CONNECT_DEFERRED)
 ()
 .set_tab_title (0, '')
 .set_tab_icon (0, Global.arrow_down_icon)
 mesh_last_selected.input_data.metadata_updated.connect (_mesh_last_selected_metadata_updated)
 .connect ('resources_reloaded', Callable (self, 'set_project_saved').bind (False))
 manager in [po_project_settings_manager, po_exporter]:
  .project_node = self
  ! manager.is_connected ('start_loading', Callable (self, 'po_node_start_loading')):
   .connect ('start_loading', Callable (self, 'po_node_start_loading'))
   .connect ('finish_loading', Callable (self, 'po_node_finish_loading').bind (), CONNECT_DEFERRED)
 input in po_project_settings_manager.inputs:
  'zorder' in input.id:
   .value_changed.connect (func (_v): zorder_panel.request_update ())
  input.can_undo_redo:
   .connect ('request_to_set_value', Callable (self, '_input_request_set_value'))
  ! input.prevent_save:
   .value_requested.connect (_project_setting_requested.unbind (2))
 .resync_to_inputs ()
 ()
 .connect ('changed', Callable (self, '_update_menus'))
 .connect ('po_theme_changed', Callable (self, '_po_theme_changed'))
 ()
 ()
 (0)
 ()


 _init_panel_docks ():
 d in PanelLayout.get_docks (self).values ():
  .request_panel_dock.connect (_panel_dock_requested)
  .request_panel_float.connect (_panel_float_requested)
  .layout_changed.connect (_panel_dock_layout_changed)
 .connect (_panel_project_visibility_changed)
 .apply (self)


 _panel_project_visibility_changed ():
 .update_float_windows_visibility (self)

 _panel_dock_requested (panel_id: String, new_dock: int):
 .request_panel_dock (self, panel_id, new_dock)

 _panel_float_requested (panel_id: String):
 .request_panel_float (self, panel_id, True)


 _panel_float_dock_requested (panel_id: String):
 .request_panel_float (self, panel_id, False)

 _panel_float_rect_updated (_panel_id: String):
 .save.call_deferred (self)

 _panel_dock_layout_changed ():
 .save.call_deferred (self)


 show_panel (panel_id: String) -> bool:
 PanelLayout.select_panel (self, panel_id)

 is_panel_selected (panel_id: String) -> bool:
 PanelLayout.is_panel_selected (self, panel_id)

 _po_theme_changed ():
 .tooltip = '(' + Settings.keybinding_editor_rest_pose.get_as_text () + ')\n' + Settings.keybinding_editor_rest_pose.get_pretty_name () + '\n' + tr (Settings.keybinding_editor_rest_pose.tooltip)
 .request_update ()
 col = Settings.theme_color_text.get_value ()
 .a = 0.75
 .material.set_shader_parameter ('canvas_color', col)
 .get ('theme_override_styles/tab_selected').border_color = Settings.theme_color_primary.get_value ()
 '%rounded_corner'.material.set_shader_parameter ('fill_color', Settings.theme_color_normal.get_value ())
 k in get_node ('%uncollapsed_show_and_select_container').get_node ('v_box_container/grid_container').get_children ():
  k is Button and k.get_index () > 0:
   danger_col = Settings.theme_color_danger.get_value ()
   .set ('theme_override_colors/icon_hover_color', danger_col)
   .set ('theme_override_colors/icon_normal_color', danger_col)


 create_canvas (selected = True):
 = _create_po_node_manager (tr ('Canvas'), PixelOverCanvasManager.new (), None, selected)
 ()

 main_canvas













 get_last_selected () -> PixelOverNodeManager:
 tree in [object_tree, animation_tree]:
  last_selected = tree.get_last_selected_item_metadata ()
  last_selected in selected_po_node_managers:
   last_selected
 ! selected_po_node_managers.is_empty ():
  reorder_selected (selected_po_node_managers, True).back ()
 None

 get_valid_parent_for_2dobject (parent = get_last_selected ()) -> PixelOverNodeManager:
 ! parent is PixelOverNodeManager:
  None
 ! parent.is_deleted ():
  parent is PixelOverBone2DManager:
   parent
  parent is PixelOverShader2DLayerManager:
   parent
  parent is PixelOverVisual2DManager and parent.input_mesh2d.get_value ():
   parent
 get_valid_parent_for_2dobject (parent.get_parent ())

 get_valid_parent_for_animation_object (parent = get_last_selected ()) -> PixelOverNodeManager:
 ! parent is PixelOverNodeManager:
  None
 ! parent.is_deleted ():
  parent is PixelOverAnimationFolder:
   parent
 get_valid_parent_for_animation_object (parent.get_parent ())

 get_valid_parent_for_3dobject (parent = get_last_selected ()) -> PixelOverNodeManager:
 ! parent is PixelOverNodeManager:
  None
 ! parent.is_deleted ():
  parent is PixelOverBone3DManager:
   parent
  parent is PixelOverShader3DLayerManager:
   parent
 get_valid_parent_for_3dobject (parent.get_parent ())

 create_po_animation_from_file (path: String, meta: = {}):
 ()
 tmp = load ('res://scene/editor/dialog/import_animations_dialog.tscn').instantiate ()
 .add_dialog (tmp)
 .init (path, self)
 .import_animations.connect (load_animations)

 create_po_images (paths: PackedStringArray, meta: = {}):
 paths.size () == 1:
  ['paths'] = paths
  (meta.get ('type', 'animatedsprite'), True, meta)
  
 tmp = load ('res://scene/editor/dialog/multi_images_dialog.tscn').instantiate ()
 .connect ('import', Callable (self, '_create_po_images').bind (meta))
 .add_dialog (tmp)
 .update_list (paths)

 create_po_images_from_spritesheet (spritesheet: PixelOverResourceSpriteSheetImageFrames, main_path: String, meta):
 type: String = meta.get ('type', 'animatedsprite' if Settings.layer_default_type.get_value () == 0 else 'animatedimage3d')
 type:
  , 'image3d':
   count: int = spritesheet.input_number.get_value ()
   k in count:

    new_resource: = PixelOverResources.add_and_get_resource (PixelOverResourceSpriteSheetImageFrames.new (), spritesheet, self)
    .input_image_frames_default_frame.set_value (k + 1)
    ['resource'] = new_resource
    tmp = create_po_object (type, k + 1 == count, meta)
    main_path != '' and tmp:
     new_name = Global.get_pretty_file_name (main_path, False, 256)
     .input_object_name.request_set_value (new_name + ' ' + str (k + 1))
     resource_path == '':
      = main_path
  :
   new_resource: = PixelOverResources.add_and_get_resource (PixelOverResourceSpriteSheetImageFrames.new (), spritesheet, self)
   ['resource'] = new_resource
   tmp = create_po_object (type, True, meta)
   main_path != '' and tmp:
    new_name = Global.get_pretty_file_name (main_path, False, 256)
    .input_object_name.request_set_value (new_name)
    resource_path == '':
     = main_path

 create_po_objects_from_aseprite (import: Dictionary, main_path: String, meta: Dictionary) -> Array:
 source = import.get ('aseprite_resource', None)
 ! source is PixelOverResourceAseprite:
  []



 registered = PixelOverResources.get_resource_from_path (source, source.get_path ())
 registered is PixelOverResourceAseprite and registered != source:
  .set_resource_from_resource (source)
  = registered
 ! source in PixelOverResources.resources:
  = PixelOverResources.add_and_get_resource (PixelOverResourceAseprite.new (), source, self)
 ! source is PixelOverResourceAseprite:
  []
 ase_file = source.get_ase_file ()
 ase_file == None:
  []
 default_type: String = meta.get ('type', 'animatedsprite' if Settings.layer_default_type.get_value () == 0 else 'animatedimage3d')
 created: Array = []

 import.get ('flatten', True):
  frames_res: = PixelOverResources.add_and_get_resource (PixelOverResourceAsepriteImageFrames.new (), {}, self)
  .input_from_aseprite.set_value (source)
  .input_aseprite_flatten.set_value (True)
  .regenerate ()
  object_meta: Dictionary = meta.duplicate ()
  ['resource'] = frames_res
  tmp = create_po_object (default_type, True, object_meta)
  tmp:

   .set_meta ('skip_auto_animation', True)
   .input_object_name.request_set_value (Global.get_pretty_file_name (main_path, False, 256))
   .push_back (tmp)
  resource_path == '' and main_path != '':
   = main_path
 :

  layer_indices: Array = import.get ('layer_indices', [])
  group_objects: Dictionary = {}
  layer_index in layer_indices:
   layer_index < 0 or layer_index >= ase_file.layers.size ():
    
   layer = ase_file.layers [layer_index]
   object_meta: Dictionary = meta.duplicate ()
   parent_group = _find_aseprite_parent_group (ase_file, layer, group_objects)
   parent_group:
    ['parent'] = parent_group
   tmp
   layer.is_group:

    .erase ('resource')
    group_type: String = 'node3d' if default_type == 'animatedimage3d' else 'node2d'
    = create_po_object (group_type, False, object_meta)
    tmp:
     [layer_index] = tmp
   :
    frames_res: = PixelOverResources.add_and_get_resource (PixelOverResourceAsepriteImageFrames.new (), {}, self)
    .input_from_aseprite.set_value (source)
    .input_aseprite_flatten.set_value (False)
    .input_aseprite_layer.set_value (layer_index + 1)
    .regenerate ()
    ['resource'] = frames_res
    = create_po_object (default_type, False, object_meta)
   ! tmp:
    
   .set_meta ('skip_auto_animation', True)
   .input_object_name.request_set_value (layer.name)
   .input_object_visible.set_value (_aseprite_layer_shown (ase_file, layer, group_objects))
   tmp.get ('input_object_opacity'):
    .input_object_opacity.set_value (layer.opacity / 255.0 * 100.0)
   .push_back (tmp)
  resource_path == '' and main_path != '':
   = main_path
 .append_array (_create_aseprite_animations (import.get ('tags', []), created, ase_file))
 created

 _create_aseprite_animations (tags: Array, objects: Array, ase_file) -> Array:
 animations: Array = []
 tags.is_empty () or objects.is_empty ():
  animations
 durations: PackedInt32Array = ase_file.get_frame_durations ()
 durations.is_empty ():
  animations
 tag in tags:
  from_frame: int = clamp (tag.from_frame, 0, durations.size () - 1)
  to_frame: int = clamp (tag.to_frame, from_frame, durations.size () - 1)

  counts: Dictionary = {}
  modal: int = 100
  best: int = 0
  frame_idx in range (from_frame, to_frame + 1):
   d: int = max (1, durations [frame_idx])
   [d] = counts.get (d, 0) + 1
   counts [d] > best:
    = counts [d]
    = d
  fps: float = 1000.0 / float (modal)
  length: float = 0.0
  frame_idx in range (from_frame, to_frame + 1):
   += max (1, durations [frame_idx]) / 1000.0



  .init_hud ()
  new_anim: PixelOverAnimation = create_po_object ('animation', True, {'name': tag.name})
  ! new_anim:
   
  ('animation')
  .input_fps.set_value (fps)
  .input_length.set_value (length)

  po_object in objects:
   po_object is PixelOverAnimation:
    
   ! po_object.get ('input_frames'):
    
   time: float = 0.0
   frame_idx in range (from_frame, to_frame + 1):
    key_params: = new_anim.get_new_key_parameter (po_object, po_object.input_frames, -1, snapped (time, 1.0 / fps))
    .value = frame_idx + 1
    .add_key_from_obj (key_params, True)
    += max (1, durations [frame_idx]) / 1000.0
  .push_back (new_anim)
 .request_update ()
 animations



 _aseprite_layer_shown (ase_file, layer, group_objects: Dictionary) -> bool:
 ! layer.visible:
  False
 level: int = layer.level
 i in range (layer.index - 1, -1, -1):
  level == 0:
   
  candidate = ase_file.layers [i]
  candidate.is_group and candidate.level < level:
   ! candidate.visible and ! group_objects.has (i):
    False
   = candidate.level
 True

 _find_aseprite_parent_group (ase_file, layer, group_objects: Dictionary):

 layer.level == 0:
  None
 i in range (layer.index - 1, -1, -1):
  candidate = ase_file.layers [i]
  candidate.is_group and candidate.level < layer.level:
   group_objects.get (i, None)
 None

 create_po_images_from_imgframes (imgframes: ImageFrames, main_path: String, meta):
 tmp = load ('res://scene/editor/dialog/multi_images_dialog.tscn').instantiate ()
 .connect ('import', Callable (self, '_create_po_images_from_imgframes').bind (meta, main_path))
 .add_dialog (tmp)
 .update_list_from_imgframes (imgframes)

 _create_po_images_from_imgframes (imgframes: ImageFrames, res, meta, main_path):
 res:
  :


   new_resources: = []
   k in imgframes.get_frame_count ():
    img: = imgframes.get_frame_image (k)
    new_resource: = PixelOverResources.add_and_get_resource (PixelOverResourceImage.new (), {'path': '', 'data': img}, self)
    .push_back (new_resource)
   ['resources'] = new_resources
   tmp = create_po_object (meta.get ('type', 'animatedsprite'), True, meta)
   main_path != '':
    new_name = Global.get_pretty_file_name (main_path, False, 256)
    .input_object_name.request_set_value (new_name)
    resource_path == '':
     = main_path
  :
   k in imgframes.get_frame_count ():
    img: = imgframes.get_frame_image (k)
    new_resource: = PixelOverResources.add_and_get_resource (PixelOverResourceImage.new (), {'path': '', 'data': img}, self)
    ['resources'] = new_resource
    tmp = create_po_object (meta.get ('type', 'sprite'), k + 1 == imgframes.get_frame_count (), meta)
    main_path != '':
     new_name = Global.get_pretty_file_name (main_path, False, 256)
     .input_object_name.request_set_value (new_name + ' ' + str (k + 1))
     resource_path == '':
      = main_path
 _create_po_images (paths, res, meta):
 res:
  :
   ['paths'] = paths
   (meta.get ('type', 'animatedsprite'), True, meta)
  :
   k in paths.size ():
    = meta.duplicate ()
    ['path'] = paths [k]
    (meta.get ('type', 'sprite'), k + 1 == paths.size (), meta)

 _choose_parent_for_object (object: PixelOverNodeManager, parent = None) -> PixelOverNodeManager:
 parent == None and object:
  = object.get_parent ()
 object is PixelOverNode2DManager:
  = _choose_parent_po_2dobject (parent)
 object is PixelOverShaderLayerManager:
  = _choose_parent_po_layer (parent)
 object is PixelOverNode3DManager:
  = _choose_parent_po_3dobject (parent)
 object is PixelOverAnimationFolder or object is PixelOverAnimation:
  parent is PixelOverNodeManager and ! parent is PixelOverAnimationFolder:
   = parent.get_parent ()
  parent is PixelOverAnimationFolder:
   parent
  object is PixelOverAnimation or ! get_all_animations (True).is_empty ():
   node in get_all_animations (True):
    node is PixelOverAnimationFolder:
     node
   = create_po_object ('animationfolder', False, {'name': 'Animations'})
   parent
  None
 parent

 _choose_parent_po_2dobject (parent: PixelOverNodeManager) -> PixelOverNodeManager:
 main_canvas == None:
  ()
 parent != None and ! parent.can_have_children ():
  = parent.get_parent ()
 parent == None or parent is PixelOverShader3DLayerManager or parent is PixelOverNode3DManager:
  = main_canvas
 parent is PixelOverAnimationFolder or parent is PixelOverAnimation:
  = main_canvas
 parent is PixelOverCanvasManager:
  k in parent.get_po_children ():
   k is PixelOverShader2DLayerManager and ! k.is_deleted ():
    = k
 parent == None or parent is PixelOverCanvasManager or ! parent is PixelOverNodeManager or parent.is_deleted ():
  = _create_po_object ('shader2dlayer', False, {'create_shader': True})
 parent

 _choose_parent_po_3dobject (parent: PixelOverNodeManager) -> PixelOverNodeManager:
 main_canvas == None:
  ()
 parent != None and ! parent.can_have_children ():
  = parent.get_parent ()
 parent == None or parent is PixelOverShader2DLayerManager or parent is PixelOverNode2DManager:
  = main_canvas
 parent is PixelOverAnimationFolder or parent is PixelOverAnimation:
  = main_canvas
 parent is PixelOverCanvasManager:
  k in parent.get_po_children ():
   k is PixelOverShader3DLayerManager and ! k.is_deleted ():
    = k
 parent == None or parent is PixelOverCanvasManager or ! parent is PixelOverNodeManager or parent.is_deleted ():
  = _create_po_object ('shader3dlayer', False, {'create_shader': True})
 parent


 create_po_object (type: String, select: = True, meta: Dictionary = {}) -> PixelOverNodeManager:
 = meta.duplicate ()
 ! meta.has ('parent'):
  Global.is_type_animation (type):
   ['parent'] = get_valid_parent_for_animation_object ()
  Global.is_type_2d (type):
   ['parent'] = get_valid_parent_for_2dobject ()
  :
   ['parent'] = get_valid_parent_for_3dobject ()
 tmp = _create_po_object (type, select, meta)
 ! tmp:
  None

 tmp is PixelOverCamera3DManager:
  .init_from_layer_view ()
 (tmp)
 tmp

 _create_po_object (type: String, select: = True, meta: Dictionary = {}) -> PixelOverNodeManager:
 script: String = Global.get_type_script (type)
 script == '':
  None
 tmp = load (script)
 ! tmp:
  None
 = tmp.new ()
 ! tmp is PixelOverNodeManager:
  None
 (tmp, meta)
 path: String = meta.get ('path', '')
 new_name: String = meta.get ('name', '')
 new_name == '':
  = Global.get_pretty_file_name (path, False, 256)
 = _create_po_node_manager (new_name, tmp, meta.get ('parent', None), select)
 tmp is PixelOverNodeManager:
  .init_resources (meta)
  meta.get ('create_shader', tmp is PixelOverShaderLayerManager):
   (path, tmp)
   .select_shader ()
  tmp is PixelOverShaderLayerManager:
   select:
    ()
 path != '':
  ()
  resource_path == '' and tmp and ! tmp is PixelOverShaderLayerManager:
   = path
   ! tmp.is_2d ():
    = Global.mesh_icon
    = Global.mesh_unsaved_icon
 tmp

 _init_meta (po_node: PixelOverNodeManager, meta: Dictionary):
 ['parent'] = _choose_parent_for_object (po_node, meta.get ('parent', None))

 path: String = meta.get ('path', '')

 po_node is PixelOverShaderLayerManager:
  path == '':
   ['path'] = Global.default_shader

 path != '':
  ['resource_data'] = path
 path == '':
  paths = meta.get ('paths', [])
  ! paths.is_empty () and paths [0] is String:
   = paths [0]
   ['resource_data'] = paths
 path == '':
  resource = meta.get ('resource', None)
  resource is PixelOverResource:
   = resource.get_path ()
   ['resource_data'] = resource
 path == '':
  resources = meta.get ('resources', [])
  ! resources.is_empty () and resources [0] is PixelOverResource:
   = resources [0].get_path ()
   ['resource_data'] = resources

 _undo_redo_register_create_object (tmp: PixelOverNodeManager):
 tmp:
  .create_action ('create Object', POUndoRedo.MERGE_ALL)
  .add_do_method (undo_delete_po_nodes.bind ([tmp]))
  .add_undo_method (do_delete_po_nodes.bind ([tmp]))
  ()
  (False)
  tmp.is_animation ():
   .request_update ()
  :
   .request_update ()
   .request_update ()

 _choose_parent_po_layer (parent: PixelOverNodeManager) -> PixelOverNodeManager:
 main_canvas == None:
  ()
 parent is PixelOverShaderLayerManager and ! parent.is_deleted ():
  parent
 main_canvas


 _create_inputs_manager (type: String, id: = -1) -> PixelOverInputsManager:
 tmp: String = Global.get_type_script (type)
 tmp == '':
  None
 manager = load (tmp).new ()
 (manager, id)
 manager

 _init_inputs_manager (manager, id: = -1):


 (manager, id)
 manager is PixelOverInputsManager:
  .project_node = self
 manager.animatable and ! current_animation_changed.is_connected (manager._updated_animation):
  ._updated_animation (current_animation)
  .connect (manager._updated_animation)
 input: InputData in manager.inputs:
  ! manager.local_undo_redo and input.can_undo_redo:
   ! input.request_to_set_value.is_connected (_input_request_set_value):
    .request_to_set_value.connect (_input_request_set_value)
   ! input.request_to_set_default.is_connected (_input_request_set_default):
    .request_to_set_default.connect (_input_request_set_default)
   ! input.request_to_set_lock.is_connected (_input_request_to_set_lock):
    .request_to_set_lock.connect (_input_request_to_set_lock)
  input.is_animatable ():
   animation_hud:

    weak_manager: = weakref (manager)
    weak_input: = weakref (input)
    .reset.connect (func (sub_idx: int):
     m = weak_manager.get_ref ()
     i = weak_input.get_ref ()
     m and i:
      .reset_track (m, m._get_valid_input_for_animation (i), sub_idx))
   ._updated_animation (current_animation)
   ! current_animation_changed.is_connected (input._updated_animation):
    .connect (input._updated_animation)
   animation_hud:
    ! animation_hud.tracks_modified.is_connected (input._animation_tracks_modified):
     .tracks_modified.connect (input._animation_tracks_modified)
    ! animation_hud.position_changed.is_connected (input._animation_position_changed):
     .position_changed.connect (input._animation_position_changed)
  input is InputObjectData:
   ! input.request_creation.is_connected (_input_request_creation.bind (input)):
    .request_creation.connect (_input_request_creation.bind (input))
    .request_pick_dialog.connect (_request_pick_dialog.bind (input))
 animation_hud and ! manager.request_add_key.is_connected (animation_hud.add_key):
  .request_add_key.connect (animation_hud.add_key)
 animation_hud and ! manager.request_add_track.is_connected (animation_hud.set_track_default_value.bind (True)):
  .request_add_track.connect (animation_hud.set_track_default_value.bind (True))
 ! manager.start_loading.is_connected (po_node_start_loading):
  .start_loading.connect (po_node_start_loading)
  .finish_loading.connect (po_node_finish_loading.bind (), CONNECT_DEFERRED)
 manager is PixelOverInputsManager:
  .init ()

 create_shader_manager (path: String, attach_to: PixelOverNodeManager, copied_from: PixelOverShaderManager = None, id: = -1) -> PixelOverShaderManager:
 shader_manager: = PixelOverShaderManager.new ()
 shader_manager_cont.add_child (shader_manager)

 shader_name = Global.get_pretty_file_name (path, False, 256) if path != '' else tr ('Default shader')
 .input_object_name.set_default (shader_name)
 .input_object_name.set_value (shader_name)
 .input_object_path.set_default_value (path)
 (shader_manager, id)
 copied_from:
  .resync_from_node (copied_from)
 attach_to:
  .input_shader_manager.request_set_value (shader_manager)
 .connect ('palette_manage', Callable (self, '_palette_manage'))
 path != '':
  (path, shader_manager)

 shader_manager

 get_animations_of_po_manager_and_children (po_manager):
 po_managers: = [po_manager]
 po_manager is PixelOverNodeManager:
  += po_manager.get_po_children_recursive ()
 get_all_animations ().filter (func (a): return _animation_has_any_track (a, po_managers))

 _animation_has_any_track (anim: PixelOverAnimation, po_managers: Array) -> bool:
 po_m in po_managers:
  anim.has_track (po_m):
   True
 False

 get_all_animations (with_folders: = False) -> Array:
 res: = []
 node in animation_manager_cont.get_children ():
  node.is_deleted ():
   
  with_folders:
   .push_back (node)
  sub_node in node.get_po_children_recursive ():
   sub_node.is_deleted ():
    
   sub_node is PixelOverAnimation or with_folders:
    .push_back (sub_node)
 res

 _request_update_animations_visibility (input: InputData, value):
 ! value:
  ()

 _update_animations_visibility (value, new_animation: PixelOverAnimation):
 ! value:
  
 node in get_all_animations ():
  node != new_animation:
   .input_object_visible.set_value (False)
 = new_animation if ! is_rest_mode () else None
 .emit (current_animation)


 _refresh_current_animation ():
 node in get_all_animations ():
  node.input_object_visible.get_value ():
   (True, node)
   
 = None
 .emit (current_animation)

 _create_po_node_manager (po_node_name: String, po_node_manager: PixelOverNodeManager, child_of: PixelOverNodeManager = None, select = True):
 po_node_name != '':
  .name = po_node_name
 .project_node = self
 child_of != None:
  .po_add_child (po_node_manager, None, po_node_manager.name)
 :
  po_node_manager is PixelOverCanvasManager and po_node_manager_cont.get_child_count () == 0:
   .add_child (po_node_manager, True)
   .input_object_name.set_default (po_node_manager.name)
   .input_object_name.set_value (po_node_manager.name)
   .create_po_node ()
  po_node_manager is PixelOverAnimationFolder:
   = po_node_manager
   .add_child (po_node_manager, True)
   .input_object_name.set_default (po_node_manager.name)
   .input_object_name.set_value (po_node_manager.name)
   .create_po_node ()
 po_node_manager.has_signal ('resource_ready'):

  .connect ('resource_ready', Callable (self, '_po_node_resource_ready').bind (po_node_manager), CONNECT_DEFERRED + CONNECT_ONE_SHOT)
 (po_node_manager, select)
 po_node_manager

 _input_shader_manager_value_changed (value, po_node_manager: PixelOverNodeManager):
 .request_update ()

 _input_shader_manager_request_create_new (po_node_manager: PixelOverNodeManager):
 ('', po_node_manager)
 .select_shader ()

 realign_canvas ():
 
 main_canvas and ! main_canvas.realigned:
  (Settings.canvas_halign.get_value (), main_canvas)
  (Settings.canvas_valign.get_value (), main_canvas)
  .set_object_pivot_percent_keep_rect_pos (Settings.canvas_pivot.get_value ())
  .realigned = True
  get_tree ().process_frame
  ()

 _wait_next_refresh ():
 RenderingServer.frame_post_draw
 main_canvas and ! main_canvas.is_canvas_refreshed ():
  RenderingServer.frame_post_draw

 queue_animated_images_anim: = []
 _po_node_resource_ready (po_node_manager: PixelOverNodeManager):
 main_canvas and Settings.image_fit_canvas.get_value ():
  .update_scale_from_canvas (main_canvas)

 Settings.image_detect_pa.get_value ():
  po_node_manager is PixelOverImageManager or po_node_manager is PixelOverImage3DManager:


   img: Image = po_node_manager.get_image ()
   img and img.get_width () < Settings.image_pa_max_size.get_value () and img.get_height () < Settings.image_pa_max_size.get_value ():
    .convert (Image.FORMAT_RGBA8)
    po_img = POImage.new ()
    p: PackedColorArray = po_img.get_palette_colors (po_img.generate_palette (img, Settings.image_pa_max_colors.get_value () + 2))
    final_pa: PackedColorArray = []
    last_p: Color = p [0]
    k in p:
     ! k.is_equal_approx (last_p):
      .push_back (k)
     = k
    final_pa.size () <= Settings.image_pa_max_colors.get_value ():
     .input_mipmaps.set_value (False)
     .input_filter.set_value (False)
     .input_sharp_bilinear.set_value (False)
     .input_pixel_scale.set_value (Settings.image_pa_default_pixel_scaling.get_value ())

 po_node_manager is PixelOverAnimatedSpriteManager or po_node_manager is PixelOverAnimatedImage3DManager:


  ('_begin_create_anim_animated_image', po_node_manager)
 po_node_manager is PixelOverNode3DManager:


  ()
  po_node_manager is PixelOverScene3DManager:
   ('_create_anim_from_scene3d', po_node_manager)
 _wait_next_refresh ()
 ()

 _begin_create_anim_animated_image (po_node_manager):
 ! is_instance_valid (po_node_manager):
  

 po_node_manager.get_meta ('skip_auto_animation', False):
  
 Settings.aimage_add_anim_ask.get_value ():
  (po_node_manager)
  
 busy: = False
 handled: = False
 k in Global.get_dialogs_cont ().get_children ():
  k is NewAnimDialog:
   k.po_node == po_node_manager:
    = True
   ! k.done:
    = True
 handled:
  
 busy:
  .push_back (po_node_manager)
 :
  tmp = load ('res://scene/editor/dialog/animated_image_new_anim_dialog.tscn').instantiate ()
  .connect ('confirm', Callable (self, '_create_anim_animated_image'))
  .add_dialog (tmp)
  .title = tr ('Animation for ') + Global.get_pretty_file_name (po_node_manager.get_object_name ())
  .init (po_node_manager)

 _create_anim_from_scene3d (po_node_manager: PixelOverScene3DManager):
 Settings.scene3d_create_anim.get_value ():
  k in po_node_manager.input_scene_animation.items:
   new_anim_name: String = k.value
   anim_length: float = po_node_manager.get_animation_length (new_anim_name)
   anim_length > 0.0:
    .init_hud ()
    new_anim: PixelOverAnimation = create_po_object ('animation', True, {'name': new_anim_name})
    ! new_anim:
     
    ('animation')
    .input_length.set_value (anim_length)

    key_params: = new_anim.get_new_key_parameter (po_node_manager, po_node_manager.input_scene_animation, -1, 0)
    .value = new_anim_name
    .add_key_from_obj (key_params, True)

    = key_params.duplicate ()
    .input = po_node_manager.input_scene_animation_position
    .value = 0
    .add_key_from_obj (key_params, True)

    = key_params.duplicate ()
    .time = anim_length
    .value = anim_length
    .add_key_from_obj (key_params, True)
    .request_update ()
 _create_auto_anim_animated_image (po_node_manager: PixelOverNodeManager):
 valid: = False
 create_new: bool = False
 update_length: bool = False
 update_fps: bool = False
 anim_name: String = Global.get_pretty_file_name (po_node_manager.get_object_name ()) + ' Animation'
 Settings.aimage_add_anim.get_value ():
  :
   ! animation_hud or get_all_animations ().is_empty ():
    = True
  :
   animation_hud and ! get_all_animations ().is_empty ():
    = True
  :
   = True
   = True
  :
   = True
 = Settings.aimage_update_length.get_value () == 1
 = Settings.aimage_update_fps.get_value () == 1
 (po_node_manager, valid, create_new, anim_name, update_length, update_fps)

 _create_anim_animated_image (po_node_manager: PixelOverNodeManager, valid: bool, create_new: bool, anim_name: String, update_length: bool, update_fps: bool):
 valid and po_node_manager.get ('input_image_frames'):
  .init_hud ()
  curr_anim: PixelOverAnimation = animation_hud.get_current_animation ()
  = get_all_animations ().is_empty () or create_new or curr_anim == None
  create_new:
   = create_po_object ('animation', True, {'name': anim_name})
   ('animation')

  time_max: = 0.0
  fps: = 30.0
  need_each_key: = False
  key_times: = []
  po_node_manager.input_image_frames.value is PixelOverResourceImageFrames:

   frames: ImageFrames = po_node_manager.input_image_frames.value.image_frames
   .push_back (0)
   min_delay: = -1.0
   k in frames.get_frame_count ():
    += frames.get_frame_delay (k)
    .push_back (time_max)
    min_delay == -1 or min_delay > frames.get_frame_delay (k):
     = frames.get_frame_delay (k)
    ! is_equal_approx (frames.get_frame_delay (k), min_delay):
     = True
   time_max == 0.0:
    = 1.0
   min_delay > 0.0:
    = 1.0 / min_delay
  po_node_manager.input_image_frames.value is Array:
   = 0.1 * po_node_manager.input_image_frames.value.size ()
   time_max == 0.0:
    = 1.0
   = ((po_node_manager.input_image_frames.value.size () / time_max))
  curr_anim:
   update_length or curr_anim.get_track_count () == 0:
    .input_length.set_value (time_max)
   update_fps or curr_anim.get_track_count () == 0:
    .input_fps.set_value (fps)
   need_each_key:
    k in key_times.size ():
     key_params: = curr_anim.get_new_key_parameter (po_node_manager, po_node_manager.input_frames, -1, key_times [k])
     .value = k + 1
     .add_key_from_obj (key_params, True)
   :
    key_params: = curr_anim.get_new_key_parameter (po_node_manager, po_node_manager.input_frames, -1, 0)
    .value = 1
    .add_key_from_obj (key_params, True)

    = key_params.duplicate ()
    .time = time_max
    .value = po_node_manager.input_frames.max_value + 1
    .add_key_from_obj (key_params, True)
   .request_update ()
 ! queue_animated_images_anim.is_empty ():
  ('_begin_create_anim_animated_image', queue_animated_images_anim.pop_front ())

 _init_po_node_manager (po_node_manager: PixelOverNodeManager, select: = True):
 .project_node = self
 po_node_manager.input_shader_manager:
  .input_shader_manager.connect ('value_changed', Callable (self, '_input_shader_manager_value_changed').bind (po_node_manager))
  .input_shader_manager.connect ('request_create_new', Callable (self, '_input_shader_manager_request_create_new').bind (po_node_manager))
 .connect (po_node_manager._update_comparison)
 (po_node_manager)
 (po_node_manager)
 .requested_selection.connect (po_node_manager_request_selection.bind (po_node_manager))
 .request_move.connect (_po_node_request_move, CONNECT_DEFERRED)
 .request_switch_tool.connect (set_tool_selected)
 .request_shader_selection.connect (shader_panel.request_selection_from_manager.bind (po_node_manager))
 .shader_selected.connect (shader_panel.shader_selected)
 po_node_manager is PixelOverCanvasManager:
  po_node_manager.po_node:
   .texture = po_node_manager.po_node.get_texture ()
   .update_texture ()

  .canvas_area_rect_changed.connect (canvas_area_rect_changed)
  .canvas_area_rect_changed.connect (_camera_frame_changed)
  .canvas_max_size_changed.connect (_canvas_max_size_updated)
  .canvas_max_size_changed.connect (_camera_frame_changed)
  .input_canvas_fit_childs.value_changed.connect (_camera_frame_changed.unbind (1))
  .canvas_rect_updated.connect (canvas_rect_updated)
  .canvas_position_changed.connect (_canvas_position_updated)
 .connect (po_node_manager.resync_with_canvas)
 main_canvas:
  .canvas_area_rect_changed.connect (po_node_manager.resync_with_canvas)
 .resync_with_canvas ()
 po_node_manager is PixelOverShader3DLayerManager:
  .camera_updated.connect (_canvas_axes_updated, CONNECT_DEFERRED)
 (po_node_manager)


 po_node_manager is PixelOverAnimation:
  animation_hud and ! po_node_manager.po_m_name_changed.is_connected (animation_hud._po_m_name_changed.unbind (1)):
   .po_m_name_changed.connect (animation_hud._po_m_name_changed.unbind (1))
   .tracks_order_completed.connect (func (): animation_hud.need_update_tree = True)
  .input_object_visible.request_to_set_value.connect (_request_update_animations_visibility)
  .input_object_visible.value_changed.connect (_update_animations_visibility.bind (po_node_manager))
  .deletion_updated.connect (_refresh_current_animation.unbind (1))
  select:
   (True, po_node_manager)
  :
   .input_object_visible.set_value (False)
 animation_hud:
  .po_node_ready.connect (animation_hud._po_m_with_transform_changed.bind (None, None, po_node_manager), CONNECT_DEFERRED)
 input in po_node_manager.inputs:
  .value_changed.connect (_input_value_changed.bind (input))
  input.id == 'object_zlayer':
   .update.connect (func (): zorder_panel.request_key_button_update ())
   .metadata_updated.connect (func (): zorder_panel.request_key_button_update ())
  input.can_undo_redo and animation_hud:
   po_node_manager is PixelOverNode2DManager or po_node_manager is PixelOverNode3DManager:
     .value_changed.connect (animation_hud._po_m_with_transform_changed.bind (input, po_node_manager), CONNECT_DEFERRED)
 po_node_manager is PixelOverShaderLayerManager or po_node_manager is PixelOverVisual2DManager:
  zorder_increment = po_project_settings_manager.input_zorder_autoincrement.get_value ()
  zorder_increment != 0:
   po_node_ordered: = get_po_nodes_ordered (po_node_manager.get_parent (), False, True).filter (func (po_node): return po_node != po_node_manager)
   ! po_node_ordered.is_empty ():
    po_node: PixelOverNodeManager
    zorder_increment > 0:
     = po_node_ordered.back ()
    :
     = po_node_ordered.front ()
    .input_object_zlayer.set_default_value (po_node.input_object_zlayer.get_value () + zorder_increment)
 select:
  .request_selection (True, True)
 .loading = False

 create_po_node_transform_tool (po_node_manager: PixelOverNodeManager, recursive = False):
 arr: Array = [po_node_manager]
 recursive:
  += po_node_manager.get_po_children_recursive ()
 p in arr:
  ! p.is_deleted () and p.auto_add_po_node and ! is_instance_valid (p.transform_tooltip):
   .create_transform_tool (self)
   p.transform_tooltip:
    p is PixelOverBone2DManager or p is PixelOverBone3DManager:
     .add_child (p.transform_tooltip)
    :
     .add_child (p.transform_tooltip)
    .update_selection ()
    .transform_tooltip.prepare_redraw ()
    .transform_tooltip.connect ('is_preparing_selection', Callable (self, '_update_tools_preparing_selection'))

 create_po_node_multi_select_manager ():
 main_canvas:
  po_multi_select_manager != None:
   .delete ()
   .queue_free ()
   = None
  new = po_multi_select_manager == None
  new_selecteds: Array = selected_po_node_managers
  new:
   last_selected = get_last_selected ()
   is_for_3d (last_selected):
    = PixelOverMulti3DSelectManager.new ()
   :
    = PixelOverMultiSelectManager.new ()

   .project_node = self
   .update_selected_po_managers (new_selecteds, last_selected)
   last_selected and last_selected.get_layer ():
    is_for_3d (last_selected):
     .get_layer ().po_add_child (po_multi_select_manager)
    :
     .get_layer ().po_add_child (po_multi_select_manager)
   :
    layers: Array = get_all_po_layers ()
    layers.is_empty ():
     
    .front ().po_add_child (po_multi_select_manager)

   (po_multi_select_manager)
   .init ()
   .init_po_node ()
   input in po_multi_select_manager.inputs:
    ! input in po_multi_select_manager.multi_inputs:
     input.can_undo_redo:
      .connect ('request_to_set_value', Callable (self, '_input_request_set_value'))
     input.is_animatable () and animation_hud:
      ._updated_animation (current_animation)
      .connect (input._updated_animation)
      animation_hud:
       .connect ('tracks_modified', Callable (input, '_animation_tracks_modified'))
       .position_changed.connect (input._animation_position_changed)
   animation_hud:
    .request_add_key.connect (animation_hud.add_key)
    .request_add_track.connect (animation_hud.set_track_default_value.bind (True))
  :
   .update_selected_po_managers (new_selecteds)

 is_for_3d (po_m: PixelOverNodeManager):
 ! po_m:
  ! axes_grid.mode_2d
 po_m is PixelOverNode3DManager or po_m is PixelOverShader3DLayerManager



 tree_item_collapsed (item: TreeItem):
 item:
  po_node_manager = item.get_metadata (0)
  po_node_manager is PixelOverNodeManager:
   .tree_item_collapsed.set_value (item.is_collapsed ())

 tree_button_pressed (item: TreeItem, column: int, id: int, mouse_button_index: int):
 item:
  po_node_manager = item.get_metadata (column)
  po_node_manager in selected_po_node_managers and po_multi_select_manager:
   last_selected = po_multi_select_manager.get_last_selected_po_manager ()
   .tree_button_pressed (id)
  :
   .tree_button_pressed (id)

 _drop_tree_item (items: Array, to_item: TreeItem, shift: int):
 child_of: PixelOverNodeManager
 to_item:
  = to_item.get_metadata (0)
 (child_of, shift)

 _move_po_node_to (child_of: PixelOverNodeManager, shift: int, po_nodes: = selected_po_node_managers):
 po_nodes.is_empty ():
  False
 valid_target = ! child_of in po_nodes
 params_do: = []
 params_undo: = []
 before_child = child_of
 child_of != None:
  shift != 0 and child_of.get_parent () is PixelOverNodeManager:
   = child_of.get_parent ()
  shift == 0:
   = None
  shift == 1:
   before_child.get_index () + 1 < child_of.get_child_count ():
    = child_of.get_child (before_child.get_index () + 1)
   :
    = None
 s_po_node_m_without_children = PixelOverNodeManager.remove_children_from_selected (po_nodes)
 selected_po_node_manager in reorder_selected (po_nodes, False):
  child_of == None and shift == 0 and selected_po_node_manager is PixelOverNode2DManager:
   = selected_po_node_manager.get_layer ()
   = None
  valid_target and selected_po_node_manager != child_of and selected_po_node_manager in s_po_node_m_without_children:
   (shift == 0) or shift == 1 or shift == -1:
    selected_po_node_manager.can_be_parent (child_of):
     .push_back ({'po_node': selected_po_node_manager, 'parent_po_node': child_of, 'before_child': before_child})
     after_child = selected_po_node_manager
     after_child.get_index () + 1 < selected_po_node_manager.get_parent ().get_child_count ():
      = selected_po_node_manager.get_parent ().get_child (after_child.get_index () + 1)
     :
      = None
     .push_front ({'po_node': selected_po_node_manager, 'parent_po_node': selected_po_node_manager.get_parent (), 'before_child': after_child})

 params_do.size () > 0:


  .create_action ('move Objects')
  .add_do_method (do_move_po_nodes.bind (params_do.duplicate ()))
  .add_undo_method (do_move_po_nodes.bind (params_undo.duplicate ()))
  ()

 get_all_po_layers_ordered (parent: PixelOverNodeManager = main_canvas) -> Array:
 ! parent:
  []
 po_nodes: = get_po_nodes_ordered (parent)
 all_po_layers: = []
 po_node in po_nodes:
  ! po_node is PixelOverShaderLayerManager:
   
  .push_back (po_node)
  sub_po_layer in get_all_po_layers_ordered (po_node):
   .push_back (sub_po_layer)
 all_po_layers

 get_all_flat_po_layers_ordered (parent: PixelOverNodeManager = main_canvas) -> Array:
 ! parent:
  []
 po_nodes: = get_po_nodes_ordered (parent)
 all_po_layers: = []
 po_node in po_nodes:
  ! po_node is PixelOverShaderLayerManager:
   
  .push_back (po_node)
 all_po_layers

 get_all_po_nodes_ordered (parent: PixelOverNodeManager = main_canvas, skip_others: = False) -> Array:
 ! parent:
  []
 po_nodes: = get_po_nodes_ordered (parent, False, skip_others)
 all_po_nodes: = []
 po_node in po_nodes:
  .push_back (po_node)
  ! po_node is PixelOverShaderLayerManager:
   
  sub_po_node in get_all_po_nodes_ordered (po_node, skip_others):
   .push_back (sub_po_node)
 all_po_nodes

 get_po_nodes_ordered (parent: PixelOverNodeManager, reverse: = False, skip_others: = False) -> Array:
 ! parent is PixelOverCanvasManager and ! parent is PixelOverShaderLayerManager:
  = parent.get_layer ()
 res: = []
 children: = parent.get_po_children ()
 zlayers: = []
 object_zlayer: = {}
 others: = []
 all_objects: = []
 object in children:
  ! object.is_deleted ():
   .push_back (object)
   ! object is PixelOverShaderLayerManager:
    sub_object in object.get_po_children_recursive ():
     .push_back (sub_object)
 object in all_objects:
  object is PixelOverVisual2DManager or object is PixelOverShaderLayerManager:
   zlayer: int = int (object.input_object_zlayer.value)
   zlayers.rfind (zlayer) == -1:
    .push_back (zlayer)
    [zlayer] = []
   reverse:
    [zlayer].push_front (object)
   :
    [zlayer].push_back (object)
  ! skip_others:
   reverse:
    .push_front (object)
   :
    .push_back (object)
 .sort ()
 reverse:
  .reverse ()
 l in zlayers:
  m in object_zlayer [l].size ():
   .push_back (object_zlayer [l] [m])
 l in others:
  .push_back (l)
 res







 count_po_loading: = 0

 po_node_start_loading (time: = 20.0):
 += 1
 (time)


 po_node_finish_loading (err):
 .need_display_error = err
 = int (max (0, count_po_loading - 1))
 count_po_loading == 0:
  ()


 start_loading (time: = 20.0):
 ! loading:
  = True
  tween_loading and tween_loading.is_running ():
   .kill ()
  tween_loading_scale and tween_loading_scale.is_running ():
   .kill ()
  = create_tween ().set_trans (Tween.TRANS_CUBIC).set_ease (Tween.EASE_IN_OUT)
  = create_tween ().set_trans (Tween.TRANS_CUBIC).set_ease (Tween.EASE_IN_OUT)
  tmp_val: float = loading_bar.value
  .tween_property (loading_bar, 'scale:y', 1, 0.2)
  tmp_val > 0:
   .tween_property (loading_bar, 'value', 0, 0.2)
  :
   .tween_property (loading_bar, 'value', 99, time)
  .tween_callback (_on_tween_loading_completed)
 finish_loading ():
 loading:
  = False


  tween_loading and tween_loading.is_running ():
   .kill ()
  tween_loading_scale and tween_loading_scale.is_running ():
   .kill ()
  = create_tween ().set_trans (Tween.TRANS_CUBIC).set_ease (Tween.EASE_IN_OUT)
  = create_tween ().set_trans (Tween.TRANS_CUBIC).set_ease (Tween.EASE_IN_OUT)
  .tween_property (loading_bar, 'value', 100, 0.5)
  .tween_property (loading_bar, 'scale:y', 1, 0.1)
  .tween_callback (_on_tween_loading_completed)
  thread.is_alive () or thread.is_started ():
   .wait_to_finish ()
  .emit (self)
  need_reload_resources:
   ()

 _need_reload_resources ():
 loading:
  = True
 :
  = False
  .reload_resources (self)

 _on_tween_loading_scale_completed ():
 loading_bar.scale.y < 0.5 and ! loading:
  .value = 0

 _on_tween_loading_completed ():
 loading_bar.value == 100 and ! loading:
  tween_loading_scale and tween_loading_scale.is_running ():
   .kill ()
  = create_tween ().set_trans (Tween.TRANS_CUBIC).set_ease (Tween.EASE_IN_OUT)

  .tween_property (loading_bar, 'scale:y', 0, 0.4)
  .tween_callback (_on_tween_loading_scale_completed)
  .value = 0
 loading and loading_bar.value == 0:
  tween_loading and tween_loading.is_running ():
   .kill ()
  = create_tween ().set_trans (Tween.TRANS_EXPO).set_ease (Tween.EASE_OUT)
  .tween_property (loading_bar, 'value', 75, 10.0)



 scroll_to_canvas ():
 main_canvas:
  .scroll_to_percent (main_canvas.get_global_position () / main_canvas.get_max_size ())

 canvas_area_rect_changed ():
 main_canvas:
  .auto_crop = main_canvas.input_canvas_fit_childs.get_value ()
  .canvas_rect = main_canvas.get_export_area_rect ()
  .origin_offset = main_canvas.get_global_position ()
  .material.set_shader_parameter ('origin', main_canvas.get_global_position ())
  ._update_origin ()

 _canvas_max_size_updated ():
 main_canvas:
  .canvas_rect = main_canvas.get_export_area_rect ()
 ._update_origin ()
 .update_zoom (False)
 .emit ()

 canvas_rect_updated (new_rect: Rect2):
 po_m in get_all_po_layers_recursive ():
  has_track: = False
  animation in get_all_animations ():
   animation.has_track (po_m, po_m.input_layer_draw):
    idx in animation.get_key_count (po_m, po_m.input_layer_draw):
     id: int = animation.get_key_id (po_m, po_m.input_layer_draw, idx)
     key_param: PixelOverAnimation.KeyParameter = animation.get_key_parameter (po_m, po_m.input_layer_draw, id)
     ! key_param:
      
     img_res = key_param.value
     img_res is PixelOverResourceImage:
      img = img_res.get_image ()
      img:
       = img.get_region (new_rect)
       new_resource: = PixelOverResources.add_and_get_resource (PixelOverResourceImage.new (), {'path': '', 'data': img}, self)
       .value = new_resource
       .add_key_from_obj (key_param, animation)
       = True
  ! has_track:
   img = po_m.input_layer_draw.get_image ()
   img:
    = img.get_region (new_rect)
    .input_layer_draw.request_set_value (img)


 _canvas_position_updated (new_pos: Vector2):
 main_canvas:
  .canvas_rect = main_canvas.get_export_area_rect ()
 .origin_offset = new_pos
 .material.set_shader_parameter ('origin', new_pos)
 ()

 _canvas_show_updated (new_value):

 ()

 _canvas_axes_updated ():
 ! axes_grid:
  
 last_po_node_manager = _get_axes_reference ()
 .mode_2d = ! is_for_3d (last_po_node_manager)
 (last_po_node_manager)
 .visible = axes_grid.mode_2d
 .visible = axes_grid.mode_2d
 .visible = axes_grid.mode_2d
 .visible = ! axes_grid.mode_2d
 .visible = ! axes_grid.mode_2d
 .visible = True
 .visible = True
 last_po_node_manager != None:

  po_layer = last_po_node_manager.get_layer ()
  ! axes_grid.mode_2d and po_layer is PixelOverShader3DLayerManager:


   .unprojected_axes = po_layer.get_unprojected_axes_3d ()
   '%viewport_rotation_tool'.queue_redraw ()

   projection_input: InputSelectData = po_layer.get_view_projection_input ()
   '%camera_view_toggle_button'.tooltip_text = tr (projection_input.get_selected_item ().get ('text', '')) + '\n' + tr ('camera_projection_tooltip')
   '%camera_view_toggle_button'.icon = Global.camera_orthogonal_icon if projection_input.get_value () == 1 else Global.camera_perspective_icon
   popup: PopupMenu = view_button.get_popup ()
   k in popup.get_item_count ():
    .set_item_disabled (k, popup.get_item_id (k) == projection_input.get_value ())

 ._update_origin ()
 ()


 _get_axes_reference ():
 reference = get_last_selected ()
 reference == None:
  = get_po_layer_when_active_shader ()
 reference




 _update_axes_grid_view (reference) -> void:
 view = None
 axes_grid.mode_2d and reference is PixelOverNodeManager:
  = reference.get_camera_view ()
 .view = view

 _prepare_redraw_object_tools ():
 k in bone_tool_cont.get_children ():
  .prepare_redraw ()
 k in transform_tooltips_cont.get_children ():
  .prepare_redraw ()

 _transform_tools_redraw_pending: = False


 redraw_transform_tools ():
 _transform_tools_redraw_pending:
  
 = True
 .call_deferred ()

 _redraw_transform_tools ():
 = False
 (_get_axes_reference ())
 ._update_origin ()
 ()
 k in selected_tool_cont.get_children ():
  k is TransformTool:
   .prepare_redraw ()

 init_zoom ():
 .min_value = scroll_container.zoom_min * 100
 .max_value = scroll_container.zoom_max * 100
 .set_value (scroll_container.zoom * 100)
 popup: PopupMenu = zoom_slider_edit.get_parent ().get_node ('menu_button').get_popup ()
 k in zooms:
  .add_item (str (int (k * 100)) + '%')
  .set_item_metadata (popup.get_item_count () - 1, k)
 .connect ('id_pressed', Callable (self, '_zoom_menu_id_pressed'))

 _zoom_menu_id_pressed (idx: int):
 popup: PopupMenu = zoom_slider_edit.get_parent ().get_node ('menu_button').get_popup ()
 .set_zoom (popup.get_item_metadata (idx), False)




 _on_slider_line_edit_zoom_value_changed (new_value):
 .set_zoom (new_value / 100)

 _on_icon_toggled (button_pressed):
 button_pressed and is_equal_approx (scroll_container.zoom, 1.0):
  .button_pressed = False
 ! button_pressed and ! is_equal_approx (scroll_container.zoom, 1.0):
  .set_zoom (1.0, False)


 _zoom_changed ():
 ! is_equal_approx (scroll_container.zoom, 1.0):
  .button_pressed = True
 :
  .button_pressed = False
 .set_value (scroll_container.zoom * 100)
 .material.set_shader_parameter ('zoom_value', scroll_container.zoom)
 .material.set_shader_parameter ('zoom', scroll_container.zoom)

 _window_size_changed ():
 scroll_percent = scroll_container.get_scroll_percent ()
 get_tree ().process_frame
 .scroll_to_percent (scroll_percent)

 _release_focus ():
 current_focus_control = get_viewport ().gui_get_focus_owner ()
 current_focus_control:
  .release_focus ()

 cumulated_grab_scroll: float
 scrolled: bool = False
 rot: = Vector2.ZERO
 _input (event):
 ! visible:
  
 tool_selected == Global.TOOL.draw:
  drawer:
   handled = drawer.handle_event (event, _is_mouse_inside (main_view_container))
   handled:
    

 _is_mouse_inside (main_view_container):
  Settings.keybinding_select_all.is_match (event) and event.is_pressed ():
   tool_selected == Global.TOOL.deform:
    k in selected_tool_cont.get_children ():
     .select_all_grabbers ()
   :
    k in bone_tool_cont.get_children ():
     k.linked_po_node:
      .linked_po_node.request_selection (True, False)
    k in transform_tooltips_cont.get_children ():
     k.linked_po_node:
      .linked_po_node.request_selection (True, False)
  Settings.keybinding_editor_deselect_all.is_match (event) and event.is_pressed ():
   ()
   ()
  Settings.keybinding_editor_rest_pose.is_match (event) and event.is_pressed ():
   .request_set_value (1 - input_rest_pose_mode_data.get_value ())
  t in tools_button_group.get_buttons ():
   get_viewport ().gui_get_focus_owner () is LineEdit:
    
   get_viewport ().gui_get_focus_owner () is TextEdit:
    
   t.input_shortcut_hold and t.input_shortcut_hold.is_match (event):
    event.is_pressed ():
     tool_selected != t.tool_id:
      (t.tool_id)
    :
     tool_selected == t.tool_id:
      (last_tool_selected)
 _is_mouse_inside_panel ('animation'):
  animation_hud:
   .handle_event (event)
 _is_mouse_inside_panel ('shader'):
  shader_panel.selected_shader:
   .selected_shader.handle_event (event)
 _is_mouse_inside_panel (['object', 'materials', 'particles']):
  selected_po_node_manager = get_po_node_selected_or_group ()
  selected_po_node_manager:
   .handle_event (event)

 Settings.keybinding_editor_zoomout.is_match (event) and event.is_pressed ():
  new_zoom = Global.stepify_custom (scroll_container.zoom, 0.5, Global.STEPTYPE.flooring)
  is_equal_approx (new_zoom, scroll_container.zoom):
   = max (new_zoom - 0.5, 0.01)
  .set_zoom (new_zoom)
 Settings.keybinding_editor_zoomin.is_match (event) and event.is_pressed ():
  new_zoom = Global.stepify_custom (scroll_container.zoom, 0.5, Global.STEPTYPE.ceiling)
  is_equal_approx (new_zoom, scroll_container.zoom):
   = min (new_zoom + 0.5, 10)
  .set_zoom (new_zoom)
 event.get ('position') != None:
  animation_hud:
   .disable_shortcuts (! _is_mouse_inside_panel ('animation'))
  ()
  _is_mouse_inside (main_view_container):
   tmp = clamp (scroll_container.zoom / 10, 0.01, 10.0)
   event.is_action_pressed ('scroll_up'):
    .set_zoom (scroll_container.zoom + tmp)
   event.is_action_pressed ('scroll_down'):
    .set_zoom (scroll_container.zoom - tmp)
   event is InputEventMagnifyGesture:
    f = (1.0 - event.factor)
    s = -1 if f > 0 else 1;
    = clamp (scroll_container.zoom * abs (f), 0.01, 10.0)
    .set_zoom (scroll_container.zoom + tmp * s)

 po_layer = get_last_selected ().get_layer () if get_last_selected () else None
 event is InputEventMouseButton:
  _is_mouse_inside (main_view_container):
   event.button_index == MOUSE_BUTTON_RIGHT:
    ! event.pressed:
     ! scrolled:
      tool_selected:
       .TOOL.deform:
        k in selected_tool_cont.get_children ():
         k.has_method ('show_menu'):
          .show_menu ()
       .TOOL.draw:
        
       :
        ()
    :
     = False
  event.button_index == MOUSE_BUTTON_LEFT:
   ! event.pressed:
    .merge_wait_ms = 400
  event.button_index == MOUSE_BUTTON_MIDDLE or (event.button_index == MOUSE_BUTTON_RIGHT and tool_selected != Global.TOOL.draw):
   event.pressed:
    _is_mouse_inside (main_view_container):
     ! axes_grid.mode_2d and Input.is_key_pressed (KEY_SHIFT) and po_layer:
      = po_layer.get_rot2d_from_camera ()
     = True
     = get_global_mouse_position ()
     = 0
   :
    = False
    = 0
 event is InputEventMouseMotion and (Input.is_mouse_button_pressed (MOUSE_BUTTON_MIDDLE) or (Input.is_mouse_button_pressed (MOUSE_BUTTON_RIGHT) and tool_selected != Global.TOOL.draw)):
  grab_scrolling:
   ! axes_grid.mode_2d and Input.is_key_pressed (KEY_SHIFT) and po_layer:
    radians_per_pixel = deg_to_rad (0.25)
    relative = grab_scroll - get_global_mouse_position ()
    -= relative * radians_per_pixel
    .y = clamp (rot.y, - PI / 2, PI / 2)
    .set_view_basis (po_layer.rot2d_camera_basis (rot))
   :
    .add_scroll (grab_scroll - get_global_mouse_position ())
   += grab_scroll.distance_to (get_global_mouse_position ())
   = get_global_mouse_position ()
   cumulated_grab_scroll > 4:
    = True
   ! scroll_container.get_global_rect ().has_point (get_global_mouse_position ()):
    .warp_mouse (scroll_container.get_local_mouse_position ().posmodv (scroll_container.size))
    = get_global_mouse_position ()
 event is InputEventPanGesture:
  _is_mouse_inside (main_view_container):
   .add_scroll (event.delta * scroll_container.get_scrollbars_page () / 16)

 get_real_zoom () -> float:
 img_cont.size.x / get_canvas_max_size ().x if main_canvas else scroll_container.zoom

 get_canvas_size () -> Vector2:
 main_canvas:
  main_canvas.input_area_size.get_value ()
 Vector2.ZERO

 get_canvas_rect () -> Rect2:
 main_canvas:
  Rect2 (main_canvas.po_node.get_edges () [0], get_canvas_size ())
 Rect2 (Vector2.ZERO, Vector2.ZERO)


 get_camera_frame_rect () -> Rect2:
 main_canvas == None:
  Rect2 ()
 main_canvas.input_canvas_fit_childs.get_value ():
  Rect2 (Vector2.ZERO, get_canvas_max_size ())
 main_canvas.get_export_area_rect ()

 _camera_frame_changed ():
 group in ['pixel_over_camera2d_manager', 'pixel_over_camera3d_manager']:
  k in get_tree ().get_nodes_in_group (group):
   k.project_node == self and ! k.is_deleted ():
    .update_transform ()
 ()

 is_camera_result () -> bool:
 ! po_project_settings_manager:
  False
 po_project_settings_manager.input_view_camera_result.get_value ()


 update_layer_cameras () -> void:
 main_canvas == None:
  
 .apply_camera_to_sub_layers (main_canvas)

 get_canvas_max_size () -> Vector2:
 main_canvas:
  main_canvas.get_max_size ()
 Vector2.ZERO

 get_canvas_pos (global_pos: Vector2 = get_global_mouse_position ()) -> Vector2:
 offset = img_cont.global_position
 (global_pos - offset) / get_real_zoom ()

 get_canvas_pos_offset (global_pos: Vector2 = get_global_mouse_position ()) -> Vector2:
 pos: Vector2 = get_canvas_pos (global_pos)
 main_canvas:
  -= main_canvas.get_global_position ()
 pos

 get_canvas_offset ():
 main_canvas:
  main_canvas.get_global_position ()
 Vector2.ZERO



 get_canvas_pos_offset_for (po_m, global_pos: Vector2 = get_global_mouse_position ()) -> Vector2:
 view = po_m.get_camera_view () if po_m is PixelOverNodeManager else None
 view != None:
  view.affine_inverse () * get_canvas_pos (global_pos)
 get_canvas_pos_offset (global_pos)

 get_global_pos_from_canvas (canvas_pos: Vector2) -> Vector2:
 offset = img_cont.global_position
 (canvas_pos) * get_real_zoom () + offset


 update_selection (global_selection_end_pos: Vector2 = get_global_pos_from_canvas (selection_end_pos)):
 ! is_current_tool_can_select ():
  ()
  

 mouse_pos = global_selection_end_pos
 = get_canvas_pos (global_selection_end_pos)
 global_selection_start_pos = get_global_pos_from_canvas (selection_start_pos)

 (rect_selection.visible) and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  tool_selected == Global.TOOL.deform:
   ! Input.is_key_pressed (KEY_SHIFT):
    k in selected_tool_cont.get_children ():
     .unselect_all_grabbers ()
  :
   ! Input.is_key_pressed (KEY_SHIFT):
    ()
  .visible = True


  mouse_pos.x < global_selection_start_pos.x:
   .global_position.x = mouse_pos.x
   .size.x = global_selection_start_pos.x - rect_selection.global_position.x
  :
   .global_position.x = global_selection_start_pos.x
   .size.x = mouse_pos.x - global_selection_start_pos.x
  mouse_pos.y < global_selection_start_pos.y:
   .global_position.y = mouse_pos.y
   .size.y = global_selection_start_pos.y - rect_selection.global_position.y
  :
   .global_position.y = global_selection_start_pos.y
   .size.y = mouse_pos.y - global_selection_start_pos.y
  rect: Rect2 = rect_selection.get_global_rect ()
  tool_selected == Global.TOOL.deform:
   k in selected_tool_cont.get_children ():
    i in k.get_node ('grabbers_cont').get_children ():
     .prepare_selection (rect.has_point (i.global_position))
  _is_tool_allow_selection ():

   n in get_po_children_recursive ():
    ! n.is_selected () and n.po_node and n.transform_tooltip and n.transform_tooltip.is_selectionable () and n.po_node.get_edges ():
     ! n is PixelOverCanvasManager:
      to_be_selected = True
      e in n.po_node.get_edges ():
       ! n is PixelOverCanvasManager and ! n is PixelOverNode3DManager:

        = n.get_canvas_view_transform () * e
       e_local = get_global_pos_from_canvas (e)
       ! rect.has_point (e_local):
        = False
      .prepare_selection (to_be_selected)



 _update_tools_preparing_selection ():
 .hide ()
 ! is_current_tool_can_select ():
  
 selection_label = selection_cont.get_node ('selection_label')
 .text = ''

 under_selection: = []
 n in get_po_children_recursive ():
  is_instance_valid (n.transform_tooltip) and n.transform_tooltip.prepare_selection:
   .push_back (n)
 ! under_selection.is_empty ():
  .show ()
  under_selection.size () == 1:
   .text = Global.get_pretty_file_name (under_selection.front ().get_object_name ())
  :
   .text = str (under_selection.size ()) + ' ' + tr ('objects')
 apply_selection ():
 rect_selection and rect_selection.visible:
  .visible = False
  tool_selected == Global.TOOL.deform:
   k in selected_tool_cont.get_children ():
    i in k.get_node ('grabbers_cont').get_children ():
     i.prepared_selection:
      .selected = True
  main_canvas:
   at_least_select: = False
   n in get_po_children_recursive ():
    ! n.is_selected () and n.transform_tooltip and n.transform_tooltip.prepare_selection:
     .request_selection (True, False)
     = True
   ! at_least_select and rect_selection.size.length () <= 0 and main_canvas and can_canvas_select and po_project_settings_manager.input_select_canvas.get_value ():
    main_canvas.get_export_area_rect ().has_point (get_canvas_pos ()):
     .request_selection (True, True)
 can_canvas_select: = False
 _on_center_container_gui_input (event):
 event is InputEventMouseButton:
  event.button_index == MOUSE_BUTTON_LEFT:
   event.pressed:
    = selected_po_node_managers.is_empty ()
    tool_selected == Global.TOOL.move:
     = True
     = get_global_mouse_position ()
    tool_selected == Global.TOOL.mouse or tool_selected == Global.TOOL.transform:
     (Global.TOOL.mouse)
    tool_selected == Global.TOOL.create_container_3d:
     tmp = create_po_object ('node3d')
     pos = get_canvas_pos_offset_for (tmp)
     .set_global_position (pos)
    tool_selected == Global.TOOL.create_shape or tool_selected == Global.TOOL.create_shape_3d:
     tmp: PixelOverNodeManager
     tool_selected == Global.TOOL.create_shape_3d:
      = create_po_object ('shape3d', False)
     :
      = create_po_object ('shape', False)
     tmp_button = button_create_shape if tool_selected == Global.TOOL.create_shape else button_create_shape_3d
     .metadata = tmp
     .prepare_selection (True)
     = get_canvas_pos_offset_for (tmp)
     = selection_start_pos.round ()
     tmp is PixelOverNodeManager:
      .set_global_position (selection_start_pos)
     tmp is PixelOverNode2DManager:
      .set_global_size (Vector3.ZERO)
    tool_selected == Global.TOOL.create_bezier:
     ! get_last_selected () is PixelOverBezierShapeManager:
      tmp = create_po_object ('beziershape', False)
      .metadata = tmp
      .prepare_selection (True)
      = get_canvas_pos_offset_for (tmp)
      = selection_start_pos.round ()
      tmp is PixelOverNodeManager:
       .set_global_position (selection_start_pos)

       .input_bezier_points.request_set_value ([InputBezierPointsData.make_point (Vector2.ZERO)])
    tool_selected == Global.TOOL.create_line:
     ! get_last_selected () is PixelOverLineManager:
      tmp = create_po_object ('line', False)
      .metadata = tmp
      .prepare_selection (True)
      = get_canvas_pos_offset_for (tmp)
      = selection_start_pos.round ()
      tmp is PixelOverNodeManager:
       .set_global_position (selection_start_pos)

       .input_bezier_points.request_set_value ([InputBezierPointsData.make_point (Vector2.ZERO)])
    tool_selected == Global.TOOL.create_text:
     tmp = create_po_object ('text2d' if axes_grid.mode_2d else 'text3d', False)
     .metadata = tmp
     .prepare_selection (True)
     = get_canvas_pos_offset_for (tmp)
     = selection_start_pos.round ()
     tmp:
      .set_global_position (selection_start_pos)
    tool_selected == Global.TOOL.create_bone:
     tmp = create_po_object ('bone2d' if axes_grid.mode_2d else 'bone3d', False)
     .metadata = tmp
     = get_canvas_pos_offset_for (tmp)
     = selection_start_pos.round ()
     tmp:
      .set_global_position (selection_start_pos)
    tool_selected == Global.TOOL.set_parent:
     ()
    is_current_tool_can_select ():
     = get_canvas_pos ()
     .visible = True
     (get_global_mouse_position ())

   :
    button_create_shape.metadata:
     .metadata.request_selection (True, True)
     .metadata.update_max_size ()
     .metadata = None
    button_create_shape_3d.metadata:
     .metadata.request_selection (True, True)
     .metadata = None
    button_create_text.metadata:
     .metadata.request_selection (True, True)
     input_text = button_create_text.metadata.input_text
     .metadata = None
     get_tree ().process_frame
     get_tree ().process_frame
     .requiert_focus ()
    button_create_bone.metadata:
     .metadata.request_selection (True, True)
     .metadata = None
    button_create_bezier.metadata:


     .metadata.request_selection (True, True)
     .metadata = None
    button_create_line.metadata:
     .metadata.request_selection (True, True)
     .metadata = None
    = False
    ()
 event is InputEventMouseMotion and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  tool_selected == Global.TOOL.move:
   grab_scrolling:
    .add_scroll (grab_scroll - get_global_mouse_position ())
    = get_global_mouse_position ()
    ! scroll_container.get_global_rect ().has_point (get_global_mouse_position ()):
     .warp_mouse (scroll_container.get_local_mouse_position ().posmodv (scroll_container.size))
     = get_global_mouse_position ()
  is_current_tool_can_select ():
   (get_global_mouse_position ())
  tool_selected == Global.TOOL.create_shape_3d:
   tmp = button_create_shape_3d.metadata
   tmp:
    new_global_pos: Vector2 = get_canvas_pos_offset_for (tmp)
    diff = new_global_pos.distance_to (selection_start_pos)
    .input_object_global_scale_3d.request_set_value (Vector3.ONE * diff * 2)
  tool_selected == Global.TOOL.create_text:
   tmp = button_create_text.metadata
   tmp is PixelOverText2DManager:
    new_global_pos: Vector2 = get_canvas_pos_offset_for (tmp)
    pivot_percent: Vector2 = tmp.input_object_pivot_percent.get_value ()
    start_local_pos = tmp.to_parent_local2d (selection_start_pos)
    new_local_pos = tmp.to_parent_local2d (new_global_pos)
    new_size = (start_local_pos - new_local_pos).abs ()
    .input_text_box_size.request_set_value (new_size)
    min_pos = start_local_pos.min (new_local_pos)
    .input_object_position.request_set_value (min_pos + new_size * pivot_percent)
  tool_selected == Global.TOOL.create_shape:
   tmp = button_create_shape.metadata
   tmp:
    new_global_pos: Vector2 = get_canvas_pos_offset_for (tmp)
    new_size: Vector2
    pivot_percent: Vector2 = tmp.input_object_pivot_percent.get_value ()
    start_local_pos = tmp.to_parent_local2d (selection_start_pos)
    new_local_pos = tmp.to_parent_local2d (new_global_pos)
    .input_object_position.request_set_value (start_local_pos)
    selection_start_pos.y > new_local_pos.y and pivot_percent.y == 0:
     .set_global_position (Vector2 (tmp.input_object_position.get_value ().x, new_local_pos.y))
    selection_start_pos.y < new_local_pos.y and pivot_percent.y == 1:
     .set_global_position (Vector2 (tmp.input_object_position.get_value ().x, new_local_pos.y))
    selection_start_pos.x > new_local_pos.x and pivot_percent.x == 0:
     .set_global_position (Vector2 (new_local_pos.x, tmp.input_object_position.get_value ().y))
    selection_start_pos.x < new_local_pos.x and pivot_percent.x == 1:
     .set_global_position (Vector2 (new_local_pos.x, tmp.input_object_position.get_value ().y))
    shape_pos = tmp.input_object_position.get_value ()
    = (new_local_pos - shape_pos) * tmp.get_inv_pivot_percent ()
    pivot_percent.x >= 1:
     .x = (shape_pos - start_local_pos).x * tmp.get_inv_pivot_percent ().x
    pivot_percent.y >= 1:
     .y = (shape_pos - start_local_pos).y * tmp.get_inv_pivot_percent ().y
    start_local_pos.y > new_local_pos.y:
     .y = (start_local_pos.y - new_local_pos.y) * (tmp.get_inv_pivot_percent ().y)
    start_local_pos.x > new_local_pos.x:
     .x = (start_local_pos.x - new_local_pos.x) * (tmp.get_inv_pivot_percent ().x)
    tmp.get_parent () is PixelOverNode2DManager:
     = tmp.get_parent ().get_global_scale () * new_size
    .x = max (new_size.x, 1)
    .y = max (new_size.y, 1)
    .set_global_size (Vector3 (new_size.x, new_size.y, new_size.x / new_size.y))

  tool_selected == Global.TOOL.create_bone:
   tmp = button_create_bone.metadata
   new_target_pos: Vector2 = get_canvas_pos_offset_for (tmp)
   tmp is PixelOverBone2DManager:
    new_parent_target_pos = tmp.to_parent_local2d (new_target_pos)
    .input_object_rotation.request_set_value (rad_to_deg (Vector2.RIGHT.angle_to (new_parent_target_pos - tmp.input_object_position.get_value ())))
    new_local_target_pos = tmp.to_local2d (new_target_pos)
    .input_bone_length.request_set_value (new_local_target_pos.length ())
   tmp is PixelOverBone3DManager:
    pos3d = PixelOverGeometry3D.get_projected (tmp.get_camera_3d (), new_target_pos - tmp.get_layer ().po_node.get_canvas_position ())
    t = tmp.get_global_transform ().looking_at (pos3d, Vector3.UP)
    .set_global_basis (Basis (t.basis.x, - t.basis.z, t.basis.y), True)
    .set_scale_3d (Vector3.ONE * 100)
    .input_bone_length.request_set_value (tmp.po_node.to_local (pos3d).length ())
 :
  ()


 is_current_tool_can_select () -> bool:
 tool_selected == Global.TOOL.mouse:
  True
 tool_selected == Global.TOOL.deform:
  True
 False

 toggle_panel (panel: Control, show: bool):
 scroll_percent = scroll_container.get_scroll_percent ()
 .visible = show
 get_tree ().process_frame
 .scroll_to_percent (scroll_percent)

 _on_button_hide_left_panel_toggled (button_pressed):
 '%button_hide_left_panel'.icon = Global.arrow_right_icon if button_pressed else Global.arrow_left_icon
 (left_panels, ! button_pressed)


 _on_button_hide_right_panel_toggled (button_pressed):
 '%button_hide_right_panel'.icon = Global.arrow_right_icon if ! button_pressed else Global.arrow_left_icon
 (right_panels, ! button_pressed)




 _on_button_toolbar_toggled (button: Button):
 (button.tool_id)

 _deform_subtool_main_mode_updated ():
 tool_selected == Global.TOOL.deform:
  .visible = deform_subtool_cont.get_main_mode () == 2



 _is_bezier_pen_object (k) -> bool:

 k.is_in_group ('pixel_over_bezier_shape_manager') or k.is_in_group ('pixel_over_line_manager')

 _update_deform_panels ():
 tool_selected != Global.TOOL.deform:
  
 bezier_selected: = False
 has_shape: = False
 k in selected_po_node_managers:
  _is_bezier_pen_object (k) and ! k.input_mesh2d.get_value ():
   = True
  k.is_in_group ('pixel_over_bezier_shape_manager'):
   = True
 .visible = ! bezier_selected
 .visible = bezier_selected

 .get_popup ().set_item_disabled (0, ! has_shape)
 .show ()
 bezier_handles_cont.visible = bezier_selected
 .visible = ! bezier_selected

 _bezier_menu_pressed (id: int):
 id:
  :
   k in selected_po_node_managers:
    k is PixelOverVisual2DManager:
     .input_mesh2d.request_set_value (True)
   ()
   ()
   .create_generation_dialog ()

 _bezier_align_pressed (id: int):
 axis: = 0 if id in [0, 1, 2] else 1
 frac: float = [0.0, 0.5, 1.0] [id % 3]
 k in selected_po_node_managers:
  k.has_method ('align_points_to_origin'):
   .align_points_to_origin (axis, frac)


 _update_cursor (_v = None):
 .update_mouse (CURSOR_CROSS)
 tool_selected:
  .TOOL.mouse, Global.TOOL.transform, Global.TOOL.deform:
   .update_mouse (CURSOR_ARROW)
  .TOOL.move:
   .set_cursor_hand (CURSOR_CROSS)
  .TOOL.create_shape, Global.TOOL.create_shape_3d, Global.TOOL.create_bone, Global.TOOL.create_container_3d, Global.TOOL.create_text, Global.TOOL.create_bezier, Global.TOOL.create_line:
   .set_cursor_add_mouse (CURSOR_CROSS)
  .TOOL.set_parent:
   .set_cursor_reparent (CURSOR_CROSS)
  .TOOL.draw:
   .set_cursor_cross ()
   draw_subtool_group.get_pressed_button ():
    :
     .set_cursor_color_picker (CURSOR_CROSS)
  :
   .set_cursor_cross ()


 set_tool_selected (value: int):
 button in tools_button_group.get_buttons ():
  button.tool_id == value and ! button.button_pressed:
   .button_pressed = True
   
 value == tool_selected:
  
 = tool_selected
 = value


 .show ()
 .hide ()
 .hide ()
 .hide ()
 .hide ()
 .hide ()
 .hide ()
 .hide ()
 .hide ()
 .hide ()
 .hide ()
 .show ()
 ()
 tool_selected:
  .TOOL.mouse:
   .show ()
   = get_canvas_pos ()
   ! Input.is_key_pressed (KEY_SHIFT):
    ()
   .show ()
  .TOOL.draw:
   ! drawer:
    = Drawer.new ()
    .project_node = self
    (drawer)
    input: InputData in drawer.inputs:
     input.can_undo_redo:
      .request_to_set_value.connect (_input_request_set_value)
   .hide ()
   .hide ()
   .show ()
   .show ()
   .show ()
   .show ()
  .TOOL.transform:
   .visible = True
   .show ()
  .TOOL.create_bezier, Global.TOOL.create_line:
   .show ()
   .hide ()
   .hide ()
  .TOOL.deform:
   .show ()
   .hide ()
   ()
   k in selected_po_node_managers:
    k is PixelOverVisual2DManager and ! _is_bezier_pen_object (k):
     .input_mesh2d.request_set_value (True)
  .TOOL.set_parent:
   .show ()
 drawer:
  .refresh.call_deferred ()


 _is_creation_tool () or tool_selected == Global.TOOL.set_parent:
  .request_set_value (0)
 k in bone_tool_cont.get_children ():
  .set_mesh_po_node (None)
  .set_selectionable (_is_tool_allow_selection ())
 k in transform_tooltips_cont.get_children ():
  .set_selectionable (_is_tool_allow_selection () and k.linked_po_node != main_canvas)

  transform_tooltips_cont.visible:
   .prepare_redraw ()
 ()
 ()
 ()

 _is_creation_tool () -> bool:
 tool_selected:

  .TOOL.create_shape, Global.TOOL.create_bone, Global.TOOL.create_shape, Global.TOOL.create_shape_3d, Global.TOOL.create_container_3d, Global.TOOL.create_text, Global.TOOL.create_bezier, Global.TOOL.create_line:
   True
  :
   False

 _is_tool_allow_selection () -> bool:
 _is_creation_tool ():
  False
 tool_selected:

  .TOOL.move:
   False
  :
   True

 _is_tool_edit_object () -> bool:
 tool_selected:
  .TOOL.deform, Global.TOOL.draw, Global.TOOL.transform, Global.TOOL.create_bezier, Global.TOOL.create_line:
   True
 False

 _input_rest_pose_mode_data_value_changed (value):
 value == 1:
  ('animation')
 :
  .collapse ()
 .visible = value == 1
 .set_key_button_visible (value == 1)
 ()

 k in get_po_children_recursive ():
  k.has_method ('is_constraint_copy_transform') and k.is_constraint_copy_transform ():
   .update_transform ()

  k.has_method ('is_top_chain_ik') and k.is_top_chain_ik ():
   ._update_chain_constraint ()

 _update_comparison (_val = True):
 compare_input = po_project_settings_manager.input_compare
 compare_input:
  .visible = compare_input.value
  .visible = compare_input.value
  '%swap_panel'.visible = compare_input.value
  .emit ()

 _palette_manage (value: bool):
 

 init_subtools ():
 .set_tooltip_text ('Pivot')
 popup: PopupMenu = pivot_button.get_popup ()
 .add_item ('Pivot')
 .set_item_disabled (0, True)
 .add_icon_item (Global.pivot_top_left_icon, 'Top Left', 0)
 .add_icon_item (Global.pivot_top_center_icon, 'Top Center', 1)
 .add_icon_item (Global.pivot_top_right_icon, 'Top Right', 2)
 .add_separator ()
 .add_icon_item (Global.pivot_center_left_icon, 'Center Left', 3)
 .add_icon_item (Global.pivot_center_center_icon, 'Center', 4)
 .add_icon_item (Global.pivot_center_right_icon, 'Center Right', 5)
 .add_separator ()
 .add_icon_item (Global.pivot_bottom_left_icon, 'Bottom Left', 6)
 .add_icon_item (Global.pivot_bottom_center_icon, 'Bottom Center', 7)
 .add_icon_item (Global.pivot_bottom_right_icon, 'Bottom Right', 8)
 .connect ('id_pressed', Callable (self, '_pivot_pressed'))

 .set_tooltip_text ('Alignment')
 = alignment_button.get_popup ()
 .hide_on_item_selection = False
 .add_item ('Align Horizontally')
 .set_item_disabled (0, True)
 .add_icon_item (Global.align_h_left_icon, 'Left', 0)
 .add_icon_item (Global.align_h_center_icon, 'Center', 1)
 .add_icon_item (Global.align_h_right_icon, 'Right', 2)
 .add_separator ()
 .add_item ('Align Vertically')
 .set_item_disabled (5, True)
 .add_icon_item (Global.align_v_top_icon, 'Top', 3)
 .add_icon_item (Global.align_v_center_icon, 'Center', 4)
 .add_icon_item (Global.align_v_bottom_icon, 'Bottom', 5)
 .connect ('id_pressed', Callable (self, '_align_pressed'))

 = move_button.get_popup ()
 .add_item ('Up')
 .set_item_disabled (0, True)
 .add_icon_item (Global.move_foreground_icon, 'Move to top', ZOrderPanel.ZOrderMenu.MOVE_TOP)
 .add_icon_item (Global.move_up_icon, 'Move up', ZOrderPanel.ZOrderMenu.MOVE_UP)
 .add_separator ()
 .add_item ('Down')
 .set_item_disabled (4, True)
 .add_icon_item (Global.move_down_icon, 'Move down', ZOrderPanel.ZOrderMenu.MOVE_DOWN)
 .add_icon_item (Global.move_background_icon, 'Move to bottom', ZOrderPanel.ZOrderMenu.MOVE_BOTTOM)
 .id_pressed.connect (zorder_panel.move_zvalue_selected_objects)

 = rest_pose_mode_dropdown.get_popup ()
 .add_icon_item (Global.big_arrow_right_icon, 'bone_rest_reset')
 .set_item_disabled (0, True)
 .add_item ('Selected objects only', 0)
 .add_item ('All objects', 1)
 .add_separator ()
 .add_icon_item (Global.big_arrow_left_icon, 'bone_rest_set')
 .set_item_disabled (4, True)
 .add_item ('Selected objects only', 2)
 .add_item ('All objects', 3)
 .connect ('id_pressed', Callable (self, '_rest_pose_pressed'))

 = view_button.get_popup ()
 .add_item ('Orthogonal', 1)
 .set_item_shortcut (popup.get_item_count () - 1, Settings.keybinding_camera_viewmode.get_value (), True)
 .add_item ('Perspective', 0)
 .set_item_shortcut (popup.get_item_count () - 1, Settings.keybinding_camera_viewmode.get_value (), True)
 .connect ('id_pressed', Callable (self, '_view_button_pressed'))

 '%camera_view_toggle_button'.shortcut = Settings.keybinding_camera_viewmode.get_value ()

 = preset_button.get_popup ()
 .add_item ('Top view', 0)
 .set_item_shortcut (popup.get_item_count () - 1, Settings.keybinding_camera_topview.get_value (), True)
 .add_item ('Bottom view', 1)
 .set_item_shortcut (popup.get_item_count () - 1, Settings.keybinding_camera_bottomview.get_value (), True)
 .add_item ('Left view', 2)
 .set_item_shortcut (popup.get_item_count () - 1, Settings.keybinding_camera_leftview.get_value (), True)
 .add_item ('Right view', 3)
 .set_item_shortcut (popup.get_item_count () - 1, Settings.keybinding_camera_rightview.get_value (), True)
 .add_item ('Front view', 4)
 .set_item_shortcut (popup.get_item_count () - 1, Settings.keybinding_camera_frontview.get_value (), True)
 .add_item ('Back view', 5)
 .set_item_shortcut (popup.get_item_count () - 1, Settings.keybinding_camera_backview.get_value (), True)
 .add_separator ('Rotate')
 .add_shortcut (Settings.keybinding_camera_rotateleft.get_value (), 6, True, True)
 .set_item_text (popup.get_item_count () - 1, 'Left')
 .add_shortcut (Settings.keybinding_camera_rotateright.get_value (), 7, True, True)
 .set_item_text (popup.get_item_count () - 1, 'Right')
 .add_shortcut (Settings.keybinding_camera_rotatetop.get_value (), 8, True, True)
 .set_item_text (popup.get_item_count () - 1, 'Top')
 .add_shortcut (Settings.keybinding_camera_rotatebottom.get_value (), 9, True, True)
 .set_item_text (popup.get_item_count () - 1, 'Bottom')

 .add_separator ('Preset')
 .add_item ('Platformer', 10)
 .set_item_shortcut (popup.get_item_count () - 1, Settings.keybinding_camera_preset1.get_value (), True)
 .add_item ('Isometric', 11)
 .set_item_shortcut (popup.get_item_count () - 1, Settings.keybinding_camera_preset2.get_value (), True)
 .add_item ('TopDown', 12)
 .set_item_shortcut (popup.get_item_count () - 1, Settings.keybinding_camera_preset3.get_value (), True)
 .connect ('id_pressed', Callable (self, '_preset_button_pressed'))
 '%viewport_rotation_tool'.connect ('axis_pressed', Callable (self, '_preset_button_pressed'))

 layer_camera_select.input:
  .input.tooltip_text = 'layer_camera_tooltip'

 '%center_view_button'.shortcut = Settings.keybinding_subtools_center_selection.get_value ()

 more_option_button in more_option_buttons:
  = more_option_button.get_popup ()


  .connect ('id_pressed', Callable (self, '_more_option_button_pressed'))
 [0].set_tooltip_text ('More options')
 [0].get_popup ().add_icon_item (Global.bone_icon, 'Split bones', MORE_OPTION_SPLIT_BONES)

 _more_option_button_pressed (id):
 id:
  :
   ()
  :
   ()

 _open_split_bones_dialog ():
 dialog: ConfirmationDialog = Global.create_confirmation_dialog ('', 'Split bones')
 ! dialog:
  
 input_count: EditorInputSliderEdit = load ('res://scene/editor/input_slider_edit.tscn').instantiate ()
 .set_input_data (InputNumberData.new ('dialog_split_bones_count'))
 .custom_minimum_size.x = 280
 .add_child (input_count)
 .confirmed.connect (func (): split_selected_bones (int (input_count.input_data.get_value ())))

 split_selected_bones (count: int) -> Array:
 PixelOverBoneSplit.split (self, selected_po_node_managers.duplicate (), count)

 _on_center_view_button_pressed ():
 selected_po_node_manager = get_po_node_selected_or_group ()
 selected_po_node_manager == None:
  ()
 :
  selected_po_node_manager.has_method ('get_position_on_canvas'):
   .scroll_to_percent (selected_po_node_manager.get_position_on_canvas () / main_canvas.get_max_size ())

 _on_camera_settings_button_pressed ():
 layer = get_last_selected ().get_layer ()
 layer is PixelOverShader3DLayerManager:
  .request_selection (True, True)

 _preset_button_pressed (id: int):
 selected = get_last_selected ()
 ! selected or ! selected.get_layer () is PixelOverShader3DLayerManager:
  

 view_rot: Vector3 = selected.get_layer ().get_view_rotation_3d ()
 new_rot = Vector3.ZERO
 id:
  :
   = Vector3 (-90, 0, 0)
  :
   = Vector3 (90, 0, 0)
  :
   = Vector3 (0, -90, 0)
  :
   = Vector3 (0, 90, 0)
  :
   = Vector3 (0, 0, 0)
  :
   = Vector3 (0, 180, 0)

  :
   = view_rot + Vector3 (0, -15, 0)
  :
   = view_rot + Vector3 (0, 15, 0)
  :
   = view_rot + Vector3 (15, 0, 0)
  :
   = view_rot + Vector3 (-15, 0, 0)
  :
   = Vector3.ZERO
  :
   = Vector3 (-30, 45, 0)
  :
   = Vector3 (-30, 0, 0)
 k in get_selected_view_layers_3d ():
  .set_view_rotation_3d (new_rot, True)



 get_selected_view_layers_3d () -> Array:
 res: = []
 views: = []
 k in selected_po_node_managers:
  k is PixelOverNode3DManager:
   = k.get_layer ()
  k is PixelOverShader3DLayerManager and ! k.is_deleted ():
   view = k.get_view_camera3d () if k.get_view_camera3d () else k
   ! view in views:
    .push_back (view)
    .push_back (k)
 res

 _on_camera_view_toggle_button_pressed ():
 selected = get_last_selected ()
 ! selected or ! selected.get_layer () is PixelOverShader3DLayerManager:
  
 layer = selected.get_layer ()
 (layer.get_view_projection_input ().get_value () + 1)


 _view_button_pressed (id: int):
 = id % 2
 k in get_selected_view_layers_3d ():
  .get_view_projection_input ().request_set_value (id)


 _rest_pose_pressed (id: int):
 po_ms: Array = selected_po_node_managers
 id == 1 or id == 3:
  = get_po_children_recursive ()
 data: = {}
 += get_all_resources (po_ms)
 po_m in po_ms:
  po_m is PixelOverNodeManager and po_m.input_shader_manager.get_value () != None:
   .push_back (po_m.input_shader_manager.get_value ())
  input in po_m.inputs:
   ! input.prevent_save and input.is_animatable () and ! input.is_values_equal_approx (input.value, input.default_value):
    id == 2 or id == 3:
     .request_set_default (input.value)
    :
     .request_set_value (input.default_value)
 id == 2 or id == 3:
  .request_set_value (0)

 _align_pressed (id: int, selected_po_node_manager = get_po_node_selected_or_group ()):
 selected_edge_min_idx: int = -1
 selected_edge_min_value: Vector2
 selected_edge_max_idx: int = -1
 selected_edge_max_value: Vector2
 main_canvas and selected_po_node_manager and selected_po_node_manager.po_node and selected_po_node_manager.po_node.has_method ('get_edges'):
  edges = selected_po_node_manager.po_node.get_edges ()

  view = selected_po_node_manager.get_camera_view () if selected_po_node_manager is PixelOverNodeManager else None
  view != None:
   = Array (edges).map (func (e): return view * e)
  idx in edges.size ():
   update_min = False
   update_max = False
   selected_edge_min_idx == -1:
    = True
    = True
   id in [0, 1, 2]:
    edges [idx].x < selected_edge_min_value.x:
     = True
    edges [idx].x > selected_edge_max_value.x:
     = True
   id in [3, 4, 5]:
    edges [idx].y < selected_edge_min_value.y:
     = True
    edges [idx].y > selected_edge_max_value.y:
     = True
   update_min:
    = idx
    = edges [idx]
   update_max:
    = idx
    = edges [idx]
  new_value: Vector2
  idx: int = -1
  diff: = selected_edge_min_value - selected_edge_max_value
  canvas_rect: = Rect2 (- main_canvas.get_global_position (), get_canvas_max_size ()) if ! selected_po_node_manager is PixelOverCanvasManager and view == None else Rect2 (Vector2.ZERO, get_canvas_max_size ())
  canvas_diff: = canvas_rect.position + canvas_rect.end
  id:
   :
    = Vector2 (canvas_rect.position.x, selected_edge_min_value.y)
    = selected_edge_min_idx
   :
    = Vector2 (canvas_diff.x / 2 + diff.x / 2, selected_edge_min_value.y)
    = selected_edge_min_idx
   :
    = Vector2 (canvas_rect.end.x, selected_edge_max_value.y)
    = selected_edge_max_idx
   :
    = Vector2 (selected_edge_min_value.x, canvas_rect.position.y)
    = selected_edge_min_idx
   :
    = Vector2 (selected_edge_min_value.x, canvas_diff.y / 2 + diff.y / 2)
    = selected_edge_min_idx
   :
    = Vector2 (selected_edge_max_value.x, canvas_rect.end.y)
    = selected_edge_max_idx
  idx != -1:
   view != None:
    = view.affine_inverse () * new_value
   .set_global_position_from_edge (idx, new_value)

 _on_key_button_pressed ():
 k in selected_po_node_managers:
  k is PixelOverNode2DManager or k is PixelOverNode3DManager:
   i in k.collapses:
    i.display_name.to_lower () == 'transform' or i.display_name.to_lower () == '3d transform':
     .add_key ()

 _pivot_pressed (id: int):
 new_value: Vector2 = Vector2.ZERO
 id:
  :
   = Vector2 (0, 0)
  :
   = Vector2 (0.5, 0)
  :
   = Vector2 (1, 0)
  :
   = Vector2 (0, 0.5)
  :
   = Vector2 (0.5, 0.5)
  :
   = Vector2 (1, 0.5)
  :
   = Vector2 (0, 1)
  :
   = Vector2 (0.5, 1)
  :
   = Vector2 (1, 1)
 selected_po_node_manager = get_po_node_selected_or_group ()
 selected_po_node_manager and selected_po_node_manager.has_method ('set_object_pivot_percent_keep_rect_pos'):
  .set_object_pivot_percent_keep_rect_pos (new_value)

 _input_value_changed (_value, input: InputData):
 input.id == 'object_name' or input.id == 'object_zlayer':
  input.inputs_manager and input.inputs_manager.is_animation ():
   .request_update ()
  :
   .request_update ()
   .request_update ()



 _commit_undo_redo ():
 .commit_action ()


 _on_timer_undo_redo_timeout ():
 ()

 _commit_running_undo_redo ():
 ! $timer_undo_redo.is_stopped ():
  timer_undo_redo.stop ()
  ()

 _start_commit_undo_redo ():
 ()



 undo_redo_load_shader (po_shader_manager: PixelOverInputsManager, values: Dictionary):
 po_shader_manager != None and ! thread.is_alive () and ! thread.is_started ():
  .resync_from_dictionary (values)

 undo_delete_po_nodes (po_nodes: Array):
 changed: = False
 is_animation: = False
 po_node in po_nodes:
  po_node != None and po_node.deleted:
   .undelete ()
   = po_node.is_animation ()
   (po_node, True)
   = True
 changed:
  n in get_all_po_nodes_ordered ():
   .move_transform_tooltip_to_top ()
  is_animation:
   .request_update ()
  :
   .request_update ()
   .request_update ()
   animation_hud:
    .need_update_tree = True
  .request_update ()

 do_delete_po_nodes (po_nodes: Array):
 is_animation: = False
 = po_nodes
 po_node in po_nodes:
  po_node != None and ! po_node.deleted:
   .delete ()
   = po_node.is_animation ()
   .erase (po_node)
 = []
 is_animation:
  .request_update ()
 :
  .request_update ()
  .request_update ()
  animation_hud:
   .need_update_tree = True


 is_po_node_deleting (po_node) -> bool:
 ! po_node is Node:
  False
 k in _po_nodes_deleting:
  is_instance_valid (k) and (k == po_node or k.is_ancestor_of (po_node)):
   True
 False

 do_move_po_nodes (params: Array):
 is_animation: = False
 k in params:
  k.po_node != None and k.parent_po_node != None:
   = k.po_node.is_animation ()
   .parent_po_node.po_move_child_before_child (k.po_node, k.before_child)
 is_animation:
  .request_update ()
 :
  .request_update ()
  .request_update ()

  ()

 undo () -> String:
 _has_dialog () and po_exporter and po_exporter.selected:
  po_exporter.undo ()
 ()
 ('undo')

 msg: = 'Nothing to undo'
 ! loading and undo_redo.has_undo ():
  (undo_redo.get_current_action_name ())
  .undo ()
 msg

 redo () -> String:
 _has_dialog () and po_exporter and po_exporter.selected:
  po_exporter.redo ()

 msg: = 'Nothing to redo'
 ! loading and undo_redo.has_redo ():
  .redo ()
 msg


 update_saved ():
 undo_redo.get_version () != last_undo_redo_ver:
  = undo_redo.get_version ()
  _must_backup ():
   (undo_redo.get_version ())
  tmp_shader_saved = True
  tmp_project_saved = True
  undo_redo.get_version () != last_saved_undo_redo_ver:
   = ! undo_redo.has_undo ()
  project_settings_changed:
   = False
  shader_panel.selected_shader:
   = shader_panel.selected_shader.is_inputs_default_value ()
  tmp_project_saved and project_save_path != '':
   ! project_saved:
    (True)
  project_saved:
   (False)
  tmp_shader_saved:
   .set_icon (None)
  :
   .set_icon (Global.unsaved_icon)


 _project_setting_requested ():
 loading:
  
 = True
 project_saved:
  (False)

 _input_request_set_value (input: InputData, new_value):
 .create_action (tr ('set') + ' ' + input.get_pretty_name (), POUndoRedo.MERGE_ENDS)
 Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  .merge_wait_ms = 4000
 :
  .merge_wait_ms = 400
 .add_do_method (input.set_value.bind (new_value))
 .add_undo_method (input.set_value.bind (input.value))
 ()
 input.inputs_manager is PixelOverShaderManager:
  .set_icon (Global.unsaved_icon)
 = False
 .emit (self, project_saved)

 _input_request_set_default (input: InputData, new_value):
 .create_action (tr ('set') + ' ' + input.get_pretty_name () + ' ' + tr ('default'), POUndoRedo.MERGE_ENDS)
 Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  .merge_wait_ms = 4000
 :
  .merge_wait_ms = 400
 .add_do_method (input.set_default.bind (new_value))
 .add_undo_method (input.set_default.bind (input.default_value))
 ()
 input.inputs_manager is PixelOverShaderManager:
  .set_icon (Global.unsaved_icon)
 = False
 .emit (self, project_saved)

 _input_request_to_set_lock (input: InputData, new_value):
 .create_action (tr ('set lock of') + ' ' + input.get_pretty_name (), POUndoRedo.MERGE_ENDS)
 .add_do_method (input.set_lock.bind (new_value))
 .add_undo_method (input.set_lock.bind (input.lock))
 ()
 input.inputs_manager is PixelOverShaderManager:
  .set_icon (Global.unsaved_icon)
 = False
 .emit (self, project_saved)



 _backup_project (action: int):
 ! loading and ! thread_backup.is_alive () and ! thread_backup.is_started ():
  = True
  po_managers: Array [PixelOverNodeManager] = get_po_children_recursive ()
  animations: Array = get_all_animations (True)

  .start (_thread_backup_project.bind (po_managers, animations, action))

 _must_backup () -> bool:
 Settings.backup_enable.get_value () and Settings.backup_actions.get_value () < abs (undo_redo.get_version () - last_backup_undo_redo_ver)

 _thread_backup_project (po_managers: Array [PixelOverNodeManager], animations: Array, action: int):
 path: String = Global.get_current_session_path ().path_join (name + '.' + str (action) + '.pixelover')
 ! DirAccess.dir_exists_absolute (Global.get_current_session_path ()):
  .make_dir_recursive_absolute (Global.get_current_session_path ())

 err: Error = _create_project_file (po_managers, animations, path)
 err == OK:
  = PixelOverFile.replace_tmp_file (path)
 err == OK:
  k in Global.list_files_in_directory (Global.get_current_session_path ()):
   project_file: String = k.get_basename ()
   project_title: = project_file.get_basename ().get_file ()
   actions: = int (project_file.get_extension ())
   project_title == name and actions < action:
    .remove_absolute (k)
 ('_finish_backup', err, action)

 _finish_backup (err: int, action: int):
 thread_backup.is_alive () or thread_backup.is_started ():
  .wait_to_finish ()
 err == OK:
  = action
 _must_backup ():
  (undo_redo.get_version ())
 :
  = False

 save_project (path: String, old_ver = ''):
 ! loading:
  thread.is_alive () or thread.is_started ():
   .wait_to_finish ()
  ()
  po_managers: Array [PixelOverNodeManager] = get_po_children_recursive ()
  animations: Array = get_all_animations (True)

  .start (_thread_save_project.bind (po_managers, animations, path, old_ver))

 _thread_save_project (po_managers: Array [PixelOverNodeManager], animations: Array, path: String, old_ver: String = ''):
 err = _save_project (po_managers, animations, path, old_ver)
 ('po_node_finish_loading', err)

 _save_project (po_managers: Array [PixelOverNodeManager], animations: Array, path: String, old_ver: String = '') -> int:
 ! path.get_extension () in Global.project_ext:
  = PixelOverFile.change_path_extension (path, Global.project_ext.front ())
 err: Error = _create_project_file (po_managers, animations, path)
 err != OK:
  err
 old_ver != '' and POVersionComparator.is_version_inf (old_ver, Global.pixelover_version):
  tmp_path = PixelOverFile.get_tmp_path (path)
  new_path = PixelOverProjectUpdater.apply (tmp_path, old_ver)
  new_path != '' and new_path != tmp_path:
   = DirAccess.copy_absolute (new_path, tmp_path)
 err != OK:
  err

 = PixelOverFile.replace_tmp_file (path)
 = undo_redo.get_version ()
 = False
 = True
 = path
 .emit.call_deferred (self, project_saved)
 .set_icon.call_deferred (None)
 err

 _save_add_resources (po_file: PixelOverFile, resources: Array):
 resource in resources:
  .insert_section ('resource', {'id': get_manager_id (resource), 'type': resource.get_type ()})
  data: Dictionary = resource.get_resource_for_export (self)
  k in data:






   data [k] is PackedByteArray:
    ! data [k].is_empty ():
     .insert_section ('resource_data', {'key': k, 'size': data [k].size ()}, False)
     po_file.get_file_ref ():
      .get_file_ref ().store_buffer (data [k])
   :
    .insert_variable (k, data [k])

 _create_project_file (po_managers: Array [PixelOverNodeManager], animations: Array, path: String) -> Error:
 tmp_path = PixelOverFile.get_tmp_path (path)
 po_file: PixelOverFile = PixelOverFile.new ()
 err: Error = po_file.start_write (tmp_path)
 err != OK:
  err
 .insert_section ('pixelover')
 .insert_variable ('version', Global.pixelover_version)
 .insert_variable ('location', path)
 (po_file, get_all_resources (po_managers, animations))
 po_node_manager in po_managers:
  ! po_node_manager.is_deleted ():
   po_node_manager.input_shader_manager.get_value () != None:
    .insert_section ('shader', po_node_manager.input_shader_manager.get_value ().get_exported_tags (self))
    input in po_node_manager.input_shader_manager.get_value ().inputs:
     .insert_variable (input.id, input.get_value_for_export (self))
   .insert_section ('object', po_node_manager.get_exported_tags (self))
   input in po_node_manager.inputs:
    .insert_variable (input.id, input.get_value_for_export (self))
    ! input.prevent_save and input.get_lock ():
     .insert_variable (input.id + ':lock', input.lock)
 animation in animations:
  .insert_section ('animation', animation.get_exported_tags (self))
  input in animation.inputs:
   .insert_variable (input.id, input.get_value_for_export (self))


  animation is PixelOverAnimation:
   data: Dictionary = animation.get_exported_tracks ()
   k in data:
    dic: = {'anim_id': get_manager_id (animation)}
    id = get_manager_id (k)
    k is PixelOverResource:
     ['res_id'] = id
    :
     ['obj_id'] = id
    .insert_section ('object_tracks', dic)
    i in data [k]:
     .insert_variable (i, data [k] [i])
 .insert_section ('settings')
 input in po_project_settings_manager.inputs:
  .insert_variable (input.id, input.get_value_for_export (self))
 .insert_section ('export')
 input in po_exporter.inputs:
  .insert_variable (input.id, input.get_value_for_export (self))
 .end_read_write ()
 err

 save_animation (po_manager: PixelOverNodeManager, path: String):

 loading:
  
 thread.is_alive () or thread.is_started ():
  .wait_to_finish ()
 ()
 animations: Array
 po_manager is PixelOverAnimation:
  = [po_manager]
 po_manager is PixelOverAnimationFolder:
  = [po_manager] + po_manager.get_all_animations (True)
 po_managers: Array = []
 po_resources: Array = []
 anim in animations:
  anim is PixelOverAnimation:
   res in anim.get_resources_for_export ():
    ! po_resources.has (res):
     .push_back (res)
   po_m in anim.get_all_po_m ():
    ! po_managers.has (po_m):
     .push_back (po_m)

 .start (_thread_save_animation.bind (po_managers, po_resources, animations, path))

 _thread_save_animation (po_managers: Array, po_resources: Array, animations: Array, path: String):
 tmp_path = PixelOverFile.get_tmp_path (path)
 po_file: PixelOverFile = PixelOverFile.new ()
 err: Error = po_file.start_write (tmp_path)
 err != OK:
  err
 .insert_section ('pixelover')
 .insert_variable ('version', Global.pixelover_version)
 .insert_variable ('location', path)
 (po_file, po_resources)
 po_node_manager in po_managers:
  po_node_manager is PixelOverShaderManager:
   .insert_section ('shader', po_node_manager.get_exported_tags (self))
   .insert_variable (po_node_manager.input_object_name.id, po_node_manager.input_object_name.get_value_for_export (self))
  po_node_manager is PixelOverNodeManager:
   .insert_section ('object', po_node_manager.get_exported_tags (self))
   .insert_variable (po_node_manager.input_object_name.id, po_node_manager.input_object_name.get_value_for_export (self))
  po_node_manager is PixelOverResource:
   .insert_section ('resource', {'id': get_manager_id (po_node_manager), 'type': po_node_manager.get_type ()})
   .insert_variable (po_node_manager.input_object_name.id, po_node_manager.input_object_name.get_value_for_export (self))
   .insert_variable (po_node_manager.input_path.id, po_node_manager.input_path.get_value_for_export (self))
 animation in animations:
  .insert_section ('animation', animation.get_exported_tags (self))
  input in animation.inputs:
   .insert_variable (input.id, input.get_value_for_export (self))
  animation is PixelOverAnimation:
   data: Dictionary = animation.get_exported_tracks ()
   k in data:
    dic: = {'anim_id': get_manager_id (animation)}
    id = get_manager_id (k)
    k is PixelOverResource:
     ['res_id'] = id
    :
     ['obj_id'] = id
    .insert_section ('object_tracks', dic)
    i in data [k]:
     .insert_variable (i, data [k] [i])
 .end_read_write ()
 err == OK:
  = PixelOverFile.replace_tmp_file (path)
 ('po_node_finish_loading', err)

 get_current_shader_path () -> String:
 shader_panel.selected_shader != None:
  tmp = shader_panel.selected_shader.input_object_path.get_value ()
  tmp
 ''

 save_current_shader (path: String):
 ! loading and shader_panel.selected_shader != None:
  thread.is_alive () or thread.is_started ():
   .wait_to_finish ()
  ()

  .start (Callable (self, '_thread_save_current_shader').bind (path))

 _thread_save_current_shader (path: String):
 tmp_path = PixelOverFile.get_tmp_path (path)
 po_file: PixelOverFile = PixelOverFile.new ()
 err: = po_file.start_write (tmp_path)
 err != OK:
  err

 old_path_container = shader_panel.selected_shader.input_object_path.get_value_for_export (self)
 .selected_shader.input_object_path.set_default_value (path)

 .insert_section ('pixelover')
 .insert_variable ('version', Global.pixelover_version)
 (po_file, shader_panel.selected_shader.get_resources_for_export ())
 .insert_section ('shader')
 input in shader_panel.selected_shader.inputs:
  .insert_variable (input.id, input.get_value_for_export (self))
 .end_read_write ()

 err == OK:
  = PixelOverFile.replace_tmp_file (path)
  .set_icon (None)
 :
  .selected_shader.input_object_path.set_default_value (old_path_container)
 ('po_node_finish_loading', err)



 load_project (path: String, meta: Dictionary = {}):
 ! loading and path != '':
  ()
  thread.is_alive () or thread.is_started ():
   .wait_to_finish ()
  .call_deferred (path, meta)


 _thread_load_project (path: String, meta: Dictionary = {}):
 (path, meta)
 ('po_node_finish_loading', OK)

 _load_resource_data (po_file: PixelOverFile) -> PackedByteArray:
 res_tags: = po_file.get_current_section_tags ()
 res_size: int = Global.get_dict_value (res_tags, 'size', 0)
 key: String = Global.get_dict_value (res_tags, 'key', '')
 res_size > 0 and key != '' and po_file.get_file_ref ():
  po_file.get_file_ref ().get_buffer (res_size)
 []

 _load_resource (po_file: PixelOverFile):
 tags: = po_file.get_current_section_tags ()
 id: int = Global.get_dict_value (tags, 'id', -1)
 type: String = Global.get_dict_value (tags, 'type', '')
 data: Dictionary = {}
 new_resource: PixelOverResource
 err: = po_file.parse_next ()
 err != ERR_FILE_EOF and (po_file.get_current_var_name () != '' or po_file.get_current_section_name () == 'resource_data'):
  po_file.get_current_var_name () != '':
   [po_file.get_current_var_name ()] = po_file.get_current_var_value ()
   = po_file.parse_next ()
  po_file.get_current_section_name () == 'resource_data':
   res_tags: = po_file.get_current_section_tags ()
   key: String = Global.get_dict_value (res_tags, 'key', '')
   [key] = _load_resource_data (po_file)
   = po_file.parse_next ()
 type == '' and data.has ('type'):
  = data ['type']
 type == '':
  None
 k in PixelOverResources.get_all_resources_class ():
  type == k.get_type ():
   = k.new ()
   
 new_resource is PixelOverResource:
  (new_resource, id)
  = PixelOverResources.add_and_get_resource (new_resource, data, self)
 new_resource

 _load_inputs_manager (po_file: PixelOverFile) -> PixelOverInputsManager:
 tags: = po_file.get_current_section_tags ()
 id: int = Global.get_dict_value (tags, 'id', -1)
 type: String = Global.get_dict_value (tags, 'type', '')
 manager = _create_inputs_manager (type, id)
 manager == None:
  None
 (manager, id)
 manager is PixelOverInputsManager:
  .load_inputs_data (po_file)
 manager

 _load_object (po_file: PixelOverFile):
 tags: = po_file.get_current_section_tags ()
 id: int = Global.get_dict_value (tags, 'id', -1)
 object_type: String = Global.get_dict_value (tags, 'type', '')
 parent_id: int = Global.get_dict_value (tags, 'parent_id', -1)
 parent: PixelOverInputsManager = get_last_loaded_object_from_id (parent_id)
 obj
 object_type:
  :
   = create_canvas (False)
  :
   = _create_po_object (object_type, False, {'parent': parent, 'create_shader': False})
 obj == None:
  obj
 (obj, id)
 obj.has_signal ('resource_ready'):
  .disconnect ('resource_ready', Callable (self, '_po_node_resource_ready'))
 obj is PixelOverInputsManager:
  .load_inputs_data (po_file)
 obj

 _load_animation (po_file: PixelOverFile):
 tags: = po_file.get_current_section_tags ()
 id: int = Global.get_dict_value (tags, 'id', -1)
 object_type: String = Global.get_dict_value (tags, 'type', 'animation')
 parent_id: int = Global.get_dict_value (tags, 'parent_id', -1)
 parent: PixelOverInputsManager = get_last_loaded_object_from_id (parent_id)
 obj = _create_po_object (object_type, False, {'parent': parent})
 obj == None:
  obj
 (obj, id)
 obj is PixelOverInputsManager:
  .load_inputs_data (po_file)
 obj

 _get_res_from_import_id (val, res):
 val is Array:
  tmp = []
  k in val:
   res.has (k):
    .push_back (res [k])
  tmp
 val is int:
  res.has (val):
   res [val]
  :
   None
 val

 _load_project (path: String, meta: Dictionary = {}):
 old_path = path
 po_file = PixelOverFile.new ()
 po_file_ver = po_file.get_file_version (path)
 po_file_ver == '':
  ('_project_error', old_path)
  
 po_node_manager in po_node_manager_cont.get_children ():
  .queue_free ()
 POVersionComparator.is_version_inf (po_file_ver, Global.pixelover_version):
  = PixelOverProjectUpdater.apply (old_path)
 err = po_file.start_read (path)
 = po_file.parse_next ()
 err:
  ('_project_error', old_path)
  


 from_backup: bool = meta.get ('from_backup', False)
 = old_path if ! from_backup else ''

 curr_type: = ''
 curr_id: = 0
 curr_tags: = {}
 curr_pos: int = po_file.get_file_ref ().get_position () if po_file.get_file_ref () else 0
 = {}
 = {}
 = {}
 = {}
 anims: = {}
 err == OK:
  = po_file.get_current_section_name ()
  = po_file.get_current_section_tags ()
  curr_type != '':
   = Global.get_dict_value (curr_tags, 'id', -1)
   curr_type:
    :
     = po_file.parse_next ()
     err != ERR_FILE_EOF and po_file.get_current_var_name () != '':
      po_file.get_current_var_name () == 'location':
       = po_file.get_current_var_value ()
      = po_file.parse_next ()
    :
     (_load_resource (po_file), curr_id)
    :

     (po_file)
     = po_file.parse_next ()
    :
     shader: = create_shader_manager ('', None, None, curr_id)
     .load_inputs_data (po_file)
     (shader, curr_id)
    :
     (_load_inputs_manager (po_file), curr_id)

    :
     .load_inputs_data (po_file, False)
    :
     .load_inputs_data (po_file)
    :
     (_load_object (po_file), curr_id)
    :
     (_load_animation (po_file), curr_id)
    :
     obj_id: int = Global.get_dict_value (curr_tags, 'obj_id', -1)
     obj = None
     obj_id != -1:
      = get_last_loaded_object_from_id (obj_id)
     :
      res_id: int = Global.get_dict_value (curr_tags, 'res_id', -1)
      = get_last_loaded_res_from_id (res_id)
     anim_id: int = Global.get_dict_value (curr_tags, 'anim_id', -1)
     obj != None:
      anim = get_last_loaded_object_from_id (anim_id)
      anim is PixelOverAnimation:
       data: Dictionary = {}
       = po_file.parse_next ()
       err != ERR_FILE_EOF and po_file.get_current_var_name () != '':
        [po_file.get_current_var_name ()] = po_file.get_current_var_value ()
        = po_file.parse_next ()
       .load_object_tracks (obj, data)

  ! po_file.is_reading () or ! po_file.get_file_ref ():
   = ERR_FILE_EOF
  :
   curr_pos == po_file.get_file_ref ().get_position ():
    = po_file.parse_next ()
   ! po_file.is_reading () or ! po_file.get_file_ref ():
    = ERR_FILE_EOF
   :
    = po_file.get_file_ref ().get_position ()
 get_tree ().process_frame
 k in get_all_po_layers_recursive ():

  .select_shader ()

 .update_export_path (project_save_path, resource_path, name)
 .set_icon (None)
 ! from_backup:
  .clear_history ()
 (! from_backup)
 ()
 get_tree ().process_frame
 .request_update ()
 ()
 .set_value (0)

 ()

 load_animations (path: String, animations_id: Array, object_binding: Dictionary, resource_binding: Dictionary):
 loading or path == '':
  
 ()
 po_file = PixelOverFile.new ()
 err = po_file.start_read (path)
 = po_file.parse_next ()
 err:
  ('_project_error', path)
  
 curr_type: = ''
 curr_id: = 0
 curr_tags: = {}
 curr_pos: int = po_file.get_file_ref ().get_position () if po_file.get_file_ref () else 0
 = {}
 = {}
 err == OK:
  = po_file.get_current_section_name ()
  = po_file.get_current_section_tags ()
  curr_type != '':
   = Global.get_dict_value (curr_tags, 'id', -1)
   curr_type:
    :
     ! curr_id in resource_binding.keys ():
      (_load_resource (po_file), curr_id)
    :

     (po_file)
     = po_file.parse_next ()
    :
     curr_id in animations_id:
      (_load_animation (po_file), curr_id)
    :
     obj_id: int = Global.get_dict_value (curr_tags, 'obj_id', -1)
     obj = None
     obj_id != -1:
      = object_binding.get (obj_id)
     :
      res_id: int = Global.get_dict_value (curr_tags, 'res_id', -1)
      = resource_binding.get (res_id)
     anim_id: int = Global.get_dict_value (curr_tags, 'anim_id', -1)
     obj != None:
      anim = get_last_loaded_object_from_id (anim_id)
      anim is PixelOverAnimation:
       data: Dictionary = {}
       = po_file.parse_next ()
       err != ERR_FILE_EOF and po_file.get_current_var_name () != '':
        [po_file.get_current_var_name ()] = po_file.get_current_var_value ()
        = po_file.parse_next ()
       .load_object_tracks (obj, data)
  ! po_file.is_reading () or ! po_file.get_file_ref ():
   = ERR_FILE_EOF
  :
   curr_pos == po_file.get_file_ref ().get_position ():
    = po_file.parse_next ()
   ! po_file.is_reading () or ! po_file.get_file_ref ():
    = ERR_FILE_EOF
   :
    = po_file.get_file_ref ().get_position ()
 ()
 ('po_node_finish_loading', OK)


 load_shader (path: String):
 ! loading and path != '':
  ()
  thread.is_alive () or thread.is_started ():
   .wait_to_finish ()
  (path)


 _thread_load_shader (path: String):
 err: = _load_shader (path)
 ('po_node_finish_loading', err)

 _load_shader (path: String, shader: PixelOverShaderManager = None) -> Error:
 shader == None:
  = shader_panel.selected_shader
 ! shader:
  m in selected_managers_shader:
   m.input_shader_manager.get_value () != None:
    = m.input_shader_manager.get_value ()
   ! shader:
    (path, m)
    OK
 ! shader:
  ERR_BUG
 last_values: Dictionary = shader.get_inputs_dictionary_data ()

 .create_action ('load shader')
 .add_do_method (_load_shader_from_path.bind (shader, path))
 .add_undo_method (undo_redo_load_shader.bind (shader, last_values))
 ()
 OK

 _load_shader_from_path (shader, path: String):
 po_file = PixelOverFile.new ()
 po_file_ver = po_file.get_file_version (path)
 po_file_ver == '':
  
 POVersionComparator.is_version_inf (po_file_ver, Global.pixelover_version):
  = PixelOverProjectUpdater.apply (path)
 err = po_file.start_read (path)
 err != OK:
  
 = po_file.parse_next ()
 curr_type: = ''
 curr_id: = 0
 curr_tags: = {}
 curr_pos: int = po_file.get_file_ref ().get_position () if po_file.get_file_ref () else 0
 tmp_last_res_loaded = last_res_loaded
 tmp_last_objects_loaded = last_objects_loaded
 = {}
 = {}
 err != ERR_FILE_EOF:
  = po_file.get_current_section_name ()
  = po_file.get_current_section_tags ()
  curr_type != '':
   = Global.get_dict_value (curr_tags, 'id', -1)
   curr_type:
    :
     (_load_resource (po_file), curr_id)
    :
     .load_inputs_data (po_file)
  ! po_file.is_reading () or ! po_file.get_file_ref ():
   = ERR_FILE_EOF
  :
   curr_pos == po_file.get_file_ref ().get_position ():
    = po_file.parse_next ()
   = po_file.get_file_ref ().get_position ()
 .set_icon (None)
 = tmp_last_res_loaded
 = tmp_last_objects_loaded






















 _project_error (path: String):
 ()
 .emit (self, path)

 get_name_for_tab () -> String:
 tab_name = name
 project_save_path != '':
  = project_save_path.get_file ()
 resource_path != '':
  = resource_path.get_file ()
 Global.get_pretty_file_name (tab_name, False, 20)


 po_node_unselected (po_node_manager: PixelOverNodeManager):
 po_node_manager in selected_po_node_managers:
  .erase (po_node_manager)
 tree in [object_tree, animation_tree, zorder_panel.tree]:
  .deselect_by_metadata (po_node_manager)
 po_node_manager and po_node_manager.is_selected ():
  .deselect ()


 po_node_selected (po_node_manager: PixelOverNodeManager):
 ! po_node_manager in selected_po_node_managers:
  .push_back (po_node_manager)




 get_po_node_selected_or_group () -> PixelOverNodeManager:
 ! selected_po_node_managers.is_empty ():
  selected_po_node_managers.size () == 1:
   selected_po_node_managers.back ()
  po_multi_select_manager:
   po_multi_select_manager
 None

 get_po_objects_selected () -> Array:
 res: = []
 po_m in selected_po_node_managers:
  .push_back (po_m)
  += po_m.get_resources_for_export ()
 res + [shader_panel.selected_shader]

 update_po_nodes_selected (force_edit_tool: = True):
 tree in [object_tree, animation_tree, zorder_panel.tree]:
  .deselect_all ()
 ()
 po_multi_select_manager != None:
  .delete ()
  .queue_free ()
  = None
 selected_po_node_managers.is_empty ():
  ()
 :

  k in selected_po_node_managers.duplicate ():
   k:
    is_selectable = True


    is_selectable:
     .select (selected_po_node_managers.size () > 1)
     tree in [object_tree, animation_tree, zorder_panel.tree]:
      .select_by_metadata (k)
    ! is_selectable:
     .erase (k)
     .deselect ()


 animation_hud:
  .need_update_tree = True
 .get_parent ().hide ()
 .hide ()
 .hide ()
 .hide ()
 .hide ()
 .hide ()
 .hide ()
 .hide ()
 more_option_cont: Control = more_option_buttons [0].get_parent ().get_parent ()
 .hide ()
 more_option_popup: PopupMenu = more_option_buttons [0].get_popup ()
 split_idx: = more_option_popup.get_item_index (MORE_OPTION_SPLIT_BONES)
 split_idx != -1:
  .set_item_disabled (split_idx, ! selected_po_node_managers.any (func (m): return PixelOverBoneSplit.can_split (m)))

 k in selected_po_node_managers:
  k is PixelOverBone2DManager or k is PixelOverBone3DManager:
   .show ()
  is_for_3d (k):

   .show ()
   .show ()
   .show ()
   .show ()
   ()
   is_panel_selected ('animation'):
    .show ()
   k is PixelOverShader3DLayerManager:
    .button_pressed = True
  k is PixelOverVisual2DManager or k is PixelOverShaderLayerManager:
   .get_parent ().show ()
   .hide ()
   .hide ()
   .show ()
   k is PixelOverVisual2DManager:
    .show ()
    .show ()

  k is PixelOverNode2DManager:
   .show ()
   .show ()
   is_panel_selected ('animation'):
    .show ()
  k is PixelOverCanvasManager:
   .show ()
   .show ()

   .show ()

 ()
 ()


 (force_edit_tool)
 ()
 .emit ()



 _update_layer_camera_row ():
 selected = get_last_selected ()
 layer = selected.get_layer () if selected else None
 has_layer: bool = layer is PixelOverShaderLayerManager and ! layer.is_deleted ()
 .visible = has_layer
 has_layer and layer_camera_select.input_data != layer.input_layer_camera:
  .set_input_data (layer.input_layer_camera)

 _init_viewport_rotation_tool ():
 selected = get_last_selected ()
 selected is PixelOverNode3DManager:
  = selected.get_layer ()
 ! selected is PixelOverShader3DLayerManager:
  
 selected.is_deleted ():
  
 '%viewport_rotation_tool'.viewport = selected

 _update_selected_tool ():
 .disabled = True
 .disabled = selected_po_node_managers.is_empty ()
 .disabled = True
 .disabled = selected_po_node_managers.is_empty ()
 selected_po_node_manager = None
 selected_po_node_managers.size () == 1:
  = selected_po_node_managers.front ()
  selected_po_node_manager is PixelOverVisual2DManager:
   .disabled = False
  selected_po_node_manager is PixelOverImageManager:
   .disabled = False
  selected_po_node_manager is PixelOverShaderLayerManager:
   .disabled = False
 selected_po_node_managers.size () >= 1:
  po_m in selected_po_node_managers:
   po_m is PixelOverCanvasManager or po_m is PixelOverShaderLayerManager:
    .disabled = True
 _is_creation_tool () and input_rest_pose_mode_data.get_value () == 1:
  (Global.TOOL.transform if ! button_transform.disabled else Global.TOOL.mouse)
 (button_deform.disabled and tool_selected == Global.TOOL.deform) or (button_draw.disabled and tool_selected == Global.TOOL.draw):
  (Global.TOOL.transform if ! button_transform.disabled else Global.TOOL.mouse)
 button_transform.disabled and tool_selected == Global.TOOL.transform:
  (Global.TOOL.mouse)
 tools_button_group.get_pressed_button () and tools_button_group.get_pressed_button ().disabled:
  (Global.TOOL.mouse)
 k in selected_tool_cont.get_children ():
  .remove_child (k)
  .queue_free ()

 .hide ()
 selected_po_node_manager:
  selected_po_node_manager is PixelOverCanvasManager:
   .show ()
  tool_selected == Global.TOOL.deform:
   ()
   ()
   b in bone_tool_cont.get_children ():
    ! b.is_connected ('mesh_bone_clicked', Callable (selected_po_node_manager, 'mesh2d_select_bone')):
     .connect ('mesh_bone_clicked', Callable (selected_po_node_manager, 'mesh2d_select_bone').bind (b))
   tmp = selected_po_node_manager.create_transform_tool (self, True)
   tmp is TransformToolPolygon2D:
    .add_child (tmp)
    ! tmp.grabbers_selected.is_connected (_deform_tool_grabbers_selected.bind (tmp)):
     .grabbers_selected.connect (_deform_tool_grabbers_selected.bind (tmp))
   tmp is TransformToolBezier2D:
    .add_child (tmp)
    ! tmp.grabbers_selected.is_connected (_bezier_tool_grabbers_selected.bind (tmp)):
     .grabbers_selected.connect (_bezier_tool_grabbers_selected.bind (tmp))
  tool_selected == Global.TOOL.create_bezier or tool_selected == Global.TOOL.create_line:
   tmp = selected_po_node_manager.create_transform_tool (self, True)
   tmp is TransformToolBezierCreate2D:
    .add_child (tmp)
  tool_selected == Global.TOOL.draw:
   tmp = selected_po_node_manager.create_transform_tool (self, True)
   tmp:
    .add_child (tmp)

 _bezier_tool_grabbers_selected (points_idx: Array, transform_tool: TransformToolBezier2D):
 ! is_instance_valid (transform_tool):
  
 points_idx.is_empty ():
  mesh_last_selected.input_data.set_value_no_signal (Vector2.ZERO)
  mesh_last_selected.input_data.disabled = True
  mesh_last_selected.input_data.lock = None
  bezier_handle_in.input_data.set_value_no_signal (Vector2.ZERO)
  bezier_handle_in.input_data.disabled = True
  bezier_handle_out.input_data.set_value_no_signal (Vector2.ZERO)
  bezier_handle_out.input_data.disabled = True
  
 point: Dictionary = transform_tool.get_bezier_global_point_data (points_idx.back ())
 mesh_last_selected.input_data.disabled = False
 mesh_last_selected.input_data.lock = None
 mesh_last_selected.input_data.set_value_no_signal (point ['pos'])
 bezier_handle_in.input_data.disabled = False
 bezier_handle_in.input_data.set_value_no_signal (point ['in'])
 bezier_handle_out.input_data.disabled = False
 bezier_handle_out.input_data.set_value_no_signal (point ['out'])

 _deform_tool_grabbers_selected (points_idx: Array, transform_tool: TransformToolPolygon2D):
 ! is_instance_valid (transform_tool):
  
 points_idx.is_empty ():
  mesh_last_selected.input_data.set_value_no_signal (Vector2.ZERO)
  mesh_last_selected.input_data.disabled = True
  mesh_last_selected.input_data.lock = None
  
 last_point_idx = points_idx.back ()
 mesh_last_selected.input_data.disabled = False
 mesh_last_selected.input_data.lock = transform_tool.linked_po_node.get_mesh2d_locks ()
 mesh_last_selected.input_data.set_value_no_signal (transform_tool.linked_po_node.get_mesh2d_global_point (last_point_idx))

 _on_mesh_last_selected_value_changed (value: Variant) -> void:
 t in selected_tool_cont.get_children ():
  t is TransformToolPolygon2D:
   tmp: = {'edit_idxs': {}}
   k in t.grabbers_cont.get_child_count ():
    t.grabbers_cont.get_child (k).selected:
     ['edit_idxs'] [k] = value
   .set_mesh2d_global_points (tmp)
  t is TransformToolBezier2D:
   tmp: = {'edit_idxs': {}}
   k in t._get_selected_grabbers_idx ():
    k < t.bezier_global_points.size ():
     ['edit_idxs'] [k] = {'pos': value, 'in': t.bezier_global_points [k] ['in'], 'out': t.bezier_global_points [k] ['out']}
   .set_points (tmp)

 _on_bezier_handle_in_value_changed (value: Variant) -> void:
 (value, 'in')

 _on_bezier_handle_out_value_changed (value: Variant) -> void:
 (value, 'out')

 _bezier_handle_value_changed (value: Variant, which: String) -> void:
 t in selected_tool_cont.get_children ():
  t is TransformToolBezier2D:
   tmp: = {'edit_idxs': {}}
   k in t._get_selected_grabbers_idx ():
    k < t.bezier_global_points.size ():
     point: Dictionary = {
      : t.bezier_global_points [k] ['pos'],
      : t.bezier_global_points [k] ['in'],
      : t.bezier_global_points [k] ['out'],
     
     [which] = value
     ['edit_idxs'] [k] = point
   .set_points (tmp)

 _mesh_last_selected_metadata_updated ():
 t in selected_tool_cont.get_children ():
  t is TransformToolPolygon2D:
   locks = t.linked_po_node.get_mesh2d_locks ()
   % mesh_last_selected.input_data.lock is Array:
    = % mesh_last_selected.input_data.lock
   .linked_po_node.set_mesh2d_locks (locks)

 _3d_tool_selected (button: Button):
 k in selected_po_node_managers:
  k.transform_tooltip is TransformToolVisual3D:
   button:
    :
     .transform_tooltip.mode = TransformToolVisual3D.MODE.move
    :
     .transform_tooltip.mode = TransformToolVisual3D.MODE.rotate
    :
     .transform_tooltip.mode = TransformToolVisual3D.MODE.scale

 _update_po_nodes_selected (force_edit_tool: = True):
 last_po_node_manager = get_last_selected ()
 ()
 selected_po_node_managers.size () > 1:
  ()
  = po_multi_select_manager
  .select ()
 last_po_node_manager:
  ()
  last_po_node_manager.transform_tooltip and ! _is_tool_edit_object () and (! _is_creation_tool () or force_edit_tool):
   (Global.TOOL.transform)

 _update_po_node_hud ():
 panel in object_panels:
  .request_update ()

 clear_po_node_manager_hud ():
 k in selected_tool_cont.get_children ():
  .queue_free ()
 n in get_all_po_nodes_ordered ():
  .move_transform_tooltip_to_top ()
 panel in object_panels:
  .clear_inputs ()

 is_only_pixel_over_node2d_manager_selected () -> bool:
 k in selected_po_node_managers:
  ! k is PixelOverNode2DManager:
   False
 True

 is_only_pixel_over_shader_layer_manager_selected () -> bool:
 k in selected_po_node_managers:
  ! k is PixelOverShaderLayerManager:
   False
 True

 treeitem_request_selection (item: TreeItem, col: int, select: bool, deselect_all: bool):
 item:
  po_node_manager: PixelOverNodeManager = item.get_metadata (col)
  (select, deselect_all, po_node_manager)

 po_node_manager_request_selection (select: bool, deselect_all: bool, po_node_manager: PixelOverNodeManager):
 deselect_all:
  ()
 select:
  (po_node_manager)
  po_node_manager.is_animation ():
   ('animations')
  is_panel_selected ('animations'):
   ('scene')
  ! deselect_all:
   selected_po_node_manager in selected_po_node_managers.duplicate ():
    selected_po_node_manager == po_node_manager:
     
    po_node_manager.is_animation () != selected_po_node_manager.is_animation ():
     (selected_po_node_manager)
 :
  (po_node_manager)
 timer_tree.start ()

 _on_timer_tree_timeout ():
 ()

 set_new_parent_of_selected (new_parent: PixelOverNodeManager = None):
 (new_parent, 0)
 (Global.TOOL.transform)
 ()
 (new_parent)
 ()

 deselect_all ():
 selected_po_node_manager in selected_po_node_managers.duplicate ():
  (selected_po_node_manager)
 ()

 must_snap_to_grid () -> bool:
 ! po_project_settings_manager.input_snap.get_value ():
  False
 ! po_project_settings_manager.input_enable_grid.get_value ():
  False
 po_project_settings_manager.input_snap_grid.get_value ()

 must_snap_to_axes () -> bool:
 ! po_project_settings_manager.input_snap.get_value ():
  False
 ! po_project_settings_manager.input_enable_axes.get_value ():
  False
 po_project_settings_manager.input_snap_axes.get_value ()

 grid_size () -> Vector2:
 po_project_settings_manager.input_grid_size.get_value ()


 _on_object_tree_nothing_selected ():
 ()

 _show_menu (menu: PopupMenu, rect: Rect2):
 (menu)
 .popup (rect)

 _update_menus ():
 (object_menu)
 (tree_menu)

 _update_menu (menu: PopupMenu):
 disabled: bool = (main_canvas in selected_po_node_managers or main_animation_folder in selected_po_node_managers or selected_po_node_managers.is_empty ())
 disabled_shortcut: bool = ! _is_mouse_inside (main_view_container) and ! _is_mouse_inside_panel (['scene', 'z_order', 'animations'])
 tool_selected == Global.TOOL.draw or tool_selected == Global.TOOL.deform:
  = True
 k in menu.get_item_count ():
  .set_item_shortcut_disabled (k, disabled_shortcut)
  menu.get_item_id (k):
   .rename:
    .set_item_shortcut (k, Settings.keybinding_object_rename.get_value (), True)
    .set_item_disabled (k, selected_po_node_managers.is_empty ())
   .change:
    tmp: = False
    tmp2: = False
    has_anim: = False
    i in selected_po_node_managers:
     i is PixelOverShaderLayerManager:
      = True
     i is PixelOverNode2DManager:
      = True
     i is PixelOverNode3DManager:
      = True
     i.is_animation ():
      = True
    .set_item_disabled (k, disabled or (tmp and tmp2) or has_anim)
   .add:
    .set_item_shortcut (k, Settings.keybinding_object_add.get_value (), True)
    .set_item_disabled (k, False)
   .collapse:
    tmp: = True
    i in selected_po_node_managers:
     i and ! i.get_po_children ().is_empty ():
      = False
    .set_item_disabled (k, tmp)
   .paste:
    .set_item_shortcut (k, Settings.keybinding_object_paste.get_value (), True)
    .set_item_disabled (k, False)
   .move:
    .set_item_shortcut (k, Settings.keybinding_object_move.get_value (), True)
    .set_item_disabled (k, disabled)
   .cut:
    .set_item_shortcut (k, Settings.keybinding_object_cut.get_value (), True)
    .set_item_disabled (k, disabled)
   .copy:
    .set_item_shortcut (k, Settings.keybinding_object_copy.get_value (), True)
    .set_item_disabled (k, disabled)
   .duplicate:
    .set_item_shortcut (k, Settings.keybinding_object_duplicate.get_value (), True)
    .set_item_disabled (k, disabled)
   .delete:
    .set_item_shortcut (k, Settings.keybinding_object_delete.get_value (), True)
    .set_item_disabled (k, disabled)
   :
    .set_item_disabled (k, disabled)


 _show_object_menu ():
 (object_menu)
 .popup (Rect2 (object_tree.get_screen_transform () * object_tree.get_local_mouse_position (), Vector2.ONE))


 init_menus ():
 k in [tree_menu, object_menu]:
  .add_icon_item (Global.add_icon, 'Add', MENU.add)

  .set_item_tooltip (0, 'add_child_object_tooltip')
  .add_separator ()
  k == tree_menu:
   .add_icon_item (Global.arrow_down_icon, 'Toggle collapse', MENU.collapse)
   .set_item_tooltip (2, 'toggle_collapse_tooltip')
   .add_separator ()
  .add_icon_item (Global.move_foreground_icon, 'Move', MENU.move)
  .set_item_tooltip (k.get_item_count () - 1, 'move_objects_tooltip')
  .add_icon_item (Global.edit_icon, 'Rename', MENU.rename)
  .set_item_tooltip (k.get_item_count () - 1, 'rename_objects_tooltip')
  .add_icon_item (Global.reset_icon, 'Convert', MENU.change)
  .set_item_tooltip (k.get_item_count () - 1, 'convert_objects_tooltip')
  .add_separator ()
  .add_icon_item (Global.duplicate_icon, 'Duplicate', MENU.duplicate)
  .set_item_tooltip (k.get_item_count () - 1, 'duplicate_objects_tooltip')
  .add_icon_item (Global.cut_icon, 'Cut', MENU.cut)

  .set_item_tooltip (k.get_item_count () - 1, 'cut_objects_tooltip')
  .add_icon_item (Global.copy_icon, 'Copy', MENU.copy)
  .set_item_tooltip (k.get_item_count () - 1, 'copy_objects_tooltip')
  .add_icon_item (Global.paste_icon, 'Paste', MENU.paste)
  .set_item_tooltip (k.get_item_count () - 1, 'paste_objects_tooltip')
  .add_separator ()
  .add_icon_item (Global.remove_icon, 'Delete', MENU.delete)
  .set_item_tooltip (k.get_item_count () - 1, 'delete_objects_tooltip')
  .connect ('id_pressed', Callable (self, '_on_tree_menu_item_pressed').bind (), CONNECT_DEFERRED)

 _create_not_rest_dialog ():
 dialog = Global.create_accept_dialog ('only_available_in_rest')
 dialog:
  button = dialog.add_button ('Switch to Rest Mode', False, 'switch_rest')
  .call_deferred ('grab_focus')
  .custom_action.connect (_on_not_rest_dialog_custom_action.bind (dialog))

 _on_not_rest_dialog_custom_action (_action: String, dialog):
 .request_set_value (0)
 .queue_free ()

 _on_tree_menu_item_pressed (id: int):
 id:
  .add:
   (get_last_selected ())
  .change:
   tmp: CreateObjectDialog = load ('res://scene/editor/dialog/create_object_dialog.tscn').instantiate ()
   .convert_object.connect (_convert)
   .convert_mode = True
   .selected_po_node_managers = selected_po_node_managers
   .add_dialog (tmp)
  .rename:
   last_selected = get_last_selected ()
   last_selected:
    tree_item = last_selected.tree_item
    tree_item:
     .get_tree ().edit_selected ()
  .duplicate:
   ()
  .paste:
   ('_paste')
  .delete:
   ()
  .move:
   ('_po_node_request_move')
  .collapse:
   ()
  .cut, MENU.copy:
   (id)

 _toggle_collapse ():
 tree in [object_tree, animation_tree]:
  .toggle_collapse_selected ()

 _copy (id: MENU):
 selected_po_node_managers.is_empty ():
  False
 type: int = PixelOverClipBoard.TYPE.copy if id == MENU.copy else PixelOverClipBoard.TYPE.cut
 res: = []
 ids: = []

 s_po_m in PixelOverNodeManager.remove_children_from_selected (selected_po_node_managers.duplicate ()):
  po_clipboard = PixelOverClipBoard.new ()
  .push_back (s_po_m.get_instance_id ())
  .set_po_manager (type, self, s_po_m)
  .from_anims = get_animations_of_po_manager_and_children (s_po_m)
  .push_back (po_clipboard)

 .clipboard_set (str (ids))
 .po_node_managers_copied = res


 _is_mouse_inside_panel (panel_ids) -> bool:
 panel_id in (panel_ids if panel_ids is Array else [panel_ids]):
  page = PanelLayout.get_page (self, panel_id)
  page and _is_mouse_inside (page):
   True
 False


 _panel_float_window_input (event: InputEvent):
 (event)


 handle_panel_shortcut (event: InputEvent) -> bool:

 node: Node = get_parent ()
 node:
  node.has_method ('handle_shortcut'):
   node.handle_shortcut (event)
  = node.get_parent ()
 False

 _is_mouse_inside (node: Control) -> bool:
 ! is_visible_in_tree ():
  False
 _has_mouse_in_dialog ():
  False
 Global.is_mouse_inside (node)

 _has_dialog () -> bool:
 ! Global.get_dialogs ().is_empty ()

 _has_mouse_in_dialog () -> bool:
 k in Global.get_dialogs ():
  k is Window:
   k.has_focus ():
    True
  k is Control:
   Global.is_mouse_inside (k):
    True
  :
   True
 False


 reorder_selected (new_selected_po_node_managers, inverted = False):
 new_selected_po_node_managers.is_empty ():
  []
 new_s: = []
 po_node_m in get_all_animations (True) if new_selected_po_node_managers.front ().is_animation () else get_po_children_recursive ():
  po_node_m in new_selected_po_node_managers:
   .push_back (po_node_m)
 inverted:
  .reverse ()
 new_s

 _convert (new_type: String):
 ()



 selected: Array = PixelOverNodeManager.remove_children_from_selected (selected_po_node_managers)
 ()


 has_children: = False
 k in selected:
  i in k.get_po_children ():
   Global.is_type_2d (new_type) != i.is_2d ():
    = True
    



 has_children:
  dialog = Global.create_confirmation_dialog ('convert_children')
  ! dialog:
   
  .connect ('confirmed', Callable (self, '_finish_convert').bind (new_type, selected, True))
  .get_ok_button ().text = 'No'
  button = dialog.add_button ('Yes', False, 'no')
  .call_deferred ('grab_focus')
  .connect ('pressed', Callable (dialog, 'hide'))
  k in [button, dialog.get_ok_button ()]:
   convert_children: bool = k == button
   .connect ('pressed', Callable (self, '_finish_convert').bind (new_type, selected, convert_children))
 :
  (new_type, selected)

 _finish_convert (new_type: String, selected: Array, convert_children: = False):
 selected.is_empty ():
  
 po_nodes: = []
 selected_po_node_manager in selected.duplicate ():
  new_type == selected_po_node_manager.type or new_type == '':
   .request_selection (True, False)
   .erase (selected_po_node_manager)
   

  source_size: Vector2 = selected_po_node_manager.get_max_size () if selected_po_node_manager.has_method ('get_max_size') else Vector2 (32, 32)
  source_radius: float = selected_po_node_manager.input_shape_corner_radius.get_value () if selected_po_node_manager.get ('input_shape_corner_radius') else 0.0
  source_radius_centered: bool = selected_po_node_manager.input_shape_center_radius.get_value () if selected_po_node_manager.get ('input_shape_center_radius') else False


  source_image: Image = None
  new_type in ['sprite', 'animatedsprite', 'image3d', 'animatedimage3d'] and selected_po_node_manager.has_method ('render_to_image') and ! selected_po_node_manager.get ('input_image') and ! selected_po_node_manager.get ('input_image_frames'):



   = await selected_po_node_manager.render_to_image ()
  .name = selected_po_node_manager.name.md5_text ()
  po_clipboard: PixelOverClipBoard = PixelOverClipBoard.new ()
  .from_anims = get_animations_of_po_manager_and_children (selected_po_node_manager)
  .set_po_manager (PixelOverClipBoard.TYPE.copy, self, selected_po_node_manager)
  d = _po_node_manager_copy (po_clipboard, selected_po_node_manager.get_parent (), True, new_type, convert_children, False)
  d and d.get_parent ():

   d.is_in_group ('pixel_over_bezier_shape_manager') and d.input_bezier_points.get_value ().is_empty ():
    .generate_from_rect (source_size, source_radius, source_radius_centered)

   source_image:
    d.get ('input_image'):
     .input_image.set_value_from_imported (source_image)
    d.get ('input_image_frames'):

     res = PixelOverResources.add_and_get_resource (PixelOverResourceImage.new (), {'data': source_image}, self)
     res:
      .input_image_frames.set_value_from_imported ([res])
   .push_back (d)

   .request_selection (True, False)
  :
   selected_po_node_manager.input_object_name:
    .input_object_name.resync ()
   .request_selection (True, False)
   .erase (selected_po_node_manager)
 po_nodes.is_empty ():
  
 .create_action ('convert objects', POUndoRedo.MERGE_ALL)
 .add_do_method (undo_delete_po_nodes.bind (po_nodes))
 .add_undo_method (do_delete_po_nodes.bind (po_nodes))
 .add_do_method (do_delete_po_nodes.bind (selected))
 .add_undo_method (undo_delete_po_nodes.bind (selected))

 ()
 d in po_nodes:
  parent = _choose_parent_for_object (d)
  parent != d.get_parent ():
   .po_move (parent)
  i in d.get_po_children ():
   = _choose_parent_for_object (i)
   parent != i.get_parent ():
    .po_move (parent)

 _duplicate ():
 selected_po_node_managers.is_empty ():
  False
 old_selected = PixelOverNodeManager.remove_children_from_selected (selected_po_node_managers.duplicate ())
 ()
 po_nodes: = []
 copy_map: = {}
 selected_po_node_manager in old_selected:
  po_clipboard: PixelOverClipBoard = PixelOverClipBoard.new ()
  .from_anims = get_animations_of_po_manager_and_children (selected_po_node_manager)
  .set_po_manager (PixelOverClipBoard.TYPE.copy, self, selected_po_node_manager)

  d = _po_node_manager_copy (po_clipboard, selected_po_node_manager.get_parent (), True, '', True, True, [], copy_map)
  d and d.get_parent ():
   .push_back (d)

   .request_selection (True, False)
 (copy_map)
 po_nodes.size () > 0:
  .create_action ('duplicate objects', POUndoRedo.MERGE_ALL)
  .add_do_method (undo_delete_po_nodes.bind (po_nodes))
  .add_undo_method (do_delete_po_nodes.bind (po_nodes))
  ()


 _paste ():
 DisplayServer.clipboard_has_image ():

  tmp: = create_po_object ('sprite' if Settings.layer_default_type.get_value () == 0 else 'image3d', True)
  .input_image.set_value_from_imported ({'clipboard': True})
 ! Global.po_node_managers_copied.is_empty ():
  selected_po_node_manager = main_canvas
  selected_po_node_manager == None:
   ()
  ! selected_po_node_managers.is_empty ():
   = get_last_selected ()
  po_nodes: = []
  copy_map: = {}
  cut_clipboards: = []
  ()

  k in Global.po_node_managers_copied.size ():

   po_clipboard: PixelOverClipBoard = Global.po_node_managers_copied [k]
   d = _po_node_manager_copy (po_clipboard, selected_po_node_manager, False, '', True, True, [], copy_map)
   d and d.get_parent ():
    .push_back (d)
    .request_selection (True, False)
    po_clipboard.type == PixelOverClipBoard.TYPE.cut:
     ! selected_po_node_manager.is_child_of (po_clipboard.po_manager):
      po_clipboard.from_project:
       .push_back (po_clipboard)

  (copy_map)
  po_clipboard in cut_clipboards:
   .from_project._delete ([po_clipboard.po_manager])

  po_nodes.size () > 0:
   .create_action ('copy/paste objects', POUndoRedo.MERGE_ALL)
   .add_do_method (undo_delete_po_nodes.bind (po_nodes))
   .add_undo_method (do_delete_po_nodes.bind (po_nodes))
   ()

 _delete (new_selected_po_node_managers = selected_po_node_managers.duplicate ()):
 new_selected_po_node_managers.is_empty ():
  False
 po_nodes: Array = PixelOverNodeManager.remove_children_from_selected (new_selected_po_node_managers)
 po_nodes.size () > 0:
  .create_action ('delete objects', POUndoRedo.MERGE_ALL)
  .add_do_method (do_delete_po_nodes.bind (po_nodes))
  .add_undo_method (undo_delete_po_nodes.bind (po_nodes))
  ()




 _po_node_manager_copy (model, parent = None, below = False, custom_type: = '', auto_type_children: = True, reparent: = True, exclude = [], copy_map = None) -> PixelOverNodeManager:
 owns_copy_map: bool = copy_map == None
 owns_copy_map:
  = {}
 model is PixelOverClipBoard:
  = model.duplicate ()
  .copy_map = copy_map
 po_node_manager_copied = model.po_manager if model is PixelOverClipBoard else model
 ! po_node_manager_copied is PixelOverNodeManager:
  None
 new_po_node_manager: PixelOverNodeManager

 custom_type == '' or po_node_manager_copied.type == custom_type:
  = po_node_manager_copied.get_script ().new ()
 :
  script = Global.get_type_script (custom_type)
  script == '':
   None
  = load (script).new ()
 parent and reparent:
  = _choose_parent_for_object (new_po_node_manager, parent)

 model is PixelOverClipBoard:
  .to_po_manager = new_po_node_manager
 ! parent is PixelOverNodeManager or parent.is_deleted ():
  None
 ! new_po_node_manager is PixelOverNodeManager:
  None
 ! po_node_manager_copied or po_node_manager_copied.is_deleted ():
  None

 .project_node = self
 .po_add_child (new_po_node_manager, po_node_manager_copied if below else None, po_node_manager_copied.get_object_name ())

 new_po_node_manager and po_node_manager_copied.input_shader_manager.get_value () != None:
  ('', new_po_node_manager, po_node_manager_copied.input_shader_manager.get_value ())

 (new_po_node_manager, False)
 .push_back (new_po_node_manager)
 [po_node_manager_copied] = new_po_node_manager

 not_copied: Array = ['object_name', 'animation_name']
 copied_refs: = {}
 input in new_po_node_manager.inputs:
  input is InputObjectData:
   .push_back (input.id)
   model is PixelOverClipBoard and model.data.has (input.id):
    [input.id] = model.data [input.id]
 ! copied_refs.is_empty ():

  .set_meta ('copied_object_refs', copied_refs)
 model is PixelOverClipBoard and ! model.data.is_empty ():
  .resync_from_dictionary (model.data, not_copied)
 :
  .resync_from_node (po_node_manager_copied, not_copied)

 model is PixelOverClipBoard and ! model.from_anims.is_empty ():
  .init_hud ()
  model.to_anims.is_empty ():
   from_anim in model.from_anims:
    c_a: PixelOverAnimation = None
    from_anim in get_all_animations ():
     = from_anim
    :
     = get_manager_from_path (model.from_project.get_manager_path (from_anim))
    tmp = c_a == None
    tmp:
     = _create_po_object ('animation', False, {'name': from_anim.input_animation_name.get_value ()})
    .to_anims.push_back (c_a)
  .create_from_copied ([model], False)
 po_node_manager_copied_child in po_node_manager_copied.get_po_children ():
  ! po_node_manager_copied_child.loading and ! po_node_manager_copied_child in exclude and ! po_node_manager_copied.is_deleted ():
   model is PixelOverClipBoard:
    .po_manager = po_node_manager_copied_child
    .data = {}
   child_type: = ''
   auto_type_children:
    = po_node_manager_copied_child.get_related_dimension_type (new_po_node_manager)
   (model if model is PixelOverClipBoard else po_node_manager_copied_child, new_po_node_manager, False, child_type, auto_type_children, reparent, exclude, copy_map)
 owns_copy_map:
  (copy_map)
 .request_update ()
 .request_update ()
 .request_update ()
 new_po_node_manager



 _remap_copied_objects (copy_map: Dictionary) -> void:
 anims: = get_all_animations ()
 original in copy_map:
  copy = copy_map [original]
  copied_refs: Dictionary = copy.get_meta ('copied_object_refs', {})
  .remove_meta ('copied_object_refs')
  input in copy.inputs:
   input is InputObjectData and ! input.prevent_copy and ! input.prevent_save:
    .copy_remapped_from (original.get_input (input.id), copy_map, copied_refs.get (input.id, {}))
  anim in anims:
   .remap_object_keys (copy, copy_map)


 _on_button_add_object_pressed (parent = None):
 tmp: CreateObjectDialog = load ('res://scene/editor/dialog/create_object_dialog.tscn').instantiate ()
 .create_object.connect (_create_object)
 .parent = parent

 .add_dialog (tmp)

 _input_request_creation (object_type: String, input):
 input is InputData:
  parent = get_po_layer_when_active_shader () if 'shader' in input.id or ! input.auto_set_to_child else get_last_selected ()

  ! 'shader' in input.id and input.inputs_manager is PixelOverShaderLayerManager:
   = input.inputs_manager
  res = _create_object (object_type, parent)
  .request_set_value (res)


 _create_object (object_type: String, parent = get_last_selected (), metadata: = {}):
 res = None
 metadata.get ('file', False):
  .emit ({'parent': parent, 'type': object_type, 'spritesheet': metadata.get ('spritesheet', False)})
  
 object_type:
  :
   = create_canvas (True)
  :
   
  :
   = create_po_object (object_type, True, {'parent': parent})
 ()
 res

 _hide_create_object_dialog ():
 k in Global.get_dialogs_cont ().get_children ():
  k is CreateObjectDialog:
   .hide ()


 file_export_popup ():
 .update_export_path (project_save_path, resource_path, name)
 tmp = load ('res://scene/editor/dialog/export_dialog.tscn').instantiate ()
 .po_export_manager = po_exporter
 .add_dialog (tmp)

 bottom_tab_changed: = False
 _on_bottom_tab_container_tab_changed (tab):
 = True
 tab_selected_style = get_theme_stylebox ('tab_selected', 'TabContainer')
 tab_unselected_style = get_theme_stylebox ('tab_unselected', 'TabContainer')
 tab < bottom_dock.reserved_tabs:
  .set_tab_icon (0, Global.arrow_up_icon)
  .set ('theme_override_styles/tab_selected', tab_unselected_style)
  .set ('theme_override_styles/tab_focus', tab_unselected_style)
  .vsplit_middle.split_offset = 0
  .vsplit_middle.dragger_visibility = SplitContainer.DRAGGER_HIDDEN
  .request_set_value (0)
 :
  .set_tab_icon (0, Global.arrow_down_icon)
  .vsplit_middle.dragger_visibility = SplitContainer.DRAGGER_VISIBLE
  .vsplit_middle.split_offset = po_project_settings_manager.layout_vsplit_middle.get_value ()
  .set ('theme_override_styles/tab_selected', tab_selected_style)
  .set ('theme_override_styles/tab_focus', tab_selected_style)

 _on_bottom_tab_container_tab_selected (tab):


 ! bottom_tab_changed and tab < bottom_dock.reserved_tabs and Global.is_mouse_inside (bottom_tab_container.get_tab_bar ()):
  previous_tab: = bottom_tab_container.get_previous_tab ()
  previous_tab < bottom_dock.reserved_tabs:
   = bottom_dock.get_first_panel_tab ()
  previous_tab >= 0:
   .current_tab = previous_tab
 = False

 show_add_track_dialog (select_po_m = None):
 tmp: AddTrackDialog = load ('res://scene/editor/dialog/add_track_dialog.tscn').instantiate ()
 .add_tracks.connect (animation_hud.multi_add_track)
 .add_dialog (tmp)
 .init (self, select_po_m)

 _on_show_bones_value_changed (value):
 k in bone_tool_cont.get_children ():
  .set_show_unselected (value)

 _po_node_request_move (to_node = None, shift = 0):
 selected_po_node_managers.is_empty ():
  False
 to_node == None:
  tmp: MoveObjectsDialog = load ('res://scene/editor/dialog/move_objects_dialog.tscn').instantiate ()
  .move_po_node_to.connect (_move_po_node_to)
  .add_dialog (tmp)
  .init (self, shift)

 :
  (to_node, shift)

 _request_pick_dialog (input):
 tmp: PickObjectDialog = load ('res://scene/editor/dialog/pick_object_dialog.tscn').instantiate ()
 input is InputData:
  .pick_po_node.connect (input.request_set_value)
 .add_dialog (tmp)
 .init (main_canvas, input.allowed_object_types, input.accept_all_types)



 set_project_saved (value):
 = value
 .emit (self, project_saved)



 _on_container_dragged (offset):
 .layout_vsplit_left.set_value (offset)
 Settings.layout_from_project.get_value ():
  .layout_vsplit_left.set_value (offset)
 ()

 _on_v_split_container_dragged (offset):
 .layout_vsplit_middle.set_value (offset)
 Settings.layout_from_project.get_value ():
  .layout_vsplit_middle.set_value (offset)
 ()

 _on_main_container_dragged (offset):
 .layout_hsplit_left.set_value (offset)
 Settings.layout_from_project.get_value ():
  .layout_hsplit_left.set_value (offset)
 ()

 _on_right_container_dragged (offset):
 .layout_hsplit_right.set_value (offset)
 Settings.layout_from_project.get_value ():
  .layout_hsplit_right.set_value (offset)
 ()

 _on_right_v_split_container_dragged (offset):
 .layout_vsplit_right.set_value (offset)
 Settings.layout_from_project.get_value ():
  .layout_vsplit_right.set_value (offset)
 ()


 _on_resize_canvas_button_pressed ():
 main_canvas:
  .request_selection (True, True)
  ._canvas_size_request_external_edit ()

 _on_animation_tree_item_activated () -> void:
 selected_item = animation_tree.get_last_selected ()
 selected_item:
  selected_anim = selected_item.get_metadata (0)
  selected_anim is PixelOverAnimation:
   .input_object_visible.request_set_value (True)


 _on_button_add_animation_pressed () -> void:
 (main_animation_folder)