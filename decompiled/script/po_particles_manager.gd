class_name POParticlesManager

 po_manager
 po_animation: set = set_po_animation

 computed_pos: = 0.0
 particles: = []


 animated_opacity: = False
 animated_frame: = False
 animated_flip_h: = False
 animated_flip_v: = False
 animated_poly_points: = False
 animated_lifetime: = False
 animated_enabled: = False
 animated_amount: = False
 animated_emit: = False
 animated_base_seed: = False
 animated_emit_globally: = False
 animated_frame_enabled: = False
 animated_frame_loop: = False
 animated_frame_fps: = False

 animated_emission_shape: = False
 animated_emission_box_extents: = False
 animated_emission_sphere_radius: = False
 animated_emission_ring_radius: = False
 animated_emission_ring_inner_radius: = False
 animated_spread: = False
 animated_direction: = False
 animated_flatness: = False

 animated_velocity_linear: = False
 animated_velocity_orbit: = False
 animated_velocity_angular: = False

 animated_gravity: = False
 animated_acceleration_linear: = False
 animated_acceleration_radial: = False
 animated_acceleration_tangent: = False


 animated_off_angle_toward: = False
 animated_off_angle_axe: = False
 animated_off_angle: = False
 animated_off_skew: = False
 animated_off_scale: = False


 animated_modulate_type: = False
 animated_modulate_color: = False


 set_po_animation (new_po_animation):
 = new_po_animation
 = []

 _init (new_po_manager, new_po_animation = None):
 = new_po_manager
 = new_po_animation
 = []
 ()
 resync_is_animated ():
 ! po_animation:
  
 = po_manager.is_in_group ('pixel_over_visual2d_manager') and po_animation.is_track_modify_input (po_manager, po_manager.input_object_opacity)
 po_manager.is_in_group ('pixel_over_animated_sprite_manager') or po_manager.is_in_group ('pixel_over_animated_image3d_manager'):
  = po_animation.is_track_modify_input (po_manager, po_manager.input_frames)
 po_manager.is_in_group ('pixel_over_sprite_manager') or po_manager.is_in_group ('pixel_over_image3d_manager'):
  = po_animation.is_track_modify_input (po_manager, po_manager.input_image_flip_h)
  = po_animation.is_track_modify_input (po_manager, po_manager.input_image_flip_v)
 = po_manager.is_in_group ('pixel_over_visual2d_manager') and po_animation.is_track_modify_input (po_manager, po_manager.input_mesh2d_points)
 = po_animation.is_track_modify_input (po_manager, po_manager.input_effect_trail_time)
 = po_animation.is_track_modify_input (po_manager, po_manager.input_effect_trail)
 = po_animation.is_track_modify_input (po_manager, po_manager.input_effect_trail_quality)
 = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_emit)
 = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_seed)
 = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_emit_globally)

 = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_shape)
 = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_box_extents)
 = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_sphere_radius)
 = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_ring_radius)
 = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_ring_inner_radius)
 = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_spread)
 = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_direction)


 = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_velocity_linear)
 po_manager.is_in_group ('pixel_over_visual2d_manager'):
  = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_velocity_orbital)
 = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_velocity_angular)

 = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_gravity)
 = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_acceleration_linear)
 = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_acceleration_radial)
 = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_acceleration_tangential)


 po_manager.is_in_group ('pixel_over_visual3d_manager'):
  = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_off_rotation_axe)
 = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_off_rotate_toward)
 = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_off_rotation)
 po_manager.is_in_group ('pixel_over_visual2d_manager'):
  = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_off_skew)
 = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_off_scale)


 po_manager.is_in_group ('pixel_over_visual2d_manager'):
  = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_color_modulate)
  = po_animation.is_track_modify_input (po_manager, po_manager.input_particle_color_color)

 get_delta ():
 po_manager.input_particle_static.get_value ():
  1.0 / po_manager.input_particle_static_fps.get_value ()
 po_animation:
  po_animation.get_fps ()
 1.0 / 30.0

 get_next_emit (from_particle):
 freq: float = from_particle.lifetime.y / from_particle.amount
 is_equal_approx (freq, 0.0):
  get_delta ()
 freq

 compute (to_pos: float, force_recompute = False):
 pos: float = 0.0
 is_looping: bool = po_animation and po_animation.input_loop.get_value () and ! po_manager.input_particle_static.get_value ()
 force_recompute:
  ()
 is_looping:
  l = po_animation.input_length.get_value ()
  force_recompute or particles.is_empty () or fmod (computed_pos + 2 * po_animation.get_fps (), l) - 2 * po_animation.get_fps () > to_pos:
   = - po_manager.input_effect_trail_time.get_value ().y
   = []
 :
  force_recompute or particles.is_empty () or computed_pos > to_pos:
   = 0.0
   = []

 emit: bool = po_manager.input_particle_emit.get_value ()
 = computed_pos
 is_equal_approx (pos, to_pos) and ! particles.is_empty ():
  



 po_part: POParticle = POParticle.new ()
 bones_track: = []









 k in range (particles.size () - 1, -1, -1):
  curr_po_part = particles [k]
  curr_po_part.is_dead (to_pos):
   .remove_at (k)
   
  .compute (to_pos, get_delta (), False)
 ! particles.is_empty ():
  = particles [-1].duplicate ()
  freq = get_next_emit (po_part)
  = po_part.emit_time + freq
  is_looping and po_part.emit_time > to_pos:
   -= po_animation.input_length.get_value ()
 :

  .init (po_manager)
 pos <= to_pos or is_equal_approx (pos, to_pos):
  curr_pos: = fposmod (pos, po_animation.input_length.get_value ()) if is_looping else pos
  po_animation and ! po_manager.input_particle_static.get_value ():

   animated_lifetime:
    tmp = po_animation.get_track_value (po_manager, po_manager.input_effect_trail_time, -1, curr_pos)
    tmp != None:
     .lifetime = tmp


   animated_emit:
    tmp = po_animation.get_track_value (po_manager, po_manager.input_particle_emit, -1, curr_pos)
    tmp != None:
     = tmp
   animated_amount:
    tmp = po_animation.get_track_value (po_manager, po_manager.input_effect_trail_quality, -1, curr_pos)
    tmp != None:
     .amount = tmp

  freq = get_next_emit (po_part)

  .emit_time = pos
  .index = (po_part.index + 1) % po_part.amount
  is_looping:
   .loop_length = po_animation.input_length.get_value ()
  :
   .loop_length = 0.0
  ! emit or po_part.is_dead (to_pos):
   += freq
   

  tmp = po_animation.get_global_transform_at_pos (po_manager, curr_pos) if po_animation else po_manager.get_global_transform ()
  .emission_transform_original = tmp

  (po_part, curr_pos)







  .compute (to_pos, get_delta (), True)
  ! po_part.is_dead (to_pos):
   .push_back (po_part)
  = po_part.duplicate ()
  += freq

 = to_pos

 _timeleft_sort (p1, p2):
 p1.curr_lifetime - p1.emit_time > p2.curr_lifetime - p2.emit_time

 _update_from_animation (po_part, curr_pos):
 bones: = {}
 ! po_animation or po_manager.input_particle_static.get_value ():
  
 animated_opacity:
  .opacity = po_animation.get_track_value (po_manager, po_manager.input_object_opacity, -1, curr_pos)
 animated_flip_h:
  .flip_h = po_animation.get_track_value (po_manager, po_manager.input_image_flip_h, -1, curr_pos)
 animated_flip_v:
  .flip_v = po_animation.get_track_value (po_manager, po_manager.input_image_flip_v, -1, curr_pos)
 animated_frame:
  .frame = po_animation.get_track_value (po_manager, po_manager.input_frames, -1, curr_pos)
 animated_poly_points:
  .poly_points = po_manager.input_mesh2d_points._fix_new_value (po_animation.get_track_value (po_manager, po_manager.input_mesh2d_points, -1, curr_pos))
 animated_base_seed:
  .base_seed = po_animation.get_track_value (po_manager, po_manager.input_particle_seed, -1, curr_pos)
 animated_emit_globally:
  .emit_globally = po_animation.get_track_value (po_manager, po_manager.input_particle_emit_globally, -1, curr_pos)
 animated_emission_shape:
  .emission_shape = po_animation.get_track_value (po_manager, po_manager.input_particle_shape, -1, curr_pos)
 animated_emission_box_extents:
  .emission_box_extents = po_animation.get_track_value (po_manager, po_manager.input_particle_box_extents, -1, curr_pos)
 animated_emission_sphere_radius:
  .emission_sphere_radius = po_animation.get_track_value (po_manager, po_manager.input_particle_sphere_radius, -1, curr_pos)
 animated_emission_ring_radius:
  .emission_ring_radius = po_animation.get_track_value (po_manager, po_manager.input_particle_ring_radius, -1, curr_pos)
 animated_emission_ring_inner_radius:
  .emission_ring_inner_radius = po_animation.get_track_value (po_manager, po_manager.input_particle_ring_inner_radius, -1, curr_pos)
 animated_spread:
  .spread = po_animation.get_track_value (po_manager, po_manager.input_particle_spread, -1, curr_pos)
 animated_direction:
  .direction = Global.get_vector3 (po_animation.get_track_value (po_manager, po_manager.input_particle_direction, -1, curr_pos))



 animated_velocity_linear:
  .velocity_linear = po_animation.get_track_value (po_manager, po_manager.input_particle_velocity_linear, -1, curr_pos)
 animated_velocity_orbit:
  .velocity_orbit = po_animation.get_track_value (po_manager, po_manager.input_particle_velocity_orbital, -1, curr_pos)
 animated_velocity_angular:
  .velocity_angular = po_animation.get_track_value (po_manager, po_manager.input_particle_velocity_angular, -1, curr_pos)

 animated_gravity:
  .gravity = Global.get_vector3 (po_animation.get_track_value (po_manager, po_manager.input_particle_gravity, -1, curr_pos))
 animated_acceleration_linear:
  .acceleration_linear = po_animation.get_track_value (po_manager, po_manager.input_particle_acceleration_linear, -1, curr_pos)
 animated_acceleration_radial:
  .acceleration_radial = po_animation.get_track_value (po_manager, po_manager.input_particle_acceleration_radial, -1, curr_pos)
 animated_acceleration_tangent:
  .acceleration_tangent = po_animation.get_track_value (po_manager, po_manager.input_particle_acceleration_tangential, -1, curr_pos)

 animated_off_angle_axe:
  .off_angle_axe = po_animation.get_track_value (po_manager, po_manager.input_particle_off_rotation_axe, -1, curr_pos)
 animated_off_angle_toward:
  .off_angle_toward = po_animation.get_track_value (po_manager, po_manager.input_particle_off_rotate_toward, -1, curr_pos)
 animated_off_angle:
  .off_angle = po_animation.get_track_value (po_manager, po_manager.input_particle_off_rotation, -1, curr_pos)
 animated_off_skew:
  .off_skew = po_animation.get_track_value (po_manager, po_manager.input_particle_off_skew, -1, curr_pos)
 animated_off_scale:
  .off_scale = po_animation.get_track_value (po_manager, po_manager.input_particle_off_scale, -1, curr_pos) / 100

 animated_modulate_type:
  .modulate_type = po_animation.get_track_value (po_manager, po_manager.input_particle_color_modulate, -1, curr_pos)
 animated_modulate_color:
  .modulate_color = po_animation.get_track_value (po_manager, po_manager.input_particle_color_color, -1, curr_pos)