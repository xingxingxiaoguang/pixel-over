class_name PixelOverAnimation extends PixelOverNodeManager

 po_m_name_changed (po_manager)
 global_transforms_updated ()
 request_rescale (new_length)
 tracks_order_completed ()

 animation: POAnimation = POAnimation.new ()

 var input_animation_name: = InputTextData.new ('animation_name', 'db_animation')
 var input_unit: = InputSelectData.new ('unit', 'db_animation')
 var input_length: = InputNumberData.new ('length', 'db_animation')
 var input_loop: = InputBoolData.new ('loop', 'db_animation')
 var input_fps: = InputNumberData.new ('fps', 'db_animation')
 var input_speed_scale: = InputNumberData.new ('scale', 'db_animation')
 var input_snap: = InputBoolData.new ('snap', 'db_animation')
 var input_snap_mode: = InputSelectData.new ('snap_mode', 'db_animation')
 var input_step: = InputNumberData.new ('step', 'db_animation')
 var input_step_frame: = InputNumberData.new ('step_frame', 'db_animation')
 var input_value_step: = InputNumberData.new ('value_step', 'db_animation')
 var input_zoom: = InputNumberData.new ('zoom', 'db_animation')
 var collapsed: = InputBoolData.new ('collapsed', 'db_animation')

 track_id_count: = 0

 inputs_tracks: = {}
 tracks_ordered: = []

 mapped_transform: = {}

 thread: Thread = Thread.new ()

 global_transforms: = {}
 need_global_tansforms_update: bool = False
 force_recompute: = True

 need_update_tracks_ordered: bool = False

 input_fps_requested_set_value: = False



 get_animation_folder_names () -> Array:
 names: = []
 parent = get_parent ()
 parent is PixelOverAnimationFolder and parent.get_parent () is PixelOverAnimationFolder:
  ! parent.is_deleted ():
   folder_name: String = parent.get_object_name ()
   folder_name != '':
    .push_front (folder_name)
  = parent.get_parent ()
 names

 TrackPoManager:
 disabled: = False
 collapsed: = True
 inputs: = {}

 duplicate () -> TrackPoManager:
  data: = get_dictionary ()
  new: TrackPoManager = TrackPoManager.new ()
  .set_from_dictionary (data)
  new

 get_dictionary (only_inputs: Array = []) -> Dictionary:
  res: = {'collapsed': collapsed, 'disabled': disabled, 'inputs': {}}
  i in inputs:
   only_inputs.is_empty () or i in only_inputs:
    ['inputs'] [i] = inputs [i].get_dictionary ()
  res

 set_from_dictionary (data: Dictionary):
  = data.get ('collapsed', collapsed)
  = data.get ('disabled', disabled)

 TrackInput:
 tracks: Variant
 collapsed: = True
 disabled: = False
 step: float
 default_value: Variant

 _init (new_step: float = 0.0):
  = new_step

 duplicate () -> TrackInput:
  data: = get_dictionary ()
  new: TrackInput = TrackInput.new ()
  .set_from_dictionary (data)
  new

 get_dictionary () -> Dictionary:
  res: = {'default_value': default_value, 'collapsed': collapsed, 'step': step, 'disabled': disabled, 'tracks': tracks}
  res

 set_from_dictionary (data: Dictionary):
  = data.get ('default_value', default_value)
  = data.get ('step', step)
  = data.get ('disabled', disabled)
  = data.get ('collapsed', collapsed)
  = data.get ('tracks', tracks)


 KeyParameter:
 po_animation: PixelOverAnimation
 po_manager
 input: InputData
 sub_track_idx: = -1
 time: float = 0.0
 value
 handle_in: Vector2
 handle_out: Vector2
 transition: int
 easing: int
 id: int = -1

 _init ():
  = Settings.animation_key_in.get_value ()
  = Settings.animation_key_out.get_value ()
  = Settings.animation_key_transition.get_value ()
  = Settings.animation_key_easing.get_value ()

 duplicate () -> KeyParameter:
  data: = get_dictionary ()
  key_parameter: KeyParameter = KeyParameter.new ()
  .set_from_dictionary (data)
  key_parameter

 get_dictionary (only_position: = False) -> Dictionary:
  data: = {'po_animation': po_animation, 'po_manager': po_manager, 'input': input, 'sub_track_idx': sub_track_idx, 'time': time}
  only_position:
   data
  .merge ({'id': id, 'value': value, 'handle_in': handle_in, 'handle_out': handle_out, 'transition': transition, 'easing': easing})
  data

 set_from_dictionary (param: Dictionary):
  = param.get ('po_animation', None)
  = param.get ('po_manager', None)
  = param.get ('input', None)
  = param.get ('sub_track_idx', -1)
  = param.get ('time', 0.0)
  = param.get ('value', None)
  = param.get ('id', -1)
  = param.get ('handle_in', Settings.animation_key_in.get_value ())
  = param.get ('handle_out', Settings.animation_key_out.get_value ())
  = param.get ('transition', Settings.animation_key_transition.get_value ())
  = param.get ('easing', Settings.animation_key_easing.get_value ())

 _to_string () -> String:
  str (get_dictionary ())

 last_position: = 0.0



 get_project_cont () -> Node:
 main = get_project_node ()
 ! main:
  None
 main.animation_manager_cont

 func is_animation () -> bool:
 True

 get_animation_panel_node () -> Control:
 get_project_node ():
  get_project_node ().animation_hud
 None

 set_unit (value: int):
 ()
 .resync ()

 set_snap (value: bool):
 .visible = value
 .resync ()

 set_snap_mode (value: int):
 .visible = value == 1 and input_unit.get_value () == DbAnimation.Unit.SECOND
 .visible = value == 1 and input_unit.get_value () == DbAnimation.Unit.FRAME
 .visible = value == 1

 get_new_key_parameter (po_manager, input: InputData, sub_track_idx: int, position: float) -> KeyParameter:
 key_param = KeyParameter.new ()
 .po_animation = self
 .po_manager = po_manager
 .input = input
 .sub_track_idx = sub_track_idx
 .time = position
 is_frame: bool = Settings.animation_unit.get_value () == DbAnimation.Unit.FRAME
 handle_mode: int = Settings.animation_key_handle_mode.get_value ()
 handle_normalized: bool = handle_mode == 2
 .handle_in = Settings.animation_key_in.get_value ()
 .handle_out = Settings.animation_key_out.get_value ()
 handle_normalized:
  key_offset_in: Vector2 = Vector2.ONE
  key_offset_out: Vector2 = Vector2.ONE

  previous_key_id = key_param.po_animation.find_previous_key (key_param.po_manager, key_param.input, key_param.sub_track_idx, key_param.time)
  previous_key_id != -1:
   previous_key_value = key_param.po_animation.get_key_value (key_param.po_manager, key_param.input, key_param.sub_track_idx, previous_key_id)
   previous_key_time = key_param.po_animation.get_key_time (key_param.po_manager, key_param.input, key_param.sub_track_idx, previous_key_id)
   key_param.value is float and previous_key_value is float:
    previous_key_time > key_param.time:
     -= key_param.po_animation.animation.length
    = Vector2 (key_param.time, key_param.value) - Vector2 (previous_key_time, previous_key_value)
    = - key_offset_in

  next_key_id = key_param.po_animation.find_next_key (key_param.po_manager, key_param.input, key_param.sub_track_idx, key_param.time)
  next_key_id != -1:
   next_key_value = key_param.po_animation.get_key_value (key_param.po_manager, key_param.input, key_param.sub_track_idx, next_key_id)
   next_key_time = key_param.po_animation.get_key_time (key_param.po_manager, key_param.input, key_param.sub_track_idx, next_key_id)
   key_param.value is float and next_key_value is float:
    next_key_time < key_param.time:
     += key_param.po_animation.animation.length
    = Vector2 (key_param.time, key_param.value) - Vector2 (next_key_time, next_key_value)
    = - key_offset_out

  key_offset_in.x == 0.0:
   .x = 1.0
  key_offset_in.y == 0.0:
   .y = 1.0
  key_offset_out.x == 0.0:
   .x = 1.0
  key_offset_out.y == 0.0:
   .y = 1.0
  .handle_in /= 100.0 * key_offset_in
  .handle_out /= 100.0 * key_offset_out
 :
  mul: = get_fps () if is_frame else 1.0
  .handle_in *= mul
  .handle_out *= mul
 key_param

 get_key_parameter (po_manager, input: InputData, sub_track_idx: int, key_id: int) -> KeyParameter:
 key_param = KeyParameter.new ()
 .po_animation = self
 .po_manager = po_manager
 .input = input
 .sub_track_idx = sub_track_idx
 .time = get_key_time (po_manager, input, sub_track_idx, key_id)
 .value = get_key_value (po_manager, input, sub_track_idx, key_id)
 .handle_in = get_key_handle_in (po_manager, input, sub_track_idx, key_id)
 .handle_out = get_key_handle_out (po_manager, input, sub_track_idx, key_id)
 .transition = get_key_transition (po_manager, input, sub_track_idx, key_id)
 .easing = get_key_easing (po_manager, input, sub_track_idx, key_id)
 key_param

 get_resources_for_export () -> Array:
 res: Array = super ()
 po_m in tracks_ordered:
  i in get_all_inputs (po_m):
   ! i is InputResData:
    
   default_value = get_track_default_value (po_m, i, -1)
   default_value is PixelOverResource:
    = [default_value] + res
   default_value is Array:
    tmp: = []
    v in default_value:
     v is PixelOverResource:
      .push_back (v)
    = tmp + res
   idx in get_key_count (po_m, i):
    id = get_key_id (po_m, i, -1, idx)
    value = get_key_value (po_m, i, -1, id)
    value is PixelOverResource:
     = [value] + res
    value is Array:
     tmp: = []
     v in value:
      v is PixelOverResource:
       .push_back (v)
     = tmp + res
 res

 get_h_step () -> float:
 input_unit.get_value () == DbAnimation.Unit.SECOND:
  input_step.value
 input_step_frame.value * get_fps ()

 get_v_step () -> float:
 input_value_step.get_value ()

 get_fps () -> float:
 input_fps.value == 0:
  1000.0
 1.0 / input_fps.value

 set_fps (_value):
 input_fps.is_editing:
  
 ()
 = True

 set_loop (value: bool):
 .loop_mode = POAnimation.LOOP_LINEAR if value else POAnimation.LOOP_NONE
 = True

 set_length (new_length: float) -> void:
 .set_length (new_length)
 = True

 rescale_length (new_length: float):

 old_length: float = input_length.get_value ()
 is_equal_approx (old_length, new_length):
  
 .request_set_value (new_length)








 .set_value (input_zoom.get_value () * old_length / new_length)



 _update_input_length_hud ():
 is_frame: bool = input_unit.get_value () == DbAnimation.Unit.FRAME
 input_fps_requested_set_value and is_frame:
  .emit (input_length.get_value () * input_length.hud_value_factor * get_fps ())
  = False
 .hud_step = 1.0 if is_frame else 0.0
 .hud_value_factor = input_fps.get_value () if is_frame else 1.0
 .suffix = 'Frames' if is_frame else 's'
 .metadata_updated.emit ()

 is_track_looping (po_manager, input: InputData, sub_track_idx: = -1) -> bool:
 has_track (po_manager, input):
  get_track_wrap (po_manager, input, sub_track_idx) and input_loop.get_value ()
 True

 _is_track_looping (track_idx: int):
 animation.track_get_interpolation_loop_wrap (track_idx) and input_loop.get_value ()

 is_track_disabled (po_manager, input, sub_track_idx: = -1) -> bool:
 has_track (po_manager, input):
  inputs_tracks [po_manager].inputs [input].disabled if input else inputs_tracks [po_manager].disabled
 False

 is_track_or_parent_disabled (po_manager, input: InputData, sub_track_idx: = -1) -> bool:
 has_track (po_manager, input):
  inputs_tracks [po_manager].inputs [input].disabled or inputs_tracks [po_manager].disabled if input else inputs_tracks [po_manager].disabled
 False

 set_track_disabled (po_manager, input: InputData, sub_track_idx: int, disabled: bool):
 has_track (po_manager, input):
  input == None:
   [po_manager].disabled = disabled
  :
   [po_manager].inputs [input].disabled = disabled
  = True

 get_track_class (po_manager, input):
 has_track (po_manager, input):
  po_manager == None:
   inputs_tracks
  input == None:
   inputs_tracks [po_manager]
  :
   inputs_tracks [po_manager].inputs [input]
 inputs_tracks

 get_all_positions (is_looping: bool = input_loop.get_value ()) -> Array:
 res: = []
 val: = 0.0
 ! _is_after_last_pos (val, is_looping):
  .push_back (val)
  += get_fps ()
 res.is_empty ():
  = [0.0]
 res

 get_last_position (is_looping: bool = input_loop.get_value ()) -> float:
 length: float = input_length.get_value ()
 frame = get_frame_from_time (length)
 is_looping:
  -= 1
 get_time_from_frame (frame)

 _is_after_last_pos (position: float, is_looping: bool = input_loop.get_value ()):
 length: float = input_length.get_value ()
 is_looping:
  fps = get_fps ()
  (position > length or is_equal_approx (position, length)) or (position + fps > length and ! is_equal_approx (position + fps, length))
 position > length and ! is_equal_approx (position, length)

 get_fixed_position (position: float, is_playing: = False) -> float:
 input_loop.get_value ():
  fps = get_fps ()
  is_playing:
   _is_after_last_pos (position):
    = 0
  :
   (position > animation.length and ! is_equal_approx (position, animation.length)) and (position - fps > animation.length or is_equal_approx (position - fps, animation.length)):
    = 0
 is_playing:
  = snapped (position, get_fps ())
 = clamp (position, 0, animation.length)
 position

 get_time_from_frame (frame: float) -> float:
 get_fps () * (frame)

 get_frame_from_time (time: float) -> int:
 int (time / get_fps ())

 get_float_frame_from_time (time: float) -> float:
 (time / get_fps ())

 get_frac_frame_from_time (time: float) -> float:
 (time / get_fps () - floor (time / get_fps ()))

 get_all_inputs (po_manager) -> Array:
 has_track (po_manager):
  inputs_tracks [po_manager].inputs.keys ()
 []

 get_all_po_m () -> Array:
 inputs_tracks.keys ()

 set_track_collapsed (po_manager, input: InputData, new_collapsed: bool):
 has_track (po_manager, input, -1, True):
  [po_manager].inputs [input].collapsed = new_collapsed
 has_track (po_manager) and input == None:
  [po_manager].collapsed = new_collapsed
 po_manager == None:
  .set_value (new_collapsed)

 is_track_collapsed (po_manager = None, input = None) -> bool:
 has_track (po_manager):
  has_track (po_manager, input, -1, True):
   inputs_tracks [po_manager].inputs [input].collapsed
  input == None:
   inputs_tracks [po_manager].collapsed
 po_manager == None:
  collapsed.get_value ()
 False

 is_parent_track_collapsed (po_manager = None, input = None, sub_track_idx: = -1):
 po_manager == None:
  False
 input == None:
  collapsed.get_value ()
 sub_track_idx == -1:
  is_track_collapsed (po_manager) or collapsed.get_value ()
 is_track_collapsed (po_manager, input) or is_track_collapsed (po_manager) or collapsed.get_value ()

 has_active_track (po_manager, input: InputData, sub_track_idx: = -1):
 ! has_track (po_manager, input, sub_track_idx, True):
  False
 ! inputs_tracks [po_manager].inputs [input].disabled

 has_track (po_manager, input: InputData = None, sub_track_idx: = -1, with_input = False) -> bool:
 inputs_tracks.has (po_manager):
  input == None:
   ! with_input
  inputs_tracks [po_manager].inputs.has (input):
   sub_track_idx == -1:
    True
   track_idx: = _get_track_idx (po_manager, input, sub_track_idx)
   track_idx != -1:
    True
 False

 track_has_key (po_manager, input: InputData, sub_track_idx: = -1) -> bool:
 has_track (po_manager, input, sub_track_idx, True):
  sub_track_idx == -1:
   track_idx in _get_tracks_idx_array (po_manager, input):
    track_idx == -1:
     
    animation.track_get_key_count (track_idx) > 0:
     True
   False
  track_idx: = _get_track_idx (po_manager, input, sub_track_idx)
  track_idx == -1:
   False
  animation.track_get_key_count (track_idx) > 0
 False

 is_track_modify_input (po_manager, input, sub_track_idx: = -1) -> bool:
 track_has_key (po_manager, input, sub_track_idx) and ! is_track_or_parent_disabled (po_manager, input, sub_track_idx)

 add_key_from_params (key_params: KeyParameter) -> bool:
 key_params.value == None:
  .value = key_params.input.get_value_for_animation ()
 tracks_idx: = _get_tracks_idx_array (key_params.po_manager, key_params.input, key_params.sub_track_idx)
 tracks_idx.is_empty ():
  False
 value_arr: = [key_params.value] if key_params.input and key_params.input.animation_track_type == POAnimation.TYPE_VALUE else Global.get_value_array (key_params.value, key_params.sub_track_idx)
 value_arr.is_empty ():
  False
 succeed: = False
 idx in tracks_idx.size ():
  track_idx: int = tracks_idx [idx]
  track_idx == -1:
   
  v: Variant = value_arr [idx] if value_arr.size () > idx else value_arr [0]
  key_idx: = animation.track_find_key (track_idx, key_params.time, POAnimation.FIND_MODE_EXACT)
  key_idx != -1:
   (track_idx, key_idx, v)
   
  = _insert_key (track_idx, key_params.time, v)
  key_idx != -1:
   = True
   (track_idx, key_idx, key_params.handle_in)
   (track_idx, key_idx, key_params.handle_out)
   (track_idx, key_idx, key_params.transition)
   (track_idx, key_idx, key_params.easing)
  (key_params.po_manager, key_params.input)
 succeed

 add_key (po_manager, input: InputData, sub_track_idx: int, position: float, value: Variant = None) -> bool:
 succeed: = False
 po_manager == None:
  po_m in inputs_tracks:
   add_key (po_m, None, -1, position, None):
    = True
 input == None:
  i in (inputs_tracks [po_manager].inputs if inputs_tracks.has (po_manager) else []):
   add_key (po_manager, i, -1, position, None):
    = True
 :
  key_params: = get_new_key_parameter (po_manager, input, sub_track_idx, position)
  .value = value
  = add_key_from_params (key_params)
 succeed

 _insert_key (track_idx: int, position: float, value: Variant) -> int:
 key_idx: = -1
 track_idx == -1:
  key_idx
 id: = _next_key_id (track_idx)
 _is_track_type_equal (track_idx, POAnimation.TYPE_BEZIER):
  = animation.bezier_track_insert_key (track_idx, position, value)
  .track_set_key_id (track_idx, key_idx, id)
 :
  = animation.track_insert_key (track_idx, position, value)
  .track_set_key_id (track_idx, key_idx, id)
 key_idx

 get_key_idx_by_id (po_manager, input: InputData, sub_track_idx: int, id: int) -> int:
 track_idx: = _get_track_idx (po_manager, input, sub_track_idx)
 track_idx != -1:
  animation.track_get_first_key_idx_by_id (track_idx, id)
 -1

 get_key_id (po_manager, input, sub_track_idx: int, key_idx: int) -> int:
 track_idx: = _get_track_idx (po_manager, input, sub_track_idx)
 track_idx != -1:
  animation.track_get_key_id (track_idx, key_idx)
 -1

 remove_key (po_manager, input, sub_track_idx: int, position: float):
 t in _get_tracks_idx_array (po_manager, input, sub_track_idx):
  t > -1:
   .track_remove_key_at_time (t, position)
 (po_manager, input)

 get_track_count () -> int:
 animation.get_track_count ()

 get_track_default_value (po_manager, input: InputData, sub_track_idx: int) -> Variant:
 res: Variant
 has_track (po_manager, input, sub_track_idx, True):
  = inputs_tracks [po_manager].inputs [input].default_value
 res == None and input:
  = input.get_value_for_animation ()
 Global.get_value_sub_idx (res, sub_track_idx)

 set_track_default_value (po_manager, input: InputData, sub_track_idx: int, new_value: Variant):
 has_track (po_manager, input):
  has_track (po_manager, input, sub_track_idx, True):
   sub_track_idx == -1:
    [po_manager].inputs [input].default_value = new_value
   :
    inputs_tracks [po_manager].inputs [input].default_value == None:
     [po_manager].inputs [input].default_value = input.get_value_for_animation ()
    [po_manager].inputs [input].default_value = Global.replace_value_sub_idx (inputs_tracks [po_manager].inputs [input].default_value, new_value, sub_track_idx)



 default_track_step_settings: = {
 : 'animation_track_step_position',
 : 'animation_track_step_position',
 : 'animation_track_step_rotation',
 : 'animation_track_step_rotation',
 : 'animation_track_step_scale',
 : 'animation_track_step_scale',
 : 'animation_track_step_position_3d',
 : 'animation_track_step_position_3d',
 : 'animation_track_step_rotation_3d',
 : 'animation_track_step_rotation_3d',
 : 'animation_track_step_scale_3d',
 : 'animation_track_step_scale_3d',



 default_track_modulo_settings: = {
 : 'animation_track_rotation_modulo',
 : 'animation_track_rotation_modulo',
 : 'animation_track_rotation_modulo_3d',
 : 'animation_track_rotation_modulo_3d',



 _get_track_default_setting (setting_id: String) -> InputData:
 setting_id == '':
  None
 project_node: = get_project_node ()
 setting: InputData = None
 project_node and project_node.po_project_settings_manager:
  = project_node.po_project_settings_manager.get (setting_id)
 setting == None:
  = Settings.get (setting_id)
 setting



 get_default_track_step (input: InputData, input_step_fallback: = True) -> float:
 input == None:
  0.0
 setting: InputData = _get_track_default_setting (default_track_step_settings.get (input.id, ''))
 setting:
  float (setting.get_value ())
 input_step_fallback and input.has_method ('get_hud_step'):
  input.get_hud_step ()
 0.0



 get_default_track_modulo (input: InputData, input_modulo_fallback: = True) -> float:
 input == None:
  0.0
 setting: InputData = _get_track_default_setting (default_track_modulo_settings.get (input.id, ''))
 setting:
  float (setting.get_value ())
 float (input.animation_modulo) if input_modulo_fallback else 0.0

 get_track_step (po_manager, input: InputData, sub_track_idx: int) -> float:
 has_track (po_manager, input, -1, True):
  inputs_tracks [po_manager].inputs [input].step
 0.0

 set_track_step (po_manager, input: InputData, sub_track_idx: int, new_step: float):
 po_manager == None:
  po_m in get_all_po_m ():
   i in get_all_inputs (po_m):
    [po_m].inputs [i].step = new_step
 has_track (po_manager, input, -1):
  has_track (po_manager, input, -1, True):
   [po_manager].inputs [input].step = new_step
  :
   i in get_all_inputs (po_manager):
    [po_manager].inputs [i].step = new_step
 (po_manager, input)

 get_track_wrap (po_manager, input: InputData, sub_track_idx: int) -> bool:
 has_track (po_manager, input):
  idx: = _get_track_idx (po_manager, input, sub_track_idx)
  idx == -1:
   False
  animation.track_get_interpolation_loop_wrap (idx)
 False

 set_track_wrap (po_manager, input: InputData, sub_track_idx: int, value: bool):
 po_manager == None:
  po_m in get_all_po_m ():
   i in get_all_inputs (po_m):
    k in _get_tracks_idx_array (po_m, i, sub_track_idx):
     .track_set_interpolation_loop_wrap (k, value)
 has_track (po_manager, input):
  has_track (po_manager, input, -1, True):
   k in _get_tracks_idx_array (po_manager, input, sub_track_idx):
    .track_set_interpolation_loop_wrap (k, value)
  :
   i in get_all_inputs (po_manager):
    k in _get_tracks_idx_array (po_manager, i, sub_track_idx):
     .track_set_interpolation_loop_wrap (k, value)
 (po_manager, input)

 get_track_modulo (po_manager, input, sub_track_idx: int) -> float:
 has_track (po_manager, input):
  idx: = _get_track_idx (po_manager, input, sub_track_idx)
  idx != -1 and animation.track_get_type (idx) == POAnimation.TYPE_BEZIER:
   animation.bezier_track_get_modulo (idx)
 0.0

 set_track_modulo (po_manager, input, sub_track_idx: int, value: float):
 po_manager == None:
  po_m in get_all_po_m ():
   i in get_all_inputs (po_m):
    k in _get_tracks_idx_array (po_m, i, sub_track_idx):
     animation.track_get_type (k) == POAnimation.TYPE_BEZIER:
      .bezier_track_set_modulo (k, value)
 has_track (po_manager, input):
  has_track (po_manager, input, -1, True):
   k in _get_tracks_idx_array (po_manager, input, sub_track_idx):
    animation.track_get_type (k) == POAnimation.TYPE_BEZIER:
     .bezier_track_set_modulo (k, value)
  :
   i in get_all_inputs (po_manager):
    k in _get_tracks_idx_array (po_manager, i, sub_track_idx):
     animation.track_get_type (k) == POAnimation.TYPE_BEZIER:
      .bezier_track_set_modulo (k, value)
 (po_manager, input)


 get_track_type (po_manager, input, sub_track_idx: = -1):
 track_idx: = _get_track_idx (po_manager, input, sub_track_idx)
 track_idx != -1:
  animation.track_get_type (track_idx)
 0

 get_key_count (po_manager, input: InputData, sub_track_idx: = -1) -> int:
 track_idx: = _get_track_idx (po_manager, input, sub_track_idx)
 track_idx != -1:
  animation.track_get_key_count (track_idx)
 0

 get_key_time (po_manager, input: InputData, sub_track_idx: int, key_id: int) -> float:
 track_idx: = _get_track_idx (po_manager, input, sub_track_idx)
 track_idx != -1 and key_id != -1:
  key_idx: = animation.track_get_first_key_idx_by_id (track_idx, key_id)
  key_idx != -1:
   animation.track_get_key_time (track_idx, key_idx)
 0.0

 set_key_time (po_manager, input: InputData, sub_track_idx: int, key_id: int, new_time: float) -> bool:
 succeed: = [False]
 .map_value (get_tracks (po_manager, input), _set_key_time.bind (key_id, new_time, succeed), sub_track_idx)
 succeed [0]:
  (po_manager, input)
 succeed [0]

 _set_key_time (track_id: int, sub_track_idx: int, key_id: int, new_time: float, succeed: = [False]):
 track_idx: = animation.get_first_track_idx_by_id (track_id)
 track_idx == -1:
  0
 animation.track_find_key (track_idx, new_time, POAnimation.FIND_MODE_EXACT) == -1:
  key_idx: = animation.track_get_first_key_idx_by_id (track_idx, key_id)
  key_idx != -1:
   .track_set_key_time (track_idx, key_idx, new_time)
   ! succeed.is_empty ():
    [0] = True
   1
 0

 get_key_handle_in (po_manager, input: InputData, sub_track_idx: int, key_id: int) -> Vector2:
 track_idx: = _get_track_idx (po_manager, input, sub_track_idx)
 _is_track_type_equal (track_idx, POAnimation.TYPE_BEZIER):
  key_idx: = get_key_idx_by_id (po_manager, input, sub_track_idx, key_id)
  key_idx != -1:
   animation.bezier_track_get_key_in_handle (track_idx, key_idx)
 Vector2.ZERO

 set_key_handle_in (po_manager, input: InputData, sub_track_idx: int, key_id: int, value: Vector2):
 (po_manager, input, sub_track_idx, key_id, value, _set_key_handle_in)

 _set_key_handle_in (track_idx: int, key_idx: int, value: Vector2):
 _is_track_type_equal (track_idx, POAnimation.TYPE_BEZIER):
  .bezier_track_set_key_in_handle (track_idx, key_idx, value)

 get_key_handle_out (po_manager, input: InputData, sub_track_idx: int, key_id: int) -> Vector2:
 track_idx: = _get_track_idx (po_manager, input, sub_track_idx)
 _is_track_type_equal (track_idx, POAnimation.TYPE_BEZIER):
  key_idx: = get_key_idx_by_id (po_manager, input, sub_track_idx, key_id)
  key_idx != -1:
   animation.bezier_track_get_key_out_handle (track_idx, key_idx)
 Vector2.ZERO

 set_key_handle_out (po_manager, input: InputData, sub_track_idx: int, key_id: int, value: Vector2):
 (po_manager, input, sub_track_idx, key_id, value, _set_key_handle_out)

 _set_key_handle_out (track_idx: int, key_idx: int, value: Vector2):
 _is_track_type_equal (track_idx, POAnimation.TYPE_BEZIER):
  .bezier_track_set_key_out_handle (track_idx, key_idx, value)

 is_key_handle_in_visible (po_manager, input: InputData, sub_track_idx: int, key_id: int) -> bool:
 get_key_transition_mode (po_manager, input, sub_track_idx, key_id) != POAnimation.KeyTransitionMode.BEZIER:
  False
 key_time: = get_key_time (po_manager, input, sub_track_idx, key_id)
 previous_key: = find_previous_key (po_manager, input, sub_track_idx, key_time)
 get_key_transition_mode (po_manager, input, sub_track_idx, previous_key) == POAnimation.KeyTransitionMode.BEZIER

 is_key_handle_out_visible (po_manager, input: InputData, sub_track_idx: int, key_id: int) -> bool:
 get_key_transition_mode (po_manager, input, sub_track_idx, key_id) != POAnimation.KeyTransitionMode.BEZIER:
  False
 key_time: = get_key_time (po_manager, input, sub_track_idx, key_id)
 next_key: = find_previous_key (po_manager, input, sub_track_idx, key_time)
 next_key != -1

 get_key_transition_mode (po_manager, input: InputData, sub_track_idx: int, key_id: int) -> int:
 track_idx: = _get_track_idx (po_manager, input, sub_track_idx)
 _is_track_type_equal (track_idx, POAnimation.TYPE_BEZIER):
  key_idx: = get_key_idx_by_id (po_manager, input, sub_track_idx, key_id)
  key_idx != -1:
   animation.bezier_track_get_key_transition_mode (track_idx, key_idx)
 POAnimation.KeyTransitionMode.TRANSITION_EASING

 get_key_transition (po_manager, input: InputData, sub_track_idx: int, key_id: int) -> int:
 key_idx: = get_key_idx_by_id (po_manager, input, sub_track_idx, key_id)
 key_idx != -1:
  track_idx: = _get_track_idx (po_manager, input, sub_track_idx)
  _is_track_type_equal (track_idx, POAnimation.TYPE_BEZIER):
   animation.bezier_track_get_key_transition_mode (track_idx, key_idx) == POAnimation.BEZIER:
    -1
   animation.bezier_track_get_key_transition (track_idx, key_idx)
 -1

 get_key_easing (po_manager, input: InputData, sub_track_idx: int, key_id: int) -> int:
 key_idx: = get_key_idx_by_id (po_manager, input, sub_track_idx, key_id)
 key_idx != -1:
  track_idx: = _get_track_idx (po_manager, input, sub_track_idx)
  _is_track_type_equal (track_idx, POAnimation.TYPE_BEZIER):
   animation.bezier_track_get_key_easing (track_idx, key_idx)
 -1

 set_key_transition (po_manager, input: InputData, sub_track_idx: int, key_id: int, value: int):
 (po_manager, input, sub_track_idx, key_id, value, _set_key_transition)

 _set_key_transition (track_idx: int, key_idx: int, value: int):
 _is_track_type_equal (track_idx, POAnimation.TYPE_BEZIER):
  value == -1:
   .bezier_track_set_key_transition_mode (track_idx, key_idx, POAnimation.BEZIER)
  :
   .bezier_track_set_key_transition_mode (track_idx, key_idx, POAnimation.TRANSITION_EASING)
  .bezier_track_set_key_easing_function (track_idx, key_idx, value, animation.bezier_track_get_key_easing (track_idx, key_idx))

 set_key_easing (po_manager, input: InputData, sub_track_idx: int, key_id: int, value: int):
 (po_manager, input, sub_track_idx, key_id, value, _set_key_easing)

 _set_key_easing (track_idx: int, key_idx: int, value: int):
 _is_track_type_equal (track_idx, POAnimation.TYPE_BEZIER):
  .bezier_track_set_key_easing_function (track_idx, key_idx, animation.bezier_track_get_key_transition (track_idx, key_idx), value)

 _set_key_property (po_manager, input: InputData, sub_track_idx: int, key_id: int, value: Variant, callable: Callable) -> bool:
 ! has_track (po_manager, input, sub_track_idx, True):
  False
 tracks_idx: = _get_tracks_idx_array (po_manager, input, sub_track_idx)
 tracks_idx.is_empty ():
  False
 success: = False
 idx in tracks_idx.size ():
  track_idx: int = tracks_idx [idx]
  track_idx == -1:
   
  key_idx: = animation.track_get_first_key_idx_by_id (track_idx, key_id)
  key_idx == -1:
   
  .call (track_idx, key_idx, value)
  = True
 success:
  (po_manager, input)
 success

 get_key_value (po_manager, input: InputData, sub_track_idx: int, key_id: int):
 ! has_track (po_manager, input, sub_track_idx):
  None
 Global.map_value (get_tracks (po_manager, input), _get_key_value.bind (key_id), sub_track_idx)

 get_key_value_by_time (po_manager, input: InputData, sub_track_idx: int, position: float):
 ! has_track (po_manager, input, sub_track_idx):
  None
 Global.map_value (get_tracks (po_manager, input), _get_key_value_by_time.bind (position), sub_track_idx)

 _get_key_value (track_id: int, sub_track_idx: int, key_id: int):
 track_idx: = animation.get_first_track_idx_by_id (track_id)
 track_idx == -1:
  0
 key_idx: = animation.track_get_first_key_idx_by_id (track_idx, key_id)
 key_idx == -1:
  0
 _is_track_type_equal (track_idx, POAnimation.TYPE_BEZIER):
  animation.bezier_track_get_key_value (track_idx, key_idx)
 :
  animation.track_get_key_value (track_idx, key_idx)

 _get_key_value_by_time (track_id: int, sub_track_idx: int, position: float):
 track_idx: = animation.get_first_track_idx_by_id (track_id)
 track_idx == -1:
  0
 key_idx: = animation.track_find_key (track_idx, position, POAnimation.FIND_MODE_EXACT)
 key_idx == -1:
  _get_track_value (track_id, sub_track_idx, position)
 _is_track_type_equal (track_idx, POAnimation.TYPE_BEZIER):
  animation.bezier_track_get_key_value (track_idx, key_idx)
 :
  animation.track_get_key_value (track_idx, key_idx)

 set_key_value (po_manager, input: InputData, sub_track_idx: int, key_id: int, value: Variant) -> bool:
 ! has_track (po_manager, input, sub_track_idx, True):
  False
 success: = [False]
 .map_value (get_tracks (po_manager, input), _set_key_value.bind (key_id, value, success), sub_track_idx)
 success [0]:
  (po_manager, input)
 success [0]

 _set_key_value (track_id: int, sub_track_idx: int, key_id: int, value: Variant, succeed: = [False]):
 track_idx: = animation.get_first_track_idx_by_id (track_id)
 track_idx == -1:
  0
 key_idx: = animation.track_get_first_key_idx_by_id (track_idx, key_id)
 key_idx == -1:
  0
 v = Global.get_value_sub_idx (value, sub_track_idx)
 res: = __set_key_value (track_idx, key_idx, v)
 res and ! succeed.is_empty ():
  [0] = True
 1 if res else 0

 __set_key_value (track_idx: int, key_idx: int, value: Variant) -> bool:
 _is_track_type_equal (track_idx, POAnimation.TYPE_BEZIER):
  value is float or value is int:
   .bezier_track_set_key_value (track_idx, key_idx, value)
   True
 :
  .track_set_key_value (track_idx, key_idx, value)
  True
 False

 find_last_or_current_key (po_manager, input, sub_track_idx: int, time: float, allow_looping: = True) -> int:
 track_idx: = _get_track_idx (po_manager, input, sub_track_idx)
 _find_last_or_current_key (track_idx, time)

 _find_last_or_current_key (track_idx: int, time: float, allow_looping: = True) -> int:
 track_idx == -1:
  -1
 animation.track_get_key_count (track_idx) == 0:
  -1
 k in animation.track_get_key_count (track_idx):
  key_time: = animation.track_get_key_time (track_idx, k)
  is_equal_approx (key_time, time):
   animation.track_get_key_id (track_idx, k)
  key_time > time:
   k - 1 < 0:
    _is_track_looping (track_idx) and allow_looping:
     animation.track_get_key_id (track_idx, animation.track_get_key_count (track_idx) - 1)
    -1
   animation.track_get_key_id (track_idx, k - 1)
 animation.track_get_key_id (track_idx, animation.track_get_key_count (track_idx) - 1)

 find_previous_key (po_manager, input: InputData, sub_track_idx: int, time: float, allow_looping: = True) -> int:
 track_idx: = _get_track_idx (po_manager, input, sub_track_idx)
 _find_previous_key (track_idx, time, allow_looping)

 find_previous_key_time (po_manager, input: InputData, sub_track_idx: int, time: float, allow_looping: = True) -> float:
 track_idx: = _get_track_idx (po_manager, input, sub_track_idx)
 key_id: = _find_previous_key (track_idx, time, allow_looping)
 key_id == -1:
  time
 get_key_time (po_manager, input, sub_track_idx, key_id)

 _find_previous_key (track_idx: int, time: float, allow_looping: = True) -> int:
 track_idx == -1:
  -1
 animation.track_get_key_count (track_idx) == 0:
  time
 k in animation.track_get_key_count (track_idx):
  key_time: = animation.track_get_key_time (track_idx, k)
  key_time > time or is_equal_approx (key_time, time):
   k - 1 < 0:
    _is_track_looping (track_idx) and allow_looping:
     animation.track_get_key_id (track_idx, animation.track_get_key_count (track_idx) - 1)
    time
   animation.track_get_key_id (track_idx, k - 1)

 animation.track_get_key_id (track_idx, animation.track_get_key_count (track_idx) - 1)

 find_next_key_time (po_manager, input: InputData, sub_track_idx: int, time: float, allow_looping: = True) -> float:
 track_idx: = _get_track_idx (po_manager, input, sub_track_idx)
 key_id: = _find_next_key (track_idx, time, allow_looping)
 key_id == -1:
  time
 get_key_time (po_manager, input, sub_track_idx, key_id)

 find_next_key (po_manager, input: InputData, sub_track_idx: int, time: float, allow_looping: = True) -> int:
 track_idx: = _get_track_idx (po_manager, input, sub_track_idx)
 _find_next_key (track_idx, time, allow_looping)

 _find_next_key (track_idx: int, time: float, allow_looping: = True) -> int:
 track_idx == -1:
  -1
 k in animation.track_get_key_count (track_idx):
  key_time: = animation.track_get_key_time (track_idx, k)
  ! is_equal_approx (key_time, time):
   key_time > time:
    animation.track_get_key_id (track_idx, k)
 _is_track_looping (track_idx) and allow_looping:
  animation.track_get_key_id (track_idx, 0)
 -1

 find_key (po_manager, input, sub_track_idx: int, time: float) -> int:
 track_idx: = _get_track_idx (po_manager, input, sub_track_idx)
 track_idx != -1:
  k in animation.track_get_key_count (track_idx):
   key_time: = animation.track_get_key_time (track_idx, k)
   is_equal_approx (key_time, time):
    animation.track_get_key_id (track_idx, k)
 -1

 remove_track (po_manager, input: InputData, sub_track_idx: = -1, really_delete: = False) -> bool:
 ! has_track (po_manager, input, sub_track_idx, True):
  False
 input:
  tracks_array: = _get_tracks_array (get_tracks (po_manager, input))
  idx in tracks_array.size ():
   sub_track_idx != -1 and sub_track_idx != idx:
    
   t = tracks_array [idx]
   really_delete:
    track_idx: int = animation.get_first_track_idx_by_id (t)
    track_idx != -1:
     .remove_track (track_idx)
   [idx] = -1
  [po_manager].inputs [input].tracks = Global.get_value_from_array (tracks_array, get_tracks (po_manager, input))
  tracks_array.is_empty () or tracks_array.all (func (x): return x == -1):
   [po_manager].inputs.erase (input)
  inputs_tracks [po_manager].inputs.is_empty ():
   .erase (po_manager)
 :
  .erase (po_manager)
 = True
 True

 add_track (po_manager, input: InputData, sub_track_idx: = -1, from_track_manager_data: Dictionary = {}, from_po_animation: PixelOverAnimation = None):
 ! input:
  
 = from_track_manager_data.duplicate ()
 ! inputs_tracks.has (po_manager):
  [po_manager] = TrackPoManager.new ()
  from_track_manager_data.has ('inputs'):
   (po_manager, None, from_track_manager_data)
  :
   po_manager.has_signal ('name_changed') and ! po_manager.is_connected ('name_changed', Callable (self, '_po_m_name_changed')):
    .connect ('name_changed', Callable (self, '_po_m_name_changed').bind (po_manager))
 ! inputs_tracks [po_manager].inputs.has (input):
  [po_manager].inputs [input] = TrackInput.new (get_default_track_step (input))
 tracks_copied: = False
 from_track_manager_data.has ('tracks'):
  from_po_animation:
   old_tracks: Variant = inputs_tracks [po_manager].inputs [input].tracks
   new_tracks: Variant = _copy_tracks_from (from_track_manager_data.tracks, old_tracks, from_po_animation.animation, sub_track_idx)
   .tracks = new_tracks
   = True
  (po_manager, input, from_track_manager_data)

 new_tracks_array: Variant = _add_tracks (input.get_value_for_animation (), inputs_tracks [po_manager].inputs [input].tracks, sub_track_idx, input.animation_track_type, input is InputObjectData)
 new_tracks_array.is_empty ():
  (po_manager, input, sub_track_idx)
 :
  input.animation_track_type == POAnimation.TYPE_VALUE:
   ! new_tracks_array.is_empty ():
    [po_manager].inputs [input].tracks = new_tracks_array.front ()
   :
    [po_manager].inputs [input].tracks = -1
  :
   [po_manager].inputs [input].tracks = Global.get_value_from_array (new_tracks_array, input.get_value_for_animation ())
  ! tracks_copied:
   (po_manager, input, sub_track_idx, Settings.animation_track_wrap.get_value ())
   (po_manager, input, sub_track_idx, get_default_track_modulo (input))

  tracks_copied and from_track_manager_data.has ('remap'):
   (po_manager, from_track_manager_data.remap)
 = True
 (po_manager, input)

 _fix_tracks_array (default_value: Array, tracks: Array) -> Array:
 idx in default_value.size ():
  tracks.size () <= idx:
   .push_back (-1)
  :
   [idx] = int (tracks [idx])
   animation.get_first_track_idx_by_id (tracks [idx]) == -1:
    [idx] = -1
 tracks.size () > default_value.size ():
  .pop_back ()
 tracks

 _fix_tracks (default_value: Variant, tracks: Variant, track_type: = -1) -> Variant:
 default_value_array: = Global.get_value_array (default_value, -1) if track_type != POAnimation.TYPE_VALUE else [default_value]
 new_tracks_array: = Global.get_value_array (tracks)
 = _fix_tracks_array (default_value_array, new_tracks_array)
 track_type == POAnimation.TYPE_VALUE:
  ! new_tracks_array.is_empty ():
   new_tracks_array.front ()
  :
   -1
 Global.get_value_from_array (new_tracks_array, default_value)

 _add_tracks (default_value: Variant, existing_tracks: Variant, sub_track_idx: = -1, track_type: = -1, allow_null: = False) -> Array:
 default_value == None and ! allow_null:
  []

 default_value_array: = Global.get_value_array (default_value, -1) if track_type != POAnimation.TYPE_VALUE else [default_value]
 new_tracks_array: = Global.get_value_array (existing_tracks)
 = _fix_tracks_array (default_value_array, new_tracks_array)

 idx in default_value_array.size ():
  new_tracks_array.size () <= idx:
   
  (sub_track_idx == -1 or idx == sub_track_idx) and new_tracks_array [idx] == -1:
   [idx] = _add_track (default_value_array [idx], track_type, allow_null)
 new_tracks_array

 _add_track (from_value: Variant, track_type: = -1, allow_null: = False) -> int:
 from_value == None and ! allow_null:
  -1
 id: int = -1
 track_type == -1:
  typeof (from_value):
   , TYPE_FLOAT:
    = _get_valid_track_id ()
    idx: = animation.add_track (POAnimation.TYPE_BEZIER, -1, id)
 id == -1:

  track_type == -1:
   = POAnimation.TYPE_VALUE
  = _get_valid_track_id ()
  idx = animation.add_track (track_type, -1, id)
  .track_set_interpolation_type (idx, POAnimation.INTERPOLATION_NEAREST)
 id

 _rollback_array_input_tracks (track_input, tracks):
 .tracks = tracks
 = True

 _update_array_input_tracks (input: InputData, new_value, track_input: TrackInput):
 modified = False
 ! track_input.tracks is Array:
  .tracks = []
 .default_value = input.get_value_for_animation ()
 new_value is Array:
  track_input.tracks.is_empty ():
   new_tracks_array: = _add_tracks (new_value, track_input.tracks, -1)
   new_tracks: = Global.get_value_from_array (new_tracks_array, new_value)

   new_tracks is Array and ! new_tracks.is_empty ():
    = True
    .tracks = new_tracks
 tracks_array: = Global.get_value_array (track_input.tracks)
 main_idx: = animation.get_first_track_idx_by_id (tracks_array.front ()) if ! tracks_array.is_empty () else -1
 new_value is Dictionary:
  vtmp = new_value.get ('insert_idxs', [])
  track_input.tracks.size () != new_value.get ('value', []).size () + vtmp.size ():
   k in vtmp:
    new_tracks_array: = _add_tracks (new_value ['insert_idxs'] [k], None)
    ! new_tracks_array.is_empty ():
     new_tracks: = Global.get_value_from_array (new_tracks_array, new_value ['insert_idxs'] [k])
     main_idx != -1:
      new_value_array: = Global.get_value_array (new_value ['insert_idxs'] [k])
      idx in min (new_value_array.size (), new_tracks_array.size ()):
       track_idx = animation.get_first_track_idx_by_id (new_tracks_array [idx])
       i in animation.track_get_key_count (main_idx):
        (track_idx, animation.track_get_key_time (main_idx, i), new_value_array [idx])
     = True
     .tracks.insert (k, new_tracks)
  = new_value.get ('remove_idxs', [])
  track_input.tracks.size () != new_value.get ('value', []).size () - vtmp.size ():
   k in vtmp:
    .tracks.remove_at (k)
    = True
  = new_value.get ('push_back_idxs', [])
  track_input.tracks.size () != new_value.get ('value', []).size () + vtmp.size ():
   k in new_value.get ('push_back_idxs', []):
    new_tracks_array: = _add_tracks (k, None)
    ! new_tracks_array.is_empty ():
     new_tracks: = Global.get_value_from_array (new_tracks_array, new_value ['insert_idxs'] [k])
     main_idx != -1:
      new_value_array: = Global.get_value_array (k)
      idx in min (new_value_array.size (), new_tracks_array.size ()):
       track_idx = animation.get_first_track_idx_by_id (new_tracks_array [idx])
       i in animation.track_get_key_count (main_idx):
        (track_idx, animation.track_get_key_time (main_idx, i), new_value_array [idx])
     = True
     .tracks.push_back (new_tracks)
 modified:
  = True


 _get_track_type_from_input (input: InputData) -> POAnimation.TrackType:
 input.animation_track_type != -1:
  input.animation_track_type as POAnimation.TrackType
 _get_track_type_from_value (input.get_value_for_animation ())

 _get_track_type_from_value (value: Variant):
 typeof (value):
  , TYPE_FLOAT, TYPE_VECTOR2, TYPE_VECTOR2I, TYPE_VECTOR3, TYPE_VECTOR3I, TYPE_COLOR:
   POAnimation.TYPE_BEZIER
  :
   v in value:
    _get_track_type_from_value (v)
  :


   k in Global.get_sorted_keys (value):
    _get_track_type_from_value (value [k])
 POAnimation.TYPE_VALUE

 get_inputs_dictionary_data () -> Dictionary:
 res: = super ()
 ['inputs_tracks'] = get_tracks_dictionary_data ()
 ['animation'] = animation
 res

 get_tracks_dictionary_data (po_managers: Array = [], inputs: Array = [], sub_track_idx: = -1) -> Dictionary:
 res: = {}
 po_m in inputs_tracks:
  po_m in po_managers or po_managers.is_empty ():
   [po_m] = get_track_dictionary_data (po_m, None, inputs)
 res

 get_track_dictionary_data (po_manager, input: InputData, only_inputs: = []) -> Dictionary:
 res: Variant
 input == None:
  = inputs_tracks.get (po_manager)
 inputs_tracks.has (po_manager):
  = inputs_tracks [po_manager].inputs.get (input)
 data: Dictionary = {}
 res is TrackPoManager:
  = res.get_dictionary (only_inputs)
  i in data.get ('inputs', []):
   ['inputs'] [i] ['wrap'] = get_track_wrap (po_manager, i, -1)
   ['inputs'] [i] ['modulo'] = get_track_modulo (po_manager, i, -1)
 res is TrackInput:
  = res.get_dictionary ()
  ['wrap'] = get_track_wrap (po_manager, input, -1)
  ['modulo'] = get_track_modulo (po_manager, input, -1)
 data

 set_track_data_from_dictionary (po_manager, input: InputData, data: Dictionary):
 res: Variant
 input == None:
  = inputs_tracks.get (po_manager)
 inputs_tracks.has (po_manager):
  = inputs_tracks [po_manager].inputs.get (input)
 res is TrackPoManager:
  .set_from_dictionary (data)
 res is TrackInput:
  .set_from_dictionary (data)
  data.has ('modulo'):
   (po_manager, input, -1, data ['modulo'])
  data.has ('wrap'):
   (po_manager, input, -1, data ['wrap'])

 resync_from_dictionary (values: Dictionary, exclude: = []):
 (values, exclude)
 'inputs_tracks' in exclude:
  
 values.has ('inputs_tracks'):
  (values ['inputs_tracks'], values ['animation'])

 set_inputs_tracks_from_dictionary (new_inputs_tracks: Dictionary, from_animation: POAnimation, remap: Dictionary = {}, override: = True):
 is_new: = False
 = new_inputs_tracks.duplicate ()
 po_m in new_inputs_tracks:
  to_po_m = remap.get (po_m, po_m)
  ! inputs_tracks.has (to_po_m):
   = True
   [to_po_m] = TrackPoManager.new ()
   to_po_m.has_signal ('name_changed') and ! to_po_m.name_changed.is_connected (_po_m_name_changed):
    .name_changed.connect (_po_m_name_changed.bind (to_po_m))
  is_new or override:
   (to_po_m, None, new_inputs_tracks [po_m])
  input in new_inputs_tracks [po_m].inputs:
   to_input = remap.get (input, input)
   = False
   ! inputs_tracks [to_po_m].inputs.has (to_input):
    = True
    [to_po_m].inputs [to_input] = TrackInput.new ()
   is_new or override:
    new_tracks = _copy_tracks_from (new_inputs_tracks [po_m].inputs [input].tracks, inputs_tracks [to_po_m].inputs [to_input].tracks, from_animation)
    [po_m].inputs [input].tracks = new_tracks
    (to_po_m, to_input, new_inputs_tracks [po_m].inputs [input])
 = True

 _copy_tracks_from (from_tracks: Variant, current_tracks: Variant, from_animation: POAnimation, sub_track_idx: = -1):
 from_tracks == None or from_animation == None:
  
 from_tracks_id: = Global.get_value_array (from_tracks)
 current_tracks_id: = Global.get_value_array (current_tracks)
 new_tracks_id: Array = []
 idx in from_tracks_id.size ():
  track_idx: = from_animation.get_first_track_idx_by_id (from_tracks_id [idx])
  track_idx != -1 and (idx == sub_track_idx or sub_track_idx == -1):
   new_id: int = _get_valid_track_id ()
   .copy_track (track_idx, animation)
   .track_set_id (animation.get_track_count () - 1, new_id)
   .push_back (new_id)
  current_tracks_id.size () > idx:
   .push_back (current_tracks_id [idx])
  :
   .push_back (-1)
 Global.get_value_from_array (new_tracks_id, from_tracks)



 remap_object_keys (po_manager, map: Dictionary) -> void:
 ! inputs_tracks.has (po_manager):
  
 input in inputs_tracks [po_manager].inputs:
  ! input is InputObjectData:
   
  track_input: TrackInput = inputs_tracks [po_manager].inputs [input]
  is_instance_valid (track_input.default_value) and map.has (track_input.default_value):
   .default_value = map [track_input.default_value]
  track_idx in _get_tracks_idx_array (po_manager, input):
   track_idx == -1:
    
   key_idx in animation.track_get_key_count (track_idx):
    key_value = animation.track_get_key_value (track_idx, key_idx)
    is_instance_valid (key_value) and map.has (key_value):
     .track_set_key_value (track_idx, key_idx, map [key_value])

 get_track_value (po_manager, input: InputData, sub_track_idx: int, position: float):
 ! has_track (po_manager, input, sub_track_idx):
  None
 Global.map_value (get_tracks (po_manager, input), _get_track_value.bind (position, po_manager, input), sub_track_idx)

 _get_track_value (track_id: int, sub_track_idx: int, position: float, po_manager = None, input: InputData = None) -> Variant:
 track_step: = 0.0
 po_manager and input:
  = inputs_tracks [po_manager].inputs [input].step
 track_idx: = animation.get_first_track_idx_by_id (track_id)
 track_idx == -1:
  input:
   input.get_value_for_animation (sub_track_idx)
  0
 animation.track_get_key_count (track_idx) == 0:
  po_manager and input:
   get_track_default_value (po_manager, input, sub_track_idx)
  0
 _is_special_input (input):
  last_key_idx: = _find_last_or_current_key (track_idx, position)
  last_key_value: Variant
  last_key_pos: float
  last_key_idx != -1:
   = animation.track_get_key_value (track_idx, last_key_idx)
   = animation.track_get_key_time (track_idx, last_key_idx)
   is_equal_approx (position, last_key_pos):
    last_key_value
  next_key_idx: = _find_next_key (track_idx, position, True)
  next_key_value: Variant
  next_key_pos: float
  next_key_idx != -1:
   = animation.track_get_key_value (track_idx, next_key_idx)
   = animation.track_get_key_time (track_idx, next_key_idx)
  weight = get_weight_between_keys (last_key_pos, next_key_pos, position)
  weight != 0.0:
   val = _get_special_track_value (input, last_key_value, next_key_value, weight)
   val
  :
   last_key_value
 track_step_type: Global.STEPTYPE = 1
 new_val: Variant
 animation.track_get_type (track_idx) == POAnimation.TYPE_BEZIER:
  = animation.bezier_track_interpolate (track_idx, position)
 :
  = animation.value_track_interpolate (track_idx, position)
 track_step == 0:
  new_val
 last_key_idx: = _find_last_or_current_key (track_idx, position)
 last_key_value: Variant
 last_key_idx != -1:
  animation.track_get_type (track_idx) == POAnimation.TYPE_BEZIER:
   = animation.bezier_track_get_key_value (track_idx, last_key_idx)
  :
   = animation.track_get_key_value (track_idx, last_key_idx)
 new_val == None:
  last_key_value

 (new_val is float or new_val is int) and last_key_value != None:
  = Global.stepify_custom (new_val, track_step, track_step_type) - _get_step_offset (last_key_value, track_step, track_step_type)
 new_val


 get_weight_between_keys (k1_pos: float, k2_pos: float, position: float):
 weight = (position - k1_pos)
 is_equal_approx (weight, 0.0):
  0.0
 tmp: = 0.0
 input_loop.get_value ():
  = fposmod (weight, input_length.get_value ())
  = fposmod (k2_pos - k1_pos, input_length.get_value ())
  tmp == 0.0:
   = input_length.get_value ()
 :
  = k2_pos - k1_pos
 tmp == 0.0:
  0.0
 :
  /= tmp
 weight

 _is_special_input (input) -> bool:
 input is InputGradientData:
  True
 input is InputPaletteData:
  True
 False

 _get_special_track_value (input: InputData, last_key_val, next_key_val, weight: float):
 ! _is_special_input (input):
  
 = input._fix_new_value (last_key_val)
 = input._fix_new_value (next_key_val)
 input is InputGradientData:
  ! last_key_val is PointsInterpolator or ! next_key_val is PointsInterpolator:
   None
  last_key_val.interpolate_with (next_key_val, weight)
 input is InputPaletteData:
  ! last_key_val is Texture2D or ! next_key_val is Texture2D:
   None
  input.interpolate_palettes (last_key_val, next_key_val, weight)

 _get_step_offset (last_key_val: Variant, track_step: float, track_step_type: Global.STEPTYPE):
 last_key_val == None:
  0
 Global.stepify_custom (last_key_val, track_step, track_step_type) - last_key_val

 update_inputs (position: float, is_playing: = False, force_update: = False) -> float:
 = get_fixed_position (position, is_playing)
 is_equal_approx (position, last_position) and ! force_update:
  position
 = position
 k in tracks_ordered:
  ! is_instance_valid (inputs_tracks.get (k, None)) or inputs_tracks [k].disabled:
   
  i in inputs_tracks [k].inputs:
   disabled: bool = inputs_tracks [k].inputs [i].disabled or i.disabled
   ! disabled:
    .set_value (get_track_value (k, i, -1, position))
    .anim_updated_at = Engine.get_process_frames ()
 (position)
 position

 _update_tracks_ordered ():
 = tracks_ordered.filter (func (k): return inputs_tracks.has (k))
 tracks_ordered.size () != inputs_tracks.size ():
  k in inputs_tracks:
   ! k in tracks_ordered:
    .push_back (k)
 .emit ()

 _exit_tree ():
 thread.is_alive () or thread.is_started ():
  .wait_to_finish ()

 _check_update_global_transforms (po_m, input) -> bool:
 ! _has_transform (po_m):
  False
 input:
  ! po_m in global_transforms and input.id == 'effect_trail':
   
  ! 'Transform' in input.collapse:
   False
 = True


 True





 _update_global_transforms ():
 ! get_project_node ():
  = False
  
 = True
 thread.is_alive () or thread.is_started ():
  = True
  
 = False
 = {}
 po_managers: Array [PixelOverNodeManager] = get_project_node ().get_po_children_recursive ()

 .start (_thread_update_global_transforms.bind (po_managers))

 _finish_update_global_transforms (tmp: Dictionary):
 thread.is_alive () or thread.is_started ():
  .wait_to_finish ()
 = tmp





 (last_position)
 .emit ()

 _has_transform (po_m) -> bool:
 ! po_m is Node:
  False
 po_m is PixelOverNode2DManager:
  True
 po_m is PixelOverNode3DManager:
  True
 False

 _thread_update_global_transforms (po_managers: Array [PixelOverNodeManager]):
 tmp = {}
 k in po_managers:
  ! _has_transform (k):
   
  (tmp, k)
 ('_finish_update_global_transforms', tmp)

 _update_global_transform (tmp, po_manager):
 ! _need_global_transform (po_manager):
  
 tmp.has (po_manager):
  
 [po_manager] = []
 k in get_all_positions (False):
  transform = get_global_transform_at_pos (po_manager, k)
  transform != None:
   [po_manager].push_back (transform)

 _need_global_transform (po_manager) -> bool:
 ! po_manager:
  False
 ! po_manager is PixelOverVisual2DManager and ! po_manager is PixelOverVisual3DManager:
  False
 ! po_manager.get ('input_effect_trail'):
  False
 has_track (po_manager, po_manager.input_effect_trail):
  True
 po_manager.input_effect_trail.value

 update_trail (position: float):

 k in global_transforms:
  (k, position)
 = False
 po_manager in global_transforms:
  ! is_instance_valid (po_manager):
   
  .update_transform ()

 _update_trail (po_manager, to_pos: float):


 ! is_instance_valid (po_manager):
  
 ! po_manager.input_effect_trail.get_value ():
  .set_trail ()
  
 po_manager.input_particle_static.get_value ():

  
 ! po_manager.input_particle_emit.get_value () and ! is_track_modify_input (po_manager, po_manager.input_particle_emit):
  .set_trail ()
  
 ! po_manager.particles_manager:
  .particles_manager = POParticlesManager.new (po_manager, self)
 ! po_manager.particles_manager.po_animation == self:
  .particles_manager.po_animation = self
 .particles_manager.compute (to_pos)
 .set_trail ()

 get_global_transform_at_pos (po_manager, pos: float):
 po_manager in global_transforms:
  po_m_global_transforms = global_transforms.get (po_manager, [])
  f = get_frame_from_time (pos) - 1
  ff = get_frac_frame_from_time (pos)
  fp = f + 1



  po_m_global_transforms.size () > f:

   ff > 0:
    po_m_global_transforms.size () > fp and po_m_global_transforms [fp] != None:
     po_m_global_transforms [f].interpolate_with (po_m_global_transforms [fp], ff)
   :
    po_m_global_transforms [f]
 ! _has_transform (po_manager):
  None
 parent = po_manager.get_parent ()
 t = get_transform_at_pos (po_manager, pos)
 _has_transform (parent):
  = get_global_transform_at_pos (parent, pos) * t
 t

 get_input_index (po_manager, input) -> int:
 has_track (po_manager, input):
  i: = 0
  k in inputs_tracks [po_manager].inputs:
   k == input:
    i
   += 1
 -1

 get_transform_at_pos (po_manager, pos: float):
 po_manager is PixelOverNode2DManager:
  _get_transform2d_at_pos (po_manager, pos)
 po_manager is PixelOverNode3DManager:
  _get_transform3d_at_pos (po_manager, pos)

 is_tracks_modify_transform (po_manager) -> bool:
 input_object_rotation
 input_object_position
 input_object_scale
 input_object_skew
 po_manager.is_in_group ('pixel_over_node2d_manager'):
  = po_manager.input_object_rotation
  = po_manager.input_object_position
  = po_manager.input_object_scale
  = po_manager.input_object_skew
 po_manager.is_in_group ('pixel_over_node3d_manager'):
  = po_manager.input_object_rotation_3d
  = po_manager.input_object_position_3d
  = po_manager.input_object_scale_3d
 input_object_rotation and is_track_modify_input (po_manager, input_object_rotation):
  True
 input_object_position and is_track_modify_input (po_manager, input_object_position):
  True
 input_object_scale and is_track_modify_input (po_manager, input_object_scale):
  True
 input_object_skew and is_track_modify_input (po_manager, input_object_skew):
  True
 False

 _get_transform2d_at_pos (po_manager, pos: float) -> Transform2D:
 ! po_manager is PixelOverNode2DManager:
  Transform2D.IDENTITY
 input_object_rotation = po_manager.input_object_rotation
 input_object_position = po_manager.input_object_position
 input_object_scale = po_manager.input_object_scale
 rot: float = deg_to_rad (input_object_rotation.get_value ())
 position: Vector2 = input_object_position.get_value ()
 scale: Vector2 = input_object_scale.get_value () / 100
 skew: float = deg_to_rad (po_manager.input_object_skew.get_value ())
 is_track_modify_input (po_manager, input_object_rotation):
  = deg_to_rad (get_track_value (po_manager, input_object_rotation, -1, pos))
 is_track_modify_input (po_manager, input_object_position):
  = get_track_value (po_manager, input_object_position, -1, pos)
 is_track_modify_input (po_manager, input_object_scale):
  = get_track_value (po_manager, input_object_scale, -1, pos) / 100
 is_track_modify_input (po_manager, po_manager.input_object_skew):
  = deg_to_rad (get_track_value (po_manager, po_manager.input_object_skew, -1, pos))


 Transform2D (rot, scale, skew, position)

 _get_transform3d_at_pos (po_manager, pos: float) -> Transform3D:
 ! po_manager is PixelOverNode3DManager:
  Transform3D.IDENTITY
 input_object_rotation = po_manager.input_object_rotation_3d
 input_object_position = po_manager.input_object_position_3d
 input_object_scale = po_manager.input_object_scale_3d

 rot: Vector3 = Global.deg2radvec3 (input_object_rotation.get_value ())
 position: Vector3 = input_object_position.get_value ()
 scale: Vector3 = input_object_scale.get_value () / 100
 is_track_modify_input (po_manager, input_object_rotation):
  = Global.deg2radvec3 (get_track_value (po_manager, input_object_rotation, -1, pos))
 is_track_modify_input (po_manager, input_object_position):
  = get_track_value (po_manager, input_object_position, -1, pos)
 is_track_modify_input (po_manager, input_object_scale):
  = get_track_value (po_manager, input_object_scale, -1, pos) / 100
 basis = Basis.from_euler (rot)
 = PixelOverGeometry3D.set_basis_scale (basis, scale)
 Transform3D (basis, position)


 get_inputs (po_manager) -> Array:
 has_track (po_manager, None):
  inputs: = []
  i in po_manager.inputs:
   i in inputs_tracks [po_manager].inputs:
    .push_back (i)
  inputs
 []









 get_exported_tracks () -> Dictionary:
 _get_inputs_track_exported ()

 load_object_tracks (po_m, data: Dictionary):
 (po_m, data)

 can_be_brother (po_node_brother: PixelOverNodeManager) -> bool:
 super (po_node_brother) and po_node_brother is PixelOverAnimation

 can_be_parent (new_parent: PixelOverNodeManager) -> bool:
 ! super (new_parent):
  False
 new_parent is PixelOverAnimationFolder:
  True
 False


 _before_ready ():
 = tr ('Animation')
 = Global.animation_icon
 = 'animation'
 = False
 = False

 _ready ():
 ._ready ()
 ('pixel_over_animation')
 ()
 .request_to_set_value.connect (func (input, new_value): input_fps_requested_set_value = True)

 _create_po_node () -> Node:
 None

 create_transform_tool (main_node: Node, selected: = False) -> TransformTool:
 None

 _init (new_animation_name: String = ''):
 ()
 new_animation_name != '':
  .set_default_value (new_animation_name)
 .hud_input_type = InputData.HudInputType.WITH_MENU

 _po_m_name_changed (_new_name, po_manager):
 .emit (po_manager)

 set_animation_name (value):
 .set_value (value)

 set_object_name (value: String):
 .set_value_no_signal (value)
 (value)

 _get_tracks_idx_array (po_manager = None, input: InputData = None, sub_track_idx: = -1) -> Array:
 tracks: = _get_tracks_array (get_tracks (po_manager, input), sub_track_idx)
 res: = []
 k in tracks:
  idx: = animation.get_first_track_idx_by_id (k)
  .push_back (idx)
 res

 _get_tracks_array (tracks: Variant, sub_track_idx: = -1) -> Array:
 Global.get_value_array (tracks, sub_track_idx).map (func (x): return int (x))

 is_input_has_sub_tracks (po_manager, input: InputData) -> bool:
 input is InputArrayData:
  False
 _is_special_input (input):
  False
 input.get_sub_indexes (-1).size () > 1

 get_tracks (po_manager = None, input: InputData = None) -> Variant:
 has_track (po_manager, input, -1, True):
  inputs_tracks [po_manager].inputs [input].tracks
 None

 _get_track_idx (po_manager, input: InputData, sub_track_idx: int = -1) -> int:
 sub_track_idx != -1:
  track: = Global.get_value_sub_idx (get_tracks (po_manager, input), sub_track_idx)
  track is float or track is int:
   animation.get_first_track_idx_by_id (int (track))
 tracks_idx = _get_tracks_idx_array (po_manager, input)
 track_idx in tracks_idx:
  track_idx != -1:
   track_idx
 -1

 _get_inputs_track_exported () -> Dictionary:
 e: = {}
 c: = 0
 po_m in tracks_ordered:
  po_m is Object and inputs_tracks.has (po_m):
   track_po_m: TrackPoManager = inputs_tracks [po_m]
   [po_m] = {}
   [po_m] ['inputs'] = {}
   cc: = 0
   i in track_po_m.inputs:
    track_input: TrackInput = track_po_m.inputs [i]
    [po_m] ['inputs'] [i.id] = {}
    [po_m] ['inputs'] [i.id] ['disabled'] = track_input.disabled
    [po_m] ['inputs'] [i.id] ['default_value'] = i.get_fixed_value_for_export (get_project_node (), track_input.default_value)
    [po_m] ['inputs'] [i.id] ['tracks'] = track_input.tracks
    [po_m] ['inputs'] [i.id] ['step'] = track_input.step
    [po_m] ['inputs'] [i.id] ['order'] = cc
    [po_m] ['inputs'] [i.id] ['tracks_data'] = _get_tracks_exported (po_m, i)
    += 1
   [po_m] ['disabled'] = track_po_m.disabled
   [po_m] ['collapsed'] = track_po_m.collapsed
   [po_m] ['order'] = c
   += 1
 e

 _get_tracks_exported (po_m, input) -> Array:
 tracks_idx: = _get_tracks_idx_array (po_m, input)
 t: = []
 k in tracks_idx:
  k == -1:
   
  new_keys: = []
  new_track: = {'type': animation.track_get_type (k), 'id': animation.track_get_id (k)}
  animation.track_get_type (k):
   .TYPE_BEZIER:
    ['modulo'] = animation.bezier_track_get_modulo (k)
  ['wrap'] = animation.track_get_interpolation_loop_wrap (k)
  i in animation.track_get_key_count (k):
   new_key: = {}
   .time = animation.track_get_key_time (k, i)
   animation.track_get_type (k):
    .TYPE_BEZIER:
     .value = input.get_fixed_value_for_export (get_project_node (), animation.bezier_track_get_key_value (k, i))
     .handle_normalized = False
     .in_handle = animation.bezier_track_get_key_in_handle (k, i)
     .out_handle = animation.bezier_track_get_key_out_handle (k, i)
     .transition_mode = animation.bezier_track_get_key_transition_mode (k, i)
     .transition = animation.bezier_track_get_key_transition (k, i)
     .easing = animation.bezier_track_get_key_easing (k, i)
    .TYPE_VALUE:
     .value = input.get_fixed_value_for_export (get_project_node (), animation.track_get_key_value (k, i))
   .push_back (new_key)
  ['keys'] = new_keys
  .push_back (new_track)
 t

 _load_object_tracks (new_po_m, data):
 ! inputs_tracks.has (new_po_m):
  [new_po_m] = TrackPoManager.new ()
 [new_po_m].disabled = data.get ('disabled', False)
 [new_po_m].collapsed = data.get ('collapsed', False)
 new_po_m.has_signal ('name_changed') and ! new_po_m.is_connected ('name_changed', Callable (self, '_po_m_name_changed')):
  .connect ('name_changed', Callable (self, '_po_m_name_changed').bind (new_po_m))

 inputs = data.get ('inputs', {})
 ! inputs is Dictionary:
  = {}
 i in inputs:
  ! i is String:
   
  new_input = new_po_m.get_input (i)

  i == 'object_size':
   
  new_input == None:
   
  tracks_data = inputs [i].get ('tracks_data', None)
  tracks_data is Array:
   (new_input, tracks_data)
  new_track_input = TrackInput.new ()
  [new_po_m].inputs [new_input] = new_track_input
  .disabled = inputs [i].get ('disabled', False)
  inputs [i].has ('step'):
   .step = inputs [i].step
  .default_value = new_input.get_fixed_value_from_imported (inputs [i].get ('default_value', None), get_project_node ())
  .collapsed = inputs [i].get ('collapsed', True)
  .tracks = _fix_tracks (new_input.get_value_for_animation (), inputs [i].get ('tracks', None), new_input.animation_track_type)
 = True

 _load_tracks (input: InputData, tracks: Array):
 i in tracks.size ():
  t: Dictionary = tracks [i]
  ! t.has ('id'):
   .id = i
  type: = _get_track_type_from_input (input)
  idx: = animation.add_track (type, -1, t.id)
  type == POAnimation.TYPE_VALUE:
   .track_set_interpolation_type (idx, POAnimation.INTERPOLATION_NEAREST)
  t.has ('modulo'):
   animation.track_get_type (idx):
    .TYPE_BEZIER:
     .bezier_track_set_modulo (idx, t.modulo)
  t.has ('wrap'):
   .track_set_interpolation_loop_wrap (idx, t.wrap)
  ! t.has ('keys'):
   
  key_idx in t.keys.size ():
   key = t.keys [key_idx]
   key_value = input.get_fixed_value_from_imported (key.get ('value', None), get_project_node ())
   key_time = key.get ('time', key.get ('position', None))

   keeps_null: bool = input is InputObjectData and key.has ('value')
   (key_value == None and ! keeps_null) or key_time == None:
    
   type == POAnimation.TYPE_BEZIER:
    was_normalized: = False
    key.has ('in') and key.has ('out'):
     = animation.bezier_track_insert_key (idx, key_time, key_value, key.in, key.out)
     .bezier_track_set_key_transition_mode (idx, key_idx, POAnimation.BEZIER)
     key.has ('in_normalized') and key.has ('out_normalized'):
      = True
      .bezier_track_set_key_in_handle (idx, key_idx, key.in_normalized * Vector2 (-1, -1))
      .bezier_track_set_key_out_handle (idx, key_idx, key.out_normalized * Vector2 (1, 1))
    key.has ('in_handle') and key.has ('out_handle'):
     = animation.bezier_track_insert_key (idx, key_time, key_value, key.in_handle, key.out_handle)
     = key.get ('handle_normalized', False)
     .bezier_track_set_key_transition_mode (idx, key_idx, key.get ('transition_mode', POAnimation.TRANSITION_EASING))
     .bezier_track_set_key_easing_function (idx, key_idx, key.get ('transition', Tween.TRANS_LINEAR), key.get ('easing', Tween.EASE_IN))
    was_normalized:

     previous_key = t.keys [posmod (key_idx - 1, t.keys.size ())]
     previous_key_value = input.get_fixed_value_from_imported (previous_key.get ('value', None), get_project_node ())
     previous_key_time = previous_key.get ('time', previous_key.get ('position', None))
     previous_key_value is float and previous_key_time is float:
      previous_key_time > key_time:
       -= animation.length
      duration = key_time - previous_key_time
      diff_val = key_value - previous_key_value
      diff = Vector2 (duration, diff_val)
      .bezier_track_set_key_in_handle (idx, key_idx, animation.bezier_track_get_key_in_handle (idx, key_idx) * diff)

     next_key = t.keys [(key_idx + 1) % t.keys.size ()]
     next_key_value = input.get_fixed_value_from_imported (next_key.get ('value', None), get_project_node ())
     next_key_time = next_key.get ('time', next_key.get ('position', None))
     next_key_value is float and next_key_time is float:
      next_key_time < key_time:
       += animation.length
      duration = next_key_time - key_time
      diff_val = next_key_value - key_value
      diff = Vector2 (duration, diff_val)
      .bezier_track_set_key_out_handle (idx, key_idx, animation.bezier_track_get_key_out_handle (idx, key_idx) * diff)
   :
    = animation.track_insert_key (idx, key_time, key_value)
   .track_set_key_id (idx, key_idx, key_idx)

 _is_track_type_equal (track_idx: int, type: int) -> bool:
 track_idx == -1:
  False
 animation.track_get_type (track_idx) == type

 _next_key_id (track_idx: int) -> int:
 track_idx == -1:
  0
 next_id: int = 0
 k in animation.track_get_key_count (track_idx):
  key_id: = animation.track_get_key_id (track_idx, k)
  next_id <= key_id:
   = key_id + 1
 next_id

 _set_valid_track_id (track_idx: int):
 ids: = []
 track_id: int = animation.track_get_id (track_idx)
 k in animation.get_track_count ():
  k != track_idx:
   .push_back (animation.track_get_id (k))
 .sort ()
 k in ids:
  track_id == -1 or track_id == k:
   = k + 1
 track_id == -1:
  = 0
 .track_set_id (track_idx, track_id)

 _get_valid_track_id () -> int:
 ids: = []
 track_id: = -1
 k in animation.get_track_count ():
  .push_back (animation.track_get_id (k))
 .sort ()
 k in ids:
  track_id == -1 or track_id == k:
   = k + 1
 track_id == -1:
  = 0
 track_id

 _process (delta):
 (delta)
 need_global_tansforms_update:
  = False
  ()
 need_update_tracks_ordered:
  = False
  ()

 _can_add_shader () -> bool:
 False