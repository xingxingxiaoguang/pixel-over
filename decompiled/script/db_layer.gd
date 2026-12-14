class_name DbLayer

 inputs: Dictionary = {

 :
  'input_name': 'Draw',
  : 'image_tooltip',
  : {
   : 1,
   : False,
   : True,
   : True,
   : 0,
   : [],
  ,
  : 'Resource'},
 :
  'input_name': 'Z Layer',
  : 'object_zlayer_tooltip',
  : 0,
  : {
   : True,
   : RenderingServer.CANVAS_ITEM_Z_MIN,
   : RenderingServer.CANVAS_ITEM_Z_MAX,
   : '',
   : False,
   : 1,
  ,
  : 'Resource',
  : ''},
 :
  'input_name': 'Enable',
  : 'layer_clipping_mask_tooltip',
  : {'value': False,
  : 'layer_clipping_mask_alert_tooltip'},
  : {
   : 1
  ,
  : 'Clipping Mask',
  : ''},
 :
  'input_name': 'Invert',
  : 'layer_clipping_mask_invert_tooltip',
  : {'value': False},
  : {
   : 1,
   : False
  ,
  : 'Clipping Mask',
  : ''},
 :
  'input_name': 'Camera',
  : 'layer_camera_tooltip',
  : 'View',
  : {
   : True,
   : True,
   : False,
   : False,
   : True,
   : 1
  ,
  : '',
  ,
 :
  'input_name': 'Projection',
  : 'camera_projection_tooltip',
  : 'View',
  : {'value': 'Settings.layer_camera_projection'},
  : {
   : True,
   : [{'text': 'Orthogonal', 'value': 1}, {'text': 'Perspective', 'value': 0}]

  ,
  : 'Camera3D',
  ,
 :
  'input_name': 'FOV',
  : 'camera_fov_tooltip',
  : 'View',
  : {'value': Settings.layer_camera_fov},
  : {
   : True,
   : 1,
   : 179,
   : 0.1,
   : '°'
  ,
  : 'Camera3D',
  ,
 :
  'input_name': 'Rotation',
  : '',
  : '3D Transform',
  : {'value': Settings.layer_camera_rotation3d},
  : {
   : True,
   : Settings.animation_track_rotation_modulo_3d.get_value (),
   : -360,
   : 360,
   : True,
   : True,
   : 0.01,
   : '°'
  ,
  : 'Camera3D'
 ,

 :
  'input_name': 'Enable',
  : 'environment_light_tooltip',
  : 'Directional Light',
  : {'value': Settings.layer_environment_light},
  : {
   : True
  ,
  : 'Environment',
  ,
 :
  'input_name': 'Color',
  : 'environment_light_color_tooltip',
  : 'Directional Light',
  : {'value': Settings.layer_environment_light_color},
  : {
   : True
  ,
  : 'Environment',
  ,
 :
  'input_name': 'Intensity',
  : 'environment_light_intensity_tooltip',
  : 'Directional Light',
  : {'value': Settings.layer_environment_light_intensity},
  : {
   : True,
   : 0,
   : 10,
   : True,
   : 0.01
  ,
  : 'Environment',
  ,
 :
  'input_name': 'Rotation',
  : '',
  : 'Directional Light',
  : {'value': Settings.layer_environment_light_rotation},
  : {
   : True,
   : Settings.animation_track_rotation_modulo_3d.get_value (),
   : -360,
   : 360,
   : True,
   : True,
   : 0.01,
   : '°'
  ,
  : 'Environment'},
 :
  'input_name': 'Color',
  : 'environment_ambient_color_tooltip',
  : 'Ambient',
  : {'value': Settings.layer_ambient_color},
  : {
   : True
  ,
  : 'Environment',
  ,
 :
  'input_name': 'Color',
  : 'environment_ambient_color_tooltip',
  : 'Ambient',
  : {'value': Settings.layer2d_ambient_color},
  : {
   : True
  ,
  : 'Environment',
  ,
 :
  'input_name': 'Intensity',
  : 'environment_ambient_intensity_tooltip',
  : 'Ambient',
  : {'value': Settings.layer_ambient_intensity},
  : {
   : True,
   : 0,
   : 10,
   : True,
   : 0.01
  ,
  : 'Environment',
  ,
 :
  'input_name': 'Msaa',
  : 'Anti-aliasing.',
  : 'Rendering',
  : {'value': Settings.layer_render_msaa},
  : {
   : True,
   : 'msaa',
   : 1
  ,
  : '',
  ,
 :
  'input_name': 'Auto',
  : '',
  : 'Depth',
  : Settings.layer_buffer_depth_auto,
  : {
   : True
  ,
  : 'Buffer',
  ,
 :
  'input_name': 'Min',
  : '',
  : 'Depth',
  : 'Buffer',
  : Settings.layer_buffer_depth_min,
  : {
   : False,
   : -10,
   : 10,
   : True,
   : True,
   : 0,
   : 'm'
  },
:
  'input_name': 'Max',
  : '',
  : 'Depth',
  : 'Buffer',
  : Settings.layer_buffer_depth_max,
  : {
   : False,
   : -10,
   : 10,
   : True,
   : True,
   : 0,
   : 'm'
  },


 