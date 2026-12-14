extends Resource
 InputData

 value_changed (value)
 request_to_set_value (input, new_value)

 value_requested (input, new_value)
 request_to_set_default (input, new_value)
 requested_set_value_from_interface ()
 request_to_set_lock (input, new_lock)
 metadata_updated ()
 request_add_key (input, sub_idx, create_track)
 request_add_track (input, sub_idx)
 update ()
 reset (sub_idx)
 request_focus (input)
 request_external_edit ()
 custom_signal (key, data)

 HudInputType {
 ,
 


 var load_from_bdd: bool = True


 var id: String
 var input_name: String
 var tooltip: String

 var allow_null: = False
 value: Variant
 default_value: Variant
 base_default_value: Variant


 var visible: bool = True: set = set_visible
 var focusable: bool = True
 var show_label: bool = True
 var show_reset: bool = True
 var order: int = 999
 var collapse: = ''
 var title: = ''
 var tab: = ''
 var hud_input_path: = ''


 var can_copy_from: = []
 var prevent_copy: bool = False
 var prevent_save: bool = False
 var save_default: bool = False


 var toggle_alert: bool = False: set = _set_toggle_alert
 var alert_tooltip: String = ''


 var can_be_animated: bool = False
 var animation_modulo: int = 0
 var animation_track_type: int = -1


 var hud_input_type: = HudInputType.DEFAULT
 var can_undo_redo: bool = True
 var disabled: bool = False: set = set_disabled
 var external_edit: bool = False: set = set_external_edit
 var lockable: bool = False: set = set_lockable

 lock: Variant

 sub_order: int = 0
 is_importing: bool = False
 is_editing: = False
 current_animation
 anim_updated_at: int = 0
 sub_idx_count: int = 0



 inputs_manager:
 (value):
  value is RefCounted:
   = weakref (value)
   = None
  :
   = None
   = value
 :
  _inputs_manager_ref:
   _inputs_manager_ref.get_ref ()
  _inputs_manager
 _inputs_manager
 _inputs_manager_ref: WeakRef



 get_project_node () -> Node:
 ! is_instance_valid (inputs_manager):
  Global.get_active_project ()
 inputs_manager.get_project_node ()

 is_animatable () -> bool:
 ! is_instance_valid (inputs_manager):
  can_be_animated
 inputs_manager.animatable and can_be_animated

 get_pretty_name () -> String:
 tr (input_name)

 get_sub_indexes (sub_idx: int) -> Array:
 sub_idx_count == 0:
  [-1]
 sub_idx < 0:
  range (sub_idx_count)
 sub_idx_count > sub_idx:
  [sub_idx]
 [sub_idx_count - 1]

 get_sub_idx_name (sub_idx: int) -> String:
 ''

 get_sub_index_from_path (path: String) -> int:
 sub_index_name = ''
 ':' in path:
  = path.rsplit (':', True, 1) [1]
 :
  -1
 idx in get_sub_indexes (-1):
  get_sub_idx_name (idx).to_lower () == sub_index_name.to_lower ():
   idx
 -1

 get_default_value (base_default: = False, sub_idx: int = -1) -> Variant:
 _get_any_val (default_value if ! base_default else base_default_value, sub_idx)

 get_value (sub_idx: int = -1) -> Variant:
 _get_any_val (value, sub_idx)


 get_value_for_animation (sub_idx: int = -1) -> Variant:
 get_value (sub_idx)


 get_duplicated_value () -> Variant:
 new_value = value
 value is Array:
  = value.duplicate ()
 value is Dictionary:
  = value.duplicate ()
 value is Object and value.has_method ('duplicate'):
  = value.duplicate ()
 new_value


 get_value_for_export (for_project = get_project_node ()) -> Variant:
 get_fixed_value_for_export (for_project, _get_value_for_export ())

 _get_value_for_export () -> Variant:
 prevent_save:
  None
 export_value = default_value if is_animatable () else value
 ! save_default and is_values_equal_approx (export_value, base_default_value):
  None
 export_value

 get_fixed_value_for_export (for_project = get_project_node (), v: Variant = None) -> Variant:
 v is Object:
  Global.get_manager_id (v, for_project)
 v is Dictionary:
  new_value: = {}
  k in v.keys ():
   [get_fixed_value_for_export (for_project, k)] = get_fixed_value_for_export (for_project, v [k])
  new_value
 v is Array:
  new_value: = []
  k in v.size ():
   .push_back (get_fixed_value_for_export (for_project, v [k]))
  new_value
 v


 get_resources_for_export () -> Array:
 []


 resync ():
 .emit (get_value ())
 .emit ()


 set_default (new_value, update_base_default: = False) -> void:
 = _fix_new_value (new_value)
 new_value != None:
  = new_value
  update_base_default:
   = default_value


  .emit ()

 set_default_value (new_value, update_base_default: = False) -> void:
 (new_value, update_base_default)
 (default_value)


 set_value (new_value = None) -> void:

 changed: = _set_value (new_value)
 changed:
  ()


 set_value_no_signal (new_value) -> void:
 changed: = _set_value (new_value)
 changed:
  .emit ()

 request_set_default (new_value) -> bool:
 = _fix_new_value (new_value)
 is_values_equal_approx (default_value, new_value):
  False
 has_handler = request_to_set_default.has_connections ()
 can_undo_redo and has_handler:
  .emit (self, new_value)
 :
  (new_value)
 True

 request_set_value (new_value) -> bool:

 is_animatable ():
  current_animation == None or (! has_animation_track () and ! is_auto_creating_animation_track ()):
   (new_value)
 = _fix_new_value (new_value)
 is_values_equal_approx (value, new_value):
  False
 .emit (self, new_value)
 has_handler = request_to_set_value.has_connections ()
 can_undo_redo and has_handler:
  .emit (self, new_value)
 :
  (new_value)

 is_animatable () and is_instance_valid (current_animation) and ! current_animation.is_deleted () and ! disabled:
  .emit (self, -1, False)
 True

 set_value_from_imported (new_value, init_default = True, from_project = get_project_node ()) -> void:
 = True
 = get_fixed_value_from_imported (new_value, from_project)
 init_default:
  (new_value)
  (default_value)
 :
  (new_value)
 = False

 get_fixed_value_from_imported (new_value, from_project = get_project_node ()) -> Variant:
 new_value is Dictionary:
  new_value.has ('value'):
   new_value ['value']
 new_value

 _await_project_loaded_for_value (from_project, new_value, init_default = True):
 ! from_project.is_connected ('project_loaded', Callable (self, '_awaiting_project_loaded')):
  .connect ('project_loaded', Callable (self, '_awaiting_project_loaded').bind (new_value, init_default), CONNECT_ONE_SHOT)


 _awaiting_project_loaded (from_project, new_value, init_default = True):
 (new_value, init_default, from_project)


 set_disabled (new_value: bool):
 disabled != new_value:
  = new_value
  .emit ()

 set_external_edit (new_value: bool):
 external_edit != new_value:
  = new_value
  .emit ()

 set_lockable (new_value: bool):
 lockable != new_value:
  = new_value
  .emit ()

 set_lock (new_value: Variant):
 ! Global.is_values_equal_approx (lock, new_value):
  = new_value
  .emit ()

 request_set_lock (new_value: Variant) -> bool:
 has_handler = request_to_set_lock.has_connections ()
 can_undo_redo and has_handler:
  .emit (self, new_value)
 :
  (new_value)
 True

 get_lock (sub_idx: int = -1) -> bool:
 lock is bool:
  lock
 lock is Array:
  sub_idx == -1:
   l in lock:
    l:
     True
   False
  lock.size () > sub_idx:
   ! lock [sub_idx] is bool:
    False
   lock [sub_idx]
 False

 is_values_equal_approx (v1, v2) -> bool:
 Global.is_values_equal_approx (v1, v2)


 is_value_default (sub_idx: = -1) -> bool:
 curr_default_value = get_default_value (False, sub_idx)
 curr_default_value == None and ! allow_null:
  True
 is_values_equal_approx (get_value (sub_idx), curr_default_value)


 update_default_from_value ():
 value != None:
  (value)


 copy_from (copied_input: InputData, with_metadata: = False):
 data: = copied_input.get_dictionary_data (with_metadata)
 (data)

 get_dictionary_data (with_metadata: = False) -> Dictionary:
 {'default_value': default_value, 'value': value}

 set_data_from_dictionary (data: Dictionary):
 .emit ()
 data.has ('default_value'):
  (data ['default_value'])
 data.has ('value'):
  (data ['value'])

 format_new_value_sub_idx (new_value: Variant, sub_idx: int) -> Variant:
 new_value

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 None

 requiert_focus ():
 .emit (self)

 can_add_animation_key () -> bool:
 visible and is_animatable () and is_instance_valid (current_animation) and ! current_animation.is_deleted () and ! disabled

 add_key (sub_idx: = -1):
 can_add_animation_key ():
  .emit (self, sub_idx, True)

 add_track (sub_idx: = -1):
 can_add_animation_key ():
  .emit (self, sub_idx)

 has_animation_track (sub_idx: = -1) -> bool:
 ! is_animatable () or ! is_instance_valid (current_animation) or current_animation.is_deleted ():
  False
 current_animation.has_track (inputs_manager, self, sub_idx, True)

 has_animation_track_with_key (sub_idx: = -1) -> bool:
 ! is_animatable () or ! is_instance_valid (current_animation) or current_animation.is_deleted ():
  False
 current_animation.track_has_key (inputs_manager, self, sub_idx)

 has_animation_track_key_at_curr_position (sub_idx: = -1) -> bool:
 ! is_animatable () or ! is_instance_valid (current_animation) or current_animation.is_deleted ():
  False
 get_project_node () and get_project_node ().animation_hud:
  current_animation.find_key (inputs_manager, self, sub_idx, get_project_node ().animation_hud.animation_position) != -1
 False

 is_value_same_than_animation_value (sub_idx: = -1) -> bool:
 ! is_animatable () or ! is_instance_valid (current_animation) or current_animation.is_deleted ():
  True
 get_project_node () and get_project_node ().animation_hud and ! get_project_node ().animation_hud.playing:
  ! has_animation_track (sub_idx):
   True
  is_values_equal_approx (get_value_for_animation (sub_idx), _get_any_val (_fix_new_value (current_animation.get_track_value (inputs_manager, self, sub_idx, get_project_node ().animation_hud.animation_position)), sub_idx))
 True

 is_auto_creating_animation_track () -> bool:
 auto_create_val = get_project_node ().po_project_settings_manager.animation_track_auto_create.get_value () if get_project_node () and get_project_node ().po_project_settings_manager else Settings.animation_track_auto_create.get_value ()
 auto_create_val == 0:
  ! inputs_manager is PixelOverBone2DManager and ! inputs_manager is PixelOverBone3DManager:
   False
 auto_create_val:
  , 1:
   ! 'transform' in collapse.to_lower ():
    False
  :
   ! 'transform' in collapse.to_lower () and id != 'mesh2d_points':
    False
 True

 should_show_reset (sub_idx: int) -> bool:
 show_reset and ! disabled:
  ! is_value_default (sub_idx):
   True
  can_add_animation_key ():
   has_animation_track (sub_idx) and ! has_animation_track_with_key (sub_idx)
 False



 set_visible (new_visible: bool):
 = new_visible
 .emit ()

 init (new_id, from_db = None):
 new_id != '':
  = new_id
 load_from_bdd:
  (from_db)
 ()



 _get_any_val (val: Variant, sub_idx: int = -1) -> Variant:
 val

 _update_value ():
 = _fix_new_value (default_value)
 value == None:
  (default_value)
 default_value == None:
  value != None:
   = value
  :
   = _fix_new_value (_get_a_valid_value ())
   (default_value)
 = default_value

 _init (new_id: String = '', from_db = None):
 (new_id, from_db)

 _get_a_valid_value ():
 0.0

 _load_from_database (from_db) -> Dictionary:
 from_db is String and Global:
  = Global.get_db (from_db)
 data: Dictionary = _load_from_id (from_db, id)

 data

 _load_from_id (bdd, new_id) -> Dictionary:
 new_id == '':
  {}
 bdd == None:
  = Global.get_db ()
 data: Dictionary = bdd.inputs.get (new_id, {})
 data.is_empty ():
  = False
  data
 from_bdd = bdd
 from_bdd_text = data.get ('from_bdd', '')
 from_bdd_text != '':
  = None
  = Global.get_db (from_bdd_text)
  from_bdd == None:
   {}
 from_id = data.get ('from_id', new_id if from_bdd != bdd else '')
 (from_bdd, from_id)
 = data.get ('input_name', input_name)
 = data.get ('tooltip', tooltip)
 = data.get ('collapse', collapse)
 = data.get ('tab', tab)
 = data.get ('title', title)
 = data.get ('default_value', default_value)
 = data.get ('visible', visible)
 = data.get ('disabled', disabled)
 = data.get ('alert_tooltip', alert_tooltip)
 = data.get ('can_undo_redo', can_undo_redo)
 data.has ('default_values'):
  = data.get ('default_values', {}).get ('value', default_value)
 k in data.get ('custom', {}):
  get (k) != None:
   (k, data ['custom'] [k])
  :
   (k, data ['custom'] [k])
 k in data.get ('meta', {}):
  (k, data ['meta'] [k])
 data

 _set_value (new_value) -> bool:
 = _fix_new_value (new_value)
 valid: bool = (new_value != None or allow_null)

 current_animation == None and is_animatable () and valid:
  = new_value
 valid and ! is_values_equal_approx (value, new_value):
  = new_value
  True
 False

 _set_toggle_alert (new_value: bool):
 = new_value
 .emit ()

 _updated_animation (animation):
 = animation
 (animation)

 _animation_tracks_modified (animation):
 is_animatable ():
  ! prevent_save and ! is_values_equal_approx (value, default_value):
   (default_value)
  .emit ()

 _animation_position_changed ():
 is_animatable () and has_animation_track ():
  .emit ()


 _fix_new_value (new_value):
 new_value is InputData and is_instance_valid (new_value):
  = new_value.get_value ()
 new_value

 _get_header_for_debug ():
 res: = ''
 inputs_manager:
  = inputs_manager.get_object_name () + ' : '
 res + id + ' : '