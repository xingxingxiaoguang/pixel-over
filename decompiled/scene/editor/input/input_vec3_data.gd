extends InputData

 InputVec3Data

 var min_value: = 2.0
 var max_value: = 4000.0
 var step: = 1.0
 var hud_step: = 0.0: set = set_hud_step
 var hud_steps: = Vector3.ZERO
 var hud_value_factor: = 1.0: set = set_hud_value_factor
 var hud_value_factors: = Vector3.ONE
 var hud_value_formater: Callable
 var hud_value_deformater: Callable
 var with_slider: = True
 var with_lock_ratio: = False

 var allow_greater: = False
 var allow_lower: = False
 var allow_zero: = True

 var label_x: = 'X'
 var label_y: = 'Y'
 var label_z: = 'Z'

 var suffix: = ''
 var suffix_x: = ''
 var suffix_y: = ''
 var suffix_z: = ''

 min_values: Vector3 = Vector3.ONE * min_value
 max_values: Vector3 = Vector3.ONE * max_value

 get_min_value () -> Vector3:
 min_values

 get_max_value () -> Vector3:
 max_values

 set_min_value (new_value: Vector3):
 = new_value
 .emit ()

 set_max_value (new_value: Vector3):
 = new_value
 .emit ()

 get_hud_step ():
 max (step, hud_step)

 set_step (new_step: float):
 = new_step
 .emit ()

 set_hud_step (new_value: float):
 = new_value
 = Vector3.ONE * new_value

 set_hud_value_factor (new_value: float):
 = new_value
 = Vector3.ONE * new_value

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

 set_suffix_z (new_suffix):
 = new_suffix
 .emit ()

 is_ratio_locked () -> bool:
 with_lock_ratio and value is AABB and value.size != Vector3.ZERO

 _get_any_val (val: Variant, sub_idx: int = -1) -> Variant:
 val is AABB:
  = val.position
 ! val is Vector3:
  = Vector3.ZERO
 sub_idx:
  :
   val.x
  :
   val.y
  :
   val.z
 val if sub_idx == -1 else 0.0

 get_sub_idx_name (sub_idx: int) -> String:
 sub_idx:
  :
   label_x
  :
   label_y
  :
   label_z
 ''

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 sub_idx != -1:
  load ('res://scene/editor/input_slider_edit.tscn')
 with_lock_ratio and ! external_edit:
  load ('res://scene/editor/input_triple_slider_edit_with_ratio.tscn')
 load ('res://scene/editor/input_triple_slider_edit.tscn')

 is_values_equal_approx (v1, v2) -> bool:
 res: bool = super.is_values_equal_approx (v1, v2)
 ! res:
  v1 is AABB and v2 is AABB:
   v1.is_equal_approx (v2)
  v1 is Array and v2 is Array:
   v1.size () == 2 and v2.size () == 2:
    v1 [0] is Vector3 and v2 [0] is Vector3 and v1 [1] is Vector3 and v2 [1] is Vector3:
     v1 [0].is_equal_approx (v2 [0]) and v1 [1].is_equal_approx (v2 [1])
 res

 get_dictionary_data (with_metadata: = False) -> Dictionary:
 data: Dictionary = super.get_dictionary_data (with_metadata)
 .max_values = Global.get_vector3 (max_values)
 .min_values = Global.get_vector3 (min_values)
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
  .suffix_z = suffix_z
  .with_lock_ratio = with_lock_ratio
 data

 set_data_from_dictionary (data: Dictionary):
 data.has ('max_values'):
  = Global.get_vector3 (data.max_values)
 data.has ('min_values'):
  = Global.get_vector3 (data.min_values)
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
 data.has ('suffix_z'):
  = data.suffix_z
 data.has ('with_lock_ratio'):
  = data.with_lock_ratio
 .set_data_from_dictionary (data)

 format_new_value_sub_idx (new_value: Variant, sub_idx: int) -> Variant:
 sub_idx:
  :
   {'x': new_value}
  :
   {'y': new_value}
  :
   {'z': new_value}
 new_value



 _init (new_id: String = '', from_db = None):
 = 3
 (new_id, from_db)
 

 _load_from_database (from_db) -> Dictionary:
 data: Dictionary = super._load_from_database (from_db)
 ! with_lock_ratio:
  = data.get ('type', -1) == Bdd.INPUT_TYPE.triple_slider_edit_with_ratio
 = Vector3.ONE * min_value
 = Vector3.ONE * max_value
 suffix_x == '':
  = suffix
 suffix_y == '':
  = suffix
 suffix_z == '':
  = suffix
 data

 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 new_value is Array:
  new_value.size () == 3:
   new_vec = Vector3.ZERO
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
  curr_value = value.position if value is AABB else value
  new_x = new_value.get ('x', curr_value.x)
  new_y = new_value.get ('y', curr_value.y)
  new_z = new_value.get ('z', curr_value.z)
  new_x is float and new_y is float and new_z is float:
   new_vec = Vector3 (new_x, new_y, new_z)
   with_lock_ratio:
    value is AABB:
     new_value.has ('x') and value.size.x != 0:
      = new_vec.x / value.size.x * value.size
     new_value.has ('y') and value.size.y != 0:
      = new_vec.y / value.size.y * value.size
     new_value.has ('z') and value.size.z != 0:
      = new_vec.z / value.size.z * value.size
   = new_vec
 new_value is float or new_value is int:
  with_lock_ratio:

   = AABB (Vector3.ONE * new_value, Vector3.ONE)
  :
   = Vector3.ONE * new_value
 new_value is Array and new_value.size () == 2:
  = AABB (new_value [0], new_value [1]) if with_lock_ratio else new_value [0]
 new_value is Vector3i:
  = Vector3 (new_value)
 new_value is Vector3:
  .x = snapped (new_value.x, step)
  .y = snapped (new_value.y, step)
  .z = snapped (new_value.z, step)
  = _clamp_value (new_value)
  ! new_value.is_finite ():
   ('Value should not be NAN')
   None
  with_lock_ratio:
   max_value = max (new_value.x, max (new_value.y, new_value.z))
   new_ratio: Vector3 = new_value / max_value if max_value != 0.0 else Vector3.ZERO
   AABB (new_value, new_ratio if value is AABB and value.size != Vector3.ZERO else Vector3.ZERO)

  :
   new_value
 new_value is AABB:
  .position.x = snapped (new_value.position.x, step)
  .position.y = snapped (new_value.position.y, step)
  .position.z = snapped (new_value.position.z, step)
  .position = _clamp_value (new_value.position)
  ! new_value.position.is_finite ():
   (_get_header_for_debug (), 'Value should not be NAN')
   None
  new_value if with_lock_ratio else new_value.position
 None

 _clamp_value (new_value: Vector3):
 ! allow_greater:
  .x = min (new_value.x, max_values.x)
  .y = min (new_value.y, max_values.y)
  .z = min (new_value.z, max_values.z)
 ! allow_lower:
  .x = max (new_value.x, min_values.x)
  .y = max (new_value.y, min_values.y)
  .z = max (new_value.z, min_values.z)
 ! allow_zero:
  is_zero_approx (new_value.x):
   .x = 1e-05 if step == 0.0 else step
  is_zero_approx (new_value.y):
   .y = 1e-05 if step == 0.0 else step
  is_zero_approx (new_value.z):
   .z = 1e-05 if step == 0.0 else step
 new_value