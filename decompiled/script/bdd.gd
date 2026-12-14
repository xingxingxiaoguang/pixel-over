class_name Bdd

 INPUT_TYPE {
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 




 inputs: Dictionary = {

 :
  'input_name': 'Shader',
  : '',
  : {
   : False,
   : ['shader'],
   : 0,
   : True
  ,
  : ''},


 :
  'input_name': 'Name',
  : 'object_name_tooltip',
  : INPUT_TYPE.line_edit,
  : '',
  : {
   : 0,

  ,
  : ''},
 :
  'input_name': 'Path',
  : 'object_path_tooltip',
  : '',
  : {
   : 0,
   : False
  ,
  : ''},
 :
  'input_name': 'Basis',
  : 'object_basis_tooltip',
  : INPUT_TYPE.select,
  : 'Transform',
  : {'value': 0},
  : {
   : [{'text': 'Local', 'value': 0}, {'text': 'Global', 'value': 1}]
  ,
  : 'Transform'},
 :
  'input_name': 'Basis',
  : 'object_basis_tooltip',
  : INPUT_TYPE.select,
  : 'Transform',
  : {'value': 0},
  : {
   : [{'text': 'Local', 'value': 0}, {'text': 'Global', 'value': 1}]
  ,
  : 'Transform'},
 :
  'input_name': 'Position',
  : 'object_position_tooltip',
  : INPUT_TYPE.double_slider_edit,
  : 'Transform',
  : {'value': Vector2.ZERO},
  : {
   : True,
   : 0,
   : 100,
   : False,
   : True,
   : True,
   : 'px',
   : 0,
   : 1,
   : 1500,
   : True
  ,
  : 'Transform'},
 :
  'from_id': 'object_position',
  : 'Global Position',
  : 'object_global_position_tooltip',
  : {
   : True,
   : False
  },
 :
  'input_name': 'Position',
  : 'object_position_tooltip',
  : INPUT_TYPE.triple_slider_edit,
  : 'Transform',
  : {
   : True,
   : 0,
   : 10,
   : 0,
   : False,
   : True,
   : True,
   : 'm',
   : 1500,
   : True
  ,
  : 'Transform'},
 :
  'from_id': 'object_position_3d',
  : 'Global Position',
  : 'object_global_position_tooltip',
  : {
   : True,
   : False
  },
 :
  'input_name': 'Size',
  : 'object_size_tooltip',
  : INPUT_TYPE.double_slider_edit_with_ratio,
  : Vector3 (1.0, 1.0, 1.0),
  : {
   : True,
   : True,
   : 1,
   : True,

   : False,
   : True,
   : 'px',
   : 1,
   : 1505,
   : True
  ,
  : 'Transform',
  : 'Transform'},


 :
  'input_name': 'Scale',
  : 'object_scale_tooltip',
  : Vector3 (100, 100, 1.0),
  : {
   : True,
   : True,
   : 0,
   : 100,
   : True,

   : False,
   : 0,
   : '%',
   : 1504,
   : True
  ,
  : 'Transform',
  : 'Transform'},
 :
  'from_id': 'object_scale',
  : 'Global Scale',
  : 'object_global_scale_tooltip',
  : {
   : False,
   : True
  },
 :
  'input_name': 'Scale',
  : 'object_scale_tooltip',
  : INPUT_TYPE.triple_slider_edit_with_ratio,
  : [Vector3 (100, 100, 100), Vector3.ONE],
  : {
   : True,
   : True,
   : 0,
   : 100,
   : True,

   : False,
   : 0,
   : '%',
   : 1505,
   : True
  ,
  : 'Transform',
  : 'Transform'},
 :
  'from_id': 'object_scale_3d',
  : 'Global Scale',
  : 'object_global_scale_tooltip',
  : {
   : False,
   : True
  },

 :
  'input_name': 'Rotation',
  : 'object_rotation_tooltip',
  : 'Transform',
  : 0.0,
  : {
   : True,
   : Settings.animation_track_rotation_modulo.get_value (),
   : -360,
   : 360,
   : True,
   : True,
   : 0,
   : '°',
   : 1506,
   : True
  ,
  : 'Transform'},
 :
  'from_id': 'object_rotation',
  : 'Global Rotation',
  : 'object_global_rotation_tooltip',
  : {
   : False,
   : True
  },
 :
  'input_name': 'Rotation',
  : 'object_rotation_tooltip',
  : INPUT_TYPE.triple_slider_edit,
  : 'Transform',
  : Vector3.ZERO,
  : {
   : True,
   : Settings.animation_track_rotation_modulo_3d.get_value (),
   : -360,
   : 360,
   : True,
   : True,
   : 0,
   : '°',
   : 1506,
   : True
  ,
  : 'Transform'},

 :
  'from_id': 'object_rotation_3d',
  : 'Global Rotation',
  : 'object_global_rotation_tooltip',
  : {
   : True,
   : False
  },
 :
  'input_name': 'Custom Offset',
  : 'object_pivot_tooltip',
  : INPUT_TYPE.double_slider_edit,
  : {'value': Vector2.ZERO},
  : {
   : True,
   : True,
   : 0,
   : False,
   : 0,
   : False,
   : True,
   : True,
   : 'px',
   : 1999,
   : True
  ,
  : 'Transform',
  : 'Transform'},
 :
  'input_name': 'Offset',
  : 'object_pivot_tooltip',
  : INPUT_TYPE.double_slider_edit,
  : Settings.canvas_pivot,
  : {
   : True,
   : 0,

   : 0,
   : False,
   : True,
   : True,
   : False,
   : '%',
   : 1999,
   : True
  ,
  : 'Transform',
  : 'Transform'},
 :
  'input_name': 'Offset',
  : 'object_pivot_tooltip',
  : INPUT_TYPE.select,
  : Settings.canvas_pivot,
  : {
   : True,
   : True,
   : 1998,
   : 'pivot',
   : True
  ,
  : 'Transform',
  : 'Transform'},
 :
  'input_name': 'Skew',
  : 'object_skew_tooltip',
  : INPUT_TYPE.slider_edit,
  : 0,
  : {
   : True,
   : -89,
   : 89,
   : 0,
   : '°',
   : 2000,
   : True
  ,
  : 'Transform',
  : 'Transform'},
 :
  'from_id': 'object_skew',
  : 'Global Skew',
  : 'object_global_skew_tooltip',
  : {
   : False,
   : True
  },

 :
  'input_name': 'Top Left',
  : '',
  : INPUT_TYPE.double_slider_edit,
  : {
   : True,
   : 0,
   : 100,
   : 0,
   : '%'
  ,
  : 'Deform',
  : 'Deform'},
 :
  'input_name': 'Top Right',
  : '',
  : INPUT_TYPE.double_slider_edit,
  : {
   : True,
   : 0,
   : 100,
   : 0,
   : '%'
  ,
  : 'Deform',
  : 'Deform'},
 :
  'input_name': 'Bottom Left',
  : '',
  : INPUT_TYPE.double_slider_edit,
  : {
   : True,
   : 0,
   : 100,
   : 0,
   : '%'
  ,
  : 'Deform',
  : 'Deform'},
 :
  'input_name': 'Bottom Right',
  : '',
  : INPUT_TYPE.double_slider_edit,
  : {
   : True,
   : 0,
   : 100,
   : 0,
   : '%'
  ,
  : 'Deform',
  : 'Deform'},


 :
  'input_name': 'Target child',
  : 'bone_target_child_tooltip',
  : False,
  : {
   : 1
  ,
  : 'Bone'},

 :
  'input_name': 'Length',
  : 'bone_length_tooltip',
  : INPUT_TYPE.slider_edit,
  : {'value': 16},
  : {
   : True,
   : 0,
   : 1000,
   : False,
   : True,
   : 'px',
   : 1
  ,
  : 'Bone'
  ,

 :
  'input_name': 'Length',
  : 'bone_length_tooltip',
  : INPUT_TYPE.slider_edit,
  : 1,
  : {
   : True,
   : 0,
   : 1,
   : 0,
   : False,
   : True,
   : 'm',
   : 1
  ,
  : 'Bone'},

 :
  'input_name': 'Linked bone',
  : '',
  : INPUT_TYPE.line_edit,
  : '',
  : {
   : False,
   : True
  ,
  : 'Bone'},

 : {
  : 'Transform',
  : 'Constraint',
  : 'Constraint',
  : 'object_constraint_select_tooltip',
  : 1,
  : {
   : 1000,
   : True,

   : [{'text': 'None', 'value': 1}, {'text': 'Copy transform', 'value': 3}]
  
 ,
 : {
  : 'Transform',
  : 'Constraint',
  : 'Target',
  : 'object_constraint_copy_target_tooltip',
  : {
   : 1001,
   : False,
   : 'object_constraint_copy_target_alert',
   : False,
   : False,
   : ['pixel_over_node2d_manager', 'pixel_over_node3d_manager'],
  
 ,
 : {
  : 'Transform',
  : 'Constraint',
  : 'Position',
  : 'object_constraint_copy_position_tooltip',
  : True,
  : {
   : 1001,
   : True,
   : False
  
 ,
 : {
  : 'Transform',
  : 'Constraint',
  : 'Rotation',
  : 'object_constraint_copy_rotation_tooltip',
  : True,
  : {
   : 1001,
   : True,
   : False
  
 ,
 : {
  : 'Transform',
  : 'Constraint',
  : 'Scale',
  : 'object_constraint_copy_scale_tooltip',
  : True,
  : {
   : 1001,
   : True,
   : False
  
 ,

 : {
  : 'Transform',
  : 'Constraint',
  : 'Apply on rest',
  : 'object_constraint_apply_on_rest_tooltip',
  : True,
  : {
   : 1000,
   : False
  ,
 ,

 : {
  : 'Transform',
  : 'Constraint',
  : 'Skew',
  : 'object_constraint_copy_skew_tooltip',
  : True,
  : {
   : 1001,
   : True,
   : False
  
 ,
 : {
  : 'Transform',
  : 'Constraint',
  : 'Target',
  : 'bone_constraint_target_tooltip',
  : {
   : 1001,
   : 'bone2d',
   : False,
   : 'bone_constraint_target_alert',
   : False,
   : ['pixel_over_node2d_manager'],
  
 ,
 : {
  : 'Transform',
  : 'Constraint',
  : 'Pole target',
  : 'bone_constraint_pole_target_tooltip',
  : {
   : 1001,
   : 'bone2d',
   : False,
   : 'bone_constraint_target_alert',
   : False,
   : ['pixel_over_node2d_manager'],
  
 ,
 : {
  : 'Transform',
  : 'Constraint',
  : 'Target',
  : 'bone_constraint_target_tooltip',
  : {
   : 1001,
   : 'bone3d',
   : False,
   : 'bone_constraint_target_alert',
   : False,
   : ['pixel_over_node3d_manager'],
  
 ,
 : {
  : 'Transform',
  : 'Constraint',
  : 'Pole target',
  : 'bone_constraint_pole_target_tooltip',
  : {
   : 1001,
   : 'bone3d',
   : False,
   : 'bone_constraint_target_alert',
   : False,
   : ['pixel_over_node3d_manager'],
  
 ,
 : {
  : 'Transform',
  : 'Constraint',
  : 'Angle',
  : 'bone_constraint_angle_type_tooltip',
  : 1,
  : {
   : 1001,
   : True,
   : False,
   : [{'text': 'Free', 'value': 0}, {'text': 'separator'}, {'text': 'Positive', 'value': 1}, {'text': 'Negative', 'value': 2}]
  
 ,

 :
  'from_id': 'object_position',
  : 'bone_rest_position_tooltip',
  : 'Rest transform',
  : {
   : False,
   : 999
  },
 :
  'from_id': 'object_rotation',
  : 'bone_rest_rotation_tooltip',
  : 'Rest transform',
  : {
   : False,
   : 2000
  },
 :
  'from_id': 'object_scale',
  : 'bone_rest_scale_tooltip',
  : {
   : False,
   : 2001
  ,
  : 'Rest transform'},
 :
  'from_id': 'object_skew',
  : 'bone_rest_skew_tooltip',
  : {
   : False,
   : 2002
  ,
  : 'Rest transform'},

 :
  'from_id': 'object_position_3d',
  : 'bone_rest_position_tooltip',
  : 'Rest transform',
  : {
   : False,
   : 999
  },
 :
  'from_id': 'object_rotation_3d',
  : 'bone_rest_rotation_tooltip',
  : 'Rest transform',
  : {
   : False,
   : 2000
  },
 :
  'from_id': 'object_scale_3d',
  : 'bone_rest_scale_tooltip',
  : {
   : False,
   : 2001
  ,
  : 'Rest transform'},




 :
  'input_name': 'Mesh',
  : 'mesh_tooltip',
  : INPUT_TYPE.mesh,
  : {
   : 1,
   : True
  ,
  : 'Resource'},

 :
  'input_name': 'Materials',
  : 'mtls_tooltip',
  : INPUT_TYPE.mtls,
  : {
   : 1,
   : True,
   : True
  ,
  : '',
  : 'Materials'},

 :
  'input_name': 'Scene',
  : 'scene3d_tooltip',
  : INPUT_TYPE.scene3d,
  : {
   : 1,
   : True
  ,
  : 'Resource'},
 :
  'input_name': 'Animation',
  : 'scene3d_animation_tooltip',
  : INPUT_TYPE.select,
  : {
   : False,
   : 1,
   : True,
   : []
  ,
  : 'Resource'},
 :
  'input_name': 'Position',
  : 'scene3d_animation_tooltip',
  : INPUT_TYPE.slider_edit,
  : {
   : False,
   : 1,
   : 0,
   : 0,
   : 1,
   : True,
   : []
  ,
  : 'Resource'},
 :
  'input_name': 'Edit Bones',
  : 'scene3d_edit_bones_tooltip',
  : {
   : 1,
   : False
  ,
  : 'Resource'},

 :
  'input_name': 'Image',
  : 'image_tooltip',
  : INPUT_TYPE.image,
  : {
   : 1,
   : False,
   : True,
   : ['image_frames'],
  ,
  : 'Resource'},
 :
  'input_name': 'Normal map',
  : '',
  : {
   : 2,
   : True
  ,
  : 'Resource'},
 :
  'input_name': 'Normal scale',
  : '',
  : 1.0,
  : {
   : 2,
   : -10.0,
   : 10.0,
   : True,
   : True,
   : True
  ,
  : 'Resource'},
 : {
  : 'image',
  : 'Normal image',
  : 'normal_image_tooltip',
  : {
   : [{'icon': Global.img_icon, 'text': 'Generate from image', 'metadata': 'generate_from_image'}],
   : True,
   : ['normal_image_frames'],
  
 ,
 :
  'input_name': 'Flip',
  : 'image_flip_tooltip',
  : INPUT_TYPE.checkbox,
  : {
   : 2,
   : True,
   : 'Horizontally',
   : 'image_flip_h_tooltip'
  ,
  : 'Resource'},

 :
  'input_name': 'Flip',
  : 'image_flip_tooltip',
  : INPUT_TYPE.checkbox,
  : {
   : 3,
   : True,
   : 'Vertically',
   : False,
   : 'image_flip_v_tooltip'
  ,
  : 'Resource'},


 : {
  : 'db_material',
  : 'material_billboard',
  : 'Resource'
 ,
 : {
  : 'db_material',
  : 'material_lighting',
  : 'Resource',
  : -1,
  : {
   : 999},

 ,
 : {
  : 'Enabled',
  : '',
  : False,
  : 'Displacement',
  : {
   : 2},
 ,
 : {
  : 'Depth image',
  : '',
  : 'Displacement',
  : {
   : [{'icon': Global.img_icon, 'text': 'Generate from image', 'metadata': 'generate_from_image'}],
   : 0,
   : False},
 ,
 : {
  : 'Depth animated image',
  : '',
  : 'Displacement',
  : {
   : [{'icon': Global.aimg_icon, 'text': 'Generate from animated image', 'metadata': 'generate_from_animated_image'}],
   : 0,
   : False},
 ,
 : {
  : 'Scale',
  : '',
  : 'Displacement',
  : 100,
  : {
   : False,
   : True,
   : 0,
   : 1000,
   : True,
   : 0,
   : '%'
  ,
 ,
 : {
  : 'Offset',
  : '',
  : 'Displacement',
  : 0,
  : {
   : False,
   : True,
   : -100,
   : 100,
   : True,
   : True,
   : 0,
   : '%'
  ,
 ,
 : {
  : 'Back',
  : '',
  : False,
  : 'Displacement',
  : {
   : False,
   : [{'text': 'None', 'value': 0}, {'text': 'Same image', 'value': 1}, {'text': 'Different image', 'value': 2}]
    
 ,
 : {
  : 'material_vertex_displacement_scale',
  : 'Back scale'

 ,
 : {
  : 'material_vertex_displacement_offset',
  : 'Back offset'

 ,
 : {
  : 'Back image',
  : '',
  : 'Displacement',
  : {
   : True,
   : False},
 ,
 : {
  : 'Animated back image',
  : '',
  : 'Displacement',
  : {
   : True,
   : False},
 ,
 : {
  : 'Back depth image',
  : '',
  : 'Displacement',
  : {
   : True,
   : 0,
   : [{'icon': Global.img_icon, 'text': 'Generate from back image', 'metadata': 'generate_from_back_image'}],
   : False},
 ,
 : {
  : 'Animated back depth image',
  : '',
  : 'Displacement',
  : {
   : True,
   : 0,
   : [{'icon': Global.aimg_icon, 'text': 'Generate from animated back image', 'metadata': 'generate_from_animted_back_image'}],
   : False},
 ,
 : {
  : 'Back normal image',
  : '',
  : 'Displacement',
  : {
   : True,
   : [{'icon': Global.img_icon, 'text': 'Generate from back image', 'metadata': 'generate_from_back_image'}],
   : False},
 ,
 : {
  : 'Animated back normal image',
  : '',
  : 'Displacement',
  : {
   : True,
   : [{'icon': Global.aimg_icon, 'text': 'Generate from animated back image', 'metadata': 'generate_from_animted_back_image'}],
   : False},
 ,
 : {
  : 'Unshaded',
  : 'material_unshaded_tooltip',
  : True,
  : {
   : 3},
  : 'Resource'
 ,
 :
  'input_name': 'Animated Image',
  : 'image_frames_tooltip',
  : INPUT_TYPE.image_frames,
  : {
   : 0,
   : True,
   : ['image'],
  ,
  : 'Resource'},
 :
  'from_id': 'image_frames',
  : 'Animated Normal Image',
  : {
   : [{'icon': Global.aimg_icon, 'text': 'Generate from animated image', 'metadata': 'generate_from_animated_image'}],
   : True,
   : ['normal_image'],
  ,
  : 'normal_image_frames_tooltip'},
 :
 'input_name': 'Frame',
 : 'frames_tooltip',
 : INPUT_TYPE.slider_edit,
 : 'Resource',
 : {'value': 0},
 : {
  : True,
  : 1,
  : 1,
  : True,
  : 1,
  : '',
  : 0
 ,
 : ''},



 : {
  : 'Enable',
  : '',
  : False,
  : 'Mesh',
  : 'Deform'
 ,
 : {
  : 'Default points',
  : '',
  : [],
  : 'Mesh',
  : {
   : False
  ,
  : 'Deform'
 ,
 : {
  : 'Points',
  : '',
  : [],
  : 'Mesh',
  : {
   : True,
   : True,
   : False
  ,
  : 'Deform'
 ,
 : {
  : 'Points',
  : '',
  : [],
  : 'Mesh',
  : {
   : False
  ,
  : 'Deform'
 ,
 : {
  : 'Last selected',
  : '',
  : Vector2.ZERO,
  : 'Mesh',
  : {
   : False,
   : True,
   : 0,
   : 100,
   : 0,
   : 'px',
   : True,
   : True,
   : False,
   : True,
   : True,
   : True
  ,
  : 'Deform'
 ,
 : {
  : 'Bones',
  : '',
  : {},
  : 'Mesh',
  : {
   : False
  ,
  : 'Deform'
 ,
 : {
  : 'Bone',
  : '',
  : 0,
  : {
   : False,
   : False,
   : 0,
   : 100,
   : 0,
   : '%',
  
 ,
 :
  'input_name': 'Z Sort',
  : 'mesh2d_points_zsort_tooltip',
  : {
   : True,
   : [{'text': '+Y', 'value': 0}, {'text': '-Y', 'value': 1}, {'text': 'separator'}, {'text': '+X', 'value': 2}, {'text': '-X', 'value': 3}]
  ,
  : 'Mesh',
  : 'Deform',},
 : {
  : 'Light occluder',
  : '',
  : False,
  : 'Mesh',
  : 'Deform',
  : 'alert_mesh_mode_only',
 ,
 : {
  : 'Offset',
  : '',
  : 0,
  : 'Mesh',
  : 'Deform',
  : {
   : False,
   : -16,
   : 16,
   : True,
   : True,
   : False,
   : 1,
   : 'px',
  
 ,

 : {
  : 'Points',
  : '',
  : [],
  : 'Shape',
  : {
   : True,
   : True,
   : 1
  ,
  : 'Shape',
  : 'alert_mesh_mode',
 ,
 : {
  : 'bezier_points',
  : 'Line',
 ,
 : {
  : 'Position',
  : '',
  : Vector2.ZERO,
  : {
   : False,
   : 0,
   : 100,
   : 0,
   : 'px',
   : True,
   : True,
   : False,
   : True
  ,
 ,
 : {
  : 'Width',
  : '',
  : INPUT_TYPE.slider_edit,
  : 1.0,
  : 'Line',
  : {
   : True,
   : 1,
   : 100,
   : 0,
   : 'px',
   : True,
  ,
  : 'Shape'
 ,
 : {
  : 'Gradient',
  : '',
  : None,
  : 'Fill',
  : {
   : True,
   : False,
  ,
  : '',
 ,
 : {
  : 'Closed',
  : '',
  : INPUT_TYPE.checkbox,
  : {'value': False},
  : 'Line',
  : {
   : True,
  ,
  : 'Shape'
 ,
 : {
  : 'Width curve',
  : '',
  : None,
  : 'Line',
  : {
   : True,
   : 0.0,
   : 1.0,
  ,
  : 'Shape'
 ,
 : {
  : 'handle_in',
  : '',
  : Vector2.ZERO,
  : {
   : False,
   : True,
   : 0,
   : 100,
   : 0,
   : 'px',
   : True,
   : True,
   : False,
   : True,
   : True
  ,
 ,
 : {
  : 'Out',
  : '',
  : Vector2.ZERO,
  : {
   : False,
   : True,
   : 0,
   : 100,
   : 0,
   : 'px',
   : True,
   : True,
   : False,
   : True,
   : True
  ,
 ,

 : {
  : 'Repeat',
  : 'repeat_tooltip',
  : True,
  : {
   : True,
   : 1
  ,
  : 'ReSampling'
 ,
 :
  'input_name': 'Filter',
  : 'filter_tooltip',
  : INPUT_TYPE.checkbox,
  : {'value': True},
  : {
   : True,
   : 1,
   : 'Mipmaps',
   : 'mipmaps_tooltip',
   : False
  ,
  : 'ReSampling'},
 :
  'input_name': 'Filter',
  : 'filter_tooltip',
  : INPUT_TYPE.checkbox,
  : {'value': True},
  : {
   : True,
   : 'Linear',
   : 1
  ,
  : 'ReSampling'},
 :
  'input_name': 'Filter',
  : 'filter_tooltip',
  : INPUT_TYPE.checkbox,
  : {'value': True},
  : {
   : True,
   : 1,
   : 'Sharp Bilinear',
   : 'sharp_bilinear_tooltip',
   : False
  ,
  : 'ReSampling'},
 :
  'input_name': 'Pixel scaling',
  : 'pixel_scale_tooltip',
  : 0,
  : {
   : True,
   : 1,
   : 'pixel_scaling'
  ,
  : 'ReSampling'},

 :
  'input_name': 'Zoom',
  : 'camera_zoom_tooltip',
  : 1.0,
  : {
   : True,
   : 0.01,
   : 16.0,
   : 0,
   : True,
   : 1
  ,
  : 'Camera'},
 :
  'input_name': 'Pixel snap',
  : 'camera_pixel_snap_tooltip',
  : INPUT_TYPE.checkbox,
  : {'value': True},
  : {
   : True,
   : 'Pixel snap',
   : 2
  ,
  : 'Camera'},
 :
  'from_bdd': 'db_layer',
  : 'camera_projection',
  : 'Camera',
  : '',
  : {
   : 1
  },
 :
  'from_bdd': 'db_layer',
  : 'camera_fov',
  : 'Camera',
  : '',
  : {
   : 1
  },


 :
  'input_name': 'Visible',
  : 'object_visible_tooltip',
  : INPUT_TYPE.checkbox,
  : {'value': True},
  : {
   : True,
   : 3
  ,
  : 'Visibility',
  : ''},

 :
  'input_name': 'Opacity',
  : 'object_opacity_tooltip',
  : INPUT_TYPE.slider_edit,
  : {'value': 100},
  : {
   : True,
   : 0,
   : 100,
   : '%',
   : 0,
  ,
  : 'Visibility',
  : ''},

 : {
  : 'Blending mode',
  : '',
  : 0,
  : {
   : [
    'text': 'Normal', 'value': 0},
    'text': 'Multiply', 'value': 1},
    'text': 'Screen', 'value': 2},
    'text': 'Darken', 'value': 3},
    'text': 'Lighten', 'value': 4},
    'text': 'Difference', 'value': 5},
    'text': 'Exclusion', 'value': 6},
    'text': 'Overlay', 'value': 7},
    'text': 'Hard light', 'value': 8},
    'text': 'Soft light', 'value': 9},
    'text': 'Color dodge', 'value': 10},
    'text': 'Linear dodge', 'value': 11},
    'text': 'Burn', 'value': 12},
    'text': 'Linear burn', 'value': 13}
   ,
   : False
  ,
  : 'Visibility',
  : '',
  : ''
 ,
 :
  'input_name': 'Z Layer',
  : 'object_zlayer_tooltip',
  : INPUT_TYPE.slider_edit,
  : {'value': 0},
  : {
   : True,
   : RenderingServer.CANVAS_ITEM_Z_MIN,
   : RenderingServer.CANVAS_ITEM_Z_MAX,
   : '',
   : False,
   : 1,
  ,
  : 'Visibility',
  : ''},


 :
  'from_id': 'object_position_3d',
  : 'group_position_3d_tooltip',
  : 'Group Transform',
  : {
   : 0
  ,
  : ''},
 :
  'from_id': 'object_rotation_3d',
  : 'group_rotation_tooltip',
  : 'Group Transform',
  : {
   : 0
  ,
  : ''},
 :
  'from_id': 'object_scale_3d',
  : 'group_scale_tooltip',
  : 'Group Transform',
  : {
   : 0
  ,
  : ''},
 :
  'from_id': 'object_position',
  : 'group_position_tooltip',
  : 'Group Transform',
  : {
   : 0

  ,
  : ''},
 :
  'from_id': 'object_size',
  : '',
  : {
   : False,
   : 0
  ,
  : 'Group Transform',
  : ''},
 :
  'from_id': 'object_rotation',
  : 'group_rotation_tooltip',
  : 'Group Transform',
  : {
   : 0
  ,
  : ''},
 :
  'from_id': 'object_pivot',
  : 'group_pivot_tooltip',
  : {
   : False,
   : 0
  ,
  : 'Group Transform',
  : ''},
 :
  'from_id': 'object_pivot_preset',
  : 'group_pivot_tooltip',
  : 'Group Transform',
  : {
   : 0
  ,
  : ''},
 :
  'from_id': 'object_skew',
  : 'group_skew_tooltip',
  : {
   : 0
  ,
  : 'Group Transform',
  : ''},


 :
  'input_name': 'Enable',
  : 'fill_tooltip',
  : INPUT_TYPE.select,
  : 'Fill',
  : {'value': False},
  : {
   : True,
   : 2,
   : [{'text': 'None', 'value': 0}, {'text': 'Color', 'value': 1}, {'text': 'Gradient', 'value': 2}]
  ,
  : '',
  ,
 :
  'input_name': 'Interpolation',
  : '',
  : 'Fill',
  : 100,
  : {
   : True,
   : 2,
   : 0,
   : 100,
   : '%',
   : False
  ,
  : '',
  ,
 :
  'input_name': 'Color',
  : 'fill_color_tooltip',
  : INPUT_TYPE.color_picker,
  : 'Fill',
  : {'value': Color.WHITE},
  : {
   : True,
   : 2,
   : False
  ,
  : '',
  ,
 :
  'input_name': 'Type',
  : 'fill_gradient_type_tooltip',
  : INPUT_TYPE.select,
  : 'Gradient',
  : {'value': 0},
  : {
   : True,
   : 3,
   : [{'text': 'Linear', 'value': 0}, {'text': 'Radial', 'value': 1}, {'text': 'Conic', 'value': 2}],
   : True
  ,
  : '',
  ,
 :
  'input_name': 'Repeat',
  : '',
  : INPUT_TYPE.select,
  : 'Gradient',
  : {'value': 0},
  : {
   : True,
   : 3,
   : [{'text': 'No', 'value': 0}, {'text': 'Yes', 'value': 1}, {'text': 'Mirror', 'value': 2}],
   : True
  ,
  : '',
  ,
 :
  'input_name': 'Gradient',
  : 'fill_gradient_tooltip',
  : INPUT_TYPE.object,
  : 'Fill',
  : {
   : False,
   : 'gradient2d',
   : ['pixel_over_gradient2d_manager'],
   : 2,
   : False
  ,
  : '',
  ,
 :
  'input_name': 'Gradient',
  : 'fill_gradient_tooltip',
  : INPUT_TYPE.gradient,
  : 'Gradient',
  : [{'position': 0, 'col': Color.BLACK}, {'position': 1, 'col': Color.WHITE}],
  : {
   : True,
   : 2,
   : True
  ,
  : '',
  ,
 :
  'input_name': 'Length',
  : 'gradient2d_length_tooltip',
  : INPUT_TYPE.slider_edit,
  : {'value': 16},
  : {
   : True,
   : 0,
   : 1000,
   : False,
   : True,
   : 'px',
  ,
  : 'Gradient'},


 :
  'input_name': 'Size',
  : 'shape_size_tooltip',
  : INPUT_TYPE.double_slider_edit_with_ratio,
  : Vector3 (16.0, 16.0, 1.0),
  : {
   : True,
   : 1,
   : 16,
   : True,
   : False,
   : 'px',
   : 1,
   : 1
  ,
  : 'Shape',
  : 'alert_mesh_mode',
  : ''},

 :
  'input_name': 'Corner Radius',
  : 'shape_corner_radius_tooltip',
  : INPUT_TYPE.slider_edit,
  : 'Shape',
  : {'value': 0},
  : {
   : True,
   : 0,
   : 100,
   : 0,
   : '%',
   : 1
  ,
  : '',
  : 'alert_mesh_mode',
  ,
 :
  'input_name': 'Center Radius',
  : 'shape_center_radius_tooltip',
  : INPUT_TYPE.checkbox,
  : 'Shape',
  : {'value': False},
  : {
   : True,
   : 1
  ,
  : '',
  : 'alert_mesh_mode',
  ,



 :
  'input_name': 'Type',
  : 'shape_3d_type_tooltip',
  : INPUT_TYPE.select,
  : 'Shape 3D',
  : {'value': 0},
  : {
   : True,
   : [{'text': 'Cube', 'value': 0, 'icon': Global.cube_icon}, {'text': 'Sphere', 'value': 1, 'icon': Global.sphere_icon},

   'text': 'Cylinder', 'value': 2, 'icon': Global.cylinder_icon},
   'text': 'Prism', 'value': 3, 'icon': Global.prism_icon}],
   : 1
  ,
  : '',
  ,
 :
  'input_name': 'Top radius',
  : '',
  : {'value': 1.0},
  : {
   : 2
  ,
  : {
   : True,
   : 0.0,
   : 10.0,
   : True,
   : 'm',
   : 0,
   : 1
  ,
  : 'Shape 3D',
  : ''},
 :
  'input_name': 'Bottom radius',
  : '',
  : {'value': 1.0},
  : {
   : 2
  ,
  : {
   : True,
   : 0.0,
   : 10.0,
   : True,
   : 'm',
   : 0,
   : 1
  ,
  : 'Shape 3D',
  : ''},
 :
  'input_name': 'Height',
  : '',
  : {'value': 2},
  : {
   : 2
  ,
  : {
   : True,
   : 0,
   : 10,
   : 'm',
   : True,
   : 0,
   : 1
  ,
  : 'Shape 3D',
  : ''},
 :
  'input_name': 'Circles segments',
  : '',
  : {'value': 64},
  : {
   : 2
  ,
  : {
   : True,
   : 4,
   : 64,
   : True,
   : 1,
   : 1
  ,
  : 'Shape 3D',
  : ''},
 :
  'input_name': 'Radius',
  : '',
  : {'value': 1.0},
  : {
   : 1
  ,
  : {
   : True,
   : 0.0,
   : 10.0,
   : True,
   : 'm',
   : 0,
   : 1
  ,
  : 'Shape 3D',
  : ''},
 :
  'input_name': 'Height',
  : '',
  : {'value': 2.0},
  : {
   : 1
  ,
  : {
   : True,
   : 0.0,
   : 10.0,
   : True,
   : 'm',
   : 0,
   : 1
  ,
  : 'Shape 3D',
  : ''},
 :
  'input_name': 'Circle segments',
  : '',
  : {'value': 64},
  : {
   : 1
  ,
  : {
   : True,
   : 4,
   : 64,
   : True,
   : 1,
   : 1
  ,
  : 'Shape 3D',
  : ''},
 :
  'input_name': 'Subcircles segments',
  : '',
  : {'value': 32},
  : {
   : 1
  ,
  : {
   : True,
   : 1,
   : 64,
   : True,
   : 1,
   : 1
  ,
  : 'Shape 3D',
  : ''},
 :
  'input_name': 'Size',
  : '',
  : [Vector3.ONE * 2, Vector3.ONE],
  : {
   : 0
  ,
  : {

   : True,
   : True,
   : 0,
   : 2,
   : True,
   : 'm',
   : 0,
   : 1
  ,
  : 'Shape 3D',
  : ''},
 :
  'input_name': 'Slope position',
  : '',
  : 50,
  : {
   : 3
  ,
  : {

   : True,
   : True,
   : 0,
   : 100,
   : True,
   : True,
   : '%',
   : 1,
   : 1
  ,
  : 'Shape 3D',
  : ''
  ,
 :
  'from_id': 'cube_size',
  : {
   : 3
  ,
  ,


 : {
  : 'Width',
  : 1024,
  : {
   : False,
   : 1,
   : 16384,
   : 'px'
  
 ,

 : {
  : 'Position',
  : {
   : False,
   : 0,
   : 100,
   : '%'
  
 ,
 : {
  : 'Color',
  : {
   : False
  
 ,
 : {
  : 'Value',
  : {
   : False,
   : -1,
   : 1,
   : True,
   : True,
   : 0
  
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
  : 'Add',
  : 'add_anim_create_tooltip',
  : True,
  : {
   : False
  
 ,
 : {
  : 'Create new',
  : 'add_anim_new_tooltip',
  : True,
  : False,
  : {
   : False
  
 ,
 : {
  : 'Name',
  : 'add_anim_name_tooltip',
  : tr ('New Animation'),
  : False,
  : {
   : False
  
 ,
 : {
  : 'Update length',
  : 'add_anim_update_length_tooltip',
  : True,
  : False,
  : {
   : False
  
 ,
 : {
  : 'Update FPS',
  : 'add_anim_update_fps_tooltip',
  : True,
  : False,
  : {
   : False
  
 ,
 : {
  : Settings.aimage_add_anim_ask,
  : {
   : False,
   : 'dont_ask_again'
  
 ,
 : {
  : 'Move',
  : {
   : False,
   : False,
   : False,
   : [{'text': 'In', 'value': 0}, {'text': 'Above', 'value': -1}, {'text': 'Under', 'value': 1}]
  
 ,

 : {
  : {
   : False,
   : False,
   : False,
   : False,
   : 'same_next_tracks'
   
 ,
 : {
  : 'New Length',
  : {
   : False,
   : 0.01,
   : 1,
   : 0.01,
   : False,
   : True,
   : 's'
  
 ,
 : {
  : 'split_bones_count',
  : 2,
  : {
   : False,
   : 2,
   : 16,
   : 1,
   : False,
   : True
  
 ,
 : {
  : 'Target',
  : {
   : False,
   : PixelOverProjectUpdater.get_targetable_ver ()
  
 ,
 : {
  : 'Type',
  : {
   : False,
   : [{'text': 'Shape', 'value': 0}, {'text': 'Rectangle', 'value': 1}]
  
 ,
 : {
  : 'Grow/Shrink',
  : 2,
  : {
   : False,
   : -10,
   : 10,
   : 1,
   : True,
   : True
    
 ,
 : {
  : 'Merge under',
  : 2,
  : {
   : False,
   : 0,
   : 10,
   : 'px',
   : 1,
   : False,
   : True
    
 ,
 : {
  : 'Simplify',
  : 4,
  : {
   : False,
   : 0,
   : 20,
   : 0,
   : False,
   : True
    
 ,
 : {
  : 'Subdivision',
  : Vector3 (0, 0, 1),
  : {
   : False,
   : 0,
   : 10,
   : 1,
   : False,
   : True,
   : True,
    
 ,
 : {
  : 'Corner details',
  : 8,
  : {
   : False,
   : 1,
   : 10,
   : 1,
   : False,
   : True,
   : False,
    
 ,
 : {
  : 'Columns',
  : 'spritesheet_import_column_tooltip',
  : 'Split',
  : {
   : False,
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
   : False,
   : 1,
   : 10,
   : False,
   : True
  
 ,
 : {
  : 'Size',
  : 'spritesheet_import_size_tooltip',
  : 'Cells',
  : {
   : False,
   : 1,
   : 1000,
   : False,
   : 'px'
  
 ,
 : {
  : 'All cells',
  : 'spritesheet_import_all_tooltip',
  : 'Cells',
  : True,
  : {
   : False
  
 ,
 : {
  : 'Number',
  : 'spritesheet_import_number_tooltip',
  : 'Cells',
  : {
   : False,
   : 1,
   : 10,
   : 'suffix_cells'
  
 ,

