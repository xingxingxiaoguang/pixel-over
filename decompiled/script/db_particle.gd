class_name DbParticle

 inputs: Dictionary = {

 :
  'input_name': 'Enable',
  : 'particles_enabled_tooltip',
  : False,
  : {
   : True,
   : 1000
  ,
  : 'General',
  : 'Particles'},
 :
  'input_name': 'Emitting',
  : 'particles_emitting_tooltip',
  : True,
  : {
   : True,
   : 1000
  ,
  : 'General',
  : 'Particles'},
 :
  'input_name': 'Show emitter',
  : 'particles_show_emitter_tooltip',
  : False,
  : {
   : True,
   : 1000
  ,
  : 'General',
  : 'Particles'},
 :
  'input_name': 'Duration',
  : 'particles_duration_tooltip',
  : 1,
  : {
   : True,
   : 0.0,
   : 10.0,
   : True,
   : 0,
   : 's',
   : 1000,
   : 'Min',
   : 'Max',
   : True
  ,
  : 'General',
  : 'Particles'},
 :
  'input_name': 'Amount',
  : 'particles_amount_tooltip',
  : 10,
  : {
   : True,
   : 1.0,
   : 100.0,
   : True,
   : 1,
   : 1000
  ,
  : 'General',
  : 'Particles'},

 :
  'input_name': 'Emitting',
  : 'particles_emitting_tooltip',
  : True,
  : {
   : True,
   : 1000
  ,
  : 'General',
  : ''},
 :
  'input_name': 'Amount',
  : '',
  : 8,
  : {
   : True,
   : 1000,
   : 1,
   : 10,
   : True,
   : 1,
  ,
  : 'General',
  : ''},
 :
  'input_name': 'Random seed',
  : 'particles_seed_tooltip',
  : 0,
  : {
   : True,
   : 1000,
   : 0,
   : 100,
   : True,
   : 1,
  ,
  : 'General',
  : 'Particles'},
 :
  'input_name': 'Emit Globally',
  : 'particles_emit_globally_tooltip',
  : True,
  : {
   : True,
   : 1000
  ,
  : 'Emission',
  : 'Particles'},
 :
  'input_name': 'Emit Above',
  : 'particle_emit_above_tooltip',
  : True,
  : {
   : True,
   : 1000
  ,
  : 'Emission',
  : 'Particles'},
 :
  'input_name': 'Enabled',
  : 'particles_static_tooltip',
  : False,
  : {
   : True,
   : 1000
  ,
  : 'Static mode',
  : 'Particles'},
 :
  
   : 'Frequency',
   : 'particles_static_frequency_tooltip',
   : 30,
   : {
    : True,
    : 1000,
    : True,
    : 1,
    : 200,
    : 'FPS'
   ,
   : 'Static mode',
   : 'Particles'
  ,
 :
  'input_name': 'Static time',
  : 'particles_static_time_tooltip',
  : 0.0,
  : {
   : True,
   : 1000,
   : 0,
   : 1.0,
   : True,
   : 's',
   : 0,
  ,
  : 'Static mode',
  : 'Particles'},
 :
  'input_name': 'Current time',
  : '',
  : 0.0,
  : {
   : True,
   : 1000,
   : 0,
   : 1.0,
   : True,
   : 's',
   : 0,
  ,
  : 'Time',
  : 'Particles'},
 :
  'input_name': 'Lifetime',
  : '',
  : 1.0,
  : {
   : 1000,
   : True,
   : 0,
   : 1.0,
   : True,
   : 's',
   : 0,
  ,
  : 'Time',
  : 'Particles'},
 :
  'input_name': 'Preprocess',
  : '',
  : 1.0,
  : {
   : 1000,
   : True,
   : 0,
   : 1.0,
   : True,
   : 's',
   : 0,
  ,
  : 'Time',
  : 'Particles'},
 :
  'input_name': 'Shape',
  : 'particles_emission_shape_tooltip',
  : 0,
  : {
   : 1000,
   : True,
   : [{'text': 'Point', 'value': 0},
   'text': 'Box', 'value': 1},
   'text': 'Sphere', 'value': 2},
   'text': 'Ring', 'value': 3}]
  ,
  : 'Emission',
  : 'Particles'},
 :
  'input_name': 'Box extents',
  : 'particles_emission_box_extents_tooltip',
  : 16,
  : {
   : False,
   : 1000,
   : True,
   : 0,
   : 100,
   : True,
   : 'px',
   : 0,
   : True
  ,
  : 'Emission',
  : 'Particles'},
 :
  
   : 'particle_box_extents',
   : 1,
   : {
    : 'm',
   
  ,
 :
  'from_id': 'particle_box_extents',
  : 'particles_emission_sphere_radius_tooltip',
  : 'Radius'},
 :
  'from_id': 'particle_sphere_radius',
  : 1,
   : {
    : 'm',
   ,
  : 'Radius'},
 :
  'from_id': 'particle_sphere_radius',
  : 'particles_emission_ring_radius_tooltip'},
 :
  'from_id': 'particle_ring_radius',
  : 'Inner radius',
  : 'particles_emission_ring_inner_radius_tooltip'},
 :
  'from_id': 'particle_sphere_radius3d'},
 :
  'from_id': 'particle_ring_radius3d',
  : 'Inner radius'},
 :
  'input_name': 'Direction',
  : 'particles_direction_tooltip',
  : Vector2 (1, 0),
  : {
   : 1000,
   : True,
   : -1,
   : 1,
   : True,
   : True,
   : '',
   : 0,
  ,
  : 'Emission',
  : 'Particles'},
 :
  'input_name': 'Spread',
  : 'particles_spread_tooltip',
  : 0,
  : {
   : 1000,
   : True,
   : 0,
   : 180,
   : True,
   : True,
   : '°',
   : 0,
  ,
  : 'Emission',
  : 'Particles'},
 :
  'input_name': 'Linear',
  : 'particles_velocity_linear_tooltip',
  : 0,
  : {
   : 1000,
   : True,
   : -100,
   : 100,
   : True,
   : True,
   : 'px/s',
   : 0,
   : 'Min',
   : 'Max',
   : True
  ,
  : 'Velocity',
  : 'Particles'},
 :
  
   : 'particle_velocity_linear',
   : {
    : 'm/s',
   
  ,
 :
  
   : 'particle_velocity_linear',
   : 'particles_velocity_orbital_tooltip',
   : 'Orbital',
   : {

    : -360,
    : 360,
    : True,
    : True,
    : '°/s',
   
  ,
 :
  'input_name': 'Orbital curve',
  : 'particles_curve_tooltip',
  : {
   : True,
   : 1000,
   : 100,
   : True,
   : False,

  ,
  : 'Velocity',
  : 'Particles'},
 :
  
   : 'particle_velocity_orbital',
   : 'particles_velocity_angular_tooltip',
   : 'Angular'
  ,
 :
  'from_id': 'particle_velocity_orbital_curve',
  : 'Angular curve'},
 :
  'input_name': 'Gravity',
  : 'particles_gravity_tooltip',
  : Vector2 (0, 98),
  : {
   : 1000,
   : True,
   : 0,
   : 100,
   : True,
   : True,
   : 'px/s²',
   : 0
  ,
  : 'Acceleration',
  : 'Particles'},
 :
  
   : 'particle_gravity',
   : Vector3 (0, -9.8, 0),
   : {
    : -10,
    : 0,
    : 'm/s²',
   
  ,
 :
  'from_id': 'particle_velocity_linear',
  : 'particles_acceleration_linear_tooltip',
  : 'Acceleration'},
 :
  'from_id': 'particle_velocity_linear3d',
  : 'Acceleration'},
 :
  'from_id': 'particle_velocity_orbital_curve',
  : 'Linear curve',
  : 'Acceleration'},
 :
  'from_id': 'particle_acceleration_linear',
  : 'particles_acceleration_radial_tooltip',
  : 'Radial'},
 :
  'from_id': 'particle_acceleration_linear3d',
  : 'Radial'},
 :
  'from_id': 'particle_acceleration_linear_curve',
  : 'Radial curve'},
 :
  'from_id': 'particle_acceleration_linear',
  : 'particles_acceleration_tangential_tooltip',
  : 'Tangential'},
 :
  'from_id': 'particle_acceleration_linear3d',
  : 'Tangential'},
 :
  'from_id': 'particle_acceleration_linear_curve',
  : 'Tangential curve'},

 :
  'from_id': 'particle_acceleration_linear',
  : 'particles_off_rotation_tooltip',
  : 'Rotation offset',
  : 'Transform offset',
  : {
   : -360,
   : 360,
   : True,
   : True,
   : '°'
  ,},
 :
  'tooltip': 'particle_off_rotation_axe_tooltip',
  : 'Rotation axis',
  : 'Transform offset',
  : 'Particles',
  : 1,
  : {
   : True,
   : 1000,
   : [{'text': 'X', 'value': 0},
     'text': 'Y', 'value': 1},
     'text': 'Z', 'value': 2}
     
     ,
  ,
 :
  'tooltip': 'particle_off_rotate_toward_tooltip',
  : 'Rotate toward',
  : 'Transform offset',
  : 'Particles',
  : 0,
  : {
   : True,
   : 1000,
   : [{'text': 'Disabled', 'value': 0},
     'text': 'X', 'value': 1},
     'text': 'Y', 'value': 2}
     
     ,
  ,
 : {
  : 'particle_off_rotate_toward',
  : {
   : [{'text': 'Disabled', 'value': 0},
     'text': 'X', 'value': 1},
     'text': 'Y', 'value': 2},
     'text': 'Z', 'value': 3}
     

  
 ,
 :
  'from_id': 'particle_acceleration_linear_curve',
  : 'Rotation curve',
  : 'Transform offset'
  ,
 :
  'from_id': 'particle_off_rotation',
  : 'Skew offset',
  : 'particles_off_skew_tooltip',
  : {
   : -89,
   : 89,
   : False,
   : False,
  ,},
 :
  'from_id': 'particle_off_rotation_curve',
  : 'Skew curve'
  ,
 :
  'from_id': 'particle_acceleration_linear',
  : 'Scale offset',
  : 'Transform offset',
  : 'particles_off_scale_tooltip',
  : 0,
  : {
   : True,
   : '%'
  ,},
 :
  'from_id': 'particle_off_rotation_curve',
  : 'Scale curve'
  ,
 :
  
   : 'Animated',
   : 'particles_frames_enabled_tooltip',
   : True,
   : {
    : True,
    : 10000
   ,
   : 'Frames',
   : 'Particles'
  ,
 :
  
   : 'Frequency',
   : 'particles_frames_fps_tooltip',
   : 30,
   : {
    : True,
    : 10000,
    : True,
    : 1,
    : 200,
    : 'FPS'
   ,
   : 'Frames',
   : 'Particles'
  ,
 :
  
   : 'particle_frames_enabled',
   : 'particles_frames_loop_tooltip',
   : 'Loop',

  ,
 :
  
   : 'Modulate',
   : 'particles_color_modulate_tooltip',
   : 0,
   : {
    : True,

    : 10000,
    : [{'text': 'None', 'value': 0},
     'text': 'Color', 'value': 1},
     'text': 'Random color', 'value': 2}
     
     ,
   : 'Color',
   : 'Particles'
  ,
 :
  
   : 'Color',
   : 'particles_color_color_tooltip',
   : Color.WHITE,
   : {
    : True,
    : False,
    : 10000
   ,
   : 'Color',
   : 'Particles'
  ,
 :
  
   : 'Random color',
   : 'particles_color_random_tooltip',
   : None,
   : {
    : True,
    : False,
    : False,
    : 10000
   ,
   : 'Color',
   : 'Particles'
  ,
 :
  
   : 'Color curve',
   : 'particles_curve_tooltip',
   : None,
   : {
    : True,
    : False,
    : False,
    : 10000
   ,
   : 'Color',
   : 'Particles'
  ,
