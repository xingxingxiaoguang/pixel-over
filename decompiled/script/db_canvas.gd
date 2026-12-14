class_name DbCanvas

 inputs: Dictionary = {

 :
  'from_bdd': 'db_settings',
  : '',
  : Settings.canvas_max_size,
  : 'Transform',
  : {
   : True
  },
 :
  'from_bdd': 'db_settings',
  : 'canvas_fit_children',
  : '',
  : Settings.canvas_fit_children,
  : 'Transform',
  : {
   : True
  },
 :
  'input_name': 'Custom Origin',
  : 'object_pivot_tooltip',
  : Settings.canvas_custom_origin,
  : {
   : False,
   : 0,
   : False,
   : 1,
   : False,
   : True,
   : True,
   : True,
   : 'px'
  ,
  : 'Canvas Transform',
  : 'Transform'},
 :
  'input_name': 'Origin',
  : 'object_pivot_tooltip',
  : Settings.canvas_pivot,
  : {
   : False,
   : True,
   : 'pivot'
  ,
  : 'Canvas Transform',
  : 'Transform'},

 :
  'input_name': 'Size',
  : 'object_size_tooltip',
  : Vector3.ZERO,
  : {
   : False,
   : True,
   : False,
   : 1,
   : True,

   : False,
   : 'px',
   : 1
  ,
  : 'Export Area',
  : 'Transform'},

 :
  'input_name': 'Position',
  : 'object_position_tooltip',
  : 'Export Area',
  : Vector2.ZERO,
  : {
   : False,
   : False,
   : 0,
   : 100,
   : False,
   : True,
   : True,
   : 'px',
   : 1,
   : True,
   : 1
  ,
  : 'Transform'},

 :
  'from_id': 'canvas_max_size',
  : {
   : True,
   : False
  ,
  : ''},
 :
  'from_id': 'object_pivot',
  : ''},
 :
  'from_id': 'object_pivot_preset',
  : ''},
 :
  'custom': {
   : False,
   : True,
   : True,
  },
