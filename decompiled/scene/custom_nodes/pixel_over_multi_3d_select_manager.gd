extends PixelOverMultiManager

 PixelOverMulti3DSelectManager

 input_group_position_3d: = InputVec3Data.new ('group_position_3d')
 input_group_scale_3d: = InputVec3Data.new ('group_scale_3d')
 input_group_rotation_3d: = InputVec3Data.new ('group_rotation_3d')

 updating_transform: bool = False

 get_transform_inputs () -> Array:
 [input_group_position_3d, input_group_rotation_3d, input_group_scale_3d]

 get_global_transform_inputs () -> Array:
 [input_group_position_3d, input_group_rotation_3d, input_group_scale_3d]

 set_global_basis (new_basis: Basis, request: = True):
 ! is_instance_valid (po_node):
  
 .global_transform.basis = new_basis
 (request)

 _update_transform_from_po_node (request: = True):
 ! is_instance_valid (po_node):
  
 = True
 new_rot: = PixelOverGeometry3D.get_euler_closest (po_node.transform.basis, input_group_rotation_3d.get_value ())
 new_pos = po_node.transform.origin
 new_scale = po_node.transform.basis.get_scale () * 100
 ! request:
  frame_count = Engine.get_process_frames ()

  input_group_rotation_3d.anim_updated_at != frame_count:
   .set_value (new_rot)
  input_group_position_3d.anim_updated_at != frame_count:
   .set_value (new_pos)
  input_group_scale_3d.anim_updated_at != frame_count:
   .set_value (new_scale)

  .transform = _get_inputs_transform (input_group_position_3d, input_group_rotation_3d, input_group_scale_3d)
 :
  .request_set_value (new_rot)
  .request_set_value (new_pos)
  .request_set_value (new_scale)

 get_axes_3d () -> Dictionary:




 gt: Transform3D = get_global_transform ()
 t: Transform3D = gt.orthonormalized ()
 x: Vector3 = t * (Vector3.RIGHT)
 y: Vector3 = t * (Vector3.UP)
 z: Vector3 = t * (Vector3.BACK)
 {'origin': gt.origin, 'x': x, 'y': y, 'z': z}

 func is_2d ():
 False

 get_global_rect () -> Rect2:
 is_instance_valid (po_node):
  po_node.get_rect ()
 Rect2 (0, 0, 0, 0)

 set_group_position_3d (value: Vector3):
 ! is_instance_valid (po_node):
  
 .position = value

 .prepare_redraw ()


 _group_position_3d_input_log_value (_input, _new):
 ! is_instance_valid (po_node):
  
 selected_po_manager in remove_children_from_selected (selected_po_managers):
  po_node.po_node_remote.has (selected_po_manager):
   p: Vector3 = po_node.po_node_remote [selected_po_manager].global_transform.origin
   .set_global_position_3d (p)

 set_group_rotation_3d (value: Vector3):
 ! is_instance_valid (po_node):
  
 .rotation_degrees = value

 .prepare_redraw ()



 _group_rotation_3d_input_log_value (_input, _new):
 ! is_instance_valid (po_node):
  
 selected_po_manager in remove_children_from_selected (selected_po_managers):
  po_node.po_node_remote.has (selected_po_manager):
   t: Transform3D = po_node.po_node_remote [selected_po_manager].global_transform
   .set_global_transform (t)


 set_group_scale_3d (value: Vector3):
 ! is_instance_valid (po_node):
  
 .scale = value / 100

 .prepare_redraw ()







 _group_scale_3d_input_log_value (_input, _new):
 ! is_instance_valid (po_node):
  
 selected_po_manager in remove_children_from_selected (selected_po_managers):
  po_node.po_node_remote.has (selected_po_manager):
   t: Transform3D = po_node.po_node_remote [selected_po_manager].global_transform
   .set_global_transform (t)

 get_layer_root () -> Node3D:
 layer: Node = get_layer ()
 ! layer.is_in_group ('pixel_over_shader_3d_layer_manager'):
  None
 ! layer.po_node:
  None
 layer.po_node.layer_3dposition

 init_po_node ():
 tmp = Node3D.new ()

 .add_child (tmp)
 .owner = po_node
 .root = tmp


 _is_same_skew: = True
 _is_same_rot: = True
 po_node:
  selected_po_manager in selected_po_managers:
   is_ik: bool = selected_po_manager.is_in_group ('pixel_over_bone3d_manager') and selected_po_manager.is_ik_active ()
   is_copied: bool = selected_po_manager.has_method ('is_copy_transform_active') and selected_po_manager.is_copy_transform_active ()
   is_ik or is_copied:
    input_group_position_3d:
     .set_disabled (True)
    input_group_rotation_3d:
     .set_disabled (True)
    input_group_scale_3d:
     .set_disabled (True)
   ! selected_po_manager.is_in_group ('pixel_over_shader_layer_manager'):
    s_po_node = selected_po_manager.po_node
    s_po_node is Node3D and s_po_node.has_method ('get_edges'):
     new_remote = Node3D.new ()






     .po_node_remote [selected_po_manager] = new_remote
     .add_child (new_remote)















 (True)

 get_global_position () -> Vector2:
 get_position_on_canvas () + get_layer ().po_node.get_canvas_position ()


 get_position_on_canvas () -> Vector2:
 PixelOverGeometry3D.get_unprojected (get_camera_3d (), input_group_position_3d.get_value ())

 update_visibility ():
 

 get_global_transform () -> Transform3D:
 po_node.global_transform if po_node and po_node.is_inside_tree () else Transform3D.IDENTITY


 get_transform () -> Transform3D:
 po_node.transform if po_node and po_node.is_inside_tree () else Transform3D.IDENTITY


 set_scale_3d (value: Vector3):
 .request_set_value (value)

 set_position_3d (new_translation: Vector3):
 .request_set_value (new_translation)

 set_global_rotation_3d (value: Vector3):
 (value)

 set_rotation_3d (value: Vector3):
 .request_set_value (value)




 _init ():
 ()
 

 _ready ():
 ._ready ()
 ('pixel_over_multi_3d_select_manager')

 _update_transform (default = False):
 transform_tooltip and po_node:


  aabb: AABB = _calc_aabb ()
  new_pos = po_node.to_global (aabb.position + aabb.size * 0.5)
  default:
   .set_default (new_pos)
  .position = new_pos
  .set_value_no_signal (po_node.position)
  .aabb = _calc_aabb ()
  selected_po_manager in selected_po_managers:
   po_node.po_node_remote.has (selected_po_manager):
    .po_node_remote [selected_po_manager].global_transform = Transform3D (selected_po_manager.get_global_transform ())
  .prepare_redraw ()

 _calc_aabb () -> AABB:
 aabb: AABB
 selected_po_manager in selected_po_managers:
  s_po_node = selected_po_manager.po_node
  s_po_node is Node3D and s_po_node.has_method ('get_edges') and s_po_node.is_visible_in_tree ():
   edges = s_po_node.get_global_edges_3d ()
   edge in edges:
    edge_curr_base = po_node.to_local (edge)
    ! aabb:
     = AABB (edge_curr_base, Vector3.ZERO)
    = aabb.expand (edge_curr_base)
 aabb

 init_inputs ():
 ! has_transform_in_selected_po_manager_inputs ():
  = None
  = None
  = None
 .init_inputs ()

 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_multi_3d_select.tscn').instantiate ()
 po_node

 create_transform_tool (main_node: Node, selected: = False) -> TransformTool:
 selected:
  None
 has_transform_in_selected_po_manager_inputs ():
  = preload ('res://scene/editor/tool/transform_tool_visual_3d.tscn').instantiate ()
  .main_node = main_node
  .linked_po_node = self
  .linked_position_input = input_group_position_3d
  .linked_rotation_input = input_group_rotation_3d
  .linked_scale_input = input_group_scale_3d
  transform_tooltip
 :
  None

 init ():
 .init ()
 s in remove_children_from_selected (selected_po_managers):
  s.is_in_group ('pixel_over_node3d_manager'):
   input in s.inputs:
    .value_changed.connect (_selected_input_value_changed.bind (input))
 input_group_rotation_3d:
  .request_to_set_value.connect (_group_rotation_3d_input_log_value, CONNECT_DEFERRED)
 input_group_scale_3d:
  .request_to_set_value.connect (_group_scale_3d_input_log_value, CONNECT_DEFERRED)
 input_group_position_3d:
  .request_to_set_value.connect (_group_position_3d_input_log_value, CONNECT_DEFERRED)

 get_linked_inputs_id (input, global: bool = get_last_selected_po_manager ().get ('input_object_basis') and get_last_selected_po_manager ().input_object_basis.value == 1) -> Array:

 inputs_id: = []
 input == input_group_position_3d:
  = ['object_global_position_3d' if global else 'object_position_3d']
 input == input_group_scale_3d:
  = ['object_global_scale_3d' if global else 'object_scale_3d', 'object_global_position_3d' if global else 'object_position_3d', 'object_global_rotation_3d' if global else 'object_rotation_3d']
 input == input_group_rotation_3d:
  = ['object_global_rotation_3d' if global else 'object_rotation_3d', 'object_global_position_3d' if global else 'object_position_3d']




 inputs_id

 _get_inputs_transform (input_position: InputVec3Data, input_rotation: InputVec3Data, input_scale: InputVec3Data) -> Transform3D:
 basis = Basis.from_euler (Global.deg2radvec3 (input_rotation.get_value ()))
 = PixelOverGeometry3D.set_basis_scale (basis, input_scale.get_value () / 100)
 Transform3D (basis, input_position.get_value ())