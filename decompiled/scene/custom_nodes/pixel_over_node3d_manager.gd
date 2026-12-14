extends PixelOverNodeManager


 PixelOverNode3DManager

 input_object_basis_3d: = InputSelectData.new ('object_basis_3d')
 input_object_position_3d: = InputVec3Data.new ('object_position_3d')
 input_object_global_position_3d: = InputVec3Data.new ('object_global_position_3d')
 input_object_rotation_3d: = InputVec3Data.new ('object_rotation_3d')
 input_object_global_rotation_3d: = InputVec3Data.new ('object_global_rotation_3d')
 input_object_scale_3d: = InputVec3Data.new ('object_scale_3d')
 input_object_global_scale_3d: = InputVec3Data.new ('object_global_scale_3d')

 input_object_constraint_select: = InputSelectData.new ('object_constraint_select')
 input_object_constraint_apply_on_rest: = InputBoolData.new ('object_constraint_apply_on_rest')
 input_object_constraint_copy_target: = InputObjectData.new ('object_constraint_copy_target')
 input_object_constraint_copy_position: = InputBoolData.new ('object_constraint_copy_position')
 input_object_constraint_copy_rotation: = InputBoolData.new ('object_constraint_copy_rotation')
 input_object_constraint_copy_scale: = InputBoolData.new ('object_constraint_copy_scale')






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

 _constraint_changed ():
 ()
 .request_ui_refresh (get_project_node ())
 ()

 _update_copy_transform_ui ():
 copy: = is_constraint_copy_transform ()
 k in [input_object_constraint_copy_target, input_object_constraint_copy_position, input_object_constraint_copy_rotation, input_object_constraint_copy_scale]:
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
 



 _get_copy_locked_channels () -> Dictionary:
 target: = get_copy_target ()
 is_instance_valid (target) and target.is_2d () and is_copy_transform_active ():
  {'position': False, 'rotation': False, 'scale': False}
 get_copy_driven_channels ()

 _ignore_copy_lock: = False



 _get_own_transform_from_driven (local: Transform3D) -> Transform3D:
 driven: = get_copy_driven_channels ()
 target: = get_copy_target ()
 _ignore_copy_lock or ! (driven.position or driven.rotation or driven.scale) or ! target.is_2d ():
  local
 parent_global: Transform3D = po_node.global_transform * po_node.transform.affine_inverse ()
 new_global: Transform3D = parent_global * local
 own_global: Transform3D = parent_global * _get_inputs_transform (input_object_position_3d, input_object_rotation_3d, input_object_scale_3d)
 origin: Vector3 = new_global.origin
 rotation: Basis = new_global.basis.orthonormalized ()
 scale: Vector3 = new_global.basis.get_scale ()
 driven.position:
  view: = PixelOverCopyTransform.view_axis (self, self)
  = own_global.origin + view * (new_global.origin - own_global.origin).dot (view)
 driven.rotation:
  = PixelOverCopyTransform.roll_around_view (self, rotation, - target.get_global_rotation (), self)
 driven.scale:
  own_scale: Vector3 = own_global.basis.get_scale ()
  = Vector3 (own_scale.x, own_scale.y, scale.z)
 parent_global.affine_inverse () * Transform3D (rotation * Basis.from_scale (scale), origin)


 _get_constraint_disabled_channels () -> Dictionary:
 _get_copy_locked_channels ()

 _apply_constraint_disabled ():
 disabled: = _get_constraint_disabled_channels ()
 .set_disabled (disabled.position)
 .set_disabled (disabled.position)
 .set_disabled (disabled.rotation)
 .set_disabled (disabled.rotation)
 .set_disabled (disabled.scale)
 .set_disabled (disabled.scale)

 _copy_transform_applied: = False
 _last_override_transform = None
 _solving: = False

 _last_copy: = {}

 _last_copy_target: WeakRef



 _apply_copy_transform ():
 _solving or ! is_instance_valid (po_node) or ! po_node.is_inside_tree ():
  
 driven: = get_copy_driven_channels ()
 active: bool = driven.position or driven.rotation or driven.scale
 ()
 = PixelOverCopyTransform.get_follow_priority (self, active)
 ! active and ! _copy_transform_applied:
  
 = True

 active:
  .solve_dependencies (get_copy_target ())
 .transform = _get_inputs_transform (input_object_position_3d, input_object_rotation_3d, input_object_scale_3d)
 active:
  target: = get_copy_target ()
  ! _last_copy_target or _last_copy_target.get_ref () != target:
   = {}
   = weakref (target)
  own_global: Transform3D = po_node.global_transform
  .merge (PixelOverCopyTransform.solve_for_3d (self, target, own_global), True)
  origin: Vector3 = _last_copy.origin if driven.position and _last_copy.has ('origin') else own_global.origin
  rotation: Basis = _last_copy.rotation if driven.rotation and _last_copy.has ('rotation') else own_global.basis.orthonormalized ()
  scale: Vector3 = _last_copy.scale if driven.scale and _last_copy.has ('scale') else own_global.basis.get_scale ()
  .global_transform = Transform3D (rotation * Basis.from_scale (scale), origin)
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


 get_own_global_transform () -> Transform3D:
 _copy_transform_applied and is_instance_valid (po_node) and po_node.is_inside_tree ():
  po_node.global_transform * po_node.transform.affine_inverse () * _get_inputs_transform (input_object_position_3d, input_object_rotation_3d, input_object_scale_3d)
 get_global_transform ()

 po_move (new_parent: PixelOverNodeManager) -> bool:
 can_be_parent (new_parent):
  global_transform = get_own_global_transform ()
  get_parent () is PixelOverNodeManager:
   ().po_remove_child (self)
  ._po_add_child (self)
  ! loading:

   = True
   (global_transform)
   = False
  True
 False

 to_local3d (global_pos: Vector3):
 po_node is Node3D and po_node.is_inside_tree ():
  po_node.to_local (global_pos)
 get_global_transform ().affine_inverse () * (global_pos)

 get_related_dimension_type (po_node_manager):
 is_same_dimension (po_node_manager):
  type
 'bone2d'

 func is_2d ():
 False

 get_layer_root () -> Node3D:
 layer: Node = get_layer ()
 ! layer:
  None
 ! layer.is_in_group ('pixel_over_shader_3d_layer_manager'):
  None
 ! layer.po_node:
  None
 layer.po_node.layer_3dposition


 can_be_parent (new_parent: PixelOverNodeManager):
 super.can_be_parent (new_parent) and (new_parent.is_in_group ('pixel_over_shader_3d_layer_manager') or new_parent.is_in_group ('pixel_over_node3d_manager'))

 can_be_brother (po_node_brother: PixelOverNodeManager) -> bool:
 super.can_be_brother (po_node_brother) and (po_node_brother.is_in_group ('pixel_over_shader_layer_manager') or po_node_brother.is_in_group ('pixel_over_node3d_manager'))

 get_global_rect () -> Rect2:
 po_node:
  po_node.get_rect ()
 Rect2 (0, 0, 0, 0)

 update_scale_from_canvas (canvas: PixelOverNodeManager):
 

 set_global_position (new_pos: Vector2):
 po_node:
  current_translation: Vector3 = input_object_global_position_3d.get_value ()


  new_translation = PixelOverGeometry3D.get_projected (get_camera_3d (), new_pos - get_layer ().po_node.get_canvas_position ())

  new_translation != None:
   (new_translation)


 set_rotation_3d (value: Vector3):
 .request_set_value (value)

 set_global_rotation_3d (value: Vector3):
 .request_set_value (value)

 get_global_position () -> Vector2:
 get_position_on_canvas () + get_layer ().po_node.get_canvas_position ()

 get_position_on_canvas () -> Vector2:
 PixelOverGeometry3D.get_unprojected (get_camera_3d (), get_global_transform ().origin)


 get_rest_transform () -> Transform3D:
 _get_inputs_default_transform (input_object_position_3d, input_object_rotation_3d, input_object_scale_3d)

 get_rest_global_transform () -> Transform3D:
 get_parent ().is_in_group ('pixel_over_node3d_manager'):
  get_parent ().get_global_transform () * get_rest_transform ()
 :
  get_rest_transform ()

 get_global_transform () -> Transform3D:
 po_node:
  po_node.global_transform if po_node and po_node.is_inside_tree () else Transform3D.IDENTITY
 get_parent ().is_in_group ('pixel_over_node3d_manager'):
  get_parent ().get_global_transform () * get_transform ()
 get_transform ()

 get_transform () -> Transform3D:
 po_node:
  po_node.transform if po_node and po_node.is_inside_tree () else Transform3D.IDENTITY
 _get_inputs_transform (input_object_position_3d, input_object_rotation_3d, input_object_scale_3d)

 set_transform (new_transform: Transform3D, request: = True):
 po_node:
  .transform = new_transform
  (request)

 set_global_transform (new_transform: Transform3D, request: = True):
 po_node:
  .global_transform = new_transform
  (request)

 set_basis (new_basis: Basis, request: = True):
 po_node:
  .transform.basis = new_basis
  (request)

 set_global_basis (new_basis: Basis, request: = True):
 po_node:
  .global_transform.basis = new_basis
  (request)

 _update_transform_from_po_node (request: = True):
 ! po_node:
  
 = True
 own_transform: Transform3D = _get_own_transform_from_driven (po_node.transform)

 new_rot: = PixelOverGeometry3D.get_euler_closest (own_transform.basis, input_object_rotation_3d.get_value ())
 new_pos = own_transform.origin
 new_scale = own_transform.basis.get_scale () * 100

 locked: = {'position': False, 'rotation': False, 'scale': False} if _ignore_copy_lock else _get_copy_locked_channels ()
 ! request:
  frame_count = Engine.get_process_frames ()

  input_object_rotation_3d.anim_updated_at != frame_count and ! locked.rotation:
   .set_value (new_rot)
  input_object_position_3d.anim_updated_at != frame_count and ! locked.position:
   .set_value (new_pos)
  input_object_scale_3d.anim_updated_at != frame_count and ! locked.scale:
   .set_value (new_scale)

  .transform = _get_inputs_transform (input_object_position_3d, input_object_rotation_3d, input_object_scale_3d)

  _copy_transform_applied:
   ()
 :
  ! locked.rotation:
   .request_set_value (new_rot)
  ! locked.position:
   .request_set_value (new_pos)
  ! locked.scale:
   .request_set_value (new_scale)


 = False
 ()
 ()
 ()

 is_transformed () -> bool:
 tmp = get_global_transform ()
 .origin = Vector3.ZERO
 ! tmp.is_equal_approx (Transform3D.IDENTITY)

 set_global_scale_3d (value: Vector3):
 .request_set_value (value)

 set_scale_3d (value: Vector3):
 .request_set_value (value)

 set_position_3d (new_translation: Vector3):
 .request_set_value (new_translation)

 set_global_position_3d (new_translation: Vector3):
 .request_set_value (new_translation)




 _init ():
 ()
 

 _before_ready ():
 = tr ('Container')
 = 'node3d'
 = Global.cont_3d_icon

 _ready ():
 ._ready ()
 ('pixel_over_node3d_manager')
 t_inputs: = get_transform_inputs ()
 gt_inputs: = get_global_transform_inputs ()
 idx in t_inputs.size ():
  [idx].metadata_updated.connect (func (): gt_inputs [idx].set_lock (t_inputs [idx].lock))
  [idx].metadata_updated.connect (func (): t_inputs [idx].set_lock (gt_inputs [idx].lock))

 get_transform_inputs () -> Array:
 [input_object_position_3d, input_object_rotation_3d, input_object_scale_3d]

 get_global_transform_inputs () -> Array:
 [input_object_global_position_3d, input_object_global_rotation_3d, input_object_global_scale_3d]

 set_object_basis_3d (value: int):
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
   = input_object_position_3d
  :
   = input_object_rotation_3d
  :
   = input_object_scale_3d
 input

 _get_valid_inputs_basis (input) -> Array:
 inputs: = [input]
 input:
  :
   .push_back (input_object_position_3d)
  :
   .push_back (input_object_rotation_3d)


  :
   .push_back (input_object_scale_3d)
  :
   .push_back (input_object_global_position_3d)
  :
   .push_back (input_object_global_rotation_3d)


  :
   .push_back (input_object_global_scale_3d)
 inputs

 set_object_rotation_3d (value: Vector3):
 ignore_transform_change:
  
 po_node:
  .rotation_degrees = value

  .set_value_no_signal (PixelOverGeometry3D.get_euler_closest (po_node.global_transform.basis, value))
  .set_value_no_signal (po_node.global_transform.basis.get_scale () * 100)

  ()
  ()

 set_object_global_rotation_3d (value: Vector3):
 po_node:
  old_scale: Vector3 = po_node.scale
  basis: Basis = po_node.global_transform.basis
  = PixelOverGeometry3D.set_basis_rotation_euler (basis, Global.deg2radvec3 (value))
  .global_transform.basis = basis
  .position = input_object_position_3d.get_value ()
  .set_value_no_signal (PixelOverGeometry3D.get_euler_closest (po_node.transform.basis, input_object_rotation_3d.get_value ()))
  .scale = old_scale
  .set_value_no_signal (po_node.global_transform.basis.get_scale () * 100)

  ()
  ()


 get_axes_3d () -> Dictionary:




 gt: Transform3D = get_global_transform ()
 t: Transform3D = gt.orthonormalized ()
 x: Vector3 = t * (Vector3.RIGHT)
 y: Vector3 = t * (Vector3.UP)
 z: Vector3 = t * (Vector3.BACK)
 {'origin': gt.origin, 'x': x, 'y': y, 'z': z}

 _get_plane_from_global_axes (origin: Vector3, axes: Vector3):
 p_axes = get_layer ().get_unprojected_axes_3d ()
 plane = None
 axes.length_squared () == 1:
  axes.y == 1:
   p_axes.origin - p_axes.x != Vector2.ZERO:
    = Plane.PLANE_XY
    .d = origin.z
   :
    = Plane.PLANE_YZ
    .d = origin.x
  axes.x == 1:
   p_axes.origin - p_axes.z != Vector2.ZERO:
    = Plane.PLANE_XZ
    .d = origin.y
   :
    = Plane.PLANE_XY
    .d = origin.z
  :
   p_axes.origin - p_axes.x != Vector2.ZERO:
    = Plane.PLANE_XZ
    .d = origin.y
   :
    = Plane.PLANE_YZ
    .d = origin.x
 axes.length_squared () == 2:
  axes.x == 0:
   = Plane.PLANE_YZ
   .d = origin.x
  axes.y == 0:
   = Plane.PLANE_XZ
   .d = origin.y
  axes.z == 0:
   = Plane.PLANE_XY
   .d = origin.z
 plane

 set_object_position_3d (value: Vector3):
 ignore_transform_change:
  
 po_node:
  .position = value

  .set_value_no_signal (po_node.global_transform.origin)
  ()
  ()

 set_object_global_position_3d (value: Vector3):
 po_node:
  .global_transform.origin = value
  .set_value_no_signal (po_node.position)
  ()
  ()

 set_object_scale_3d (value: Vector3):
 ignore_transform_change:
  
 po_node:
  .scale = value / 100
  .set_value_no_signal (po_node.global_transform.basis.get_scale () * po_node.global_transform.basis.get_scale ().sign () * 100 * po_node.scale.sign ())
  ()
  ()

 set_object_global_scale_3d (value: Vector3):
 po_node:
  basis = po_node.global_transform.basis
  = PixelOverGeometry3D.set_basis_scale (basis, value / 100.0)

  .global_transform.basis = basis
  .scale = po_node.scale * po_node.scale.sign () * value.sign ()


  .set_value_no_signal (po_node.scale * 100)
  ()
  ()












 resync_from_po_node ():
 is_deleted () or ! is_instance_valid (po_node):
  
 .set_value_no_signal (PixelOverGeometry3D.get_euler_closest (po_node.global_transform.basis, input_object_rotation_3d.get_value ()))
 .set_value_no_signal (po_node.global_transform.origin)

 .set_value_no_signal (po_node.global_transform.basis.get_scale () * 100)



 resync_to_local ():
 po_node:
  tmp: Vector3 = input_object_scale_3d.get_value ()
  (input_object_position_3d.get_value ())
  (input_object_rotation_3d.get_value ())
  .set_value (tmp)
  .resync ()


 resync_to_global ():
 po_node:
  tmp: Vector3 = input_object_global_scale_3d.get_value ()
  (input_object_global_position_3d.get_value ())
  (input_object_global_rotation_3d.get_value ())
  .set_value (tmp)
  .resync ()

 create_transform_tool (main_node: Node, selected: = False) -> TransformTool:
 selected:
  None
 = preload ('res://scene/editor/tool/transform_tool_visual_3d.tscn').instantiate ()
 .main_node = main_node
 .linked_po_node = self
 .linked_position_input = input_object_position_3d
 .linked_rotation_input = input_object_rotation_3d
 .linked_scale_input = input_object_scale_3d
 transform_tooltip

 update_selection ():
 .update_selection ()
 is_selected ():

  ()

 _update_transform ():
 ._update_transform ()
 ()

 sub_canvas_layer: CanvasLayer

 __generate_sub_layer_po_node ():
 load ('res://scene/custom_nodes/pixel_over_shader_3d_layer.tscn').instantiate ()

 _can_add_shader () -> bool:
 RenderingServer.get_current_rendering_method () == 'forward_plus'



 update_visibility ():
 .update_visibility ()
 ()


 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_node3d.tscn').instantiate ()
 po_node


 _res_render_changed ():
 ()

 _update_aabb ():
 ! po_node:
  
 aabb = AABB (Vector3.ZERO, Vector3.ZERO)
 k in po_node.get_children ():
  ! k is Node3D:
   
  k.is_in_group ('visual'):
   i in k.get_global_edges_3d ():
    = aabb.expand (po_node.to_local (i))
  :
   = aabb.expand (po_node.to_local (k.global_transform.origin))
  = aabb.grow (0.01)
 aabb.size == Vector3.ZERO:
  size: = Vector3.ONE * 0.5
  = AABB (- size * 0.5, size)
 .aabb = aabb

 _get_inputs_transform (input_position: InputVec3Data, input_rotation: InputVec3Data, input_scale: InputVec3Data) -> Transform3D:
 basis = Basis.from_euler (Global.deg2radvec3 (input_rotation.get_value ()))
 = PixelOverGeometry3D.set_basis_scale (basis, input_scale.get_value () / 100)
 Transform3D (basis, input_position.get_value ())

 _get_inputs_default_transform (input_position: InputVec3Data, input_rotation: InputVec3Data, input_scale: InputVec3Data) -> Transform3D:
 basis = Basis.from_euler (Global.deg2radvec3 (input_rotation.get_default_value ()))
 = PixelOverGeometry3D.set_basis_scale (basis, input_scale.get_default_value () / 100)
 Transform3D (basis, input_position.get_default_value ())