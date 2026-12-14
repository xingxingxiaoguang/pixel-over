extends TransformTool2D

 TransformBoneTool2D

 mesh_bone_clicked ()

 var grab_pos: = $position_cont / grab_pos
 var grab_scale: = $scale_cont / grab_scale_cont / grab_scale
 var grab_scaley: = $scale_cont / grab_scaley_cont / grab_scaley
 var scale_cont: = $scale_cont

 var rescaley: = True
 input_length

 mesh_po_node = None: set = set_mesh_po_node
 alpha_normal: = 0.5

 mesh_highlight: = False

 get_bone_color () -> Color:
 ! mesh_po_node:
  selected:
   selected_color
  :


   selected_color
 mesh_po_node.mesh2d_has_bone (linked_po_node):
  mesh_po_node.mesh2d_get_bone_color (linked_po_node)
 mesh_po_node.mesh2d_is_bone_valid (linked_po_node):
  selected_color_bg
 unselected_color

 _get_select_settings_input ():
 ! main_node:
  None
 main_node.po_project_settings_manager.input_select_bones

 get_bone_length () -> float:
 input_length:
  input_length.get_value ()
 0.0

 set_mesh_po_node (value):
 = value
 ()
 ()



 _is_bone_rest_mode () -> bool:
 ! linked_po_node is PixelOverBone2DManager:
  False
 mesh_po_node and mesh_po_node.mesh2d_is_bone_valid (linked_po_node):
  True
 main_node and main_node.is_rest_mode ():
  True
 False

 _get_show_settings_input () -> InputData:
 ! main_node:
  None
 main_node.po_project_settings_manager.input_show_bones

 _ready ():
 ._ready ()
 .a = alpha_normal
 = $rotation_cont / rotation
 = [grab_rotate, grab_pos, grab_scale, grab_scaley]
 k in grabs_all:
  .connect ('mouse_entered', Callable (self, '_on_mouse_entered').bind (), CONNECT_DEFERRED)
  .connect ('mouse_exited', Callable (self, '_on_mouse_exited').bind (), CONNECT_DEFERRED)
 .connect ('gui_input', Callable (self, '_on_grab_scale_gui_input').bind (grab_scale), CONNECT_DEFERRED)
 .connect ('gui_input', Callable (self, '_on_grab_scale_gui_input').bind (grab_scaley), CONNECT_DEFERRED)
 .connect ('gui_input', Callable (self, '_on_position_cont_gui_input').bind (grab_pos))
 ()

 target: float = get_bone_length ()
 _draw () -> void:
 ._draw ()
 key_lock = Settings.keybinding_transform_lock.is_shortcut_pressed ()
 ratio_lock = get_scale_input_by_basis ().is_ratio_locked ()
 .visible = (! ratio_lock and ! key_lock) or (ratio_lock and key_lock)
 .visible = grab_scaley.visible and ! multi_selected and selected and ! linked_scale_input.get_lock (1)
 .visible = ! linked_scale_input.get_lock (0)
 k in grabs_all:
  k.material:
   .material.set_shader_parameter ('selected', selected or _is_selected_in_mesh ())
 = get_bone_length ()
 linked_po_node.is_in_group ('pixel_over_bone2d_manager') and linked_po_node.input_bone_target_child.get_value ():
  = 0
  childs = linked_po_node.get_po_children ()
  k in childs:
   k is Node and k.is_in_group ('pixel_over_bone2d_manager') and k.is_visible () and ! k.is_deleted ():
    = k.input_object_position.get_value ().length ()
    = Vector2.RIGHT.angle_to (k.get_global_position () - get_po_node_global_position ()) + get_view_transform ().get_rotation ()
    
 .size.x = _get_tool_zoom () * target * get_po_node_scale ().x
 .material.set_shader_parameter ('pos_arrow', min (15.0 / grab_rotate.size.x if grab_rotate.size.x > 0 else 0, 0.25))
 .material.set_shader_parameter ('rect_size', grab_rotate.size)
 .size.x = grab_rotate.size.x
 .size.y = _get_tool_zoom () * target * get_po_node_scale ().y
 ! resizing and ! mesh_po_node:
  .visible = grab_rotate.size.x > 32
 rescaley:
  tmp: float = pow (get_po_node_scale ().y, 1.0 / 10)
  .scale.y = tmp
 grab_scaley.visible:
  .queue_redraw ()
  scale_cont.draw
  .draw_line (grab_scaley.get_parent ().position, Vector2.ZERO, selected_color)
 :
  .queue_redraw ()
 display (new_selected = True, new_multi_selected = False):
 .display (new_selected, new_multi_selected)
 ()

 _redraw ():
 ._redraw ()
 .skew = deg_to_rad (get_po_node_skew () / 1.5)
 .skew = deg_to_rad (get_po_node_skew ())
 k in [grab_scale, grab_scaley]:
  .set_control_global_skew (k.get_parent (), 0)
  .set_control_global_scale (k.get_parent (), Vector2.ONE)

 .visible = ! mesh_po_node
 .a = _get_modulate ()
 parent = linked_po_node.get_parent ()
 parent.is_in_group ('pixel_over_bone2d_manager') and parent.input_bone_target_child.get_value () and parent.transform_tooltip:
  .transform_tooltip.prepare_redraw ()

 _on_position_cont_gui_input (event, grab = None):
 mesh_po_node:
  (event)
  
 (linked_pos_input.disabled and ! _is_bone_rest_mode ()) or (linked_pos_input.get_lock (0) and linked_pos_input.get_lock (1)):
  .mouse_default_cursor_shape = Control.CURSOR_FORBIDDEN
  False
 :
  .mouse_default_cursor_shape = Control.CURSOR_MOVE
 ._on_position_cont_gui_input (event)

 _on_grab_rotate_gui_input (event, snap = False, allow_unselect: = True):
 mesh_po_node:
  (event)
  
 (event, allow_unselect)
 ! _can_grab ():
  False
 (linked_rotation_input.disabled and ! _is_bone_rest_mode ()) or linked_rotation_input.get_lock ():
  .mouse_default_cursor_shape = Control.CURSOR_FORBIDDEN
  False
 :
  .mouse_default_cursor_shape = Control.CURSOR_BUSY
 ._on_grab_rotate_gui_input (event, snap)

 _grab_clicked_mesh_po_node (event):
 ! mesh_po_node:
  
 .mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if mesh_po_node.mesh2d_is_bone_valid (linked_po_node) else Control.CURSOR_FORBIDDEN
 .mouse_default_cursor_shape = grab_pos.mouse_default_cursor_shape
 event is InputEventMouseButton and (event.button_index == MOUSE_BUTTON_LEFT or event.button_index == MOUSE_BUTTON_RIGHT):
  event.pressed:
   .emit ()

 _on_mouse_entered ():
 (True)
 .a = _get_modulate ()


 _on_mouse_exited ():
 (False)
 .a = _get_modulate ()

 _is_selected_in_mesh ():
 mesh_highlight and mesh_po_node and mesh_po_node.mesh2d_has_bone (linked_po_node)

 _get_modulate () -> float:
 1.0 if selected or _is_selected_in_mesh () else (1.0 if prepare_selection else (alpha_normal))

 resizing: = False
 old_scale: = Vector2.ONE
 _on_grab_scale_gui_input (event, grab):

 (event, False)
 ! _can_grab ():
  False
 .mouse_default_cursor_shape = get_scale_icon_from_vector (grab.get_parent ().global_position - grab_pos.get_parent ().global_position)
 ! Settings.keybinding_bone_lock_rotation.is_shortcut_pressed ():
  ! grab_scaley.visible or grab == grab_scale:
   (event, True, False)
 ! multi_selected:
  event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
   event.pressed:
    = get_po_node_scale ()
    = True
   resizing:
    = False

    ()
  event is InputEventMouseMotion and resizing and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):

   new_pos: Vector2 = get_global_mouse_position ()
   dist: = target



   = _snap_new_pos (get_target_local_mouse_pos ())
   gpos = get_po_node_global_position ()
   grab_gpos = get_po_pos_from_tool_pos (grab.get_parent ().global_position)
   tmp: float = cos ((gpos - grab_gpos).angle_to (gpos - new_pos)) * new_pos.distance_to (gpos) / dist * 100
   new_scale: Vector2 = get_po_node_scale () * 100
   ! grab_scaley.visible:
    = Vector2.ONE * tmp
   grab == grab_scale:
    .x = tmp
   :
    .y = tmp
   (new_scale)

 _update_target_node_scale (value: Vector2):
 linked_global_scale_input != None:
  .set_global_scale (value)


 _input (event):
 (event)
 selected:
  Settings.keybinding_transform_lock.is_match (event):
   ()

 _update_grabbers_color ():
 grabs_all == None:
  
 ()
 k in grabs_all:
  k.material:
   .material.set_shader_parameter ('color', get_bone_color ())
 ()