extends InputData

 InputNumberData

 var min_value: float = 2.0
 var max_value: float = 4000.0
 var step: = 1.0
 var hud_step: = 0.0
 var hud_value_factor: = 1.0
 var hud_value_formater: Callable
 var hud_value_deformater: Callable
 var with_slider: = True

 var allow_greater: = False
 var allow_lower: = False
 var allow_zero: = True

 var suffix: = ''


 get_max_value () -> float:
 max_value

 get_min_value () -> float:
 min_value

 set_max_value (new_max_value: float):
 = new_max_value
 .emit ()

 set_min_value (new_min_value: float):
 = new_min_value
 .emit ()

 get_hud_step ():
 max (step, hud_step)

 set_step (new_step: float):
 = new_step
 .emit ()

 set_suffix (new_suffix):
 = new_suffix
 .emit ()

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 load ('res://scene/editor/input_slider_edit.tscn')

 get_dictionary_data (with_metadata: = False) -> Dictionary:
 data: Dictionary = super.get_dictionary_data (with_metadata)
 .max_values = max_value
 .min_values = min_value
 with_metadata:
  .allow_greater = allow_greater
  .allow_lower = allow_lower
  .step = step
  .hud_step = hud_step
  .hud_value_factor = hud_value_factor
  .hud_value_formater = hud_value_formater
  .hud_value_deformater = hud_value_deformater
  .with_slider = with_slider
  .suffix = suffix
 data

 set_data_from_dictionary (data: Dictionary):
 data.has ('max_value'):
  = data.max_value
 data.has ('min_value'):
  = data.min_value
 data.has ('max_values'):
  = Global.get_float (data.max_values)
 data.has ('min_values'):
  = Global.get_float (data.min_values)
 data.has ('allow_greater'):
  = data.allow_greater
 data.has ('allow_lower'):
  = data.allow_lower
 data.has ('step'):
  = data.step
 data.has ('hud_step'):
  = data.hud_step
 data.has ('hud_value_factor'):
  = data.hud_value_factor
 data.has ('hud_value_formater'):
  = data.hud_value_formater
 data.has ('hud_value_deformater'):
  = data.hud_value_deformater
 data.has ('with_slider'):
  = data.with_slider
 data.has ('suffix'):
  = data.suffix
 .set_data_from_dictionary (data)



 _init (new_id: String = '', from_db = None):
 (new_id, from_db)
 


 _fix_new_value (new_value):
 = super._fix_new_value (new_value)
 new_value is String:
  = Global.parse_text_to_number (new_value)
 new_value is float or new_value is int:
  ! is_finite (new_value):
   (_get_header_for_debug (), 'Value should not be NAN')
   None
  = snapped (new_value, step)
  ! allow_greater:
   = min (new_value, max_value)
  ! allow_lower:
   = max (new_value, min_value)
  ! allow_zero and is_zero_approx (new_value):
   = 1e-05 if step == 0.0 else step
  new_value
 :
  None