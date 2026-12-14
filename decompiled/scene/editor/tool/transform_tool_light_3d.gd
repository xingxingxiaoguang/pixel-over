class_name TransformToolLight3D extends TransformToolVisual3D

 var grab_omni_range = $grab_omni_cont.get_node ('grab')
 var grab_spot_range = $grabber_spot_range
 var grab_spot_angle = $grabber_spot_angle

 _ready ():
 ._ready ()
 .grabber.connect ('gui_input', Callable (self, '_on_grab_spot_range_gui_input').bind (), CONNECT_DEFERRED)
 .grabber.connect ('gui_input', Callable (self, '_on_grab_spot_angle_gui_input').bind (), CONNECT_DEFERRED)
 += [grab_omni_range, grab_spot_range, grab_spot_angle]
 linked_po_node:
  k in grabs_scale:
   .get_parent ().visible = False
 ()

 _draw ():
 ._draw ()
 v = _can_grab () and selected
 grab_omni_cont.rotation = 0
 grab_omni_cont.skew = 0
 grab_omni_cont.visible = linked_po_node.light_node is OmniLight3D and v
 texture_rect.position = origin - Vector2.ONE * 20
 .visible = linked_po_node.light_node is SpotLight3D and v
 .visible = linked_po_node.light_node is SpotLight3D and v
 linked_po_node and linked_po_node.get_layer ().po_node:
  linked_po_node.light_node is OmniLight3D:
   texture_rect.texture = Global.point_light_icon
   m = max ((x).length (), (y).length ())
   = max ((z).length (), m)
   grab_omni_cont.scale = _get_zoom () * Vector2.ONE * m
   r = linked_po_node.light_3d_range.get_value ()
   grab_omni_cont.scale *= r * linked_po_node.get_layer ().po_node.pixel_size
   .material.set_shader_parameter ('size', 0.1 / $grab_omni_cont.scale.x)
   transforms: = [Transform2D (Vector2.RIGHT * m, Vector2.UP * m, origin), Transform2D (x, y, origin), Transform2D (z, y, origin), Transform2D (x, z, origin)]
   k in transforms.size ():
    (v and k == 0) or (! v and k > 0):
     
    (transforms [k])
    (Vector2.ZERO, _get_zoom () * r * 0.975, 0, 2 * PI, 64, unselected_color)
   grab_omni_cont.position = origin
  linked_po_node.light_node is SpotLight3D:
   texture_rect.texture = Global.spot_light_icon

   target = origin - _get_zoom () * z * linked_po_node.light_3d_range.get_value ()
   .position = target

   (Transform2D.IDENTITY)
   (origin, target, selected_color if v else unselected_color)
   t = Transform2D (x, y, target)
   r = tan (deg_to_rad (linked_po_node.light_3d_angle.get_value ())) * linked_po_node.light_3d_range.get_value ()
   = _get_zoom () * r
   .position = t * (r * Vector2.DOWN)
   v:
    (origin, t * (r * Vector2.UP), unselected_color)
    (origin, t * (r * Vector2.DOWN), unselected_color)
    (origin, t * (r * Vector2.LEFT), unselected_color)
    (origin, t * (r * Vector2.RIGHT), unselected_color)
   (t)
   (Vector2.ZERO, r, 0, 2 * PI, 64, selected_color if v else unselected_color)
  linked_po_node.light_node is DirectionalLight3D:
   texture_rect.texture = Global.directional_light_icon
   target = origin - _get_zoom () * z

   (Transform2D.IDENTITY)
   (origin, target, unselected_color, 4)
   (Transform2D (z, y, target))
   ([Vector2.UP / 4, Vector2.DOWN / 4, Vector2.LEFT / 2], unselected_color)
   (Transform2D (z, x, target))
   ([Vector2.UP / 4, Vector2.DOWN / 4, Vector2.LEFT / 2], unselected_color)




 _on_range_grab_gui_input (event):
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
  event.pressed:
   = get_global_mouse_position ()
  :
   = - Vector2.ONE
 event is InputEventMouseMotion and mouse_offset != Vector2.ONE and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  linked_po_node:
   new_value = (get_global_mouse_position () - $grab_omni_cont.global_position).length () + 8
   m = max ((x).length (), (y).length ())
   = max ((z).length (), m)
   /= m
   /= _get_zoom ()
   .light_3d_range.request_set_value (new_value)
 tmp = grab_omni_range.get_parent ().global_position - get_global_mouse_position ()
 .mouse_default_cursor_shape = get_scale_icon_from_vector (tmp)

 _on_grab_spot_range_gui_input (event):
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
  event.pressed:
   = get_global_mouse_position ()
  :
   = - Vector2.ONE
 event is InputEventMouseMotion and mouse_offset != Vector2.ONE and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  linked_po_node:
   new_value = Transform2D (x, z, origin).affine_inverse () * (get_local_mouse_position ())
   /= _get_zoom ()
   .light_3d_range.request_set_value (- new_value.y)
 tmp = grab_spot_range.position - origin
 .grabber.mouse_default_cursor_shape = get_scale_icon_from_vector (tmp)


 _on_grab_spot_angle_gui_input (event):
 target = origin - _get_zoom () * z * linked_po_node.light_3d_range.get_value ()
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
  event.pressed:
   = get_global_mouse_position ()
  :
   = - Vector2.ONE
 event is InputEventMouseMotion and mouse_offset != Vector2.ONE and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  linked_po_node:
   new_value = Transform2D (x, y, target).affine_inverse () * (get_local_mouse_position ())
   /= _get_zoom ()
   = rad_to_deg (atan (new_value.y / linked_po_node.light_3d_range.get_value ()))
   .light_3d_angle.request_set_value (new_value)
 tmp = grab_spot_angle.position - target
 .grabber.mouse_default_cursor_shape = get_scale_icon_from_vector (tmp)