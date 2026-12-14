extends Node





 failures: = 0

 check (label: String, got, expected):
 str (got) == str (expected):
  ('TESTPASS: ' + label + ' -> ' + str (got))
 :
  += 1
  ('TESTFAIL: ' + label + " -> got '" + str (got) + "' expected '" + str (expected) + "'")

 wait (frames: int):
 i in frames:
  get_tree ().process_frame

 new_project () -> SpritesheetEditor:
 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 wait (2)
 project

 set_shift (pressed: bool):
 id: String = Settings.keybinding_transform_lock.id
 InputMap.has_action (id):
  pressed:
   .action_press (id)
  :
   .action_release (id)
 :
  ev: = InputEventKey.new ()
  .keycode = KEY_SHIFT
  .pressed = pressed
  .parse_input_event (ev)
  .flush_buffered_events ()

 click (handler: Callable):
 pressed in [True, False]:
  ev: = InputEventMouseButton.new ()
  .button_index = MOUSE_BUTTON_LEFT
  .pressed = pressed
  .call (ev)

 test_bone (project: SpritesheetEditor, type: String, layer = None):
 meta: = {'parent': layer} if layer else {}
 bone = project.create_po_object (type, False, meta)
 wait (2)
 .request_selection (True, True)
 wait (3)
 tool = bone.transform_tooltip
 (type + '_tool', is_instance_valid (tool), True)
 ! is_instance_valid (tool):
  
 (True)
 wait (1)
 (type + '_shift_pressed', Settings.keybinding_transform_lock.is_shortcut_pressed (), True)
 grabbers: Array = [tool.grab_scale, tool.grab_scaley] if type == 'bone2d' else [tool.grab_scale]
 grab in grabbers:
  (False)
  .request_selection (True, True)
  wait (2)
  (True)
  wait (1)
  (func (ev): tool._on_grab_scale_gui_input (ev, grab) if type == 'bone2d' else tool._on_grab_scale_gui_input (ev))
  wait (2)
  (type + '_shift_scale_click_keeps_selection_' + str (grab.name), bone.is_selected (), True)
 type == 'bone2d':

  (False)
  .request_selection (True, True)
  wait (2)
  (True)
  wait (1)
  (func (ev): tool._on_grab_rotate_gui_input (ev))
  wait (2)
  (type + '_shift_body_click_toggles', bone.is_selected (), False)
 (False)
 wait (1)

 _ready ():
 .load_settings ()
 .start_session ()
 test_bone (await new_project (), 'bone2d')
 project: = await new_project ()
 layer = project.create_po_object ('shader3dlayer', False)
 wait (2)
 test_bone (project, 'bone3d', layer)
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)