class_name DbExport

 inputs: Dictionary = {


 :
  'input_name': 'Path',
  : 'export_path_tooltip',
  : 'Destination',
  : {
   : FileDialog.FILE_MODE_SAVE_FILE,
   : False,
   : True,
   : Global.export_ext,
   : 'error_file_cant_write'
  },
 :
  'input_name': 'Folder',
  : 'export_folder_tooltip',
  : 'Destination',
  : {
   : FileDialog.FILE_MODE_OPEN_DIR,
   : True,
   : True,
   : 'error_file_cant_write_no_permissions'
  },
 :
  'input_name': 'Base file name',
  : '',
  : 'Destination',
  : {
   : True,
   : 'error_invalid_characters'
  },
 :
  'input_name': 'Extension',
  : '',
  : 'Destination',
  : 'png',
  : {'items': Global.export_ext,
   : True}},
 :
  'input_name': 'Separator',
  : 'export_file_separator_tooltip',
  : 'Advanced file name',
  : '_',
  : {
   : 'error_invalid_characters'
  },
 :
  'input_name': 'Name order',
  : 'export_file_name_order_tooltip',
  : 'Advanced file name',
  : ['base_name', 'layer', 'view', 'animation', 'camera', 'direction', 'frame'],
  : {
   : [
    'text': 'Base file name', 'value': 'base_name'},
    'text': 'Layer', 'value': 'layer'},
    'text': 'View', 'value': 'view'},
    'text': 'Animation', 'value': 'animation'},
    'text': 'Camera', 'value': 'camera'},
    'text': 'Direction', 'value': 'direction'},
    'text': 'Frame', 'value': 'frame'}]
  },
 :
  'input_name': 'Separated',
  : 'export_layer_separated_tooltip',
  : 'Layers'
  ,
 :
  'input_name': 'Separate folder',
  : 'export_layer_folder_tooltip',
  : 'Layers',
  : False},
 :
  'input_name': 'Only Current',
  : 'export_current_view_tooltip',
  : 'Views',
  : True},
 :
  'input_name': 'Views',
  : 'export_current_view_tooltip',
  : 'Views',
  : True,
  : False,
  : {
   : ['No effects', 'Preview', 'Normal buffer', 'Depth buffer'],
   : [Global.View.NO_EFFECTS, Global.View.PREVIEW, Global.View.NORMAL_BUFFER, Global.View.DEPTH_BUFFER]
   
  ,
 :
  'input_name': 'Background',
  : 'export_background_tooltip',
  : 'Views',
  : '00000000'},
 :
  'input_name': 'No Effect Background',
  : 'export_background_tooltip',
  : 'Views',
  : '00000000'},
 :
  'input_name': 'Preview Background',
  : 'export_background_tooltip',
  : 'Views',
  : '00000000'},
 :
  'input_name': 'Normal Background',
  : 'export_background_tooltip',
  : 'Views',
  : '00000000'},
 :
  'input_name': 'Depth Background',
  : 'export_background_tooltip',
  : 'Views',
  : '000000'},
 :
  'input_name': 'Area',
  : '',
  : 'Area and size',
  : 0,
  : {
   : [{'text': 'Canvas defined area', 'value': 0}, {'text': 'Selected objects area', 'value': 1}, {'text': 'Full canvas', 'value': 2}]
   
  ,
 :
  'input_name': 'Scale',
  : 'export_scale_tooltip',
  : 'Area and size',
  : 100,
  : {
   : 100,
   : 1000,
   : 100,
   : True,
   : '%'}
  ,
 :
  'input_name': 'Final Size',
  : 'export_size_tooltip',
  : 'Area and size',
  : True,
  : {
   : True,
   : True,
   : 'px'}
  ,
 :
  'input_name': 'Enabled',
  : 'export_animation_tooltip',
  : 'Animation',
  : False,
  : True},
 :
  'input_name': 'Apply speed',
  : 'export_animation_speed',
  : 'Animation',
  : False,
  : True},

 :
  'input_name': 'Combine animations',
  : 'export_anim_combine_tooltip',
  : 'Animation',
  : {
   : False
  
  ,
 :
  'input_name': 'Folder structure',
  : 'export_anim_folder_structure_tooltip',
  : 'Animation',
  : 2,
  : {
   : [{'text': 'Flat', 'value': 0}, {'text': 'Per animation folder', 'value': 1}, {'text': 'Per animation', 'value': 2}]
  },
 :
  'input_name': 'Exported animations',
  : 'export_anim_choose_tooltip',
  : 'Animation',
  : 1,
  : {
   : [{'text': 'All', 'value': 1}, {'text': 'Current', 'value': 0}, {'text': 'Pick', 'value': 2}]
  },
 :
  'input_name': '',
  : 'export_anims_tooltip',
  : False,
  : 'Animation',
  : {
   : ['pixel_over_animation', 'pixel_over_animation_folder']
  },
 :
  'input_name': 'Auto Rotate',
  : 'export_3d_auto_rotate_tooltip',
  : '3D Rotation',
  : False},
 :
  'input_name': 'Axes',
  : 'export_3d_axes_tooltip',
  : '3D Rotation',
  : {'y': True},
  : {
   : ['X', 'Y', 'Z'],
   : ['x', 'y', 'z']
   
  ,
 :
  'input_name': 'Directions',
  : 'export_3d_dir_tooltip',
  : '3D Rotation',
  : 4,
  : {
   : 1,
   : 64,
   : True}
  ,
 :
  'input_name': 'Combine directions',
  : 'export_3d_dir_combine_tooltip',
  : '3D Rotation',
  : {
   : False
  
  ,
 :
  'input_name': 'Sprite sheet',
  : 'export_anim_spritesheet_tooltip',
  : 'Sprite sheet',
  ,
 : {
  : 'Margin',
  : 'export_spritesheet_margin_tooltip',
  : 'Sprite sheet',
  : {
   : 0,
   : 1000,
   : True,
   : 'px'
  
 ,
 : {
  : 'Padding',
  : 'export_spritesheet_padding_tooltip',
  : 'Sprite sheet',
  : {
   : 0,
   : 1000,
   : True,
   : 'px'
  
 ,
 :
  'input_name': 'Constraint',
  : 'export_anim_spritesheet_constraint_tooltip',
  : 'Sprite sheet',
  : {
   : [{'text': 'None', 'value': 0}, {'text': 'Per columns', 'value': 1}, {'text': 'Per rows', 'value': 2}],
   : False
  
  ,
 :
  'input_name': 'Columns',
  : 'export_anim_spritesheet_size_tooltip',
  : 'Sprite sheet',
  : 4,
  : {
   : 1,
   : 10,
   : False,
   : True,
   : False}
  ,
 :
  'input_name': 'Rows',
  : 'export_anim_spritesheet_rows_tooltip',
  : 'Sprite sheet',
  : 4,
  : {
   : 1,
   : 10,
   : False,
   : True,
   : False}
  ,
 :
  'input_name': 'JSON data',
  : 'export_anim_spritesheet_json_tooltip',
  : 'Sprite sheet',
  : False,
  : {
   : False}
  ,
 :
  'input_name': 'Align size',
  : 'export_anim_resize_tooltip',
  : 'Area and size',
  : True,
  ,
 :
  'input_name': 'Use cameras',
  : 'export_use_cameras_tooltip',
  : 'Area and size',
  : True,
  ,
 :
  'input_name': 'Exported cameras',
  : 'export_cameras_choose_tooltip',
  : 'Area and size',
  : 0,
  : {
   : [{'text': 'Current', 'value': 0}, {'text': 'All', 'value': 1}, {'text': 'Pick', 'value': 2}]
  },
 :
  'input_name': '',
  : 'export_cameras_tooltip',
  : False,
  : 'Area and size',
  : {
   : ['pixel_over_camera2d_manager', 'pixel_over_camera3d_manager']
  },
 :
  'input_name': 'Combine cameras',
  : 'export_cameras_combine_tooltip',
  : 'Area and size',
  : False,
  ,
 :
  'input_name': 'Open files folder',
  : 'export_reveal_tooltip',
  : 'Files',
  : True,
  ,
