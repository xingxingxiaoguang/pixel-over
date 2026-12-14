class_name TransformToolBone3D extends TransformToolVisual3D

 input_length
 var grab_rotate: = $'%rotation'
 var grab_pos: = $'%grab_pos'
 var grab_scale: = $'%grab_scale'
 var bone_cont: Control = $bone
 var scale_cont: = $bone / scale_cont

 bone_grabs: = []

 set_mesh_po_node (value):
 

 get_bone_length () -> float:
 input_length:
  input_length.get_value ()
 0.0

 get_po_node_scale () -> Vector3:
 Vector3.ONE

 get_unprojected_tip () -> Vector2:
 linked_po_node:
  PixelOverGeometry3D.get_unprojected (linked_po_node.get_camera_3d (), linked_po_node.get_tip_global_position ())
 Vector2.ZERO



 _is_bone_rest_mode () -> bool:
 main_node and main_node.is_rest_mode ():
  True
 False

 _get_show_settings_input () -> InputData:
 ! main_node:
  None
 main_node.po_project_settings_manager.input_show_bones

 _can_grab ():
 super._can_grab () and selectionable

 _ready ():
 ._ready ()
 = [grab_pos, grab_rotate, grab_scale]
 .connect ('gui_input', Callable (self, '_on_transform_tool_visual_3d_gui_input'))
 .connect ('gui_input', Callable (self, '_on_grab_rotate_gui_input'))
 .connect ('gui_input', Callable (self, '_on_grab_scale_gui_input'))
 k in bone_grabs:
  .connect ('mouse_entered', Callable (self, '_on_mouse_entered').bind (), CONNECT_DEFERRED)
  .connect ('mouse_exited', Callable (self, '_on_mouse_exited').bind (), CONNECT_DEFERRED)
 ()

 _is_pos_input_disabled () -> bool:
 linked_position_input and linked_position_input.get_lock (0) and linked_position_input.get_lock (1) and linked_position_input.get_lock (2):
  True
 _is_bone_rest_mode ():
  False
 super ()

 is_rot_input_disabled () -> bool:
 linked_rotation_input and linked_rotation_input.get_lock (0) and linked_rotation_input.get_lock (1) and linked_rotation_input.get_lock (2):
  True
 _is_bone_rest_mode ():
  False
 super ()

 _on_transform_tool_visual_3d_gui_input (event):
 _is_pos_input_disabled ():
  .mouse_default_cursor_shape = Control.CURSOR_FORBIDDEN
  False
 :
  .mouse_default_cursor_shape = Control.CURSOR_MOVE
 ._on_transform_tool_visual_3d_gui_input (event)

 _on_mouse_entered ():
 (True)
 .a = _get_modulate ()


 _on_mouse_exited ():
 (False)
 .a = _get_modulate ()

 _get_modulate () -> float:
 1.0 if selected else (1.0 if prepare_selection else (default_modulate))

 _redraw ():
 ._redraw ()
 parent = linked_po_node.get_parent ()
 parent.is_in_group ('pixel_over_bone3d_manager') and parent.input_bone_target_child.get_value () and parent.transform_tooltip:
  .transform_tooltip.prepare_redraw ()

 _draw () -> void:
 ._draw ()
 k in bone_grabs:
  k.material:
   .material.set_shader_parameter ('selected', selected)
 ! linked_po_node:
  
 pos: Vector2 = linked_po_node.get_position_on_canvas ()
 = get_tool_pos_from_po_pos (pos)
 .global_position = origin
 target = get_tool_pos_from_po_pos (get_unprojected_tip ())
 .rotation = Vector2.RIGHT.angle_to (target - origin)
 .size.x = origin.distance_to (target)
 .material.set_shader_parameter ('pos_arrow', min (15.0 / grab_rotate.size.x if grab_rotate.size.x > 0 else 0, 0.25))
 .material.set_shader_parameter ('rect_size', grab_rotate.size)
 .size.x = grab_rotate.size.x
 linked_scale_input:
  .visible = ! linked_scale_input.get_lock (1)
 ! resizing:
  .visible = grab_rotate.size.x > 32

 _po_theme_changed ():
 k in bone_grabs:
  k.material:
   .material.set_shader_parameter ('color', selected_color)
   .material.set_shader_parameter ('color_accent', selected_color_bg)
   .material.set_shader_parameter ('color_outline', Settings.theme_color_warning.get_value ())
 ()

 _finish_ready ():
 ._finish_ready ()
 k in bone_grabs:
  k.material:
   .material = k.material.duplicate ()
 grab in bone_grabs:
  grab.is_connected ('mouse_entered', Callable (self, '_on_grab_mouse_entered')):
   
  .connect ('mouse_entered', Callable (self, '_on_grab_mouse_entered').bind (grab), CONNECT_DEFERRED)
  .connect ('mouse_exited', Callable (self, '_on_grab_mouse_exited').bind (grab), CONNECT_DEFERRED)


 rotating: = False
 start_transform: Transform3D
 start_pos: Vector2
 start_pos3d: Vector3
 _on_grab_rotate_gui_input (event, snap = True):
 (event)
 ! _can_grab ():
  False
 is_rot_input_disabled ():
  .mouse_default_cursor_shape = Control.CURSOR_FORBIDDEN
  False
 :
  .mouse_default_cursor_shape = Control.CURSOR_BUSY
 ! multi_selected:
  event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
   event.pressed:
    = True
    = linked_po_node.get_global_transform ()
    target: = get_target_local_mouse_pos ()


    -= PixelOverGeometry3D.get_unprojected (linked_po_node.get_camera_3d (), start_transform.origin)
    = target
   rotating:
    = False
  event is InputEventMouseMotion and rotating and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
   target: = get_target_local_mouse_pos ()


   -= PixelOverGeometry3D.get_unprojected (linked_po_node.get_camera_3d (), start_transform.origin)
   cam_axis = PixelOverGeometry3D.get_camera_axis (linked_po_node.get_camera_3d ())
   a = target.angle_to (start_pos)
   .set_global_basis (start_transform.basis.rotated (cam_axis, a))

 resizing: = False
 _on_grab_scale_gui_input (event, snap = True):

 (event, False)
 ! _can_grab ():
  False
 .mouse_default_cursor_shape = get_scale_icon_from_vector (grab_scale.get_parent ().global_position - grab_pos.get_parent ().global_position)
 ! multi_selected:
  event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
   event.pressed:
    = linked_po_node.get_global_transform ()
    = True
    target: = get_target_local_mouse_pos ()


    = PixelOverGeometry3D.get_projected_on_axes (linked_po_node.get_camera_3d (), target, start_transform, Vector3.UP)
   resizing:
    = False
  event is InputEventMouseMotion and resizing and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
   target: = get_target_local_mouse_pos ()


   curr_pos3d: Vector3 = PixelOverGeometry3D.get_projected_on_axes (linked_po_node.get_camera_3d (), target, start_transform, Vector3.UP)
   new_scale = (curr_pos3d - start_transform.origin) / (start_pos3d - start_transform.origin)
   factor = Vector3.ONE * new_scale.y
   linked_scale_input:
    linked_scale_input.get_lock (0):
     .x = 1
    linked_scale_input.get_lock (1):
     .y = 1
    linked_scale_input.get_lock (2):
     .z = 1
   .set_global_basis (start_transform.basis.scaled (factor))

 _update_grabbers ():
 ._update_grabbers ()
 k in bone_grabs:
  .mouse_filter = Control.MOUSE_FILTER_IGNORE if ! _can_grab () else Control.MOUSE_FILTER_STOP
  ! _can_grab ():
   (k, 0)