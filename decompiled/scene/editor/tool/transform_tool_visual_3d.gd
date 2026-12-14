extends TransformTool


 TransformToolVisual3D

 var default_modulate: = 0.5
 var show_guizmo_unselected: = True

 MODE {
 ,
 ,
 


 var mode: MODE = MODE.move: set = set_mode

 var selected_color_x: Color = get_theme_color ('axis_x_color', 'Editor')
 var selected_color_y: Color = get_theme_color ('axis_y_color', 'Editor')
 var selected_color_z: Color = get_theme_color ('axis_z_color', 'Editor')
 axes: Vector3 = Vector3.ONE

 var grab_pos_x: = $gizmo / grab_pos_x_cont / grab
 var grab_scale_x: = $gizmo / grab_scale_x_cont / grab
 var grab_rotate_x: = $gizmo / grab_rotation_x_cont / grab
 var grab_pos_plan_x: = $gizmo / grab_pos_plan_x / grab
 var grab_rotate_bis_x: = $gizmo / grab_rotation_x_cont_bis / grab

 var grab_pos_y: = $gizmo / grab_pos_y_cont / grab
 var grab_scale_y: = $gizmo / grab_scale_y_cont / grab
 var grab_rotate_y: = $gizmo / grab_rotation_y_cont / grab
 var grab_pos_plan_y: = $gizmo / grab_pos_plan_y / grab
 var grab_rotate_bis_y: = $gizmo / grab_rotation_y_cont_bis / grab

 var grab_pos_z: = $gizmo / grab_pos_z_cont / grab
 var grab_scale_z: = $gizmo / grab_scale_z_cont / grab
 var grab_rotate_z: = $gizmo / grab_rotation_z_cont / grab
 var grab_pos_plan_z: = $gizmo / grab_pos_plan_z / grab
 var grab_rotate_bis_z: = $gizmo / grab_rotation_z_cont_bis / grab

 var grabs_pos: = [grab_pos_x, grab_pos_y, grab_pos_z]
 var grabs_scale: = [grab_scale_x, grab_scale_y, grab_scale_z]
 var grabs_rotate: = [grab_rotate_x, grab_rotate_y, grab_rotate_z]
 var grabs_rotate_bis: = [grab_rotate_bis_x, grab_rotate_bis_y, grab_rotate_bis_z]
 var grabs_pos_plan: = [grab_pos_plan_x, grab_pos_plan_y, grab_pos_plan_z]
 var grabs_plans: = grabs_rotate + grabs_pos_plan

 var grabs_x: = [grab_pos_x, grab_scale_x, grab_rotate_x, grab_pos_plan_x, grab_rotate_bis_x]
 var grabs_y: = [grab_pos_y, grab_scale_y, grab_rotate_y, grab_pos_plan_y, grab_rotate_bis_y]
 var grabs_z: = [grab_pos_z, grab_scale_z, grab_rotate_z, grab_pos_plan_z, grab_rotate_bis_z]

 linked_position_input: InputData
 linked_rotation_input: InputData
 linked_scale_input: InputData

 axe_x: Vector2
 axe_y: Vector2
 axe_z: Vector2
 depth_axes: Dictionary
 origin: Vector2
 x: Vector2
 y: Vector2
 z: Vector2

 _get_show_settings_input () -> InputData:
 is_instance_valid (linked_po_node) and linked_po_node.is_in_group ('pixel_over_visual3d_manager'):
  None
 super._get_show_settings_input ()

 _get_select_settings_input ():
 ! main_node:
  None
 ! is_instance_valid (linked_po_node):
  None
 linked_po_node.is_in_group ('pixel_over_shader_3d_layer_manager'):
  None

 linked_po_node.is_in_group ('pixel_over_visual3d_manager'):
  main_node.po_project_settings_manager.input_select_visual3d
 super._get_select_settings_input ()

 sort_grab (g, g2):
 daxe: float = _get_any_from_grab_axe (g, depth_axes.x, depth_axes.y, depth_axes.z)
 daxe2: float = _get_any_from_grab_axe (g2, depth_axes.x, depth_axes.y, depth_axes.z)
 daxe == daxe2:
  g in grabs_plans:
   g in grabs_pos_plan
  :
   g in grabs_pos
 daxe > daxe2

 get_po_node_global_position () -> Vector2:
 linked_po_node.get_global_position ()

 get_po_edges () -> Array:
 is_instance_valid (linked_po_node) and ! linked_po_node.is_in_group ('pixel_over_shader_3d_layer_manager') and linked_po_node.po_node:
  linked_po_node.po_node.get_edges_for_multiline ()
 []
 get_po_polygon () -> Array:
 is_instance_valid (linked_po_node.po_node):
  polygon = linked_po_node.po_node.get_edges_polygon ()
  k in polygon.size ():
   [k] = get_tool_pos_from_po_pos (polygon [k]) - global_position
  polygon
 []

 get_po_rect () -> Rect2:
 is_instance_valid (linked_po_node):
  linked_po_node.get_global_rect ()
 Rect2 (Vector2.ZERO, Vector2.ZERO)
 get_unprojected_axes () -> Dictionary:
 is_instance_valid (linked_po_node):
  linked_po_node.get_unprojected_axes_3d ()
 {}
 set_mode (new_mode: int):
 = new_mode
 (selected, multi_selected)

 display (new_selected = True, new_multi_selected = False):
 .display (new_selected, new_multi_selected)
 selected:
  .a = 1
 :
  .a = default_modulate if ! prepare_selection else min (default_modulate + 0.5, 1)

 _redraw ():
 rect: Rect2 = get_po_rect ()
 = get_tool_pos_from_po_pos (rect.position)
 = rect.size * _get_zoom ()
 ._redraw ()

 _is_pos_input_disabled () -> bool:
 ! linked_position_input:
  True
 linked_position_input.get_lock (0) and linked_position_input.get_lock (1) and linked_position_input.get_lock (2):
  True
 linked_position_input.disabled

 _is_scale_input_disabled () -> bool:
 ! linked_scale_input:
  True
 linked_scale_input.disabled

 is_rot_input_disabled () -> bool:
 ! linked_rotation_input:
  True
 linked_rotation_input.get_lock (0) and linked_rotation_input.get_lock (1) and linked_rotation_input.get_lock (2):
  True
 linked_rotation_input.disabled

 _draw () -> void:
 ._draw ()
 ! linked_po_node:
  gizmo.visible = False
  
 ! show_guizmo_unselected and ! selected and ! prepare_selection:
  gizmo.visible = False
  
 linked_rotation_input:
  .visible = ! linked_rotation_input.get_lock (0)
  .visible = ! linked_rotation_input.get_lock (0)

  .visible = ! linked_rotation_input.get_lock (1)
  .visible = ! linked_rotation_input.get_lock (1)

  .visible = ! linked_rotation_input.get_lock (2)
  .visible = ! linked_rotation_input.get_lock (2)
 linked_scale_input:
  .visible = ! linked_scale_input.get_lock (0)

  .visible = ! linked_scale_input.get_lock (1)

  .visible = ! linked_scale_input.get_lock (2)
 linked_position_input:
  .visible = ! linked_position_input.get_lock (0)
  .visible = ! linked_position_input.get_lock (1) or ! linked_position_input.get_lock (2)

  .visible = ! linked_position_input.get_lock (1)
  .visible = ! linked_position_input.get_lock (0) or ! linked_position_input.get_lock (2)

  .visible = ! linked_position_input.get_lock (2)
  .visible = ! linked_position_input.get_lock (1) or ! linked_position_input.get_lock (0)
 edges: = []
 e: Array = get_po_edges ()
 k in e:
  .push_back (get_tool_pos_from_po_pos (k) - global_position)
 v = _can_grab () and selected
 gizmo.visible = v
 paxes: = get_unprojected_axes ()
 grabs_others_ordered: = []
 s: float = (4.0 if v else 1.0)
 mul: = Vector3.ONE
 mul_scale: = 0.0
 _get_zoom () != 0:
  *= s / _get_zoom ()
  = s * 0.7 / _get_zoom ()
 pos: Vector2 = linked_po_node.get_position_on_canvas ()
 pos_disabled: = _is_pos_input_disabled ()
 rotation_disabled: = is_rot_input_disabled ()
 scale_disabled: = _is_scale_input_disabled ()
 paxes.has ('x'):

  = get_tool_pos_from_po_pos (pos) - global_position
  ! grab_pos_x.visible:
   .x = mul_scale
  ! grab_pos_y.visible:
   .y = mul_scale
  ! grab_pos_z.visible:
   .z = mul_scale
  ps = linked_po_node.get_layer ().po_node.pixel_size
  = (paxes.x - paxes.origin) * 32.0 * ps
  = (paxes.y - paxes.origin) * 32.0 * ps
  = (paxes.z - paxes.origin) * 32.0 * ps

  = get_tool_pos_from_po_pos (x * mul.x + pos) - global_position
  = get_tool_pos_from_po_pos (y * mul.y + pos) - global_position
  = get_tool_pos_from_po_pos (z * mul.z + pos) - global_position

  = get_unprojected_axes_depth ()
  = grabs_pos + grabs_scale
  .sort_custom (Callable (self, 'sort_grab'))
  ! linked_po_node.is_in_group ('pixel_over_shader_3d_layer_manager'):
   grab in grabs_others_ordered:
    grab in grabs_pos:
     tool_pos: Vector2 = _get_any_from_grab_axe (grab, axe_x, axe_y, axe_z)
     ([origin, tool_pos], _get_any_from_grab_axe (grab, selected_color_x, selected_color_y, selected_color_z), 1.5)
 v:
  paxes.has ('x'):
   .reverse ()
   k in grabs_others_ordered:
    gizmo.move_child (k.get_parent (), 0)
   grabs_plans_ordered: = grabs_plans
   .sort_custom (Callable (self, 'sort_grab'))
   k in grabs_plans_ordered:
    gizmo.move_child (k.get_parent (), 0)

   grab in grabs_all:
    p = grab.get_parent ()
    axe: Vector2 = _get_any_from_grab_axe (grab, x, y, z)
    tool_pos: Vector2 = _get_any_from_grab_axe (grab, axe_x, axe_y, axe_z)
    ! linked_po_node.is_in_group ('pixel_over_shader_3d_layer_manager'):
     grab in grabs_pos + grabs_scale:

      cond: = axe.length () > 4 if grab in grabs_pos else axe.length () > 16
      .visible = True
      mouse_offset == - Vector2.ONE:
       .visible = cond
      .modulate.a = 1 if cond else 0
      grab in grabs_pos:
       .rotation = Vector2.UP.angle_to (axe)
       .position = tool_pos
       .mouse_filter = MOUSE_FILTER_IGNORE if pos_disabled else MOUSE_FILTER_STOP
      :
       .position = get_tool_pos_from_po_pos (axe * mul_scale + pos) - global_position
       scale_disabled:
        .visible = False

    transform_x = Transform2D (z, - y, Vector2.ZERO)
    transform_y = Transform2D (z, - x, Vector2.ZERO)
    transform_z = Transform2D (y, - x, Vector2.ZERO)
    transform = _get_any_from_grab_axe (grab, transform_x, transform_y, transform_z)
    cond: bool = abs (transform.get_skew ()) < PI / 2.5 and abs (transform.get_scale ().x) > 4 and abs (transform.get_scale ().y) > 4
    grab in grabs_rotate_bis:
     .modulate.a = 1 if ! cond else 0
     .visible = True
     mouse_offset == - Vector2.ONE:
      .visible = ! cond
     cond:
      (grab, 0)

     ring = _get_any_from_grab_axe (grab, grab_rotate_x, grab_rotate_y, grab_rotate_z)
     arc: = PackedVector2Array ()
     k in LINE_ARC_STEPS + 1:
      a: float = PI / 2 * k / LINE_ARC_STEPS
      .push_back (transform.basis_xform (Vector2 (cos (a), - sin (a))) * RING_ARC_RADIUS * ring.size.x / 25)
     .position = get_tool_pos_from_po_pos (pos) - global_position
     .rotation = 0
     .set_curve (arc)

     rotation_disabled:
      .visible = False
    grab in grabs_plans:
     .modulate.a = 1 if cond else 0
     .visible = True

     mouse_offset == - Vector2.ONE:
      .visible = cond
     grab in grabs_pos_plan and linked_po_node.is_in_group ('pixel_over_shader_3d_layer_manager'):
      .visible = False

     pos_disabled and grab in grabs_pos_plan:
      .visible = False
     .set_skew (transform.get_skew ())
     .set_rotation (transform.get_rotation ())
     .set_scale (transform.get_scale () / 25)
     .position = get_tool_pos_from_po_pos (pos) - global_position

    grab in grabs_rotate and rotation_disabled:
     .visible = False

  mouse_offset != - Vector2.ONE:
   curr_mode:
    .rotate:
     o = get_tool_pos_from_po_pos (linked_po_node.get_position_on_canvas ()) - global_position
     t = get_tool_pos_from_po_pos (old_canvas_pos + linked_po_node.get_position_on_canvas ()) - global_position
     ([o, t], unselected_color, 1.5)
     t2 = get_tool_pos_from_po_pos (get_target_local_mouse_pos ()) - global_position
     ([o, t2], selected_color_bg, 1.5)
 _can_draw_box () and ! edges.is_empty ():
  (edges, selected_color_bg if v else unselected_color)





 RING_ARC_RADIUS: = 0.93

 LINE_ARC_STEPS: = 16



 get_rotation_ring_under_mouse ():
 best = None
 best_dist: = INF
 grab in grabs_rotate:
  p: Control = grab.get_parent ()
  ! p.is_visible_in_tree () or p.modulate.a == 0.0:
   
  radius: float = grab.size.x
  mouse: Vector2 = p.get_local_mouse_position ()
  d: float = mouse.length ()
  ! (d >= 0.7 * radius and d <= 1.2 * radius) or ! grab.get_rect ().has_point (mouse):
   

  angle: float = clampf (atan2 (- mouse.y, mouse.x), 0.0, PI / 2)
  on_ring: Vector2 = Vector2 (cos (angle), - sin (angle)) * RING_ARC_RADIUS * radius
  dist: float = p.get_global_transform ().basis_xform (mouse - on_ring).length ()
  dist < best_dist:
   = dist
   = grab
 best

 _can_draw_box ():
 modulate.a > 0.0 and modulate.a != default_modulate

 prepare_redraw ():
 modulate.a != 0.0:
  ()

 _ready ():
 ._ready ()
 = grabs_x + grabs_y + grabs_z

 grab in grabs_all:
  dir: Vector3 = _get_any_from_grab_axe (grab, Vector3.RIGHT, Vector3.UP, Vector3.BACK)
  grab in grabs_plans:
   = Vector3.ONE - dir
  grab in grabs_rotate_bis:
   = dir
  m: int = MODE.move
  grab in grabs_rotate or grab in grabs_rotate_bis:
   = MODE.rotate
  grab in grabs_scale:
   = MODE.scale
  .connect ('gui_input', Callable (self, '_position_input').bind (dir, m, grab))

 .a = default_modulate
 ()

 grab in grabs_all:
  color: Color = _get_any_from_grab_axe (grab, selected_color_x, selected_color_y, selected_color_z)
  grab in grabs_rotate_bis:
   .color_normal = color
   .current_color = color
  grab.material:
   .material.set_shader_parameter ('color', color)
 linked_po_node:
  linked_po_node.is_in_group ('pixel_over_shader_3d_layer_manager'):
   k in grabs_pos + grabs_scale + grabs_pos_plan:
    .get_parent ().visible = False
 t_inputs: Array = linked_po_node.get_transform_inputs ()
 gt_inputs: Array = linked_po_node.get_global_transform_inputs ()
 idx in t_inputs.size ():
  [idx].metadata_updated.connect (queue_redraw)
  [idx].metadata_updated.connect (queue_redraw)

 _po_theme_changed ():
 grabs_all:
  = Settings.theme_color_text.get_value ()
  .a = 0.75
  = Settings.theme_color_text.get_value ()
  get_node_or_null ('gizmo/grab_scale_x_cont/label'):
   gizmo / grab_scale_x_cont / label.set ('theme_override_colors/font_color', Settings.theme_color_text.get_value ())
   gizmo / grab_scale_y_cont / label.set ('theme_override_colors/font_color', Settings.theme_color_text.get_value ())
   gizmo / grab_scale_z_cont / label.set ('theme_override_colors/font_color', Settings.theme_color_text.get_value ())
  k in grabs_all:
   k.material:
    .material.set_shader_parameter ('color_accent', selected_color_bg)
  ()

 _on_transform_tool_visual_3d_gui_input (event):
 (event)
 = Control.CURSOR_POINTING_HAND
 ! _can_grab ():
  False
 ! selected and is_selectionable ():
  (True)
  .a = min (default_modulate + 0.5, 1) if _mouse_in_polygon () else default_modulate
 ! linked_po_node.is_in_group ('pixel_over_shader_3d_layer_manager'):
  (event)


 _on_transform_tool_visual_3d_mouse_entered ():
 


 _on_transform_tool_visual_3d_mouse_exited ():
 ! selected and is_selectionable ():
  .a = default_modulate

 _mouse_in_polygon () -> bool:
 is_instance_valid (linked_po_node) and linked_po_node.is_in_group ('pixel_over_shader_3d_layer_manager'):
  False
 in_polygon: = Geometry2D.is_point_in_polygon (get_local_mouse_position (), get_po_polygon ())
 in_polygon

 mouse_offset: = - Vector2.ONE
 old_canvas_pos: Vector2
 old_t: Transform3D
 old_local_t: Transform3D
 old_scale: Vector3

 curr_mode: int = -1
 _position_input (event: InputEvent, new_axes: = Vector3.ONE, new_mode: int = MODE.move, grabber = None):
 ! multi_selected:
  new_mode == MODE.move:
   grabber:
    .mouse_default_cursor_shape = CURSOR_FORBIDDEN if _is_pos_input_disabled () else CURSOR_MOVE
   selected:
    = CURSOR_FORBIDDEN if _is_pos_input_disabled () else CURSOR_MOVE
  new_mode == MODE.scale:
   grabber:
    .mouse_default_cursor_shape = get_scale_icon_from_vector (grabber.get_parent ().global_position - (get_tool_pos_from_po_pos (linked_po_node.get_position_on_canvas ())))
  event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
   event.pressed:
    mouse_offset == - Vector2.ONE:
     = new_mode
     = new_axes
     = get_target_local_mouse_pos () - get_po_node_global_position ()
     = get_target_local_mouse_pos () - linked_po_node.get_position_on_canvas ()
     = linked_po_node.get_global_transform ()
     new_mode == MODE.move:
      = old_t.orthonormalized ()
     = linked_po_node.get_transform ()
     = linked_scale_input.get_value () if linked_scale_input else Vector3.ONE





     ! multi_selected:
      ()
      ()

   :
    = -1
    = - Vector2.ONE
    ()
  selected and ! multi_selected and event is InputEventMouseMotion and mouse_offset != - Vector2.ONE:
   Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
    curr_pos: Vector2 = get_po_node_global_position ()
    new_pos: Vector2 = (get_target_local_mouse_pos () - mouse_offset).round ()

    offset = new_pos - curr_pos
    curr_mode:
     .move:
      (offset != Vector2.ZERO):
       (new_pos)



     .scale:
      (offset * _get_zoom ())
     .rotate:

      (get_target_local_mouse_pos () - linked_po_node.get_position_on_canvas ())
   :
    = -1
    = - Vector2.ONE
   ()
 _update_po_node_global_pos (new_pos: Vector2 = Vector2.ZERO):
 (new_pos)


 _update_po_node_global_scale (new_scale_offset: Vector2 = Vector2.ZERO):
 (new_scale_offset)

 _update_po_node_global_rotation (new_rotation_pos: Vector2 = Vector2.ZERO):
 (old_canvas_pos, new_rotation_pos)

 set_po_node_scale (offset: Vector2):
 linked_po_node.po_node:


  porigin: Vector3 = old_t.origin
  plane = _get_plane_from_axes (porigin, axes, old_t.basis)
  ! (plane is Plane):
   
  new_offset = _get_offset_on_plane (offset, porigin, plane)
  new_offset != None:


   = (new_offset) * old_t.basis

   *= axes / linked_po_node.get_layer ().po_node.pixel_size

   Settings.keybinding_transform_lock3d.is_shortcut_pressed ():
    v = new_offset.x + new_offset.y + new_offset.z
    = v * Vector3.ONE;

   .set_scale_3d (old_scale + new_offset * old_scale.sign ())


 set_po_node_position (new_pos: Vector2):
 linked_po_node.po_node:
  layer_offset: Vector2 = linked_po_node.get_layer ().get_position_on_canvas ()
  new_translation = PixelOverGeometry3D.get_projected_on_axes (linked_po_node.get_camera_3d (), new_pos + layer_offset, old_t, axes)
  new_translation != None:

   local_pos = (new_translation) * old_t

   *= axes

   = old_t * (local_pos)

   = linked_po_node.po_node.get_parent ().global_transform.affine_inverse () * (new_translation)
   linked_position_input:
    linked_position_input.get_lock (0):
     .x = linked_position_input.get_value ().x
    linked_position_input.get_lock (1):
     .y = linked_position_input.get_value ().y
    linked_position_input.get_lock (2):
     .z = linked_position_input.get_value ().z
   .set_position_3d (local_pos)

 set_po_node_rotation (start: Vector2, end: Vector2):
 linked_po_node.po_node:
  is_layer: bool = linked_po_node.is_in_group ('pixel_over_shader_3d_layer_manager')

  porigin: Vector3 = Vector3.ZERO if is_layer else old_t.origin
  screen_base = linked_po_node.get_layer ().get_size () / 2 if is_layer else None
  base: Basis = Basis () if is_layer else old_t.basis
  axes.length_squared () == 1:

   line_angle = _get_line_rotation_angle (end - start)
   line_angle != None:
    global_axis: Vector3 = (base.orthonormalized () * axes).normalized ()
    .set_global_basis (old_t.basis.rotated (global_axis, line_angle if ! is_layer else - line_angle))
   
  plane = _get_plane_from_axes (porigin, axes, base)
  ! (plane is Plane):
   
  new_start = _get_offset_on_plane (start, porigin, plane, screen_base)
  new_end = _get_offset_on_plane (end, porigin, plane, screen_base)
  new_start != None and new_end != None:




   b: = old_t.basis
   local_b: = old_local_t.basis
   angle: float
   False:
    local_n: Vector3 = (plane.normal) * b
    local_start: Vector3 = (new_start) * b
    local_end: Vector3 = (new_end) * b
    axes.length_squared () > 1:
     .get_layer ().po_node.debug_line (origin, b * (local_n), True, 0.5)
     = (local_end.signed_angle_to (local_start, local_n)) if linked_po_node.is_in_group ('pixel_over_shader_3d_layer_manager') else (local_start.signed_angle_to (local_end, local_n))
     = local_b.rotated (local_n, angle)
    :

     a = axes.cross (local_n).normalized ()

     p_end = local_end.project (a)
     p_start = local_start.project (a)
     = a.dot (p_end - p_start)
     = local_b.rotated (axes, angle if ! linked_po_node.is_in_group ('pixel_over_shader_3d_layer_manager') else - angle)

    vangle: Vector3 = Global.rad2degvec3 (local_b.get_rotation_quaternion ().get_euler ())

    .set_rotation_3d (vangle)
   :

    axes.length_squared () > 1:
     = (new_end.signed_angle_to (new_start, plane.normal)) if is_layer else (new_start.signed_angle_to (new_end, plane.normal))
     ! is_nan (angle):
      = b.rotated (plane.normal, angle)


    .set_global_basis (b)







 LINE_QUARTER_TURN: = 90.0




 _get_line_handle_direction (axis3d: Vector3) -> Vector2:
 camera: Camera3D = linked_po_node.get_camera_3d ()
 ! camera:
  Vector2.ZERO
 axes3d: Dictionary = linked_po_node.get_axes_3d ()
 porigin: Vector3 = axes3d.origin
 tip: Vector3 = axes3d.x if axis3d.x == 1 else (axes3d.y if axis3d.y == 1 else axes3d.z)
 o: Vector2 = PixelOverGeometry3D.get_unprojected (camera, porigin)
 view: Vector3 = PixelOverGeometry3D.project_ray_normal (camera, o)
 front_motion: Vector3 = view.cross ((tip - porigin).normalized ())
 front_motion.length_squared () < 1e-06:
  Vector2.ZERO
 (PixelOverGeometry3D.get_unprojected (camera, porigin + front_motion.normalized ()) - o).normalized ()




 _get_line_rotation_angle (drag: Vector2):
 line: Vector2 = get_tool_vector_from_po_vector (_get_line_handle_direction (axes))
 line.length_squared () < 1e-06:
  None
 get_tool_vector_from_po_vector (drag).dot (line.normalized ()) / LINE_QUARTER_TURN * PI / 2




 _get_offset_on_plane (screen_offset: Vector2, porigin: Vector3, plane: Plane, screen_base = None):
 camera: Camera3D = linked_po_node.get_camera_3d ()
 ! camera:
  None
 base: Vector2 = screen_base if screen_base is Vector2 else PixelOverGeometry3D.get_unprojected (camera, porigin)
 screen_pos: Vector2 = base + screen_offset
 hit = plane.intersects_ray (PixelOverGeometry3D.project_ray_origin (camera, screen_pos), PixelOverGeometry3D.project_ray_normal (camera, screen_pos))
 hit == None:
  None
 hit - porigin

 _get_plane_from_axes (porigin: Vector3, paxes: Vector3, basis = None):
 debug: = False
 ! basis is Basis:
  = linked_po_node.po_node.global_transform.basis
 normal: = _get_normal_from_axes (paxes)
 normal2: = _get_normal_from_axes (paxes, True)

 global_normal: Vector3 = (basis * normal).normalized ()
 global_normal2: Vector3 = (basis * normal2).normalized ()
 unp_o: Vector2 = PixelOverGeometry3D.get_unprojected (linked_po_node.get_camera_3d (), porigin)
 global_normal2 != None and global_normal != None:
  d2: = unp_o.distance_to (PixelOverGeometry3D.get_unprojected (linked_po_node.get_camera_3d (), porigin + global_normal2))
  d: = unp_o.distance_to (PixelOverGeometry3D.get_unprojected (linked_po_node.get_camera_3d (), porigin + global_normal))
  d2 < d:
   = global_normal2
 global_normal == None:
  = global_normal2
 plane = None
 global_normal != Vector3.ZERO:
  d: float = porigin.dot (global_normal)
  = Plane (global_normal, d)
  debug:
   .get_layer ().po_node.debug_plane (plane, porigin)
 debug and global_normal2 != Vector3.ZERO:
  d: float = porigin.dot (global_normal2)
  .get_layer ().po_node.debug_plane (Plane (global_normal2, d), porigin, False)
 plane

 func _get_normal_from_axes (axes3d: Vector3, variant = False) -> Vector3:
 normal: Vector3 = Vector3.ZERO
 axes3d.length_squared () == 1:
  axes3d.y == 1:
   variant:
    = Vector3 (0, 0, 1)
   :
    = Vector3 (1, 0, 0)
  axes3d.z == 1:
   variant:
    = Vector3 (0, 1, 0)
   :
    = Vector3 (1, 0, 0)
  axes3d.x == 1:
   variant:
    = Vector3 (0, 0, 1)
   :
    = Vector3 (0, 1, 0)
 axes3d.length_squared () == 2:
  = Vector3.ONE - axes3d
 normal
 _get_from_grab_axe (grab, value: Vector3):
 value.x if grab in grabs_x else (value.y if grab in grabs_y else value.z)

 _get_any_from_grab_axe (grab, vx, vy, vz):
 vx if grab in grabs_x else (vy if grab in grabs_y else vz)

 _get_opposed_from_grab_axe (grab, vx, vy, vz) -> Array:
 [vy, vz] if grab in grabs_x else ([vx, vz] if grab in grabs_y else [vx, vy])

 get_unprojected_axes_depth () -> Dictionary:
 camera: Camera3D = linked_po_node.get_camera_3d ()
 res: Dictionary = {}
 camera:
  axes3d: Dictionary = linked_po_node.get_axes_3d ()
  k in axes3d.keys ():
   [k] = camera.global_transform.origin.distance_squared_to (axes3d [k])
 res