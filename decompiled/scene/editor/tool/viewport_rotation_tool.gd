extends Control

 ViewportRotationTool

 axis_pressed (axis)

 Axis2D:
 screen_point: Vector2
 z_axis: = -99.0
 axis: = -1

 func compare (l: Axis2D, r: Axis2D):
  l.z_axis < r.z_axis

 Cursor:
 pos: Vector3
 x_rot: float
 y_rot: float
 distance: float
 fov_scale: float
 eye_pos: Vector3
 region_select: bool
 region_begin: Vector2
 region_end: Vector2

 _init ():

  = 0.5
  = -0.5
  = 4
  = 1.0
  = False

 Views {
 ,
 ,
 ,
 ,
 ,
 


 var color_x: Color = Color ('#f43351')
 var color_y: Color = Color ('#67c602')
 var color_z: Color = Color ('#41a6d6')

 viewport: PixelOverShader3DLayerManager = None: set = set_viewport
 axis_colors: Array = []
 axis_menu_options: Array = []
 orbiting_mouse_start: Vector2 = Vector2 (0, 0)
 orbiting: bool = False
 focused_axis: int = -2
 EDSCALE: float = 1.0
 AXIS_CIRCLE_RADIUS: float = 8.0 * EDSCALE

 cursor: Cursor = Cursor.new ()
 orthogonal: = True

 _ready ():
 = Vector2.ONE * 80 * EDSCALE
 ()

 _notification (p_what):
 p_what == NOTIFICATION_ENTER_TREE:
  .clear ()
  .append (Views.VIEW_RIGHT)
  .append (Views.VIEW_TOP)
  .append (Views.VIEW_BACK)
  .append (Views.VIEW_LEFT)
  .append (Views.VIEW_BOTTOM)
  .append (Views.VIEW_FRONT)

  .clear ()
  .append (get_theme_color ('axis_x_color', 'Editor'))
  .append (get_theme_color ('axis_y_color', 'Editor'))
  .append (get_theme_color ('axis_z_color', 'Editor'))
  ()

  not is_connected ('mouse_exited', Callable (self, '_on_mouse_exited')):
   ('mouse_exited', Callable (self, '_on_mouse_exited'))

 rot: = Vector2.ZERO
 _gui_input (p_event):
 ! viewport:
  
 mb = p_event as InputEventMouseButton
 mb != None and mb.get_button_index () == MOUSE_BUTTON_LEFT:
  pos = mb.get_position ()
  mb.is_pressed ():
   = viewport.get_rot2d_from_camera ()
   = pos.distance_to (get_size () / 2.0) < get_size ().x / 2.0 if mb.is_pressed () else False
  :
   focused_axis > -1:
    .emit (axis_menu_options [focused_axis])
    ()
   = False
   Input.get_mouse_mode () == Input.MOUSE_MODE_CAPTURED:
    .set_mouse_mode (Input.MOUSE_MODE_VISIBLE)
    .warp_mouse (orbiting_mouse_start)

 mm = p_event as InputEventMouseMotion
 mm != None:
  orbiting:
   Input.get_mouse_mode () == Input.MOUSE_MODE_VISIBLE:
    .set_mouse_mode (Input.MOUSE_MODE_CAPTURED)
    = mm.get_global_position ()
   radians_per_pixel = deg_to_rad (0.25)
   relative = mm.get_relative ()
   += relative * radians_per_pixel
   .y = clamp (rot.y, - PI / 2, PI / 2)



   .set_view_basis (viewport.rot2d_camera_basis (rot))
   ()
   = -1
  :
   ()

 _draw ():
 ! viewport:
  
 center: Vector2 = get_size () / 2.0
 radius: float = get_size ().x / 2.0

 focused_axis > -2 or orbiting:
  (center, radius, Color (0.5, 0.5, 0.5, 0.25))

 axis_array: Array = []
 (axis_array)
 axis in axis_array:
  (axis)

 _draw_axis (p_axis):
 focused: bool = focused_axis == p_axis.axis
 positive: bool = p_axis.axis < 3
 direction: int = p_axis.axis % 3

 axis_color: Color = axis_colors [direction]
 alpha: float = 1.0 if focused else ((p_axis.z_axis + 1.0) / 2.0) * 0.5 + 0.5
 c: Color = get_theme_color ('color_text', 'Editor') if focused else Color (axis_color.r, axis_color.g, axis_color.b, alpha)
 axis_name: String = 'X' if direction == 0 else ('Y' if direction == 1 else 'Z')

 positive:
  center: Vector2 = get_size () / 2.0
  (center, p_axis.screen_point, c, 1.5 * EDSCALE)

  (p_axis.screen_point, AXIS_CIRCLE_RADIUS, c)

  (get_theme_font ('default_font'), p_axis.screen_point + Vector2 (-3.0, 5.0) * EDSCALE, axis_name, get_theme_default_font_size (), get_theme_color ('color_text', 'Editor'))
 :

  (p_axis.screen_point, AXIS_CIRCLE_RADIUS, c.darkened (0.4))
  focused:
   (get_theme_font ('default_font'), p_axis.screen_point + Vector2 (-7.0, 5.0) * EDSCALE, '-' + axis_name, HORIZONTAL_ALIGNMENT_FILL, -1, get_theme_default_font_size (), get_theme_color ('color_text', 'Editor'))

 to_camera_transform (p_cursor):
 camera_transform = Transform3D ()

 .origin = p_cursor.pos
 .basis.rotated (Vector3 (1, 0, 0), - p_cursor.x_rot)
 .basis.rotated (Vector3 (0, 1, 0), - p_cursor.y_rot)






 camera_transform


 _get_basis_axis (basis: Basis, idx: int):

 idx:
  :
   basis.x
  :
   basis.y
  :
   basis.z
  :
   Vector3.ZERO





 _get_sorted_axis (r_axis):
 ! viewport:
  r_axis
 center: Vector2 = get_size () / 2.0
 radius: float = get_size ().x / 2.0

 axis_radius: float = radius - AXIS_CIRCLE_RADIUS - 2.0 * EDSCALE
 camera_basis: Basis = viewport.get_camera_3d ().global_transform.basis.inverse ()

 i in range (3):
  axis_3d: Vector3 = _get_basis_axis (camera_basis, i)
  axis_vector: Vector2 = Vector2 (axis_3d.x, - axis_3d.y) * axis_radius

  abs (axis_3d.z) < 1.0:
   pos_axis: Axis2D = Axis2D.new ()
   .axis = i
   .screen_point = center + axis_vector
   .z_axis = axis_3d.z
   .append (pos_axis)

   neg_axis: Axis2D = Axis2D.new ()
   .axis = i + 3
   .screen_point = center - axis_vector
   .z_axis = - axis_3d.z
   .append (neg_axis)
  :
   axis: Axis2D = Axis2D.new ()
   .axis = i + (0 if axis_3d.z < 0 else 3)
   .screen_point = center
   .z_axis = 1.0
   .append (axis)

 .sort_custom (Callable (Axis2D, 'compare'))

 _update_focus ():
 original_focus: int = focused_axis
 = -2
 mouse_pos: Vector2 = get_local_mouse_position ()

 mouse_pos.distance_to (get_size () / 2.0) < get_size ().x / 2.0:
  = -1

 axes: Array = []
 (axes)

 i in range (axes.size ()):
  axis: Axis2D = axes [i]
  mouse_pos.distance_to (axis.screen_point) < AXIS_CIRCLE_RADIUS:
   = axis.axis
 focused_axis != original_focus:
  ()

 _on_mouse_exited ():
 = -2
 ()

 set_viewport (p_viewport: PixelOverShader3DLayerManager) -> void:
 = p_viewport
 ()