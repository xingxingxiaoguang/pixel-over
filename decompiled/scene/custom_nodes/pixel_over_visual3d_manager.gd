extends PixelOverNode3DManager

 PixelOverVisual3DManager


 db = DbParticle.new ()
 input_effect_trail: = InputBoolData.new ('effect_trail', db)
 input_particle_emit: = InputBoolData.new ('particle_emit', db)
 input_particle_show_emitter: = InputBoolData.new ('particle_show_emitter', db)
 input_effect_trail_time: = InputVec2Data.new ('effect_trail_time', db)
 input_effect_trail_quality: = InputNumberData.new ('effect_trail_quality', db)
 input_particle_seed: = InputNumberData.new ('particle_seed', db)

 input_particle_static: = InputBoolData.new ('particle_static', db)
 input_particle_static_time: = InputNumberData.new ('particle_static_time', db)
 input_particle_static_fps: = InputNumberData.new ('particle_static_fps', db)

 input_particle_shape: = InputSelectData.new ('particle_shape', db)
 input_particle_box_extents: = InputVec3Data.new ('particle_box_extents3d', db)
 input_particle_sphere_radius: = InputNumberData.new ('particle_sphere_radius3d', db)
 input_particle_ring_radius: = InputNumberData.new ('particle_ring_radius3d', db)
 input_particle_ring_inner_radius: = InputNumberData.new ('particle_ring_inner_radius3d', db)
 input_particle_direction: = InputVec3Data.new ('particle_direction', db)
 input_particle_spread: = InputNumberData.new ('particle_spread', db)
 input_particle_emit_globally: = InputBoolData.new ('particle_emit_globally', db)

 input_particle_velocity_linear: = InputVec2Data.new ('particle_velocity_linear3d', db)
 input_particle_velocity_angular: = InputVec2Data.new ('particle_velocity_angular', db)
 input_particle_velocity_angular_curve: = InputCurve2dData.new ('particle_velocity_angular_curve', db)



 input_particle_gravity: = InputVec3Data.new ('particle_gravity3d', db)
 input_particle_acceleration_linear: = InputVec2Data.new ('particle_acceleration_linear3d', db)
 input_particle_acceleration_linear_curve: = InputCurve2dData.new ('particle_acceleration_linear_curve', db)
 input_particle_acceleration_radial: = InputVec2Data.new ('particle_acceleration_radial3d', db)
 input_particle_acceleration_radial_curve: = InputCurve2dData.new ('particle_acceleration_radial_curve', db)
 input_particle_acceleration_tangential: = InputVec2Data.new ('particle_acceleration_tangential3d', db)
 input_particle_acceleration_tangential_curve: = InputCurve2dData.new ('particle_acceleration_tangential_curve', db)

 input_particle_off_rotate_toward: = InputSelectData.new ('particle_off_rotate_toward3d', db)
 input_particle_off_rotation_axe: = InputSelectData.new ('particle_off_rotation_axe', db)
 input_particle_off_rotation: = InputVec2Data.new ('particle_off_rotation', db)
 input_particle_off_rotation_curve: = InputCurve2dData.new ('particle_off_rotation_curve', db)

 input_particle_off_scale: = InputVec2Data.new ('particle_off_scale', db)
 input_particle_off_scale_curve: = InputCurve2dData.new ('particle_off_scale_curve', db)


 particles_manager: POParticlesManager
 need_compute_particles: Callable = Callable ()

 get_material () -> Material:
 ! get_mesh () is PrimitiveMesh:
  None
 get_mesh ().material

 get_normal_material () -> Material:
 ! get_normal_mesh () is PrimitiveMesh:
  None
 get_normal_mesh ().material

 get_materials () -> Array:
 [get_material (), get_normal_material ()]

 get_normal_texture () -> Texture2D:
 mat = get_normal_material ()
 ! mat is ShaderMaterial:
  None
 mat.get_shader_parameter ('texture_normal')

 get_texture () -> Texture2D:
 mat = get_material ()
 mat is StandardMaterial3D:
  mat.albedo_texture
 mat is ShaderMaterial:
  mat.get_shader_parameter ('texture_albedo')
 None

 get_mesh () -> Mesh:
 ! is_instance_valid (po_node):
  None
 po_node.get_mesh ()

 get_normal_mesh () -> Mesh:
 ! is_instance_valid (po_node):
  None
 po_node.get_normal_mesh ()

 get_meshes () -> Array:
 [get_mesh (), get_normal_mesh ()]

 get_all_multimeshes () -> Array:
 ! po_node:
  []
 [po_node.meshes]



 set_trail ():
 ! is_instance_valid (po_node):
  
 ! input_effect_trail.get_value ():
  = None
 ! particles_manager:
  ([])
  .trail_values = []
 :
  (particles_manager.particles)
  .trail_values = particles_manager.particles
 ()


 _set_trail (trail_values: Array):
 ! po_node:
  
 trail = po_node.meshes
 trail_normal = po_node.meshes_normal
 ! trail or ! trail_normal:
  

 .multimesh.instance_count = _get_particle_count (trail_values)
 .multimesh.visible_instance_count = trail.multimesh.instance_count
 .multimesh.instance_count = trail.multimesh.instance_count
 .multimesh.visible_instance_count = trail.multimesh.instance_count
 m in get_all_multimeshes ():
  i in m.multimesh.instance_count:
   .multimesh.set_instance_transform (i, Transform3D.IDENTITY)
 t = trail.global_transform.affine_inverse ()
 k in trail_values.size ():
  po_part = trail_values [k]

  ! po_part.transform:
   
  lt = po_part.transform
  po_part.emit_globally:
   = t * lt
  (trail_values, k, lt)

 _get_particle_count (trail_values: Array):
 count = trail_values.size ()
 input_particle_show_emitter.get_value () or ! input_effect_trail.get_value ():
  += 1
 count

 _set_curr_particle (trail_values, k, lt):
 m in get_all_multimeshes ():
  .multimesh.set_instance_transform (k, lt)
  trail_values.size () < m.multimesh.get_instance_count ():
   .multimesh.set_instance_transform (m.multimesh.get_instance_count () - 1, Transform3D.IDENTITY)

 _update_po_node_visibility_layer (bit: int, activated: bool):
 ! is_instance_valid (po_node):
  
 m in get_all_multimeshes ():
  m is MultiMeshInstance3D:
   .set_layer_mask_value (bit + 1, activated)

 _init ():
 ()
 

 _before_ready ():
 = 'visual3d'

 _ready ():
 ._ready ()
 ('pixel_over_visual3d_manager')

 _get_visibility_settings_input_value ():
 get_project_node ():
  get_project_node ().po_project_settings_manager.input_show_visual3d.get_value ()
 True

 create_transform_tool (main_node: Node, selected: = False) -> TransformTool:
 = super.create_transform_tool (main_node, selected)
 transform_tooltip:
  .default_modulate = 0.0
  .show_guizmo_unselected = False
 transform_tooltip

 init_inputs ():
 .init_inputs ()
 k in inputs:
  'particle' in k.title.to_lower ():
   method: String = 'set_' + k.id
   ! has_method (method):
    .value_changed.connect (_resync_particles.bind (k))




 _resync_particles (_v = None, input = None, recompute: = True):
 input and input.is_editing and ! input == input_particle_static_time:
  
 ! particles_manager:
  = POParticlesManager.new (self)
 enabled = input_effect_trail.get_value ()
 input_particle_static.get_value () and enabled:
  = _compute.bind (input_particle_static_time.get_value (), recompute)
 :
  ! particles_manager or ! particles_manager.po_animation:
   ()


 _compute (to_pos, recompute):
 ! particles_manager:
  
 .compute (to_pos, recompute)
 ()

 set_particle_static_time (_value):
 (None, input_particle_static_time, False)

 set_particle_shape (value):
 .visible = value == 1
 .visible = value == 2
 .visible = value == 3
 .visible = value == 3
 ()







 _update_aabb ():
 ! po_node:
  
 .aabb = po_node.get_mesh ().get_aabb () if po_node.get_mesh () else AABB (Vector3.ZERO, Vector3.ZERO)

 _process (delta: float) -> void:
 need_compute_particles.is_valid ():
  .call ()
  = Callable ()
 (delta)

 _updated_animation (animation):
 ! animation:
  particles_manager:
   .po_animation = None
  ()