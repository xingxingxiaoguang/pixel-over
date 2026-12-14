class_name TransformTool extends Control

 is_preparing_selection ()

 var selectionable: = True: get = is_selectionable, set = set_selectionable
 var selected: = False
 prepare_selection: bool = False: set = set_prepare_selection
 var multi_selected: = False

 var unselected_color: Color = Color ('#ddddddc8')
 var selected_color: Color = Color ('#41a6f6')
 var selected_color_bg: Color = Color ('#dddddd')

 var select_on_release: = False

 main_node: SpritesheetEditor

 vp_node_container: Control

 linked_po_node: Node

 grabs_all: Array

 must_redraw: bool = False

 tweens: Dictionary = {}



 set_prepare_selection (value):
 = value
 ()
 .emit ()

 is_selectionable () -> bool:
 main_node and ! main_node._is_tool_allow_selection ():
  False
 _get_select_settings_input () and ! _get_select_settings_input ().get_value ():
  False
 selectionable and is_visible_in_tree ()

 set_selectionable (value: bool):
 = value
 (selected, multi_selected)


 display (new_selected = True, new_multi_selected = False):
 = new_selected
 = new_multi_selected
 selected:
  (False)
 is_inside_tree ():
  ()
 ()
 ()

 _update_grabbers ():
 k in grabs_all:
  .mouse_filter = Control.MOUSE_FILTER_IGNORE if ! _can_grab () else Control.MOUSE_FILTER_STOP
  k is Grabber:
   .disabled = ! _can_grab ()
   .grabber.mouse_filter = k.mouse_filter
  ! _can_grab ():
   (k, 0)

 prepare_redraw ():
 = True

 _process (delta):
 must_redraw:

  _is_hidden_by_view ():
   = False
  :
   ()
  = False

 _redraw ():
 ()
 ('queue_redraw')

 move_before ():
 get_parent ():
  ().move_child (self, get_parent ().get_child_count () - 1)


 _is_canvas_mapped () -> bool:
 ! is_instance_valid (linked_po_node):
  False
 main_node and main_node.main_canvas and linked_po_node != main_node.main_canvas and ! linked_po_node.is_in_group ('pixel_over_node3d_manager') and ! linked_po_node.is_in_group ('pixel_over_shader_3d_layer_manager') and ! linked_po_node.is_in_group ('pixel_over_multi_3d_select_manager')

 get_canvas_offset () -> Vector2:
 _is_canvas_mapped ():
  main_node.get_canvas_offset ()
 Vector2.ZERO



 get_view_transform () -> Transform2D:
 ! _is_canvas_mapped ():
  Transform2D.IDENTITY
 view = linked_po_node.get_camera_view ()
 view != None:
  view
 Transform2D (0, main_node.get_canvas_offset ())

 get_tool_transform_from_po_transform (po_transform: Transform2D) -> Transform2D:
 ! main_node:
  po_transform
 canvas_transform: Transform2D = get_view_transform () * po_transform
 Transform2D (canvas_transform.get_rotation (), canvas_transform.get_scale () * main_node.get_real_zoom (), canvas_transform.get_skew (), main_node.get_global_pos_from_canvas (canvas_transform.origin))

 get_tool_pos_from_po_pos (po_pos: Vector2) -> Vector2:
 ! main_node:
  po_pos
 main_node.get_global_pos_from_canvas (get_view_transform () * po_pos)

 get_po_pos_from_tool_pos (tool_pos: Vector2):
 ! main_node:
  tool_pos
 get_view_transform ().affine_inverse () * main_node.get_canvas_pos (tool_pos)

 get_target_local_mouse_pos () -> Vector2:
 vp_node_container:
  get_view_transform ().affine_inverse () * (vp_node_container.get_local_mouse_position () / _get_zoom ())
 Vector2.ZERO


 get_tool_vector_from_po_vector (po_vector: Vector2) -> Vector2:
 get_view_transform ().basis_xform (po_vector) * _get_zoom ()


 _get_tool_zoom () -> float:
 _get_zoom () * get_view_transform ().get_scale ().x


 _get_view_rotation_degrees () -> float:
 rad_to_deg (get_view_transform ().get_rotation ())

 _is_hidden_by_view () -> bool:
 is_instance_valid (linked_po_node) and linked_po_node.has_method ('is_transform_tool_hidden') and linked_po_node.is_transform_tool_hidden ()

 get_scale_icon_from_vector (vector: Vector2):
 dot: = vector.normalized ().dot (Vector2.RIGHT)
 m: = 1.0
 k in [0, 1, 0.7]:
  abs (abs (dot) - k) < abs (abs (dot) - m):
   = k
 m:
  :
   Control.CURSOR_VSIZE
  :
   Control.CURSOR_HSIZE
  :
   vector.y * dot < 0:
    Control.CURSOR_BDIAGSIZE
   :
    Control.CURSOR_FDIAGSIZE



 _get_show_settings_input () -> InputData:
 ! main_node:
  None
 main_node.po_project_settings_manager.input_show_others


 _get_select_settings_input () -> InputData:
 ! main_node:
  None
 main_node.po_project_settings_manager.input_select_others


 _ready ():
 .connect ('po_theme_changed', Callable (self, '_po_theme_changed'))
 ()
 _get_show_settings_input ():
  ().connect ('value_changed', Callable (self, '_settings_input_value_changed'))
 _get_select_settings_input ():
  ().connect ('value_changed', Callable (self, '_settings_input_value_changed'))

 _po_theme_changed ():
 = Settings.theme_color_text.get_value ()
 .a = 0.5
 = Settings.theme_color_text.get_value ()
 = Settings.theme_color_primary.get_value ()
 ()

 _update_grabbers_color ():
 grabs_all == None:
  
 k in grabs_all:
  k.material:
   .material.set_shader_parameter ('color', selected_color)
   .material.set_shader_parameter ('color_accent', selected_color_bg)
   .material.set_shader_parameter ('color_outline', Settings.theme_color_warning.get_value ())
 ()


 _get_camera_box_color (base: Color) -> Color:
 is_instance_valid (linked_po_node) and linked_po_node.has_method ('is_assigned') and linked_po_node.is_assigned ():
  c: Color = Settings.theme_color_warning.get_value ()
  .a = base.a
  c
 base

 _settings_input_value_changed (_v):
 ()
 (selected, multi_selected)

 _update_visibility ():
 = linked_po_node.is_visible () if is_instance_valid (linked_po_node) else False
 visible and _is_hidden_by_view ():
  = False
 visible and _get_show_settings_input () and ! _get_show_settings_input ().get_value ():
  = selected

 _finish_ready ():
 k in grabs_all:
  k.material:
   .material = k.material.duplicate ()
 main_node:
  = main_node.img_cont
 vp_node_container != None and ! vp_node_container.draw.is_connected (prepare_redraw):
  .draw.connect (prepare_redraw)
 main_node and main_node.scroll_container and ! main_node.scroll_container.draw.is_connected (prepare_redraw):
  .scroll_container.draw.connect (prepare_redraw)
 grab in grabs_all:
  grab.is_connected ('mouse_entered', Callable (self, '_on_grab_mouse_entered')):
   
  .connect ('mouse_entered', Callable (self, '_on_grab_mouse_entered').bind (grab), CONNECT_DEFERRED)
  .connect ('mouse_exited', Callable (self, '_on_grab_mouse_exited').bind (grab), CONNECT_DEFERRED)

 tmp_pos = Vector2.ZERO


 _select (event: InputEvent, allow_unselect: = True):
 ! linked_po_node:
  
 ! is_selectionable ():
  
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
  (event.pressed and select_on_release):
   = event.position
  (event.pressed and ! select_on_release) or (! event.pressed and select_on_release and tmp_pos == event.position):
   main_node and main_node.tool_selected == Global.TOOL.set_parent:
    .set_new_parent_of_selected (linked_po_node)
   ! selected:
    .request_selection (True, ! Settings.keybinding_transform_center.is_shortcut_pressed () and ! Settings.keybinding_transform_lock.is_shortcut_pressed ())
   allow_unselect and (Settings.keybinding_transform_lock.is_shortcut_pressed () or Settings.keybinding_transform_center.is_shortcut_pressed ()):
    .request_selection (False, False)

 _unselect (event: InputEvent):
 ! linked_po_node:
  
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
  event.pressed and ! Settings.keybinding_transform_center.is_shortcut_pressed () and ! Settings.keybinding_transform_lock.is_shortcut_pressed ():
   .request_selection (False, False)


 _get_zoom () -> float:
 ! main_node:
  0.0
 main_node.get_real_zoom ()

 _draw ():
 


 _can_grab ():
 main_node and ! main_node._is_tool_allow_selection ():
  False
 ! multi_selected and (selected or is_selectionable ())

 _on_grab_mouse_entered (grab):
 _can_grab ():
  (grab, 1)

 _on_grab_mouse_exited (grab):
 (grab, 0)

 _animate (grab, target: float):
 grab.material and grab.material.get_shader_parameter ('time') != None and ! is_equal_approx (grab.material.get_shader_parameter ('time'), target):
  tweens.has (grab.material) and tweens [grab.material].is_running ():
   [grab.material].kill ()
  [grab.material] = create_tween ()
  [grab.material].tween_property (grab.material, 'shader_parameter/time', target, 0.1)
 grab is GrabRotation:
  .set_color (grab.color_normal if target == 0 else grab.color_selected)

 _snap_new_pos (new_pos: Vector2) -> Vector2:
 _must_snap_to_grid ():
  snap_diff: Vector2 = Vector2.ZERO
  grid_size: = _grid_size ()
  .x = fposmod (new_pos.x, grid_size.x)
  .y = fposmod (new_pos.y, grid_size.y)
  snap_diff.x < grid_size.x / 2:
   .x -= snap_diff.x
  :
   .x += grid_size.x - snap_diff.x
  snap_diff.y < grid_size.y / 2:
   .y -= snap_diff.y
  :
   .y += grid_size.y - snap_diff.y
 _must_snap_to_axes ():
  ratio: = 1.0 / _get_tool_zoom ()
  abs (new_pos.x) < 24 * ratio:
   .x = 0
  abs (new_pos.y) < 24 * ratio:
   .y = 0

 new_pos

 _must_snap_to_grid () -> bool:
 ! main_node:
  False
 main_node.must_snap_to_grid ()

 _must_snap_to_axes () -> bool:
 ! main_node:
  False
 main_node.must_snap_to_axes ()

 _grid_size () -> Vector2:
 ! main_node:
  Vector2.ZERO
 main_node.grid_size ()