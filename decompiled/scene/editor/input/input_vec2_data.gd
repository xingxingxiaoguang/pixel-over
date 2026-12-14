extends InputData

 InputVec2Data

 var min_value: = 2.0
 var max_value: = 4000.0
 var step: = 1.0
 var hud_step: = 0.0: set = set_hud_step
 var hud_steps: = Vector2.ZERO
 var hud_value_factor: = 1.0: set = set_hud_value_factor
 var hud_value_factors: = Vector2.ONE
 var hud_value_formater: Callable
 var hud_value_deformater: Callable
 var with_slider: = True
 var with_lock_ratio: = False
 var with_swap: = False

 var allow_greater: = False
 var allow_lower: = False
 var allow_zero: = True

 var label_x: = 'X'
 var label_y: = 'Y'

 var suffix: = ''
 var suffix_x: = ''
 var suffix_y: = ''

 var linearize: = False

 min_values: Vector2 = Vector2.ONE * min_value
 max_values: Vector2 = Vector2.ONE * max_value

 get_min_value () -> Vector2:
 min_values

 get_max_value () -> Vector2:
 max_values

 set_min_value (new_value: Vector2):
 = new_value
 .emit ()

 set_max_value (new_value: Vector2):
 = new_value
 .emit ()

 set_step (new_step: float):
 = new_step
 .emit ()

 set_hud_step (new_value: float):
 = new_value
 = Vector2.ONE * new_value

 set_hud_value_factor (new_value: float):
 = new_value
 = Vector2.ONE * new_value

 get_hud_step ():
 max (step, hud_step)

 set_suffix (new_suffix):
 = new_suffix
 = suffix
 = suffix
 .emit ()

 set_suffix_x (new_suffix):
 = new_suffix
 .emit ()

 set_suffix_y (new_suffix):
 = new_suffix
 .emit ()

 is_ratio_locked () -> bool:
 with_lock_ratio and value is Vector3 and value.z > 0

 swap_values ():
 value is Vector3:
  new_z: float = 1.0 / value.z if value.z > 0 else 0.0
  (Vector3 (value.y, value.x, new_z))
 value is Vector2:
  (Vector2 (value.y, value.x))

 _get_any_val (val: Variant, sub_idx: int = -1) -> Variant:
 val is Vector3:
  = Vector2 (val.x, val.y)
 ! val is Vector2:
  = Vector2.ZERO
 sub_idx:
  :
   val.x
  :
   val.y
 val if sub_idx == -1 else 0.0

 get_sub_idx_name (sub_idx: int) -> String:
 sub_idx:
  :
   label_x
  :
   label_y
 ''

 get_value_ratio () -> float:
 value is Vector2 or value is Vector3:
  value.y != 0:
   value.x / value.y
  value is Vector3 and value.z > 0:
   value.z
 0.0

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 sub_idx != -1:
  load ('res://scene/editor/input_slider_edit.tscn')
 with_lock_ratio and ! external_edit:
  load ('res://scene/editor/input_double_slider_edit_with_ratio.tscn')
 load ('res://scene/editor/input_double_slider_edit.tscn')

 get_dictionary_data (with_metadata: = False) -> Dictionary:
 data: Dictionary = super.get_dictionary_data (with_metadata)
 .max_values = Global.get_vector2 (max_values)
 .min_values = Global.get_vector2 (min_values)
 with_metadata:
  .allow_greater = allow_greater
  .allow_lower = allow_lower
  .step = step
  .hud_step = hud_step
  .hud_steps = hud_steps
  .hud_value_factor = hud_value_factor
  .hud_value_factors = hud_value_factors
  .hud_value_formater = hud_value_formater
  .hud_value_deformater = hud_value_deformater
  .with_slider = with_slider
  .suffix = suffix
  .suffix_x = suffix_x
  .suffix_y = suffix_y
  .label_x = label_x
  .label_y = label_y
  .with_lock_ratio = with_lock_ratio
  .with_swap = with_swap
 data

 set_data_from_dictionary (data: Dictionary):
 data.has ('max_values'):
  = Global.get_vector2 (data.max_values)
 data.has ('min_values'):
  = Global.get_vector2 (data.min_values)
 data.has ('allow_greater'):
  = data.allow_greater
 data.has ('allow_lower'):
  = data.allow_lower
 data.has ('step'):
  = data.step
 data.has ('hud_step'):
  = data.hud_step
 data.has ('hud_steps'):
  = data.hud_steps
 data.has ('hud_value_factor'):
  = data.hud_value_factor
 data.has ('hud_value_factors'):
  = data.hud_value_factors
 data.has ('hud_value_formater'):
  = data.hud_value_formater
 data.has ('hud_value_deformater'):
  = data.hud_value_deformater
 data.has ('with_slider'):
  = data.with_slider
 data.has ('suffix'):
  = data.suffix
 data.has ('suffix_x'):
  = data.suffix_x
 data.has ('suffix_y'):
  = data.suffix_y
 data.has ('label_x'):
  = data.label_x
 data.has ('label_y'):
  = data.label_y
 data.has ('with_lock_ratio'):
  = data.with_lock_ratio
 data.has ('with_swap'):
  = data.with_swap
 .set_data_from_dictionary (data)



 _init (new_id: String = '', from_db = None):
 = 2
 (new_id, from_db)
 

 _load_from_database (from_db) -> Dictionary:
 data: Dictionary = super._load_from_database (from_db)
 ! with_lock_ratio:
  = data.get ('type', -1) == Bdd.INPUT_TYPE.double_slider_edit_with_ratio
 = Vector2.ONE * min_value
 = Vector2.ONE * max_value
 suffix_x == '':
  = suffix
 suffix_y == '':
  = suffix
 data

 format_new_value_sub_idx (new_value: Variant, sub_idx: int) -> Variant:
 sub_idx:
  :
   {'x': new_value}
  :
   {'y': new_value}
 new_value

 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 new_value is Array:
  new_value.size () == 3 or new_value.size () == 2:
   new_vec = Vector3.ZERO if new_value.size () == 3 else Vector2.ZERO
   idx in new_value.size ():
    v = new_value [idx]
    v is float or v is int:
     idx:
      :
       .x = v
      :
       .y = v
      :
       .z = v
   = new_vec
 new_value is Dictionary:
  new_x = new_value.get ('x', value.x)
  new_y = new_value.get ('y', value.y)
  new_x is float and new_y is float:
   with_lock_ratio:
    new_z = new_value.get ('z', value.z if value is Vector3 else 0.0)
    new_z is float:
     new_vec = Vector3 (new_x, new_y, new_z)
     new_value.has ('x'):
      new_vec.z > 0:
       .y = new_vec.x * 1 / new_vec.z
     new_value.has ('y'):
      new_vec.z > 0:
       .x = new_vec.y * new_vec.z
     = new_vec
   :
    = Vector2 (new_x, new_y)
 new_value is float or new_value is int:
  with_lock_ratio:
   = Vector3 (new_value, new_value, 1)
  :
   = Vector2.ONE * new_value
 new_value is Vector2i:
  = Vector2 (new_value)
 new_value is Vector3i:
  = Vector3 (new_value)
 new_value is Vector2 or new_value is Vector3:
  ! new_value.is_finite ():
   (_get_header_for_debug (), 'Value should not be NAN')
   None
  .x = snapped (new_value.x, step)
  .y = snapped (new_value.y, step)
  = _clamp_value (new_value)
  new_value is Vector2:
   ! with_lock_ratio:
    new_value
   :
    Vector3 (new_value.x, new_value.y, new_value.x / new_value.y if value is Vector3 and value.z != 0 and new_value.y != 0 else 0)
  :
   with_lock_ratio:
    new_value
   :
    Vector2 (new_value.x, new_value.y)
 None

 _clamp_value (new_value):
 ! allow_greater:
  .x = min (new_value.x, max_values.x)
  .y = min (new_value.y, max_values.y)
 ! allow_lower:
  .x = max (new_value.x, min_values.x)
  .y = max (new_value.y, min_values.y)
 ! allow_zero:
  is_zero_approx (new_value.x):
   .x = 1e-05 if step == 0.0 else step
  is_zero_approx (new_value.y):
   .y = 1e-05 if step == 0.0 else step
 new_value