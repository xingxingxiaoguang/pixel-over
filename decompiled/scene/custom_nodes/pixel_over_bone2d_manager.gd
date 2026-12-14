extends PixelOverNode2DManager

 PixelOverBone2DManager

 input_bone_target_child: = InputBoolData.new ('bone_target_child')
 input_bone_length: = InputNumberData.new ('bone_length')

 input_bone_constraint_target: = InputObjectData.new ('bone_constraint_target')
 input_bone_constraint_angle_type: = InputSelectData.new ('bone_constraint_angle_type')
 input_bone_constraint_pole_target: = InputObjectData.new ('bone_constraint_pole_target')

 ik_solver: Fabrik

 set_bone_target_child (value):
 .visible = ! value
 ()
 ()

 get_related_dimension_type (po_node_manager):
 is_same_dimension (po_node_manager):
  type
 'bone3d'



 get_index_in_skeleton () -> int:
 po_node:
  po_node.get_index_in_skeleton ()
 -1

 get_all_skeleton_bones () -> Array:
 parent = get_parent ()
 parent is PixelOverBone2DManager:
  = parent.get_parent ()
 ! parent is PixelOverNodeManager:
  [self]
 res: = []
 c in parent.get_po_children_recursive ():
  c is PixelOverBone2DManager:
   .push_back (c)
 res

 get_tip_position () -> Vector2:
 Vector2.RIGHT * input_bone_length.get_value ()

 get_tip_global_position () -> Vector2:
 get_global_transform () * (get_tip_position ())


 get_next_bone ():
 children = get_po_children ()
 k in children:
  k.is_in_group ('pixel_over_bone2d_manager') and k.is_contraint_parent () and k.is_visible () and ! k.is_deleted ():
   k

 _init ():
 ()
 

 _before_ready ():
 = tr ('Bone')
 = 'bone2d'
 = Global.bone_icon

 _ready ():
 ._ready ()
 .visible = False
 ('pixel_over_bone2d_manager')
 .items = [{'text': 'From parent', 'value': 0}, {'text': 'separator'}, {'text': 'None', 'value': 1}, {'text': 'Inverse Kinematics', 'value': 2}, {'text': 'Copy transform', 'value': 3}]
 .set_default_value (0, True)

 .set_default_value (False, True)


 _before_update_transform ():
 ()
 is_top_chain_ik ():
  priority: = 0
  k in [input_bone_constraint_target.get_value (), input_bone_constraint_pole_target.get_value ()]:
   is_instance_valid (k):
    .solve_dependencies (k)
    = max (priority, PixelOverCopyTransform.get_dependency_priority (k))
  priority > 0:
   = priority + 1

 _update_transform ():
 is_top_chain_ik ():
  ()
 ()

 set_object_scale (value):
 (value)
 ()
 ()

 set_object_global_scale (value):
 (value)
 ()
 ()

 set_object_skew (value):
 (value)
 ()
 ()

 set_object_global_skew (value):
 (value)
 ()
 ()

 set_object_position (value):
 (value)
 ()

 set_object_global_position (value):
 (value)
 ()

 set_object_rotation (value):
 (value)
 ()

 set_object_global_rotation (value):
 (value)
 ()

 constraint_target_transform: Transform2D
 set_bone_constraint_target (value = None):
 .toggle_alert = value and (value == get_top_chain_ik () or value.is_child_of (get_top_chain_ik ()))
 is_top_chain_ik () and value and ! Global.is_values_equal_approx (constraint_target_transform, value.get_global_transform ()):
  ()
 value:
  = value.get_global_transform ()
 :
  = Transform2D.IDENTITY

 constraint_pole_target_transform: Transform2D
 set_bone_constraint_pole_target (value = None):
 .toggle_alert = value and (value == get_top_chain_ik () or value.is_child_of (get_top_chain_ik ()))
 is_top_chain_ik () and value and ! Global.is_values_equal_approx (constraint_pole_target_transform, value.get_global_transform ()):
  ()
 value:
  = value.get_global_transform ()
 :
  = Transform2D.IDENTITY

 update_top_chain_ik (_v = None, _v2 = None):
 tmp = get_top_chain_ik ()
 tmp:
  .update_transform ()
 :
  ()

 _update_ik ():
 ()
 is_top_chain_ik () and ik_solver:
  .solve (self)

 set_object_constraint_select (_value):
 (_value)
 is_top_chain_ik ():
  = Fabrik.new ()
 :
  = None
 ()

 set_bone_constraint_angle_type (_value):
 ()

 _update_chain_constraint ():
 tmp = self
 tmp:
  ._update_constraint ()
  = tmp.get_next_bone ()

 _update_constraint ():
 ik = is_constraint_ik ()
 first_ik = is_top_chain_ik ()
 .visible = ik
 .visible = ik and first_ik
 .visible = ik and first_ik
 ()

 _get_constraint_disabled_channels () -> Dictionary:
 disabled: = super ()
 ik = is_ik_active ()
 .position = disabled.position or (ik and ! is_top_chain_ik ())
 .rotation = disabled.rotation or ik
 disabled

 set_object_constraint_apply_on_rest (_value):
 (_value)
 ()


 is_constraint_ik ():
 get_top_chain_ik () != None


 is_ik_active () -> bool:
 top = get_top_chain_ik ()
 ! top:
  False
 project = top.get_project_node ()
 ! (project and project.is_rest_mode ()) or top.input_object_constraint_apply_on_rest.get_value ()

 is_top_chain_ik ():
 input_object_constraint_select.get_value () == 2

 is_contraint_parent ():
 input_object_constraint_select.get_value () == 0

 get_top_chain_ik ():
 input_object_constraint_select.get_value () == 1:
  None
 is_top_chain_ik ():
  self
 is_contraint_parent ():
  parent: Node = get_parent ()
  parent.is_in_group ('pixel_over_bone2d_manager'):
   parent.get_top_chain_ik ()
  :
   None
 None

 update_visibility ():
 .update_visibility ()
 ()

 delete ():
 .delete ()
 ()

 set_object_basis (value: int):
 .set_object_basis (value)
 ()

 init ():
 .set_max_value (Settings.image_max_size.get_value ())

 set_bone_length (value: float):
 po_node is Bone2D:
  .default_length = value
 ()
 ()


 get_global_rest_position ():
 t = get_rest_global_transform ()
 t.get_origin ()

 get_tip_global_rest_position () -> Vector2:
 get_rest_global_transform () * (get_tip_position ())

 is_rest () -> bool:
 ! input_object_scale.is_value_default ():
  False
 ! input_object_position.is_value_default ():
  False
 ! input_object_rotation.is_value_default ():
  False
 ! input_object_skew.is_value_default ():
  False
 True

 _update_bone_rest ():
 ! po_node:
  
 .rest = get_rest_transform ()

 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_bone2d.tscn').instantiate ()
 .resync ()
 po_node

 create_transform_tool (main_node: Node, selected: = False) -> TransformTool:
 selected:
  None
 = preload ('res://scene/editor/tool/bone_tool.tscn').instantiate ()
 .main_node = main_node
 .linked_po_node = self
 .input_length = input_bone_length
 transform_tooltip