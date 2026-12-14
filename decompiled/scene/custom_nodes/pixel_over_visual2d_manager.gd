extends PixelOverNode2DManager

 PixelOverVisual2DManager






 input_object_pivot: = InputVec2Data.new ('object_pivot')
 input_object_pivot_preset: = InputSelectData.new ('object_pivot_preset')
 input_object_pivot_percent: = InputVec2Data.new ('object_pivot_percent')
 input_object_size: = InputVec2Data.new ('object_size')









 input_object_opacity: = InputNumberData.new ('object_opacity')
 input_object_zlayer: = InputNumberData.new ('object_zlayer')
 input_fill: = InputSelectData.new ('fill')
 input_fill_color: = InputColorData.new ('fill_color')
 input_fill_gradient: = InputObjectData.new ('fill_gradient2d')

















 input_filter: = InputBoolData.new ('filter')
 input_mipmaps: = InputBoolData.new ('mipmaps')
 input_sharp_bilinear: = InputBoolData.new ('sharp_bilinear')
 input_pixel_scale: = InputSelectData.new ('pixel_scale')

 input_mesh2d: = InputBoolData.new ('mesh2d')
 input_mesh2d_default_points: = InputVec2ArrayData.new ('mesh2d_default_points')
 input_mesh2d_points: = InputVec2ArrayData.new ('mesh2d_points')
 input_mesh2d_clusters: = InputArrayData.new ('mesh2d_clusters')
 input_mesh2d_bones: = InputBonesWeightData.new ('mesh2d_bones')
 mesh2d_points_zsort: = InputSelectData.new ('mesh2d_points_zsort')
 mesh2d_light_occluder: = InputBoolData.new ('mesh2d_light_occluder')
 mesh2d_light_occluder_offset: = InputNumberData.new ('mesh2d_light_occluder_offset')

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
 input_particle_box_extents: = InputVec2Data.new ('particle_box_extents', db)
 input_particle_sphere_radius: = InputNumberData.new ('particle_sphere_radius', db)
 input_particle_ring_radius: = InputNumberData.new ('particle_ring_radius', db)
 input_particle_ring_inner_radius: = InputNumberData.new ('particle_ring_inner_radius', db)
 input_particle_direction: = InputVec2Data.new ('particle_direction', db)
 input_particle_spread: = InputNumberData.new ('particle_spread', db)
 input_particle_emit_globally: = InputBoolData.new ('particle_emit_globally', db)
 input_particle_emit_above: = InputBoolData.new ('particle_emit_above', db)

 input_particle_velocity_linear: = InputVec2Data.new ('particle_velocity_linear', db)
 input_particle_velocity_angular: = InputVec2Data.new ('particle_velocity_angular', db)
 input_particle_velocity_angular_curve: = InputCurve2dData.new ('particle_velocity_angular_curve', db)
 input_particle_velocity_orbital: = InputVec2Data.new ('particle_velocity_orbital', db)
 input_particle_velocity_orbital_curve: = InputCurve2dData.new ('particle_velocity_orbital_curve', db)

 input_particle_gravity: = InputVec2Data.new ('particle_gravity', db)
 input_particle_acceleration_linear: = InputVec2Data.new ('particle_acceleration_linear', db)
 input_particle_acceleration_linear_curve: = InputCurve2dData.new ('particle_acceleration_linear_curve', db)
 input_particle_acceleration_radial: = InputVec2Data.new ('particle_acceleration_radial', db)
 input_particle_acceleration_radial_curve: = InputCurve2dData.new ('particle_acceleration_radial_curve', db)
 input_particle_acceleration_tangential: = InputVec2Data.new ('particle_acceleration_tangential', db)
 input_particle_acceleration_tangential_curve: = InputCurve2dData.new ('particle_acceleration_tangential_curve', db)

 input_particle_off_rotate_toward: = InputSelectData.new ('particle_off_rotate_toward', db)
 input_particle_off_rotation: = InputVec2Data.new ('particle_off_rotation', db)
 input_particle_off_rotation_curve: = InputCurve2dData.new ('particle_off_rotation_curve', db)

 input_particle_off_skew: = InputVec2Data.new ('particle_off_skew', db)
 input_particle_off_skew_curve: = InputCurve2dData.new ('particle_off_skew_curve', db)

 input_particle_off_scale: = InputVec2Data.new ('particle_off_scale', db)
 input_particle_off_scale_curve: = InputCurve2dData.new ('particle_off_scale_curve', db)

 input_particle_color_modulate: = InputSelectData.new ('particle_color_modulate', db)
 input_particle_color_color: = InputColorData.new ('particle_color_color', db)
 input_particle_color_random_color: = InputGradientData.new ('particle_color_random_color', db)
 input_particle_color_curve: = InputGradientData.new ('particle_color_curve', db)
 polygon: Polygon2D
 polygon_mode: = -1
 polygon_astar: AStar2D = AStar2D.new ()
 bones_graph: Dictionary [Variant, BoneGraph] = {}
 need_triangulate_polygon: = False
 sprite: CanvasItem
 light_occluders: Array [LightOccluder2D]

 current_particle: POParticle
 particles_manager: POParticlesManager
 need_compute_particles: Callable = Callable ()
 need_to_reapply_particles_after_load: = False

 BoneGraph:
 base_influence_radius: float = 1.0
 tip_influence_radius: float = 1.0
 heat_dists: = {}
 dists: = {}

 BoneDist:
 bone: PixelOverBone2DManager
 dist: float
 heat_dist: float
 is_tip: bool



 set_blending_mode (value: int):
 .visible = True
 _get_sub_layer_po_node ():
  (value)
 sprite:
  .material.set_shader_parameter ('blending_mode', value)
  ()


 set_mipmaps (_value: bool):
 ()

 set_filter (_value: bool):
 ()

 set_pixel_scale (_new_value: int):
 ()

 _calc_flags ():
 filters: = Global.po_image.compute_filter (input_filter, input_mipmaps)
 texture_filter: CanvasItem.TextureFilter = filters.canvas_texture_filter
 po_node:
  k in inputs:
   k is InputResImgData or k is InputResImgFramesData:
    .flags = texture_filter
  .texture_filter = texture_filter
  ()



 _triangulate_polygon () -> void:
 .clear ()

 ! is_instance_valid (polygon):
  
 default_points = input_mesh2d_default_points.get_value ()

 default_points.size () < 3:

  

 .polygons = []


 clusters = input_mesh2d_clusters.get_value ()
 idx = 0
 cluster in clusters:
  ! cluster is int:
   
  vedge_points: = []
  edge_points: = []
  i in cluster:
   default_points.size () > idx + i:
    .push_back (default_points [idx + i])
    .push_back (i)
  vinside_points: = []
  inside_points: = []
  cluster_size = get_mesh2d_clusters_size ()
  i in range (min (cluster_size, default_points.size ()), default_points.size ()):
   point = default_points [i]
   Geometry2D.is_point_in_polygon (point, vedge_points):
    .push_back (point)
    .push_back (i)
  v_all_points = vedge_points + vinside_points
  points = Global.po_geometry.triangulate_delaunay (v_all_points, edge_points)


  tris: = []
  point in range (0, points.size (), 3):
   triangle: = []
   points.size () > point + 2:
    i in 3:
     uv_idx = points [point + i]
     v_all_points.size () > uv_idx:
      = default_points.rfind (v_all_points [uv_idx])




      uv_idx != -1:
       .push_back (uv_idx)
   triangle.size () == 3:
    .push_back (triangle)


  .sort_custom (func (a, b):
   ca: Vector2 = (default_points [a [0]] + default_points [a [1]] + default_points [a [2]]) / 3.0
   cb: Vector2 = (default_points [b [0]] + default_points [b [1]] + default_points [b [2]]) / 3.0
   mesh2d_points_zsort.get_value ():
    :
     ca.y < cb.y
    :
     ca.y > cb.y
    :
     ca.x < cb.x
    :
     ca.x > cb.x
  


  triangle in tris:
   .polygons.push_back (triangle)
   i in triangle.size ():
    uv_idx = triangle [i]
    ! polygon_astar.has_point (uv_idx):
     .add_point (uv_idx, default_points [uv_idx])
   i in triangle.size ():
    a = triangle [i]
    b = triangle [(i + 1) % triangle.size ()]
    ! polygon_astar.are_points_connected (a, b):
     .connect_points (a, b)
  += cluster

 _build_bones_graph ():
 ! is_instance_valid (polygon):
  
 .clear ()
 bones_obj: Array = mesh2d_get_sorted_bones ()
 idx: int in polygon.uv.size ():
  curr_point_pos = get_mesh2d_global_point (idx)
  best_tip_bone: PixelOverBone2DManager
  best_base_bone: PixelOverBone2DManager
  best_tip_distance: float = INF
  best_base_distance: float = INF
  best_tip_heat_distance: float = INF
  best_base_heat_distance: float = INF
  bones_dist: Array [BoneDist] = []
  bone: PixelOverBone2DManager in bones_obj:
   ! bones_graph.has (bone):
    [bone] = BoneGraph.new ()
   base_pos: Vector2 = bone.get_global_rest_position ()
   tip_pos: Vector2 = bone.get_tip_global_rest_position ()

   heat_tip_dist = _get_astar_distance (tip_pos, idx)
   heat_base_dist = _get_astar_distance (base_pos, idx)

   heat_tip_dist < 0 and heat_base_dist < 0:
    .erase (bone)
    

   heat_dist: float = min (
    if heat_tip_dist >= 0 else INF,
    if heat_base_dist >= 0 else INF
   
   [bone].heat_dists [idx] = heat_dist


   dist: float = _capsule_distance_to_bone (curr_point_pos, base_pos, tip_pos)
   base_dist: float = curr_point_pos.distance_to (base_pos)
   tip_dist: float = curr_point_pos.distance_to (tip_pos)
   is_tip: = base_dist > tip_dist

   [bone].dists [idx] = dist

   bone_dist: = BoneDist.new ()
   .bone = bone
   .dist = dist
   .heat_dist = heat_tip_dist
   .is_tip = True
   .push_back (bone_dist)
   = BoneDist.new ()
   .bone = bone
   .dist = dist
   .heat_dist = heat_base_dist
   .is_tip = False
   .push_back (bone_dist)








   heat_tip_dist < best_tip_heat_distance:
    = dist
    = heat_tip_dist
    = bone
   heat_base_dist < best_base_heat_distance:
    = dist
    = heat_base_dist
    = bone




















  best_base_bone != best_tip_bone:
   best_bone = best_tip_bone if best_tip_distance < best_base_distance else best_base_bone
   best_distance: = best_tip_distance if best_tip_distance < best_base_distance else best_base_distance
   is_tip: = best_tip_distance < best_base_distance
   best_bone:
    best_radius = bones_graph [best_bone].tip_influence_radius if is_tip else bones_graph [best_bone].base_influence_radius
    best_distance > best_radius:
     is_tip:
      [best_bone].tip_influence_radius = best_distance
     :
      [best_bone].base_influence_radius = best_distance
  :











   best_base_bone:
    best_radius = bones_graph [best_base_bone].base_influence_radius
    best_base_distance > best_radius:
     [best_base_bone].base_influence_radius = best_base_distance
   best_tip_bone:
    best_radius = bones_graph [best_tip_bone].tip_influence_radius
    best_tip_distance > best_radius:
     [best_tip_bone].tip_influence_radius = best_tip_distance

 _get_astar_distance (start_pos: Vector2, target_idx: int) -> float:
 ! is_instance_valid (polygon):
  INF

 closest_index: = polygon_astar.get_closest_point (polygon.to_local (start_pos))

 closest_index == -1:
  INF

 total_distance: = 0.0

 closest_index == target_idx:
  0.0

 path: = polygon_astar.get_point_path (closest_index, target_idx)

 path.size () < 2:
  polygon.to_local (start_pos).distance_to (polygon.uv [target_idx]) * 1000000

 i in range (path.size () - 1):







  += path [i].distance_to (path [i + 1])
 total_distance

 set_point_weight (idx: int, weights: Array):
 v = input_mesh2d_bones.get_duplicated_value ()
 k in v:
  [k] = v [k].duplicate ()
 bones = v.keys ()
 k in weights.size ():
  bones.size () > k and v.has (bones [k]) and v [bones [k]].size () > idx:
   [bones [k]] [idx] = weights [k]
 .request_set_value (v)

 mesh2d_reset_bones_weight ():
 v: = {}
 keys = mesh2d_get_sorted_bones ()
 w: = []
 k in input_mesh2d_default_points.get_value ():
  .push_back (0)
 k in keys:
  [k] = w
 .request_set_value (v)

 mesh2d_get_sorted_bones () -> Array:
 bones: Array = input_mesh2d_bones.get_value ().keys ()

 bones

 _mesh2d_sort_bones (b1, b2):
 b1.get_index_in_skeleton () < b2.get_index_in_skeleton ()

 mesh2d_is_bone_valid (po_bone2d: PixelOverBone2DManager):
 ! is_instance_valid (po_node) or ! po_node.is_inside_tree ():
  False
 po_bone2d.is_deleted ():
  False
 ! is_instance_valid (po_bone2d.po_node) or ! po_bone2d.po_node.is_inside_tree ():
  False
 po_bone2d.get_index_in_skeleton () == -1:
  False
 po_node.get_bone_count () <= po_bone2d.get_index_in_skeleton ():
  False
 po_node.get_bone (po_bone2d.get_index_in_skeleton ()) == po_bone2d.po_node

 mesh2d_has_bone (po_bone2d: PixelOverBone2DManager):
 po_bone2d in mesh2d_get_sorted_bones ()

 mesh2d_get_valid_bone_count ():
 po_node:
  po_node.get_bone_count ()
 0

 mesh2d_get_bone_color (po_bone2d: PixelOverBone2DManager):
 ! mesh2d_is_bone_valid (po_bone2d):
  Global.get_bone_color (mesh2d_get_valid_bone_count () + mesh2d_get_sorted_bones ().rfind (po_bone2d), mesh2d_get_valid_bone_count () + input_mesh2d_bones.get_value ().size ())
 Global.get_bone_color (po_bone2d.get_index_in_skeleton (), mesh2d_get_valid_bone_count ())




 get_image () -> Image:
 text: Texture2D = get_texture ()
 text:
  text.get_image ()
 None



 render_to_image () -> Image:
 ! is_instance_valid (sprite):
  None
 box: Vector2 = get_max_size ()
 img_size: Vector2i = Vector2i (box.ceil ())
 img_size.x < 1 or img_size.y < 1:
  None

 offset: Vector2 = box * input_object_pivot_percent.get_value ()
 vp: = SubViewport.new ()
 .size = img_size
 .transparent_bg = True
 .disable_3d = True
 .render_target_update_mode = SubViewport.UPDATE_ONCE
 visual: Node = sprite.duplicate ()
 .position = offset
 .add_child (visual)
 (vp)
 RenderingServer.frame_post_draw
 img: Image = None
 vp.get_texture ():
  = vp.get_texture ().get_image ()
 .queue_free ()
 img and img.detect_alpha () == Image.ALPHA_BLEND:
  .po_image.fix_transparent_viewport (img)
 img

 get_texture () -> Texture2D:
 polygon and polygon.visible and polygon.texture:
  polygon.texture
 sprite is Sprite2D and is_instance_valid (sprite):
  sprite.texture
 None

 _init ():
 ()
 

 _ready ():
 ._ready ()
 .visible = True
 .set_default_value (Settings.canvas_pivot.get_value ())
 ('pixel_over_visual2d_manager')
 .connect ('request_to_set_value', Callable (self, '_mesh2d_default_points_request_set_value'))
 .metadata_updated.connect (func (): input_object_scale.set_lock (input_object_size.lock))
 .metadata_updated.connect (func (): input_object_global_scale.set_lock (input_object_size.lock))
 .metadata_updated.connect (func (): input_object_size.set_lock (input_object_scale.lock))
 .metadata_updated.connect (func (): input_object_size.set_lock (input_object_global_scale.lock))
 .metadata_updated.connect (func (): input_object_pivot_percent.set_lock (input_object_pivot.lock))
 .metadata_updated.connect (func (): input_object_pivot.set_lock (input_object_pivot_percent.lock))
 .metadata_updated.connect (func (): input_object_pivot.set_lock (input_object_pivot_preset.lock))
 .metadata_updated.connect (func (): input_object_pivot_preset.set_lock (input_object_pivot.lock))

 init ():
 .init ()
 new_size = get_max_size ()
 .set_max_value (new_size)
 .set_default (new_size)
 .resync ()








 get_inv_pivot_percent () -> Vector2:
 tmp: Vector2 = input_object_pivot_percent.get_value ()
 tmp.x == 0:
  .x = 1
 tmp.y == 0:
  .y = 1
 Vector2.ONE / tmp

 set_fill (new_value: int):
 is_instance_valid (sprite):
  .material.set_shader_parameter ('fill', new_value)
  .visible = new_value == 1
  .visible = new_value == 2





  ()

 set_fill_color (new_value: Color):
 is_instance_valid (sprite):
  .material.set_shader_parameter ('fill_color', new_value)
  ()

 set_fill_gradient2d (new_value):
 is_instance_valid (sprite):
  new_value is PixelOverGradient2DManager:
   ()
  :
   .material.set_shader_parameter ('gradient_texture', None)


 _update_gradient ():
 po_node and is_instance_valid (sprite) and input_fill_gradient.value is PixelOverGradient2DManager and input_fill_gradient.value.input_gradient2d_length.value:

  .material.set_shader_parameter ('gradient_texture', input_fill_gradient.value.input_fill_gradient.get_texture ())
  .material.set_shader_parameter ('gradient_type', input_fill_gradient.value.input_fill_gradient_type.value)
  .material.set_shader_parameter ('gradient_repeat', input_fill_gradient.value.input_fill_gradient_repeat.value)

  .material.set_shader_parameter ('gradient_length', input_fill_gradient.value.input_gradient2d_length.value)

  tmp = po_node.global_transform.affine_inverse () * (input_fill_gradient.value.get_global_transform ())

  .origin += po_node.get_offset ()

  .material.set_shader_parameter ('gradient_transform_x', tmp.x)
  .material.set_shader_parameter ('gradient_transform_y', tmp.y)
  .material.set_shader_parameter ('gradient_transform_origin', tmp.origin)
  .material.set_shader_parameter ('texture_size', get_max_size ())


 _update_transform ():
 ()
 ()
 ._update_transform ()

 _update_shader_resampler ():
 is_instance_valid (sprite):
  .material.set_shader_parameter ('sharp_bilinear', input_sharp_bilinear.value and is_transformed ())
  .material.set_shader_parameter ('pixel_scaling', 0 if ! is_transformed () else input_pixel_scale.get_value ())


 set_effect_wave_time (value: Vector2):
 is_instance_valid (sprite):
  .material.set_shader_parameter ('time', value)
  ()

 set_effect_wave_length (value: Vector2):
 is_instance_valid (sprite):
  .material.set_shader_parameter ('offset_factor', value)
  ()

 set_effect_wave_amplitude (value: Vector2):
 is_instance_valid (sprite):
  .material.set_shader_parameter ('amplitude', value)
  ()

 set_effect_wave_wrap (value: bool):
 is_instance_valid (sprite):
  .material.set_shader_parameter ('wrap', value)
  ()

 set_effect_type (value: int):




 is_instance_valid (sprite):
  value:
   :
    .material.set_shader_parameter ('wave', False)
   :
    .material.set_shader_parameter ('wave', True)
  ()

 set_object_opacity (value: float):
 is_instance_valid (polygon):
  .self_modulate.a = value / 100.0
 is_instance_valid (sprite):
  .self_modulate.a = value / 100.0
 ()

 set_object_zlayer (value: int):
 is_instance_valid (po_node):
  .z_index = value
  ()

 get_max_size () -> Vector2:
 text: Texture2D = get_texture ()
 text:
  text.get_size ()
 Vector2.ONE






 _get_valid_input_for_animation (input: InputData) -> InputData:
 = super (input)
 input:
  , input_object_size:
   = input_object_scale
  :
   = input_object_pivot
 input

 _get_valid_inputs_basis (input) -> Array:
 inputs: Array = super._get_valid_inputs_basis (input)
 input:
  :
   .push_back (input_object_size)
  :
   .push_back (input_object_size)
  :
   .push_back (input_object_scale)
   .push_back (input_object_global_scale)
 inputs

 update_scale_from_canvas (canvas: PixelOverNodeManager):
 canvas and canvas.input_canvas_max_size:
  canvas_size: Vector2 = canvas.input_canvas_max_size.get_value ()
  max_size: = get_max_size ()
  ratio: = max_size.x / max_size.y
  new_size: = max_size
  max_size.x > canvas_size.x:
   .x = canvas_size.x
   .y = new_size.x / ratio
  new_size.y > canvas_size.y:
   .y = canvas_size.y
   .x = new_size.y * ratio
  .set_value (new_size / max_size * 100.0)

 set_object_size (new_size: Vector2):
 .set_value_no_signal (new_size / get_max_size () * 100.0)
 (new_size / get_max_size () * 100.0)

 ()
 ()

 _update_size_and_pivot ():
 ! po_node:
  
 new_pivot: Vector2 = input_object_pivot_percent.get_value () * get_max_size ()

 ! input_object_pivot_preset.is_values_equal_approx (input_object_pivot_preset.get_value (), 0):
  = (new_pivot).round ()
 .set_value_no_signal (new_pivot * get_global_scale ())
 .size = get_max_size ()
 .offset = new_pivot
 is_instance_valid (polygon):
  .position = - po_node.offset
 light_occluder in light_occluders:
  is_instance_valid (light_occluder):
   .position = - po_node.offset

 set_object_scale (value: Vector2):
 .set_object_scale (value)
 .set_value_no_signal (get_max_size () * input_object_global_scale.get_value () / 100)
 ()
 ()

 resync_from_po_node ():
 .resync_from_po_node ()
 is_instance_valid (po_node):
  .set_value_no_signal (get_max_size () * po_node.global_scale)
  ()

 set_object_global_scale (value: Vector2):
 .set_object_global_scale (value)
 .set_value_no_signal (get_max_size () * value / 100)
 ()
 ()

 set_global_size (new_size: Vector3):

 get_copy_driven_channels ().scale:
  
 .request_set_value (new_size)

 _apply_constraint_disabled ():
 ()
 .set_disabled (_get_constraint_disabled_channels ().scale)



 set_object_pivot_percent_keep_rect_pos (value: Vector2 = Vector2 (0.5, 0.5)):
 po_node:
  old_left_edge = po_node.get_edges () [0]
  .request_set_value (value)
  (0, old_left_edge)

 set_object_pivot (new_pivot: Vector2):
 input_object_pivot_preset.get_value () is Vector2:
  
 .set_value_no_signal (new_pivot / get_global_scale () / get_max_size ())
 ()
 ()

 set_object_pivot_percent (_value: Vector2):
 ()
 ()

 set_object_pivot_preset (new_value):
 .visible = ! new_value is Vector2
 valid: = new_value is Vector2
 valid:
  .set_value_no_signal (new_value)
  ()
  ()
 :
  .resync ()

 _delete_rec ():
 ._delete_rec ()
 = None
 = None
 = []


 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_visual2d.tscn').instantiate ()
 = po_node.get_node ('sprite')
 po_node


 create_transform_tool (main_node: Node, selected: = False):
 tmp = None
 main_node and selected:
  main_node.tool_selected == Global.TOOL.deform:
   = load ('res://scene/editor/tool/transform_tool_polygon_2d.tscn').instantiate ()
   .main_node = main_node
   .linked_po_node = self
  main_node.tool_selected == Global.TOOL.draw:
   = load ('res://scene/editor/tool/transform_tool_drawing.tscn').instantiate ()
   .main_node = main_node
   .linked_po_node = self
 ! tmp:
  = super (main_node, selected)
 ()
 tmp

 _update_po_node_visibility_layer (bit: int, activated: bool):
 ! is_instance_valid (po_node):
  
 po_node.sprite:
  .sprite.set_visibility_layer_bit (bit, activated)
 po_node.trail:
  .trail.set_visibility_layer_bit (bit, activated)
 po_node.get_node_or_null ('polygon'):
  .get_node_or_null ('polygon').set_visibility_layer_bit (bit, activated)
 light_occluder in light_occluders:
  is_instance_valid (light_occluder):
   .set_visibility_layer_bit (bit, activated)



 set_trail ():
 ! is_instance_valid (po_node) or ! is_instance_valid (po_node.sprite):
  
 .sprite.visible = input_particle_show_emitter.get_value () or ! input_effect_trail.get_value ()
 polygon: Polygon2D = po_node.get_node_or_null ('polygon')
 polygon:
  .modulate.a = 0 if ! po_node.sprite.visible else 1
 ! input_effect_trail.get_value ():
  = None
 ! particles_manager:
  ([])
 :
  (particles_manager.particles)
 ()

 _apply_particles (particles: Array):
 ! po_node.trail:
  
 .trail.queue_redraw ()
 po_node.trail.draw
 polygon: Polygon2D = po_node.get_node_or_null ('polygon')
 is_polygon: = polygon and polygon.visible
 t = po_node.trail.global_transform.affine_inverse ()
 texture: Texture2D = get_texture ()
 loading:
  = True
 skeleton: Skeleton2D
 k in po_node.trail.get_children ():
  .queue_free ()
 is_polygon and ! po_node.get_bone_count () == 0:
  = Skeleton2D.new ()
  .trail.add_child (skeleton)
  bones: = {}
  k in po_node.get_bone_count ():
   main_bone = po_node.get_bone (k)
   bone = Bone2D.new ()
   [main_bone] = bone
   .rest = main_bone.rest
   .transform = main_bone.transform
   .get (main_bone.get_parent (), skeleton).add_child (bone)
  po_node.trail.get_canvas_item ().is_valid ():
   .instance_attach_skeleton (po_node.trail.get_canvas_item (), skeleton.get_skeleton ())
 i in particles.size ():
  po_part = particles [particles.size () - 1 - i if ! input_particle_emit_above.get_value () else i]
  ! po_part is POParticle:
   
  lt = Transform2D (po_part.transform)
  po_part.emit_globally:
   = t * lt
  .trail.draw_set_transform_matrix (lt)
  po_part.frame_texture and po_part.frame_texture != texture:
   = po_part.frame_texture
  ! texture:
   

  is_polygon:



   pog = PixelOverGeometry.new ()
   uv = pog.get_uv (polygon.uv, texture, po_part.get_flip ())
   points = pog.get_points (po_part.poly_points, - input_object_pivot_percent.get_value () * get_max_size ())
   bones: = []
   weights: = []
   .fill_bones_and_weights (polygon, bones, weights)
   indices = pog.get_polygons_indices (polygon.polygons, points)
   ! indices.is_empty ():
    colors = polygon.vertex_colors
    po_part.curr_modulate != Color.WHITE:
     k in points.size ():
      colors.size () <= k:
       .push_back (Color.WHITE)
      [k] *= po_part.curr_modulate
      [k].a *= po_part.opacity / 100.0
    .canvas_item_add_triangle_array (po_node.trail.get_canvas_item (), indices, points, colors, uv, bones, weights, texture.get_rid ())

  :
   offset: Vector2 = - input_object_pivot_percent.get_value () * texture.get_size ()
   rect: = Rect2 (offset, texture.get_size () * po_part.get_flip ())
   .position *= sprite.get_scale ()
   .size *= sprite.get_scale ()
   curr_modulate = po_part.curr_modulate
   .a *= po_part.opacity / 100.0
   .trail.draw_texture_rect (texture, rect, False, curr_modulate)





















 mesh2d_select_bone (bone_tool):
 ! selected:
  
 bone: PixelOverBone2DManager = bone_tool.linked_po_node
 ! mesh2d_is_bone_valid (bone):
  .create_accept_dialog ('invalid_bone')
  
 (bone)


 mesh2d_add_bone (bone):
 ! bone is PixelOverBone2DManager:
  
 v = input_mesh2d_bones.get_value ()
 v.has (bone):
  
 = input_mesh2d_bones.get_duplicated_value ()
 w: = []
 k in input_mesh2d_default_points.get_value ():
  .push_back (0)
 [bone] = w
 .request_set_value (v)

 mesh2d_remove_bone (bone):
 ! bone is PixelOverBone2DManager:
  
 v = input_mesh2d_bones.get_value ()
 ! v.has (bone):
  
 = input_mesh2d_bones.get_duplicated_value ()
 .erase (bone)
 .request_set_value (v)

 auto_weight_points (bone_idx: int = -1, points_idx: Array = []):



 v = input_mesh2d_bones.get_duplicated_value ()
 k in v:
  [k] = v [k].duplicate ()
 points = get_mesh2d_global_points ()
 ()

 k in points.size () if points_idx.is_empty () else points_idx:
  points.size () > k:
   (v, k, bone_idx)


 .request_set_value (v)

 position_ratio_along_bone (vertex_pos: Vector2, base_pos: Vector2, tip_pos: Vector2) -> float:
 ab = tip_pos - base_pos
 ap = vertex_pos - base_pos
 ab_length_squared = ab.length_squared ()


 ab_length_squared == 0.0:
  0.0

 t = ap.dot (ab) / ab_length_squared
 t

 _capsule_distance_to_bone (vertex_pos: Vector2, base_pos: Vector2, tip_pos: Vector2) -> float:
 ab = tip_pos - base_pos

 t = position_ratio_along_bone (vertex_pos, base_pos, tip_pos)

 t <= 0.0:
  vertex_pos.distance_to (base_pos)
 t >= 1.0:
  vertex_pos.distance_to (tip_pos)
 :

  projection = base_pos + ab * t
  vertex_pos.distance_to (projection)


 _auto_weight (v: Dictionary, idx: int, bone_idx: int = -1, falloff: = 2.0, max_influence_bones: int = get_project_node ().po_project_settings_manager.mesh_bones_max_number.get_value ()):
 bones_obj = mesh2d_get_sorted_bones ()
 curr_point_pos: Vector2 = get_mesh2d_global_point (idx)

 bone_weights: = []

 bone: PixelOverBone2DManager in bones_obj:
  ! bones_graph.has (bone):
   
  base_pos: Vector2 = bone.get_global_rest_position ()
  tip_pos: Vector2 = bone.get_tip_global_rest_position ()

  weight = 1.0 / pow (bones_graph [bone].heat_dists.get (idx, INF) + 0.0001, falloff)
  dist = bones_graph [bone].dists.get (idx, INF)

  t = position_ratio_along_bone (curr_point_pos, base_pos, tip_pos)
  = clamp (t, 0.0, 1.0)

  base_radius = bones_graph [bone].base_influence_radius
  tip_radius = bones_graph [bone].tip_influence_radius

  influence_radius: float = lerp (base_radius, tip_radius, t)
  radius = max (1.0, influence_radius + 0.0001)

  dist_ratio = clamp (dist / radius, 0.0, 1.0)
  get_project_node ().po_project_settings_manager.mesh_bones_area_enabled.get_value ():
   *= pow (1.0 - dist_ratio, falloff)

  .append ({
   : bone,
   : weight
  )


 .sort_custom (func (a, b): return b.weight < a.weight)
 get_project_node ().po_project_settings_manager.mesh_bones_max_enabled.get_value () and bone_weights.size () > max_influence_bones:
  = bone_weights.slice (0, max_influence_bones)


 total_weight = 0.0
 bw in bone_weights:
  += bw.weight


 selected_bones: Array = []
 total_weight > 0:
  bw in bone_weights:
   bone: PixelOverBone2DManager = bw.bone

   bone_idx != -1 and bones_obj.find (bone) != bone_idx:
    
   norm_weight = bw.weight / total_weight
   not v.has (bone):
    [bone] = []
   v [bone].size () <= idx:
    [bone].append (0.0)
   [bone] [idx] = norm_weight
   .append (bone)


 bone: PixelOverBone2DManager in bones_obj:
  bone_idx != -1 and bones_obj.find (bone) != bone_idx:
   
  bone in selected_bones:
   
  not v.has (bone):
   [bone] = []
  v [bone].size () <= idx:
   [bone].append (0.0)
  base_pos: Vector2 = bone.get_global_rest_position ()
  [bone] [idx] = 0

 total_weight == 0.0:
  best_bone = None
  best_distance: float = INF
  bone: PixelOverBone2DManager in bones_obj:
   bone_idx != -1 and bones_obj.find (bone) != bone_idx:
    
   base_pos: Vector2 = bone.get_global_rest_position ()
   tip_pos: Vector2 = bone.get_tip_global_rest_position ()
   dist: float = curr_point_pos.distance_to (base_pos)
   dist < best_distance:
    = bone
    = dist
   = curr_point_pos.distance_to (tip_pos)
   dist < best_distance:
    = bone
    = dist
  best_bone:
   not v.has (best_bone):
    [best_bone] = []
   v [best_bone].size () <= idx:
    [best_bone].append (0.0)
   [best_bone] [idx] = 1.0

 _confirm_bone_deletion (bone_tool):
 v = input_mesh2d_bones.get_duplicated_value ()
 .erase (bone_tool.linked_po_node)
 .request_set_value (v)


 set_mesh2d_bones (value):
 ! is_instance_valid (polygon):
  
 po_node is Skeleton2D and po_node.is_inside_tree ():
  .skeleton = po_node.get_path ()
 polygon_mode != -1:
  .clear_bones ()
  ()
  
 keys: Array = value.keys ()
 bones_path: = []
 cumulated_weights: = []
 bone_idx in keys.size ():
  key = keys [bone_idx]
  weights = value [key]
  ! key.is_in_group ('pixel_over_bone2d_manager') or ! key.po_node or ! weights is Array:
   
  ! key.po_node_ready.is_connected (_mesh_2d_bone_update_po_node):
   .po_node_ready.connect (_mesh_2d_bone_update_po_node)
  ! key.deletion_updated.is_connected (_mesh_2d_bone_deleted):
   .deletion_updated.connect (_mesh_2d_bone_deleted)

  ! key.transform_changed.is_connected (_mesh_2d_bone_transform_changed):
   .transform_changed.connect (_mesh_2d_bone_transform_changed)
  ! mesh2d_is_bone_valid (key):
   
  path = key.po_node.get_path ()
  .push_back (path)
  polygon.get_bone_count () <= bone_idx:
   .add_bone (path, weights)
  polygon.get_bone_path (bone_idx) != path:
   .set_bone_path (bone_idx, path)
  i in weights.size ():
   cumulated_weights.size () <= i:
    .push_back (weights [i])
   :
    [i] += weights [i]
  .set_bone_weights (bone_idx, weights)
 bone_idx in range (polygon.get_bone_count () - 1, -1, -1):
  ! polygon.get_bone_path (bone_idx) in bones_path:
   .erase_bone (bone_idx)
 polygon.get_bone_count () > 0:
  bone_2d = po_node.get_node_or_null ('bone_2d')
  inverted_cumulated_weights: = []
  need_root_bone: = False
  i in cumulated_weights.size ():
   cumulated_weights [i] == 0:
    = True
    .push_back (1)
   :
    .push_back (0)
  bone_2d and need_root_bone:
   .add_bone (bone_2d.get_path (), inverted_cumulated_weights)
 ()

 _mesh_2d_bone_transform_changed ():
 ()

 _mesh_2d_bone_update_po_node ():
 .resync ()

 _mesh_2d_bone_deleted (_value):
 res: = {}
 v = input_mesh2d_bones.get_value ()
 k in v:
  mesh2d_is_bone_valid (k):
   [k] = v [k].duplicate ()
 .request_set_value (res)

 _add_key (input, sub_idx: = -1, create_track = True):
 input == input_mesh2d_points and polygon_mode != 1 and ! create_track:
  
 ._add_key (input, sub_idx, create_track)

 is_global_point_in_mesh2d_polygon (global_point: Vector2):
 ! is_instance_valid (polygon):
  False
 points = input_mesh2d_default_points.get_value () if _is_polygon_uv_mode () else input_mesh2d_points.get_value ()
 local_point = polygon.to_local (global_point)
 idx: = 0
 po_geo = POGeometry.new ()
 k in input_mesh2d_clusters.get_value ():
  res: = []
  i in k:
   points.size () > idx + i:
    .push_back (points [idx + i])
  po_geo.point_in_polygon (local_point, res) == 1:
   True
  += k
 False

 get_mesh2d_cluster_from_idx (point_idx):
 c_idx = 0
 input_mesh2d_clusters.get_value ().is_empty ():
  -1
 count = input_mesh2d_clusters.get_value () [c_idx]
 point_idx >= count:
  += 1
  input_mesh2d_clusters.get_value ().size () <= c_idx:
   -1
  += input_mesh2d_clusters.get_value () [c_idx]
 c_idx

 get_mesh2d_cluster_start_idx (cluster_idx):
 res: = 0
 k in cluster_idx:
  += input_mesh2d_clusters.get_value () [k]
 res

 get_mesh2d_clusters_size ():
 res: = 0
 clusters: Array = input_mesh2d_clusters.get_value ()
 k in clusters.size ():
  += clusters [k]
 res

 _mesh2d_default_points_request_set_value (_input, value):
 value is Dictionary:
  clusters: Array = input_mesh2d_clusters.get_duplicated_value ()
  k in value.get ('insert_idxs', []):
   cidx = get_mesh2d_cluster_from_idx (k)
   cidx > -1:
    [cidx] += 1
  k in value.get ('remove_idxs', []):
   cidx = get_mesh2d_cluster_from_idx (k)
   cidx > -1:
    [cidx] = max (0, clusters [cidx] - 1)
  clusters.has (0):
   .erase (0)
  .request_set_value (clusters)

  v = value.duplicate (True)
  ['value'] = input_mesh2d_points.get_value ()
  keys_to_erase: = []
  k in v.get ('edit_idxs', {}).keys ():
   points_value = v.get ('value')
   dpoints_value = value.get ('value')
   points_value.size () > k and dpoints_value.size () > k:
    points_value [k] != dpoints_value [k]:
     .push_back (k)
  k in keys_to_erase:
   ['edit_idxs'].erase (k)
  .request_set_value (v)

  bv: Dictionary = input_mesh2d_bones.get_duplicated_value ()
  k in bv:
   [k] = bv [k].duplicate ()
   i in value.get ('insert_idxs', []):
    [k].insert (i, 0)
   i in value.get ('remove_idxs', []):
    [k].remove_at (i)
   i in value.get ('push_back_idxs', []):
    [k].push_back (0)
  .request_set_value (bv)
 :
  .request_set_value (value)
  ()


 set_mesh2d_mode (mode: int, _bones: bool):
 = mode
 _is_polygon_uv_mode ():
  (input_mesh2d_default_points.get_value ())
 :
  (input_mesh2d_points.get_value ())

 .set_visible (_is_polygon_uv_mode ())
 .set_visible (! _is_polygon_uv_mode ())
 .resync ()
 ()

 get_mesh2d_edges () -> Array:
 ! is_instance_valid (polygon):
  []
 points = input_mesh2d_default_points.get_value () if _is_polygon_uv_mode () else input_mesh2d_points.get_value ()
 res: = []
 clusters: Array = input_mesh2d_clusters.get_value ()
 tot = 0
 k in clusters.size ():
  .push_back ([])
  i in clusters [k]:
   points.size () > tot:
    [k].push_back (points [tot])
   += 1
 res

 get_mesh2d_global_edges () -> Array:
 ! is_instance_valid (polygon):
  []
 points = input_mesh2d_default_points.get_value () if _is_polygon_uv_mode () else input_mesh2d_points.get_value ()
 res: = []
 clusters: Array = input_mesh2d_clusters.get_value ()
 tot = 0
 k in clusters.size ():
  .push_back ([])
  i in clusters [k]:
   points.size () > tot:
    [k].push_back (polygon.to_global (points [tot]))
   += 1
 res

 get_mesh2d_global_points () -> Array:
 ! is_instance_valid (polygon):
  []
 points = input_mesh2d_default_points.get_value () if _is_polygon_uv_mode () else input_mesh2d_points.get_value ()

 res: = []
 k in points:
  .push_back (polygon.to_global (k))
 res

 get_mesh2d_global_point (idx: int) -> Vector2:
 ! is_instance_valid (polygon):
  Vector2.ZERO
 points = input_mesh2d_default_points.get_value () if _is_polygon_uv_mode () else input_mesh2d_points.get_value ()

 polygon.to_global (points [idx])

 set_mesh2d_global_points (data: Dictionary):
 ! is_instance_valid (polygon):
  
 i in data.keys ():
  data [i] is Dictionary:
   k in data [i].keys ():
    data [i] [k] is Vector2:
     [i] [k] = polygon.to_local (data [i] [k])
  data [i] is Array:
   k in data [i].size ():
    data [i] [k] is Vector2:
     [i] [k] = polygon.to_local (data [i] [k])
 _is_polygon_uv_mode ():
  ['value'] = input_mesh2d_default_points.get_value ()
  .request_set_value (data)
 :
  ['value'] = input_mesh2d_points.get_value ()
  .request_set_value (data)

 set_mesh2d_locks (data: Array):
 _is_polygon_uv_mode ():
  .request_set_lock (data)
 :
  .request_set_lock (data)

 get_mesh2d_locks () -> Array:
 locks
 _is_polygon_uv_mode ():
  = input_mesh2d_default_points.lock
 :
  = input_mesh2d_points.lock
 locks is Array:
  locks
 []

 set_mesh2d_default_points (value):
 ! is_instance_valid (polygon):
  
 .polygons = []
 .uv = value
 _is_polygon_uv_mode ():
  .polygon = value
 :
  .polygon.resize (value.size ())
 ()
 .set_default (value)
 = True
 ()

 set_mesh2d_points (value):
 _is_polygon_uv_mode ():
  
 ! is_instance_valid (polygon):
  
 .polygon.resize (polygon.uv.size ())
 .polygon = value
 ()
 ()

 set_mesh2d_clusters (_value):
 = True
 ()

 set_mesh2d (value):
 ! po_node:
  
 .toggle_alert = ! input_mesh2d.get_value () and mesh2d_light_occluder.get_value ()
 is_instance_valid (polygon):
  .visible = value
  .texture = get_texture ()
 value:
  = Polygon2D.new ()
  .visibility_layer = po_node.sprite.visibility_layer
  .name = 'polygon'
  .add_sibling (polygon)
  .owner = po_node
  .resync ()
  is_instance_valid (sprite):
   .material = sprite.material
   .texture = get_texture ()
  ()
  ! is_connected ('po_node_ready', Callable (self, '_mesh_2d_bone_update_po_node')):
   ('po_node_ready', Callable (self, '_mesh_2d_bone_update_po_node').bind (), CONNECT_DEFERRED)

 .emit (Global.TOOL.deform if value else Global.TOOL.transform)
 ()

 set_mesh2d_points_zsort (value):
 = True
 ()

 set_mesh2d_light_occluder (value):
 .visible = value
 ! po_node:
  
 .toggle_alert = ! input_mesh2d.get_value () and mesh2d_light_occluder.get_value ()
 ! value:
  ! light_occluders.is_empty ():
   light_occluder: = light_occluders.pop_back ()
   .queue_free ()
 ()

 set_mesh2d_light_occluder_offset (value):
 ()

 _update_light_occluder_polygon ():
 ! mesh2d_light_occluder.get_value ():
  ()
  
 clusters: = get_mesh2d_edges ()
 light_occluders.size () > clusters.size ():
  .pop_back ()
 idx in clusters.size ():
  cluster: Array = clusters [idx]
  light_occluder: LightOccluder2D
  light_occluders.size () > idx:
   = light_occluders [idx]
  ! is_instance_valid (light_occluder):
   = LightOccluder2D.new ()
   .occluder = OccluderPolygon2D.new ()
   .name = 'light_occluder'
   .add_sibling (light_occluder)
   .owner = po_node
   light_occluders.size () > idx:
    [idx] = light_occluder
   :
    .push_back (light_occluder)
  .visibility_layer = po_node.sprite.visibility_layer
  .occluder.polygon = cluster
  .visible = True
  mesh2d_light_occluder_offset.get_value () != 0:
   offset_cluster = Geometry2D.offset_polygon (light_occluder.occluder.polygon, mesh2d_light_occluder_offset.get_value ())
   ! offset_cluster.is_empty ():
    .occluder.polygon = offset_cluster.front ()
   :
    .occluder.polygon = []
    .visible = False
 ()
 ()

 _get_visibility_settings_input_value ():
 get_project_node ():
  get_project_node ().po_project_settings_manager.input_show_visual2d.get_value ()
 True

 _is_polygon_uv_mode ():
 polygon_mode == 0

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
  ! particles_manager or ! particles_manager.po_animation or (input == input_effect_trail and ! input.get_value ()):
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

 set_particle_color_modulate (value):
 .visible = value == 1
 .visible = value == 2
 .visible = value != 0
 ()

 _update_sprite_display ():
 ! is_instance_valid (sprite):
  ()
  
 is_instance_valid (polygon):
  .visible = input_mesh2d.get_value ()
 .modulate.a = 0 if input_mesh2d.get_value () else 1
 get_project_node () and get_project_node ().tool_selected == Global.TOOL.draw and is_selected ():
  is_instance_valid (polygon):
   .visible = False
  .modulate.a = 1
 ()

 _process (delta: float) -> void:
 need_triangulate_polygon:
  ()
  = False
 need_compute_particles.is_valid ():
  .call ()
  = Callable ()
 (delta)

 _finish_loading (err):
 (err)
 need_to_reapply_particles_after_load:
  = False
  ()

 _updated_animation (animation):
 ! animation:
  particles_manager:
   .po_animation = None
  ()