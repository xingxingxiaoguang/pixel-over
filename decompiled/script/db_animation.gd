class_name DbAnimation

 Unit {
 ,
 


 inputs: Dictionary = {
 : {
  : 'Name',
  : 'anim_name_tooltip',
  : Settings.animation_name,
  : {
   : True,
   : False
  
 ,
 : {
  : 'Unit',
  : Settings.animation_unit,
  : {
   : 1,
   : [{'text': 'Frames', 'value': Unit.FRAME}, {'text': 'Seconds', 'value': Unit.SECOND}]

  ,
  : 'Settings',
 ,
 : {
  : 'Length',
  : Settings.animation_length,
  : {
   : True,
   : 0.001,
   : 1,
   : True,
   : False,
   : 0,
   : 's',
   : True
  ,
  : 'Settings',
 ,
 : {
  : 'Loop',
  : Settings.animation_loop,
  : {
   : True,
  ,
  : 'Settings',
 ,
 : {
  : 'Frequency',
  : 'anim_fps_tooltip',
  : Settings.animation_fps,
  : {
   : True,
   : 1,
   : 200,
   : 0,
   : 'FPS'
  ,
  : 'Speed',
 ,
 : {
  : 'Scale',
  : 'anim_scale_tooltip',
  : 1,
  : {
   : True,
   : 0,
   : 10,
   : True,
   : 0.01,
   : 'x'
  ,
  : 'Speed',
 ,
 : {
  : 'Position Snap',
  : 'anim_step_tooltip',
  : Settings.animation_step,
  : {
   : 0.001,
   : 10,
   : 0,
   : False,
   : True,
   : 's',
   : False
  ,
  : 'Snap',
 ,
 : {
  : 'Position Snap',
  : 'anim_step_tooltip',
  : 1,
  : {
   : 1,
   : 10,
   : 0,
   : 1,
   : False,
   : True,
   : 'Frames',
   : False
  ,
  : 'Snap',
 ,
 : {
  : 'Value Snap',
  : 'anim_step_tooltip',
  : Settings.animation_value_step,
  : {
   : 0.001,
   : 10,
   : 0,
   : False,
   : True,
   : '',
   : False
  ,
  : 'Snap',
 ,
 : {
  : 'Snap',
  : Settings.animation_snap,
  : {
  ,
  : 'Snap',
 ,
 : {
  : 'Mode',
  : Settings.animation_snap_mode,
  : {

   : [{'text': 'Adaptative', 'value': 0}, {'text': 'Manual', 'value': 1}]

  ,
  : 'Snap',
 ,
 : {
  : 'Zoom',
  : 1,
  : {
   : False,
   : False,
   : 0.01,
   : 10,
   : 0.01,
   : 1.0,
   : 100.0,
   : True,
   : '%',
   : False
  
 ,



 : {
  : 'Step',
  : 'anim_track_step_tooltip',
  : {
   : False,
   : 0.001,
   : 10,
   : 0.001,
   : False,
   : True
  
 ,
 : {
  : 'Wrap',
  : 'anim_track_wrap_tooltip',
  : True,
  : {
   : False
  
 ,
 : {
  : 'Modulo',
  : 'anim_track_modulo_tooltip',
  : 0,
  : {
   : False,
   : 0,
   : 100,
   : 0.001,
   : False,
   : True
  
 ,
 : {
  : 'Position',
  : 'selected_key_time',
  : {
   : False,
   : 0,
   : 1,

   : True,
   : 0,
   : 's'
  
 ,
 : {
  : 'Transition',
  : {
   : False,
   : 'transition'
  
 ,
 : {
  : 'Easing',
  : {
   : False,
   : 'easing'
  
 ,
 : {
  : 'Handle Mode',
  : {
   : [{'text': 'Absolute', 'value': 0}, {'text': 'Relative', 'value': 1}, {'text': 'Normalized', 'value': 2},],
   : False
  
 ,
 : {
  : 'Handle In',
  : {
   : False,
   : 0,
   : -100,
   : 100,
   : True,
   : True,
   : '%'
  
 ,
 : {
  : 'Handle Out',
  : {
   : False,
   : 0,
   : -100,
   : 100,
   : True,
   : True,
   : '%'
  
 ,
