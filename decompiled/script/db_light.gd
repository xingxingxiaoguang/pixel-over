class_name DbLight

 inputs: Dictionary = {



 :
  'input_name': 'Type',
  : 'light_type_tooltip',
  : 'Light 3D',
  : 0,
  : {
   : True,
   : [{'text': 'Point', 'value': 0, 'icon': Global.point_light_icon}, {'text': 'Spot', 'value': 1, 'icon': Global.spot_light_icon},

   'text': 'Directional', 'value': 2, 'icon': Global.directional_light_icon}],
   : 1
  ,
  : '',
  ,
 :
  'input_name': 'Color',
  : 'light_color_tooltip',
  : 'Light 3D',
  : Color.WHITE,
  : {
   : True
  ,
  : {
   : -1
  ,
  : '',
  ,
 :
  'input_name': 'Intensity',
  : 'light_intensity_tooltip',
  : 'Light 3D',
  : 1,
  : {
   : True,
   : 0,
   : 10,
   : 0,
   : True,
   : '',
  ,
  : {
   : -1
  ,
  : '',
  ,
 :
  'input_name': 'Shadow',
  : 'light_shadow_tooltip',
  : 'Light 3D',
  : True,
  : {
   : True
  ,
  : {
   : -1
  ,
  : '',
  ,
 :
  'input_name': 'Shadow Opacity',
  : 'light_shadow_opacity',
  : 100,
  : {
   : True,
   : 0,
   : 100,
   : 0,
   : '%'
  ,
  : {
   : -1
  ,
  : 'Light 3D',
  : ''
 ,
 :
  'input_name': 'Shadow Color',
  : 'light_shadow_color',
  : 'Light 3D',
  : Color.BLACK,
  : {
   : True
  ,
  : {
   : -1
  ,
  : '',
  ,
 :
  'input_name': 'Range',
  : 'light_range_tooltip',
  : 'Light 3D',
  : 5,
  : {
   : True,
   : 0,
   : 10,
   : 0,
   : True,
   : 'm',
  ,
  : {
   : -1
  ,
  : '',
  ,
 :
  'input_name': 'Attenuation',
  : 'light_attenuation_tooltip',
  : 1,
  : {
   : 0,
   : 0,
   : 10,
   : True,
   : True,
  ,
  : {
   : -1
  ,
  : 'Light 3D'},
 :
  'input_name': 'Angle',
  : 'light_angle_tooltip',
  : 'Light 3D',
  : 45,
  : {
   : True,
   : 1,
   : 89,
   : 0,
   : '°',
  ,
  : {
   : 1
  ,
  : '',
  ,
 :
  'input_name': 'Angle Attenuation',
  : 'light_angle_attenuation_tooltip',
  : 1,
  : {
   : 0,
   : 0,
   : 10,
   : True,
   : True,
  ,
  : {
   : 1
  ,
  : 'Light 3D'},


 :
  'input_name': 'Type',
  : 'light_type_tooltip',
  : 'Light 2D',
  : 0,
  : {
   : True,
   : [{'text': 'Point', 'value': 0, 'icon': Global.point_light_icon}, {'text': 'Directional', 'value': 2, 'icon': Global.directional_light_icon}],

   : 1
  ,
  : '',
  ,
 :
  'input_name': 'Color',
  : 'light_color_tooltip',
  : 'Light 2D',
  : Color.WHITE,
  : {
   : True
  ,
  : {
   : -1
  ,
  : '',
  ,
 :
  'input_name': 'Intensity',
  : 'light_intensity_tooltip',
  : 'Light 2D',
  : 1,
  : {
   : True,
   : 0,
   : 10,
   : 0,
   : True,
   : '',
  ,
  : {
   : -1
  ,
  : '',
  ,
 :
  'input_name': 'Height',
  : 'light_2d_height_tooltip',
  : 'Light 2D',
  : 0,
  : {
   : True,
   : 0,
   : 1024,
   : 1,
   : True,
   : 'px',
  ,
  : {
   : -1
  ,
  : '',
  ,
 :
  'input_name': 'Shadow',
  : 'light_shadow_tooltip',
  : 'Light 2D',
  : True,
  : {
   : True
  ,
  : {
   : -1
  ,
  : '',
  ,
 :
  'input_name': 'Shadow Color',
  : 'light_shadow_color',
  : 'Light 2D',
  : Color (0, 0, 0, 1),
  : {
   : True
  ,
  : {
   : -1
  ,
  : '',
  ,
 :
  'input_name': 'From Image',
  : 'light_from_image_tooltip',
  : False,
  : {
   : 1,
   : True,
  ,
  : {
   : 0
  ,
  : 'Light 2D'},
 :
  'input_name': 'Range',
  : 'light_range_tooltip',
  : 64,
  : {
   : 1,
   : 0,
   : 1024,
   : True,
   : False,
   : 'px',
   : 1,
   : True,
  ,
  : {
   : 0
  ,
  : 'Light 2D'},
 :
  'input_name': 'Attenuation',
  : 'light_attenuation_tooltip',
  : 1,
  : {
   : 1,
   : 0,
   : 0,
   : 10,
   : True,
   : True,
  ,
  : {
   : 0
  ,
  : 'Light 2D'},
 :
  'input_name': 'Image',
  : 'image_tooltip',
  : {
   : 1,
   : False,
   : True,
   : False
  ,
  : {
   : 0
  ,
  : 'Light 2D'},
 :
  'input_name': 'Z Layer min',
  : 'light_zlayer_min_tooltip',
  : -1024,
  : {
   : True,
   : RenderingServer.CANVAS_ITEM_Z_MIN,
   : RenderingServer.CANVAS_ITEM_Z_MAX,
   : '',
   : False,
   : 1,
  ,
  : {
   : 0
  ,
  : 'Visibility',
  : ''},
 :
  'input_name': 'Z Layer max',
  : 'light_zlayer_max_tooltip',
  : 1024,
  : {
   : True,
   : RenderingServer.CANVAS_ITEM_Z_MIN,
   : RenderingServer.CANVAS_ITEM_Z_MAX,
   : '',
   : False,
   : 1,
  ,
  : {
   : 0
  ,
  : 'Visibility',
  : ''},
 : {
  : 'Blending mode',
  : 'light_blending_mode_tooltip',
  : Light2D.BLEND_MODE_ADD,
  : {
   : [
    'text': 'Add', 'value': Light2D.BLEND_MODE_ADD},
    'text': 'Sub', 'value': Light2D.BLEND_MODE_SUB},
    'text': 'Mix', 'value': Light2D.BLEND_MODE_MIX},
   ,
  ,
  : {
   : -1
  ,
  : 'Visibility',
  : '',
  : ''
 ,
