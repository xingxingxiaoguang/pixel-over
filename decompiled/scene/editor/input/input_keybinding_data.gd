extends InputData

 InputKeybindingData

 action: = ''

 get_pretty_name () -> String:
 action == '':
  super.get_pretty_name ()
 tr (input_name) + ' (' + tr (action) + ')'

 is_valid () -> bool:
 ! get_value () is Shortcut:
  False
 get_value ().has_valid_event ()

 get_as_text () -> String:
 is_valid ():
  value.get_as_text ().replace ('\n', '')
 :
  ''

 is_match (event: InputEvent, exact_match: = True) -> bool:
 InputMap.has_action (id):
  event.is_action (id, exact_match)
 ! get_value () is Shortcut:
  False
 get_value ().matches_event (event)

 is_shortcut_pressed () -> bool:
 ! is_valid ():
  False
 InputMap.has_action (id):
  Input.is_action_pressed (id)
 ! get_value () is Shortcut:
  False
 ev in get_value ().events:
  ! ev is InputEventKey:
   
  Input.is_key_pressed (ev.get_keycode_with_modifiers ()):
   True
 False

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 load ('res://scene/editor/input_keybinding.tscn')

 is_values_equal_approx (v1, v2) -> bool:
 super.is_values_equal_approx (v1, v2):
  True
 ! v1 is Shortcut or ! v2 is Shortcut:
  False
 i in max (v1.events.size (), v2.events.size ()):
  v1.events.size () <= i:
   False
  v2.events.size () <= i:
   False
  v1_ev: InputEvent = v1.events [i]
  v2_ev: InputEvent = v2.events [i]
  ! v1_ev is InputEventKey or ! v2_ev is InputEventKey:
   False
  v1_ev.get_keycode_with_modifiers () != v2_ev.get_keycode_with_modifiers ():
   False
 True

 get_fixed_value_for_export (for_project = get_project_node (), v: Variant = None):
 v is Shortcut and v.has_valid_event ():
  v.events
 v

 _get_value_for_export () -> Variant:
 prevent_save:
  None
 export_value = default_value if is_animatable () else value
 ! save_default and is_values_equal_approx (export_value, base_default_value):
  None
 export_value if export_value is Shortcut and export_value.has_valid_event () else -1



 _init (new_id: String = '', from_db = None):
 (new_id, from_db)
 = True

 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 new_value is Array:
  new_values: Array [InputEventKey]
  val in new_value:
   val is int:
    val == -1:
     
    ev: = InputEventKey.new ()
    .keycode = val
    = val
   val is InputEventKey:
    .push_back (val)
  _create_shortcut_from_events (new_values)
 new_value is int:
  new_value == -1:
   None
  _create_shortcut_from_keycode (new_value)
 new_value is Shortcut:
  new_value
 new_value is InputEventKey:
  _create_shortcut_from_events ([new_value])
 None

 _set_value (new_value) -> bool:
 changed: bool = super._set_value (new_value)
 changed or ! InputMap.has_action (id):
  ! InputMap.has_action (id):
   .add_action (id)
  .action_erase_events (id)
  value is Shortcut:
   event in value.events:
    .action_add_event (id, event)
 changed

 _create_shortcut_from_events (events: Array) -> Shortcut:
 shortcut: = Shortcut.new ()
 .set_events (events)
 ! shortcut.has_valid_event ():
  None
 shortcut

 _create_shortcut_from_keycode (keycode: int) -> Shortcut:
 ev: = InputEventKey.new ()
 .keycode = keycode
 _create_shortcut_from_events ([ev])