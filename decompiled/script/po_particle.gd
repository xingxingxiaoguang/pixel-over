class_name POParticle



 emit_time: = 0.0: set = set_emit_time
 emission_transform_original: set = set_emission_transform_original
 emission_transform: Transform3D
 transform: Transform3D
 frame: = 0
 frame_count: = 0
 frame_texture

 emitting: = True
 lifetime: = Vector2.ONE: set = set_lifetime
 amount: = 8
 base_seed: = 0

 emit_globally: = True
 opacity: = 100.0
 flip_h: = False
 flip_v: = False
 poly_points: = []
 bones: = {}

 frame_enabled: = False
 frame_loop: = True
 frame_fps: = 30

 emission_shape: = 0
 emission_box_extents: = Vector3.ZERO
 emission_sphere_radius: = 0.0
 emission_ring_radius: = 0.0
 emission_ring_inner_radius: = 0.0
 spread: = 0.0
 direction: Vector3
 flatness: = 0.0

 velocity_linear: = Vector2.ZERO
 velocity_orbit: = Vector2.ZERO
 velocity_orbit_curve: PointsInterpolator
 velocity_angular: = Vector2.ZERO
 velocity_angular_curve: PointsInterpolator

 gravity: = Vector3.ZERO
 acceleration_linear: = Vector2.ZERO
 acceleration_linear_curve: PointsInterpolator

 acceleration_radial: = Vector2.ZERO
 acceleration_radial_curve: PointsInterpolator

 acceleration_tangent: = Vector2.ZERO
 acceleration_tangent_curve: PointsInterpolator


 off_angle_toward: = 0
 off_angle_axe: = 1
 off_angle: = Vector2.ZERO
 off_angle_curve: PointsInterpolator

 off_skew: = Vector2.ZERO
 off_skew_curve: PointsInterpolator

 off_scale: = Vector2.ONE
 off_scale_curve: PointsInterpolator



 modulate_type: = 0
 modulate_color: = Color.WHITE
 modulate_random_color: ColorsInterpolator
 modulate_color_curve: ColorsInterpolator



 index: = 0
 loop_length: = 0.0
 curr_time: = 0.0
 curr_velocity
 curr_frame: int = 0
 curr_modulate: = Color.WHITE
 curr_lifetime: = 1.0
 fps: = 30.0
 for_2d: = False

 init (po_manager):
 (po_manager.input_effect_trail_time.get_value ())
 = po_manager.input_particle_static_fps.get_value ()
 po_manager.is_in_group ('pixel_over_animated_sprite_manager') or po_manager.is_in_group ('pixel_over_animated_image3d_manager'):
  = po_manager.input_frames.get_value () - 1
  = po_manager.input_frames.max_value - 1
  = po_manager.input_particle_frames_enabled.get_value ()
  = po_manager.input_particle_frames_fps.get_value ()
  = po_manager.input_particle_frames_loop.get_value ()
 = po_manager.input_object_opacity.get_value () if po_manager.is_in_group ('pixel_over_visual2d_manager') else 100.0
 = po_manager.input_image_flip_h.get_value () if po_manager.is_in_group ('pixel_over_sprite_manager') else False
 = po_manager.input_image_flip_v.get_value () if po_manager.is_in_group ('pixel_over_sprite_manager') else False
 = po_manager.input_mesh2d_points.get_value () if po_manager.is_in_group ('pixel_over_visual2d_manager') else []

 = po_manager.input_particle_emit_globally.get_value () and ! po_manager.input_particle_static.get_value ()
 = Global.get_vector3 (po_manager.input_particle_direction.get_value ())
 = po_manager.input_particle_shape.get_value ()
 = Global.get_vector3 (po_manager.input_particle_box_extents.get_value ())
 = po_manager.input_particle_sphere_radius.get_value ()
 = po_manager.input_particle_ring_radius.get_value ()
 = po_manager.input_particle_ring_inner_radius.get_value ()
 = po_manager.input_particle_spread.get_value ()
 = po_manager.input_particle_seed.get_value ()
 = po_manager.input_effect_trail_quality.get_value ()

 = po_manager.input_particle_velocity_linear.get_value ()
 = po_manager.input_particle_velocity_angular.get_value ()
 = po_manager.input_particle_velocity_angular_curve.get_value ()

 = Vector3 (po_manager.input_particle_gravity.get_value ().x, po_manager.input_particle_gravity.get_value ().y, 0)

 = po_manager.input_particle_acceleration_linear.get_value ()
 = po_manager.input_particle_acceleration_linear_curve.get_value ()

 = po_manager.input_particle_acceleration_radial.get_value ()
 = po_manager.input_particle_acceleration_radial_curve.get_value ()

 = po_manager.input_particle_acceleration_tangential.get_value ()
 = po_manager.input_particle_acceleration_tangential_curve.get_value ()


 = po_manager.input_particle_off_rotate_toward.get_value ()
 po_manager.is_in_group ('pixel_over_visual3d_manager'):
  = po_manager.input_particle_off_rotation_axe.get_value ()
 = po_manager.input_particle_off_rotation.get_value ()
 = po_manager.input_particle_off_rotation_curve.get_value ()

 po_manager.is_in_group ('pixel_over_visual2d_manager'):
  = po_manager.input_particle_velocity_orbital.get_value ()
  = po_manager.input_particle_velocity_orbital_curve.get_value ()


  = po_manager.input_particle_off_skew.get_value ()
  = po_manager.input_particle_off_skew_curve.get_value ()
  = True
 = po_manager.input_particle_off_scale.get_value () / 100
 = po_manager.input_particle_off_scale_curve.get_value ()


 po_manager.is_in_group ('pixel_over_visual2d_manager'):
  = po_manager.input_particle_color_modulate.get_value ()
  = po_manager.input_particle_color_color.get_value ()
  = po_manager.input_particle_color_random_color.get_value ()
  = po_manager.input_particle_color_curve.get_value ()

 get_flip () -> Vector2:
 Vector2 (-1 if flip_h else 1, -1 if flip_v else 1)

 set_emission_transform_original (value: Variant):
 = value
 emission_transform_original == None:
  for_2d:
   = Transform2D ()
  :
   = Transform3D ()
 emission_transform_original is Transform2D:
  x = emission_transform_original.x
  y = emission_transform_original.y
  o = emission_transform_original.origin
  = Transform3D (Vector3 (x.x, x.y, 0), Vector3 (y.x, y.y, 0), Vector3.ZERO, Vector3 (o.x, o.y, 0))
 emission_transform_original is Transform3D:
  = Transform3D (emission_transform_original)

 set_lifetime (value):
 value is Vector2:
  = value
 value is float:
  = Vector2.ONE * value
 = lifetime.y


 set_emit_time (value):
 = value
 = value

 duplicate ():
 new_po_part = get_script ().new ()
 k in get_property_list ():
  .set (k.name, get (k.name))

















 new_po_part






























 is_dead (to_time: = curr_time):
 loop_length > 0.0:

  = _fix_looping_value (curr_time, to_time, loop_length)
  to_time > emit_time + curr_lifetime


 to_time > emit_time + curr_lifetime


 compute (to_pos: float, delta: float = 1.0 / fps, restart: = True):
 is_dead (to_pos):
  


 d: = delta
 restart:
  ()
  (0)
 loop_length > 0.0:
  = _fix_looping_value (curr_time, to_pos, loop_length)
 old_curr_time: = curr_time

 = delta * (int (curr_time / delta) + 1)
 = curr_time - old_curr_time



 pos: = curr_time
 pos < to_pos or is_equal_approx (pos, to_pos):
  = pos
  (d)
  pos + delta > to_pos and ! is_equal_approx (pos + delta, to_pos):
   = to_pos - pos
  :
   = delta
  is_equal_approx (d, 0.0) or d < 0.0:
   
  += d
 = to_pos


 _get_base_rotation ():
 emission_transform_original is Transform2D:
  ! emit_globally:
   0.0
  emission_transform_original.get_rotation ()
 emission_transform_original is Transform3D:
  ! emit_globally:
   Vector3.ZERO
  emission_transform_original.basis.get_rotation_quaternion ().get_euler ()


 _get_base_skew ():
 emission_transform_original is Transform2D:
  ! emit_globally:
   0.0
  emission_transform_original.get_skew ()

 _get_base_scale ():
 emission_transform_original is Transform2D:
  ! emit_globally:
   Vector2.ONE
  emission_transform_original.get_scale ()
 emission_transform_original is Transform3D:
  ! emit_globally:
   Vector3.ONE
  emission_transform_original.basis.get_scale ()

 _compute (delta):

 time_percent = (curr_time - emit_time) / curr_lifetime if curr_lifetime > 0 else 0
 alt_seed: RandomNumberGenerator = RandomNumberGenerator.new ();
 .seed = hash (index + 1 + base_seed);
 pos = transform.origin;

 force: = gravity

 curr_velocity.length () > 0.0:
  += curr_velocity.normalized () * _curve_value (acceleration_linear_curve, time_percent) * lerp (acceleration_linear.x, acceleration_linear.y, _rand_from_seed (alt_seed))


 org = emission_transform.origin;
 diff = pos - org;
 diff.length () > 0.0:
  += diff.normalized () * _curve_value (acceleration_radial_curve, time_percent) * lerp (acceleration_radial.x, acceleration_radial.y, _rand_from_seed (alt_seed))

 diffxy = Vector2 (diff.x, diff.y)
 for_2d:
  diffxy.length () > 0.0:
   tmp = (diffxy * Vector2 (-1.0, 1.0)).normalized ()
   += Vector3 (tmp.x, tmp.y, 0.0) * _curve_value (acceleration_tangent_curve, time_percent) * lerp (acceleration_tangent.x, acceleration_tangent.y, _rand_from_seed (alt_seed))

 :
  cross_diff = diff.normalized ().cross (gravity.normalized ())
  cross_diff.length () > 0.0:
   += cross_diff.normalized () * _curve_value (acceleration_tangent_curve, time_percent) * lerp (acceleration_tangent.x, acceleration_tangent.y, _rand_from_seed (alt_seed))

 += force * delta
 for_2d:

  orbit_amount: float = _curve_value (velocity_orbit_curve, time_percent) * lerp (velocity_orbit.x, velocity_orbit.y, _rand_from_seed (alt_seed))
  orbit_amount != 0.0:
   ang: float = deg_to_rad (orbit_amount * delta)
   rot_mat = Transform2D (Vector2 (cos (ang), - sin (ang)), Vector2 (sin (ang), cos (ang)), Vector2.ZERO)
   .origin.x -= diff.x
   .origin.y -= diff.y
   tmp = rot_mat * diffxy
   .origin.x += tmp.x
   .origin.y += tmp.y

 angle = _get_base_rotation ()
 scale = _get_base_scale ()
 skew = _get_base_skew ()
 curr_off_angle: float = deg_to_rad (lerp (off_angle.x, off_angle.y, _rand_from_seed (alt_seed)))
 angle_curve: float = _curve_value (off_angle_curve, time_percent)

 scale_curve: float = _curve_value (off_scale_curve, time_percent)
 curr_off_scale: float = lerp (off_scale.x, off_scale.y, _rand_from_seed (alt_seed))
 for_2d:
  = angle_curve * (angle + curr_off_angle)

  += (curr_time - emit_time) * _curve_value (velocity_angular_curve, time_percent) * deg_to_rad (lerp (velocity_angular.x, velocity_angular.y, _rand_from_seed (alt_seed)))
  = _curve_value (off_skew_curve, time_percent) * (skew + deg_to_rad (lerp (off_skew.x, off_skew.y, _rand_from_seed (alt_seed))))
  = (scale + Vector2.ONE * curr_off_scale) * scale_curve
 :
  tmp: = 0.0
  off_angle_axe:
   :
    = angle.x
   :
    = angle.y
   :
    = angle.z
  = angle_curve * (tmp + curr_off_angle)

  += (curr_time - emit_time) * _curve_value (velocity_angular_curve, time_percent) * deg_to_rad (lerp (velocity_angular.x, velocity_angular.y, _rand_from_seed (alt_seed)))
  off_angle_axe:
   :
    .x = tmp
   :
    .y = tmp
   :
    .z = tmp
  = (scale + Vector3.ONE * curr_off_scale) * scale_curve

 .x = max (1e-06, scale.x)
 .y = max (1e-06, scale.y)
 ! for_2d:
  .z = max (1e-06, scale.z)





 basis = transform.basis
 for_2d:
  = - angle
  = - skew
  .x = scale.x * Vector3 (cos (angle), - sin (angle), 0.0)
  .y = scale.y * Vector3 (sin (angle + skew), cos (angle + skew), 0.0)
  .z = Vector3 (0, 0, 1)
  off_angle_toward != 0:
   tmp: Vector3
   curr_velocity.length () > 0:
    = curr_velocity.normalized ()
   :
    = (basis.x if off_angle_toward == 1 else basis.y).normalized ()
   tmp2 = tmp.cross (basis.z).normalized ()
   off_angle_toward:
    :
     .y = scale.y * tmp2
     .x = scale.x * tmp
    :
     .x = scale.x * tmp2
     .y = scale.y * tmp
 :
  = PixelOverGeometry3D.set_basis_scale (basis, scale)
  = PixelOverGeometry3D.set_basis_rotation_euler (basis, angle)
 .basis = basis
 .origin += curr_velocity * delta
 = frame
 frame_enabled and frame_count > 0:
  = frame + int ((curr_time - emit_time) * frame_fps)
  frame_loop:
   = curr_frame % frame_count
  :
   = min (curr_frame, frame_count - 1)
 modulate_type != 0:
  curve_value = _color_curve_value (modulate_color_curve, time_percent)
  = modulate_color if modulate_type == 1 else _color_curve_value (modulate_random_color, time_percent)
  *= curve_value
 :
  = Color.WHITE

 _color_curve_value (po_curve, time_percent) -> Color:
 ! po_curve:
  Color.WHITE
 po_curve.sample (time_percent)

 _curve_value (po_curve, time_percent) -> float:
 ! po_curve:
  1.0
 po_curve.sample (time_percent)

 _restart_computation ():
 = Transform3D.IDENTITY
 restart_seed: RandomNumberGenerator = RandomNumberGenerator.new ()
 .seed = hash (index + 301184 + base_seed);


 spread_rad = deg_to_rad (spread)
 angle1_rad = _rand_from_seed_m1_p1 (restart_seed) * spread_rad
 spread_direction = Vector3.RIGHT
 for_2d:
  += atan2 (direction.y, direction.x) if direction.x != 0.0 else sign (direction.y) * (PI / 2.0);
  = Vector3 (cos (angle1_rad), sin (angle1_rad), 0.0);


 :
  angle2_rad = _rand_from_seed_m1_p1 (restart_seed) * spread_rad * (1.0 - flatness)
  direction_xz = Vector3 (sin (angle1_rad), 0.0, cos (angle1_rad))
  direction_yz = Vector3 (0.0, sin (angle2_rad), cos (angle2_rad))
  .z = direction_yz.z / max (0.0001, sqrt (abs (direction_yz.z)))
  = Vector3 (direction_xz.x * direction_yz.z, direction_yz.y, direction_xz.z * direction_yz.z)
  direction_nrm = Vector3 (0.0, 0.0, 1.0)
  direction.length () > 0.0:
   = (direction).normalized ()
  binormal = Vector3 (0.0, 1.0, 0.0).cross (direction_nrm)
  ((binormal).length () < 0.0001):
   = Vector3 (0.0, 0.0, 1.0);
  = binormal.normalized ()
  normal = binormal.cross (direction_nrm)
  = binormal * spread_direction.x + normal * spread_direction.y + direction_nrm * spread_direction.z
 = spread_direction * lerp (velocity_linear.x, velocity_linear.y, _rand_from_seed (restart_seed))




 (emission_shape == 1):
  .origin = Vector3 (_rand_from_seed_m1_p1 (restart_seed), _rand_from_seed_m1_p1 (restart_seed), _rand_from_seed_m1_p1 (restart_seed)) * emission_box_extents
 emission_shape == 2:
  s = _rand_from_seed_m1_p1 (restart_seed)
  t = _rand_from_seed (restart_seed) * 2.0 * PI;
  radius = emission_sphere_radius * sqrt (1.0 - s * s);
  .origin = Vector3 (radius * cos (t), radius * sin (t), emission_sphere_radius * s);
 emission_shape == 3:
  ring_spawn_angle = _rand_from_seed (restart_seed) * 2.0 * PI
  ring_random_radius = _rand_from_seed (restart_seed) * (emission_ring_radius - emission_ring_inner_radius) + emission_ring_inner_radius
  axis = Vector3.BACK
  ortho_axis = Vector3.ZERO
  (axis == Vector3.BACK):
   = axis.cross (Vector3 (0.0, 1.0, 0.0))
  :
   = axis.cross (Vector3 (1.0, 0.0, 0.0))

  = ortho_axis.normalized ()
  s = sin (ring_spawn_angle)
  c = cos (ring_spawn_angle)
  oc = 1.0 - c;
  = Basis (
   (c + axis.x * axis.x * oc, axis.x * axis.y * oc - axis.z * s, axis.x * axis.z * oc + axis.y * s),
   (axis.x * axis.y * oc + s * axis.z, c + axis.y * axis.y * oc, axis.y * axis.z * oc - axis.x * s),
   (axis.z * axis.x * oc - axis.y * s, axis.z * axis.y * oc + axis.x * s, c + axis.z * axis.z * oc)
   * ortho_axis;
  = ortho_axis.normalized ()
  ring_height = 1.0
  .origin = ortho_axis * ring_random_radius + (_rand_from_seed (restart_seed) * ring_height - ring_height / 2.0) * axis;
 emit_globally:
  = emission_transform * transform
 = lerp (lifetime.x, lifetime.y, _rand_from_seed (restart_seed))

 _rand_from_seed (rng: RandomNumberGenerator) -> float:
 rng.randf ()

 _rand_from_seed_m1_p1 (rng: RandomNumberGenerator) -> float:
 _rand_from_seed (rng) * 2.0 - 1.0

 _fix_looping_value (fixed_value, new_value, modulo):





 new_value < fixed_value and ! is_equal_approx (fixed_value, new_value):
  += modulo
 new_value