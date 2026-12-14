extends Button

 ButtonToolbar

 var tool_id: Global.TOOL

 var input_handler: = $input_handler

 metadata

 input_shortcut_hold: InputKeybindingData

 _ready ():
 ()
 ('visibility_changed', Callable (self, 'set_button_tooltip'))
 .connect ('changed', Callable (self, 'set_button_tooltip'))
 set_button_tooltip ():
 tool_id:
  .TOOL.mouse:
   (Settings.keybinding_tool_mouse, Settings.keybinding_tool_mouse_hold)
  .TOOL.move:
   (Settings.keybinding_tool_hand, Settings.keybinding_tool_hand_hold)
  .TOOL.transform:
   (Settings.keybinding_tool_transform, Settings.keybinding_tool_transform_hold)
  .TOOL.deform:
   (Settings.keybinding_tool_deform, Settings.keybinding_tool_deform_hold)
  .TOOL.create_shape:
   (Settings.keybinding_tool_shape, Settings.keybinding_tool_shape_hold)
  .TOOL.create_bezier:
   (Settings.keybinding_tool_bezier, Settings.keybinding_tool_bezier_hold)
  .TOOL.create_line:
   (Settings.keybinding_tool_line, Settings.keybinding_tool_line_hold)
  .TOOL.create_text:
   (Settings.keybinding_tool_text, Settings.keybinding_tool_text_hold)
  .TOOL.create_shape_3d:
   (Settings.keybinding_tool_shape3d, Settings.keybinding_tool_shape3d_hold)
  .TOOL.create_container_3d:
   (Settings.keybinding_tool_container3d, Settings.keybinding_tool_container3d_hold)
  .TOOL.create_bone:
   (Settings.keybinding_tool_bone, Settings.keybinding_tool_bone_hold)
  .TOOL.set_parent:
   (Settings.keybinding_tool_parent, Settings.keybinding_tool_parent_hold)
  .TOOL.draw:
   (Settings.keybinding_tool_draw, Settings.keybinding_tool_draw_hold)
 ! is_visible_in_tree ():
  (None)
 _on_input_handler_gui_input (event):
 event is InputEventMouseButton:
  ! event.pressed:
   (event.button_index == MOUSE_BUTTON_RIGHT):
     
   (event.button_index == MOUSE_BUTTON_LEFT):
    disabled:
     

 _init_button (input_shortcut: InputKeybindingData, new_input_shortcut_hold: InputKeybindingData = None):
 hold: String = ''
 = new_input_shortcut_hold
 input_shortcut_hold and input_shortcut_hold.get_value () and input_shortcut_hold.get_value ().has_valid_event ():
  = '\n' + tr ('key_to_hold_tool') % input_shortcut_hold.get_as_text ()
 = input_shortcut.get_pretty_name () + '\n' + tr (input_shortcut.tooltip) + hold
 (input_shortcut.get_value ())