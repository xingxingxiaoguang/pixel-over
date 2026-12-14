extends PixelOverNodeManager

 PixelOverNode2DManager

 input_object_basis: = InputSelectData.new ('object_basis')
 input_object_position: = InputVec2Data.new ('object_position')
 input_object_global_position: = InputVec2Data.new ('object_global_position')
 input_object_rotation: = InputNumberData.new ('object_rotation')
 input_object_global_rotation: = InputNumberData.new ('object_global_rotation')
 input_object_scale: = InputVec2Data.new ('object_scale')
 input_object_global_scale: = InputVec2Data.new ('object_global_scale')
 input_object_skew: = InputNumberData.new ('object_skew')
 input_object_global_skew: = InputNumberData.new ('object_global_skew')

 input_object_constraint_select: = InputSelectData.new ('object_constraint_select')
 input_object_constraint_apply_on_rest: = InputBoolData.new ('object_constraint_apply_on_rest')
 input_object_constraint_copy_target: = InputObjectData.new ('object_constraint_copy_target')
 input_object_constraint_copy_position: = InputBoolData.new ('object_constraint_copy_position')
 input_object_constraint_copy_rotation: = InputBoolData.new ('object_constraint_copy_rotation')
 input_object_constraint_copy_scale: = InputBoolData.new ('object_constraint_copy_scale')
 input_object_constraint_copy_skew: = InputBoolData.new ('object_constraint_copy_skew')

 use_inputs_for_global: = False



 is_constraint_copy_transform () -> bool:
 input_object_constraint_select.get_value () == 3

 get_copy_target () -> PixelOverNodeManager:
 target = input_object_constraint_copy_target.get_value ()
 target if is_instance_valid (target) else None



 is_copy_transform_active () -> bool:
 ! is_constraint_copy_transform () or ! PixelOverCopyTransform.is_valid_target (self, get_copy_target ()):
  False
 ! input_object_constraint_apply_on_rest.get_value ():
  project = get_project_node ()
  project and project.is_rest_mode ():
   False
 True

 set_object_constraint_select (_value):
 ()


 _copy_target_ui: WeakRef
 set_object_constraint_copy_target (_value = None):
 target: = get_copy_target ()
 _copy_target_ui and _copy_target_ui.get_ref () == target:

  ()
  
 = weakref (target) if target else None
 ()

 set_object_constraint_copy_position (_value):
 ()

 set_object_constraint_copy_rotation (_value):
 ()

 set_object_constraint_copy_scale (_value):
 ()

 set_object_constraint_apply_on_rest (_value):
 ()

 set_object_constraint_copy_skew (_value):
 ()

 _constraint_changed ():
 ()
 .request_ui_refresh (get_project_node ())
 ()

 _update_copy_transform_ui ():
 copy: = is_constraint_copy_transform ()
 k in [input_object_constraint_copy_target, input_object_constraint_copy_position, input_object_constraint_copy_rotation, input_object_constraint_copy_scale, input_object_constraint_copy_skew]:
  k.visible != copy:
   .visible = copy

 apply_on_rest_visible: bool = ! (input_object_constraint_select.get_value () in [0, 1])
 input_object_constraint_apply_on_rest.visible != apply_on_rest_visible:
  .visible = apply_on_rest_visible
 target: = get_copy_target ()
 alert: bool = copy and target != None and ! PixelOverCopyTransform.is_valid_target (self, target)
 input_object_constraint_copy_target.toggle_alert != alert:
  .toggle_alert = alert
 ()
 = PixelOverCopyTransform.update_sources (self, _copy_sources)


 _copy_sources: = []
 _copy_target_changing: = False
 _copy_target_changed ():
 _copy_target_changing:
  
 = True
 ()
 = False

 get_copy_driven_channels () -> Dictionary:
 active: = is_copy_transform_active ()
 {
  : active and input_object_constraint_copy_position.get_value (),
  : active and input_object_constraint_copy_rotation.get_value (),
  : active and input_object_constraint_copy_scale.get_value (),
  : active and input_object_constraint_copy_skew.get_value (),
 


 _get_constraint_disabled_channels () -> Dictionary:
 get_copy_driven_channels ()

 _apply_constraint_disabled ():
 disabled: = _get_constraint_disabled_channels ()
 .set_disabled (disabled.position)
 .set_disabled (disabled.position)
 .set_disabled (disabled.rotation)
 .set_disabled (disabled.rotation)
 .set_disabled (disabled.scale)
 .set_disabled (disabled.scale)
 .set_disabled (disabled.skew)
 .set_disabled (disabled.skew)

 _copy_transform_applied: = False
 _last_override_transform = None
 _solving: = False

 _last_copy: = {}

 _last_copy_target: WeakRef



 _apply_copy_transform ():
 _solving or ! is_instance_valid (po_node) or ! po_node.is_inside_tree ():
  
 driven: = get_copy_driven_channels ()
 active: bool = driven.position or driven.rotation or driven.scale or driven.skew
 ()
 = PixelOverCopyTransform.get_follow_priority (self, active)
 ! active and ! _copy_transform_applied:
  
 = True

 active:
  .solve_dependencies (get_copy_target ())
 .transform = _get_inputs_transform (input_object_position, input_object_rotation, input_object_skew, input_object_scale)
 active:
  target: = get_copy_target ()
  ! _last_copy_target or _last_copy_target.get_ref () != target:
   = {}
   = weakref (target)
  .merge (PixelOverCopyTransform.solve_for_2d (target, self), True)
  driven.position and _last_copy.has ('position'):
   .global_position = _last_copy.position
  driven.rotation and _last_copy.has ('rotation'):
   .global_rotation_degrees = _last_copy.rotation
  driven.skew and _last_copy.has ('skew'):
   .global_skew = deg_to_rad (_last_copy.skew)
  driven.scale and _last_copy.has ('scale'):
   .global_scale = _last_copy.scale
 :
  = {}
 = active
 ()



 changed: bool = _last_override_transform == None or ! _last_override_transform.is_equal_approx (po_node.global_transform)
 changed:
  ()
 = False
 changed:
  = po_node.global_transform
  .emit ()

 _before_update_transform ():
 ()
 ()


 get_own_global_transform () -> Transform2D:
 _copy_transform_applied and is_instance_valid (po_node) and po_node.is_inside_tree ():
  po_node.global_transform * po_node.transform.affine_inverse () * _get_inputs_transform (input_object_position, input_object_rotation, input_object_skew, input_object_scale)
 get_global_transform ()

 po_move (new_parent: PixelOverNodeManager) -> bool:
 can_be_parent (new_parent):
  global_transform = get_own_global_transform ()
  get_parent () is PixelOverNodeManager:
   ().po_remove_child (self)
  ._po_add_child (self)
  ! loading:
   (global_transform)
  True
 False

 to_local2d (global_pos: Vector2):
 po_node is Node2D and po_node.is_inside_tree ():
  po_node.to_local (global_pos)
 get_global_transform ().affine_inverse () * (global_pos)

 func get_global_transfrom_from_dictionary (data: Dictionary):
 Transform2D (deg_to_rad (data.get ('object_global_rotation', {}).get ('value', 0)), Global.get_vector2 (data.get ('object_global_scale', {}).get ('value', 100.0)) / 100.0, deg_to_rad (data.get ('object_global_skew', {}).get ('value', 0)), data.get ('object_global_position', {}).get ('value', Vector2.ZERO))

 get_related_dimension_type (po_node_manager):
 is_same_dimension (po_node_manager):
  ''
 'node3d'

 _init ():
 ()
 

 _before_ready ():
 = tr ('Container')
 = 'node2d'
 = Global.cont_2d_icon

 _ready ():
 ._ready ()
 ('pixel_over_node2d_manager')
 t_inputs: = get_transform_inputs ()
 gt_inputs: = get_global_transform_inputs ()
 idx in t_inputs.size ():
  [idx].metadata_updated.connect (func (): gt_inputs [idx].set_lock (t_inputs [idx].lock))
  [idx].metadata_updated.connect (func (): t_inputs [idx].set_lock (gt_inputs [idx].lock))

 can_be_parent (new_parent: PixelOverNodeManager):
 super.can_be_parent (new_parent) and (new_parent.is_in_group ('pixel_over_shader_2d_layer_manager') or new_parent.is_in_group ('pixel_over_node2d_manager'))

 can_be_brother (po_node_brother: PixelOverNodeManager) -> bool:
 super.can_be_brother (po_node_brother) and (po_node_brother.is_in_group ('pixel_over_shader_layer_manager') or po_node_brother.is_in_group ('pixel_over_node2d_manager'))

 get_transform_inputs () -> Array:
 [input_object_position, input_object_rotation, input_object_skew, input_object_scale]

 get_global_transform_inputs () -> Array:
 [input_object_global_position, input_object_global_rotation, input_object_global_skew, input_object_global_scale]

 set_object_basis (value: int):
 .visible = value == 0
 .visible = value == 1
 .visible = value == 0
 .visible = value == 1
 .visible = value == 0
 .visible = value == 1
 .visible = value == 0
 .visible = value == 1

 _get_valid_input_for_animation (input: InputData) -> InputData:
 = super (input)
 input:
  :
   = input_object_position
  :
   = input_object_rotation
  :
   = input_object_scale
  :
   = input_object_skew
 input

 _get_valid_inputs_basis (input) -> Array:
 inputs: = [input]
 input:
  :
   .push_back (input_object_position)
  :
   .push_back (input_object_rotation)
  :
   .push_back (input_object_skew)
  :
   .push_back (input_object_scale)
  :
   .push_back (input_object_global_position)
  :
   .push_back (input_object_global_rotation)
  :
   .push_back (input_object_global_skew)
  :
   .push_back (input_object_global_scale)
 inputs

 get_global_rect () -> Rect2:
 is_instance_valid (po_node):
  po_node.get_rect ()
 Rect2 (Vector2.ZERO, Vector2.ZERO)

 set_position_from_edge (edge_idx: int, target_edge_pos: Vector2):
 is_instance_valid (po_node) and po_node.has_method ('get_local_edges'):
  edge_pos = po_node.get_local_edges () [edge_idx]
  pos = input_object_position.get_value ()
  .request_set_value (pos + (target_edge_pos - edge_pos))

 set_object_position (value: Vector2):
 is_instance_valid (po_node):
  .position = value

  .set_value_no_signal (po_node.global_position)
  ()
  ()
 set_object_global_position (value: Vector2):
 is_instance_valid (po_node):
  .global_position = value
  .set_value_no_signal (po_node.position)
  ()
  ()
 set_object_rotation (value: float):
 is_instance_valid (po_node):
  .rotation_degrees = value
  .set_value_no_signal (po_node.global_rotation_degrees + (180 if po_node.scale.sign ().x == -1 else 0))
  .set_value_no_signal (rad_to_deg (po_node.global_skew))
  ()
  ()
 set_object_global_rotation (value: float):
 is_instance_valid (po_node):
  .global_rotation_degrees = value


  .set_value_no_signal (po_node.rotation_degrees)
  .set_value_no_signal (rad_to_deg (po_node.global_skew))
  ()
  ()

 set_object_skew (value: float):
 is_instance_valid (po_node):
  .skew = deg_to_rad (value)
  .set_value_no_signal (rad_to_deg (po_node.global_skew))
  .set_value_no_signal (po_node.global_scale * 100)
  ()
  ()

 set_object_global_skew (value: float):
 is_instance_valid (po_node):
  .global_skew = deg_to_rad (value)
  .set_value_no_signal (rad_to_deg (po_node.skew))
  .set_value_no_signal (po_node.global_scale * 100)
  ()
  ()

 set_object_scale (value: Vector2):
 po_node and po_node.is_inside_tree ():
  .scale = value / 100
  .set_value_no_signal (po_node.global_scale * po_node.global_scale.sign () * 100 * po_node.scale.sign ())
  ()
  ()

 set_object_global_scale (value: Vector2):
 is_instance_valid (po_node):
  .global_scale = value / 100
  .scale = po_node.scale * po_node.scale.sign () * value.sign ()
  .set_value_no_signal (po_node.scale * 100)
  ()
  ()

 resync_from_po_node ():
 is_instance_valid (po_node):
  .set_value_no_signal (po_node.global_rotation_degrees)
  .set_value_no_signal (po_node.global_position)
  .set_value_no_signal (rad_to_deg (po_node.global_skew))
  .set_value_no_signal (po_node.global_scale * 100)


 get_rest_transform () -> Transform2D:
 _get_inputs_default_transform (input_object_position, input_object_rotation, input_object_skew, input_object_scale)

 get_rest_global_transform () -> Transform2D:
 get_parent () and get_parent ().is_in_group ('pixel_over_node2d_manager'):
  get_parent ().get_rest_global_transform () * get_rest_transform ()
 get_rest_transform ()

 get_transform () -> Transform2D:
 po_node.transform if po_node and po_node.is_inside_tree () else _get_inputs_transform (input_object_position, input_object_rotation, input_object_skew, input_object_scale)

 set_transform (new_t: Transform2D):
 .request_set_value (new_t.origin)
 .request_set_value (rad_to_deg (new_t.get_rotation ()))
 .request_set_value (rad_to_deg (new_t.get_skew ()))
 .request_set_value (new_t.get_scale () * 100)

 set_global_transform (new_t: Transform2D):
 get_parent () and get_parent ().is_in_group ('pixel_over_node2d_manager'):
  (get_parent ().get_global_transform ().affine_inverse () * new_t)
 :
  (new_t)

 get_global_transform () -> Transform2D:
 po_node and po_node.is_inside_tree () and ! use_inputs_for_global:
  po_node.global_transform
 get_parent () and get_parent ().is_in_group ('pixel_over_node2d_manager'):
  get_parent ().get_global_transform () * get_transform ()
 get_transform ()

 get_global_transform_2d () -> Transform2D:
 get_global_transform ()

 get_global_position () -> Vector2:
 po_node and po_node.is_inside_tree () and ! use_inputs_for_global:
  po_node.global_position
 input_object_global_position.get_value ()

 get_global_rotation () -> float:
 po_node and po_node.is_inside_tree () and ! use_inputs_for_global:
  po_node.global_rotation_degrees
 input_object_global_rotation.get_value ()

 get_global_skew () -> float:
 po_node and po_node.is_inside_tree () and ! use_inputs_for_global:
  rad_to_deg (po_node.global_skew)
 input_object_global_skew.get_value ()

 get_global_scale () -> Vector2:
 po_node and po_node.is_inside_tree () and ! use_inputs_for_global:
  po_node.global_scale
 input_object_global_scale.get_value () / 100.0

 is_transformed () -> bool:
 tmp = get_global_transform ()
 .origin = Vector2.ZERO
 ! tmp.is_equal_approx (Transform2D.IDENTITY)

 set_global_rotation (value: float, request: = True):
 get_copy_driven_channels ().rotation:
  

 pgt: Transform2D = get_parent ().get_global_transform ()
 gt: Transform2D = pgt * get_transform ()
 ngt: Transform2D = Transform2D (deg_to_rad (value), gt.get_scale (), gt.get_skew (), gt.origin)
 nt: Transform2D = pgt.affine_inverse () * ngt
 rot_degree: float = rad_to_deg (nt.get_rotation ())
 request:
  .request_set_value (rot_degree)
 :
  .set_value (rot_degree)


 set_global_position (new_pos: Vector2):

 get_copy_driven_channels ().position:
  

 .request_set_value (to_parent_local2d (new_pos))

 set_global_skew (new_skew: float):
 get_copy_driven_channels ().skew:
  
 .request_set_value (new_skew)

 set_global_scale (new_scale: Vector2):
 get_copy_driven_channels ().scale:
  

 pgt = get_parent ().get_global_transform ()
 gt = pgt * get_transform ()
 ngt = Transform2D (gt.get_rotation (), new_scale / 100.0, gt.get_skew (), gt.origin)
 nt = pgt.affine_inverse () * ngt
 .request_set_value (nt.get_scale () * 100)

 resync_to_local ():
 po_node:
  tmp: float = input_object_skew.get_value ()
  tmp2: Vector2 = input_object_scale.get_value ()
  (input_object_position.get_value ())
  (input_object_rotation.get_value ())


  .set_value (tmp)
  .resync ()
  .set_value (tmp2)
  .resync ()




 resync_to_global ():
 po_node:
  tmp: float = input_object_global_skew.get_value ()
  tmp2: Vector2 = input_object_global_scale.get_value ()
  (input_object_global_position.get_value ())
  (input_object_global_rotation.get_value ())
  .set_value (tmp)
  .resync ()
  .set_value (tmp2)
  .resync ()


















 update_selection ():
 .update_selection ()
 is_selected ():
  ()



 update_visibility ():
 .update_visibility ()
 ()


 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_node2d.tscn').instantiate ()
 po_node

 _get_inputs_transform (input_position: InputVec2Data, input_rotation: InputNumberData, input_skew: InputNumberData, input_scale: InputVec2Data) -> Transform2D:
 Transform2D (deg_to_rad (input_rotation.get_value ()), input_scale.get_value () / 100, deg_to_rad (input_skew.get_value ()), input_position.get_value ())

 _get_inputs_default_transform (input_position: InputVec2Data, input_rotation: InputNumberData, input_skew: InputNumberData, input_scale: InputVec2Data) -> Transform2D:
 Transform2D (deg_to_rad (input_rotation.get_default_value ()), input_scale.get_default_value () / 100, deg_to_rad (input_skew.get_default_value ()), input_position.get_default_value ())