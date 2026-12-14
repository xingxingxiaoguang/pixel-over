class_name PixelOverBone3DManager extends PixelOverNode3DManager

 LINK_STATE {none, linked, broken}

 input_bone_target_child: = InputBoolData.new ('bone_target_child')
 input_bone_length: = InputNumberData.new ('bone3d_length')


 input_bone_linked_path: = InputTextData.new ('bone_linked_path')

 link_state: = LINK_STATE.none

 input_bone_constraint_target: = InputObjectData.new ('bone_constraint_target3d')
 input_bone_constraint_angle_type: = InputSelectData.new ('bone_constraint_angle_type')
 input_bone_constraint_pole_target: = InputObjectData.new ('bone_constraint_pole_target3d')

 ik_solver: Fabrik3D


 get_next_bone ():
 children = get_po_children ()
 k in children:
  k.is_in_group ('pixel_over_bone3d_manager') and k.is_contraint_parent () and k.is_visible () and ! k.is_deleted ():
   k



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

 set_object_scale_3d (value):
 (value)
 ()

 set_object_global_scale_3d (value):
 (value)
 ()

 constraint_target_transform: Transform3D
 set_bone_constraint_target3d (value = None):
 .toggle_alert = value and (value == get_top_chain_ik () or value.is_child_of (get_top_chain_ik ()))
 is_top_chain_ik () and value and ! Global.is_values_equal_approx (constraint_target_transform, value.get_global_transform ()):
  ()
 value:
  = value.get_global_transform ()
 :
  = Transform3D.IDENTITY

 constraint_pole_target_transform: Transform3D
 set_bone_constraint_pole_target3d (value = None):
 .toggle_alert = value and (value == get_top_chain_ik () or value.is_child_of (get_top_chain_ik ()))
 is_top_chain_ik () and value and ! Global.is_values_equal_approx (constraint_pole_target_transform, value.get_global_transform ()):
  ()
 value:
  = value.get_global_transform ()
 :
  = Transform3D.IDENTITY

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

 _update_chain_constraint ():
 tmp = self
 tmp:
  ._update_constraint ()
  = tmp.get_next_bone ()

 set_object_constraint_select (_value):
 (_value)
 is_top_chain_ik ():
  = Fabrik3D.new ()
 :
  = None
 ()

 set_bone_constraint_angle_type (_value):
 ()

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
  parent.is_in_group ('pixel_over_bone3d_manager'):
   parent.get_top_chain_ik ()
  :
   None
 None

 get_all_skeleton_bones () -> Array:
 parent = get_parent ()
 parent is PixelOverBone3DManager:
  = parent.get_parent ()
 ! parent is PixelOverNodeManager:
  [self]
 res: = []
 c in parent.get_po_children_recursive ():
  c is PixelOverBone3DManager:
   .push_back (c)
 res



 set_bone_target_child (value):
 .visible = ! value
 ()
 ()

 get_related_dimension_type (po_node_manager):
 is_same_dimension (po_node_manager):
  type
 'bone2d'

 get_tip_position () -> Vector3:
 input_bone_target_child.get_value ():
  childs = get_po_children ()
  k in childs:
   k is Node and k.is_in_group ('pixel_over_bone3d_manager') and k.is_visible () and ! k.is_deleted ():
    k.input_object_position_3d.get_value ()
  Vector3.ZERO
 Vector3.UP * input_bone_length.get_value ()


 get_tip_global_position () -> Vector3:
 get_global_transform () * (get_tip_position ())

 get_tip_global_rest_position () -> Vector3:
 get_rest_global_transform () * (get_tip_position ())

 set_bone3d_length (value: float):
 ()
 ()
 ()

 is_rest () -> bool:
 ! input_object_scale_3d.is_value_default ():
  False
 ! input_object_position_3d.is_value_default ():
  False
 ! input_object_rotation_3d.is_value_default ():
  False
 True




 _init ():
 ()
 

 set_bone_linked_path (value: String):

 (LINK_STATE.none if value == '' else LINK_STATE.linked)

 set_link_state (new_state: int):
 = new_state
 new_icon: Texture2D = Global.bone_icon
 link_state:
  .linked:
   = Global.bone_linked_icon
  .broken:
   = Global.bone_unlinked_icon
 icon == new_icon:
  
 = new_icon
 tree_item:
  .set_icon (0, icon)

 _before_ready ():
 = tr ('Bone')
 = 'bone3d'
 = Global.bone_icon

 _ready ():
 ._ready ()
 ('pixel_over_bone3d_manager')
 .items = [{'text': 'From parent', 'value': 0}, {'text': 'separator'}, {'text': 'None', 'value': 1}, {'text': 'Inverse Kinematics', 'value': 2}, {'text': 'Copy transform', 'value': 3}]
 .set_default_value (0, True)

 .set_default_value (False, True)

 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_bone3d.tscn').instantiate ()
 .resync ()
 po_node

 create_transform_tool (main_node: Node, selected: = False) -> TransformTool:
 selected:
  None
 = preload ('res://scene/editor/tool/transform_tool_bone_3d.tscn').instantiate ()
 .main_node = main_node
 .linked_po_node = self
 .input_length = input_bone_length
 .show_guizmo_unselected = False

 .selectionable = True
 .linked_position_input = input_object_position_3d
 .linked_rotation_input = input_object_rotation_3d
 .linked_scale_input = input_object_scale_3d
 transform_tooltip

 _update_aabb ():
 ! po_node:
  
 .aabb = AABB (Vector3.ZERO, Vector3 (0, input_bone_length.get_value (), 0))