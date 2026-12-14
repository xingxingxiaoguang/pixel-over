extends Control

 update_compare ()

 comparison_pressed: = False

 var unselected_color: Color = Color ('#dddddd')
 var selected_color: Color = Color ('#41a6f6')

 var main_node_path: NodePath
 var main_node: = get_node_or_null (main_node_path)

 var cont_result_path: NodePath
 var cont_result: = get_node (cont_result_path)

 var button_swap_path: NodePath
 var button_swap: = get_node (button_swap_path)

 var separator: = $separator
 separator_hover: = False
 po_settings: PixelOverProjectSettingsManager

 _ready ():
 = main_node.get_node ('po_project_settings_manager')
 ('item_rect_changed', Callable (Global.po_global, 'defer_call_unique').bind (self, '_update_sprite_original'))
 cont_result is Control:
  .connect ('item_rect_changed', Callable (Global.po_global, 'defer_call_unique').bind (self, '_update_sprite_original'))
  .connect ('draw', Callable (Global.po_global, 'defer_call_unique').bind (self, '_update_sprite_original'))
 .connect ('pressed', Callable (self, '_swap_pressed'))
 k in [po_settings.input_compare, po_settings.input_compare_position, po_settings.input_compare_select, po_settings.input_view_select]:
  .connect ('value_changed', Callable (self, '_update'))
 .connect ('mouse_exited', Callable (self, '_separator_hover').bind (False))
 .connect ('mouse_entered', Callable (self, '_separator_hover').bind (True))

 .connect ('po_theme_changed', Callable (self, '_po_theme_changed'))
 ()

 _po_theme_changed ():
 = Settings.theme_color_text.get_value ()
 = Settings.theme_color_primary.get_value ()
 ()



 _separator_hover (value: bool):
 = value
 ()


 _on_separator_gui_input (event):
 event.is_action_pressed ('ui_click'):
  = True
 event.is_action_released ('ui_click'):
  = False
 event is InputEventMouseMotion:
  comparison_pressed and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
   .input_compare_position.request_set_value (clamp (get_local_mouse_position ().x / size.x, 0, 1) * 100)

 _draw ():
 (Rect2 (Vector2.ZERO, size), unselected_color, False)







 (Vector2 (separator.position.x + 16, 0), Vector2 (separator.position.x + 16, size.y), selected_color, 3 if separator_hover else 1, False)
 separator_hover:
  (Vector2 (separator.position.x + 16, 0), Vector2 (separator.position.x + 16, size.y), unselected_color, 1, False)
 (Rect2 (Vector2.ZERO, size), selected_color, False)
 update_separator_pos ():
 .position.x = size.x * get_comparison_pos () - 16

 ()

 _update_sprite_original ():
 = cont_result.global_position
 = cont_result.size
 ()


 get_comparison_pos () -> float:
 clamp (po_settings.input_compare_position.get_value () / 100.0, 0, 1)

 get_compare_left () -> int:
 po_settings.input_view_select.get_value ()
 get_compare_right () -> int:
 po_settings.input_compare_select.get_value ()

 _update (_v = None):
 ()
 .emit ()

 _get_zoom () -> float:
 main_node.zoom


 _on_compare_tooltip_visibility_changed ():
 ('_update_sprite_original')



 _on_sprite_original_gui_input (event):
 event is InputEventMouseButton:
  event.button_index == MOUSE_BUTTON_LEFT:
   event.pressed:
    ()



 _on_compare_tooltip_gui_input (event):
 event is InputEventMouseButton:
  event.button_index == MOUSE_BUTTON_LEFT:
   event.pressed:
    ()

 _swap_pressed ():
 po_settings.input_view_select:
  tmp: int = get_compare_left ()
  .input_view_select.request_set_value (get_compare_right ())
  .input_compare_select.request_set_value (tmp)