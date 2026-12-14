class_name TransformToolLight2D extends TransformToolVisual2D

 var grab_point_range = $grab_point_cont.get_node ('grab')

 _ready ():
 ()
 = 0.5
 .push_back (grab_point_range)
 ()

 display (new_selected = True, new_multi_selected = False):
 (new_selected, new_multi_selected)
 value = new_selected and _can_grab () and ! new_multi_selected
 grab_point_range:
  .visible = value

 _draw () -> void:
 texture_rect.modulate = modulate
 .set_control_global_transform ($texture_rect, Transform2D.IDENTITY)
 texture_rect.global_position = get_tool_pos_from_po_pos (get_po_node_global_position ()) - Vector2.ONE * 20

 grab_point_cont.global_position = get_tool_pos_from_po_pos (get_po_node_global_position ())
 linked_po_node and linked_po_node.get_layer ().po_node:
  linked_po_node.light_node is PointLight2D:
   t = linked_po_node.get_global_transform ()
   texture_rect.texture = Global.point_light_icon
   .set_control_global_skew ($grab_point_cont, t.get_skew ())

   grab_point_cont.scale = _get_tool_zoom () * Vector2.ONE * linked_po_node.light_2d_range.get_value () / 32 * t.get_scale ()
   .material.set_shader_parameter ('size', 0.1 / $grab_point_cont.scale.x)
   grab_point_cont.visible = ! linked_po_node.light_2d_from_image.get_value ()
   .origin = Vector2.ZERO
   value = selected and _can_grab () and ! multi_selected
   ! linked_po_node.light_2d_from_image.get_value () and ! value:
    (Transform2D (0, t.get_scale (), 0, Vector2.ZERO))
    (rotation_cont.position + grab_pivot.get_parent ().position, linked_po_node.light_2d_range.get_value () * _get_tool_zoom (), unselected_color, False, 1)
    (Transform2D.IDENTITY)
  :
   grab_point_cont.visible = False
   texture_rect.texture = Global.directional_light_icon
   origin = rotation_cont.position + grab_pivot.get_parent ().position
   target = rotation_cont.position - grab_skew.position
   (Transform2D.IDENTITY)
   (origin, target, unselected_color, 4)
   (Transform2D (rotation_cont.get_transform ().x, rotation_cont.get_transform ().y, target))
   ([Vector2.LEFT * 8, Vector2.RIGHT * 8, Vector2.DOWN * 16], unselected_color)
   (Transform2D.IDENTITY)
 ()


 base_light_2d_range: float
 _on_range_grab_gui_input (event: InputEvent) -> void:
 linked_po_node:
  event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
   event.pressed:
    = (get_global_mouse_position () - $grab_point_cont.global_position)
    = linked_po_node.light_2d_range.get_value ()
   :
    = - Vector2.ONE
  event is InputEventMouseMotion and mouse_offset != Vector2.ONE and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
   new_mouse_offset: Vector2 = (get_global_mouse_position () - $grab_point_cont.global_position)
   new_value: float = base_light_2d_range * (new_mouse_offset.length () / mouse_offset.length ())
   .light_2d_range.request_set_value (new_value)
 tmp = grab_point_range.get_parent ().global_position - get_global_mouse_position ()
 .mouse_default_cursor_shape = get_scale_icon_from_vector (tmp)

 _get_select_settings_input ():
 ! main_node:
  None
 main_node.po_project_settings_manager.input_select_others

 _get_show_settings_input () -> InputData:
 ! main_node:
  None
 main_node.po_project_settings_manager.input_show_others