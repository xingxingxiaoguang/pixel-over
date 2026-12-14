class_name DbResource


 inputs: Dictionary = {
 : {
  : 'Path',
  : '',
  : '',
  : False,
  : {
   : True,
   : True,
   : False,
   : 0
  ,
  : 'error_file_not_found',
 ,
 : {
  : 'Extension',
  : '',
  : '',
  : False,
  : {
   : False
  ,
 ,
 : {
  : 'Save',
  : 'Save only the file path or the whole file data.',
  : Settings.resource_saving_mode,
  : False,
  : {
   : True,
   : [{'text': 'Path only', 'value': 0}, {'text': 'Path and data', 'value': 1}]

  ,
 ,

 : {
  : 'Modified Time',
  : 0,
  : False,
  : {
   : 1,
   : True,
   : True,
   : False
  
 ,

 :
 'input_name': 'Default frame',
 : 'frames_tooltip',
 : 'General',
 : 0,
 : {
  : True,
  : 1,
  : 1,
  : True,
  : 1,
  : '',
  : False
 },

 : {'input_name': 'From Aseprite file',
  : 'from_aseprite_tooltip',
  : 'General',
  : {
   : [''],
  },
 : {
  : 'Layer',
  : 'aseprite_layer_tooltip',
  : 'General',
  : 1,
  : {
   : 1,
   : 1,
   : True,
   : 1,
   : '',
  },
 : {
  : 'Flatten layers',
  : 'aseprite_flatten_tooltip',
  : 'General',
  : False,
  : {}},

 : {'input_name': 'From Spritesheet',
  : 'from_spritesheet_tooltip',
  : 'General',
  : {

   : [''],
  },
 : {
  : 'Split by',
  : 'spritesheet_splitby_tooltip',
  : 'Split',
  : {
   : [{'text': 'Columns and rows', 'value': 0}, {'text': 'Cell size', 'value': 1}]
  
 ,
 : {
  : 'Columns',
  : 'spritesheet_import_column_tooltip',
  : 'Split',
  : {
   : 1,
   : 10,
   : False,
   : True
  
 ,
 : {
  : 'Rows',
  : 'spritesheet_import_row_tooltip',
  : 'Split',
  : {
   : 1,
   : 10,
   : False,
   : True
  
 ,
 : {
  : 'Cell Size',
  : 'spritesheet_size_tooltip',
  : 'Split',
  : {
   : 1,
   : 1000,
   : True,
   : 'px',
   : False
  
 ,
 : {
  : 'Margin',
  : 'spritesheet_margin_tooltip',
  : 'Split',
  : {
   : 0,
   : 1000,
   : True,
   : 'px'
  
 ,
 : {
  : 'Padding',
  : 'spritesheet_margin_padding',
  : 'Cells',
  : {
   : 0,
   : 1000,
   : True,
   : 'px'
  
 ,
 : {
  : 'All cells',
  : 'spritesheet_import_all_tooltip',
  : 'Cells',
  : True,
  : {

  
 ,
 : {
  : 'Number',
  : 'spritesheet_import_number_tooltip',
  : 'Cells',
  : {
   : 1,
   : 10,
   : 'suffix_cells',
   : True
  
 ,


 : {'input_name': 'From animated image',
  : '',
  : 'General',
  : {

   : [''],
  },
 : {'input_name': 'From Image',
  : 'image_tooltip',
  : 'General',
  : {

   : [''],
  },
 : {'input_name': 'Mode',
  : '',
  : 'General',
  : {

   : [{'text': 'Normal', 'value': 0}, {'text': 'Depth', 'value': 1}]

  },
 : {'input_name': 'Invert X',
  : '',
  : 'General',
  : {

   : True
  },
 : {'input_name': 'Invert Y',
  : '',
  : 'General',
  : {

   : True
  },
 : {'input_name': 'Invert',
  : '',
  : 'General',
  : {

   : False
  },
 : {'input_name': 'Transparency',
  : '',
  : 'General',
  : True,
  : {

  },
 : {'input_name': 'Height',
  : '',
  : 'Emboss',
  : 0.1,
  : {
   : 0,
   : 0,
   : 1,
   : True,
   : False,

  },
 : {'input_name': 'Blur',
  : '',
  : 2,
  : 'General',
  : {
   : 1,
   : 0,
   : 10,
   : False,
   : False,
   : 'px'

  },
 : {'input_name': 'Height',
  : '',
  : 'Bump',
  : 'imagemap_emboss_height',
  : 0.3,
  : {

  },
 : {'input_name': 'Distance',
  : '',
  : 'Bump',
  : 50,
  : {
   : 1,
   : 0,
   : 100,
   : True,
   : False,
   : 'px'

  },
 : {
  : 'textures'
 
