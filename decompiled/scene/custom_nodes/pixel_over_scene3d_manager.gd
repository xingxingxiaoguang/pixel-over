class_name PixelOverScene3DManager extends PixelOverNode3DManager

 input_scene: = InputResScene3DData.new ('scene3d')
 input_scene_animation: = InputSelectData.new ('scene3d_animation')
 input_scene_animation_position: = InputNumberData.new ('scene3d_animation_position')
 input_scene_edit_bones: = InputBoolData.new ('scene3d_edit_bones')
 input_filter: = InputBoolData.new ('filter')
 input_mipmaps: = InputBoolData.new ('mipmaps')
 input_repeat: = InputBoolData.new ('repeat')
 input_materials: = InputResMaterialsData.new ('mtls')

 animation: AnimationPlayer
 skeletons: Dictionary
 skeleton_bones: Dictionary
 disable_skeleton_signal: bool = False
 disable_po_bone_signal: bool = False

 _process (delta):
 (delta)

 disable_skeleton_signal:

  = False

 curr_skeleton: Skeleton3D
 init_skeletons ():
 ! get_project_node () or get_project_node ().loading:

  
 ! input_scene_edit_bones.visible or ! input_scene_edit_bones.get_value ():
  
 ! po_node:
  
 ! get_project_node ():
  
 = {}
 = True

 claimed_po_bones: = {}
 po_bones_by_path: = _get_po_bones_by_linked_path ()
 skeleton: Skeleton3D in po_node.skeletons:
  skeleton_path: = _get_bone_linked_path (skeleton)
  po_skeleton: PixelOverBone3DManager = _get_unclaimed_po_bone (po_bones_by_path, skeleton_path, claimed_po_bones)
  ! po_skeleton:

   po_nm in get_po_children ():
    ! po_nm is PixelOverBone3DManager:
     
    claimed_po_bones.has (po_nm) or po_nm.input_bone_linked_path.get_value () != '':
     
    _is_same_bone_name (po_nm.get_object_name (), skeleton.name) or (po_nm.get_object_name () == 'Skeleton' and skeleton.name == 'Skeleton3D'):
     = po_nm
     
  ! po_skeleton:
   = get_project_node ().create_po_object ('bone3d', False, {'parent': self})
   .input_object_name.request_set_value (skeleton.name)
  (po_skeleton, skeleton_path)
  [po_skeleton] = True
  po_skeleton.direct_transform_changed.is_connected (_po_skeleton_transform_changed):
   .direct_transform_changed.disconnect (_po_skeleton_transform_changed)
  .direct_transform_changed.connect (_po_skeleton_transform_changed.bind (skeleton))
  po_skeleton.is_deleted ():
   .get_project_node ()._undo_redo_register_create_object (po_skeleton)

  [skeleton] = po_skeleton
  [skeleton] = {}
  bones_idx = []
  idx in skeleton.get_bone_count ():
   .push_back (idx)
  = skeleton
  .sort_custom (_sort_bones)
  idx in bones_idx:
   parent_idx = skeleton.get_bone_parent (idx)
   parent = None
   parent_idx == -1:
    = po_skeleton
   skeleton_bones [skeleton].has (parent_idx):
    = skeleton_bones [skeleton] [parent_idx]
   ! parent:
    
   bone_path: = _get_bone_linked_path (skeleton, skeleton.get_bone_name (idx))
   po_bone: PixelOverBone3DManager = _get_unclaimed_po_bone (po_bones_by_path, bone_path, claimed_po_bones)
   ! po_bone:

    po_nm in parent.get_po_children ():
     ! po_nm is PixelOverBone3DManager:
      
     claimed_po_bones.has (po_nm) or po_nm.input_bone_linked_path.get_value () != '':
      
     ! _is_same_bone_name (po_nm.get_object_name (), skeleton.get_bone_name (idx)):
      
     = po_nm
     
   is_new_bone: = po_bone == None
   ! po_bone:
    = get_project_node ().create_po_object ('bone3d', False, {'parent': parent})
    .input_object_name.request_set_value (skeleton.get_bone_name (idx))
    .input_bone_target_child.request_set_value (True)
   (po_bone, bone_path)
   [po_bone] = True
   po_bone.is_deleted ():
    .get_project_node ()._undo_redo_register_create_object (po_bone)

   po_bone.direct_transform_changed.is_connected (_po_bone_direct_transform_changed):

    .direct_transform_changed.disconnect (_po_bone_direct_transform_changed)
   .direct_transform_changed.connect (_po_bone_direct_transform_changed.bind (po_bone, skeleton, idx))
   [skeleton] [idx] = po_bone
   ! is_new_bone:
    = False
    (po_bone, skeleton, idx)
    = True
  not skeleton.pose_updated.is_connected (_skeleton_updated.bind (skeleton)):
   .pose_updated.connect (_skeleton_updated.bind (skeleton))
  (skeleton, True)
 (claimed_po_bones)
 = False



 _get_bone_linked_path (skeleton: Skeleton3D, bone_name: = '') -> String:
 ! is_instance_valid (po_node) or ! is_instance_valid (po_node.scene):
  ''
 ! po_node.scene.is_ancestor_of (skeleton):
  ''
 path: = String (po_node.scene.get_path_to (skeleton))
 bone_name == '':
  path
 path + ':' + bone_name

 _get_po_bones_by_linked_path () -> Dictionary:
 res: = {}
 po_nm in get_po_children_recursive ():
  ! po_nm is PixelOverBone3DManager:
   
  path: String = po_nm.input_bone_linked_path.get_value ()
  path == '' or res.has (path):

   
  [path] = po_nm
 res

 _get_unclaimed_po_bone (po_bones_by_path: Dictionary, path: String, claimed_po_bones: Dictionary) -> PixelOverBone3DManager:
 path == '':
  None
 po_bone: PixelOverBone3DManager = po_bones_by_path.get (path)
 po_bone and claimed_po_bones.has (po_bone):
  None
 po_bone

 _link_po_bone (po_bone: PixelOverBone3DManager, path: String):
 path == '':
  
 po_bone.input_bone_linked_path.get_value () == path:
  
 .input_bone_linked_path.request_set_value (path)

 _update_po_bones_link_state (claimed_po_bones: Dictionary):
 po_nm in get_po_children_recursive ():
  ! po_nm is PixelOverBone3DManager:
   
  claimed_po_bones.has (po_nm):
   .set_link_state (PixelOverBone3DManager.LINK_STATE.linked)
  po_nm.input_bone_linked_path.get_value () != '':
   .set_link_state (PixelOverBone3DManager.LINK_STATE.broken)
  :
   .set_link_state (PixelOverBone3DManager.LINK_STATE.none)

 _is_same_bone_name (po_object_name: String, bone_name: String) -> bool:




 po_object_name.to_snake_case () == bone_name.to_snake_case ():
  True
 po_object_name.validate_node_name ().to_snake_case () == bone_name.validate_node_name ().to_snake_case ()

 _sort_bones (idx1, idx2):
 curr_skeleton.get_bone_parent (idx1) == -1:
  True
 curr_skeleton.get_bone_parent (idx2) == -1:
  False
 curr_skeleton.get_bone_parent (idx1) == idx2:
  False
 curr_skeleton.get_bone_parent (idx2) == idx1:
  True
 idx1 < idx2

 set_scene3d_edit_bones (value):
 ('init_skeletons')

 _po_skeleton_transform_changed (skeleton: Skeleton3D):
 po_skeleton = skeletons.get (skeleton)
 ! po_skeleton:
  
 po_skeleton.is_deleted ():
  

 .set_transform (skeleton.get_parent ().global_transform.affine_inverse () * po_node.scene.global_transform * po_skeleton.get_transform ())

 _po_bone_direct_transform_changed (po_bone, skeleton: Skeleton3D, idx: int):
 po_bone.is_deleted ():
  
 disable_po_bone_signal:
  
 po_skeleton = skeletons.get (skeleton)
 ! po_skeleton:
  
 po_skeleton.is_deleted ():
  
 ! skeleton_bones [skeleton].has (idx):
  


 .set_bone_pose (idx, po_bone.get_transform ())

 _skeleton_updated (skeleton: Skeleton3D, set_rest: = False):



 disable_skeleton_signal:
  
 po_skeleton = skeletons.get (skeleton)
 ! po_skeleton:
  

 = True
 set_rest:
  get_project_node ():
   ().input_rest_pose_mode_data.request_set_value (0)
 .set_transform (po_node.scene.global_transform.affine_inverse () * skeleton.global_transform, False)
 .set_transform (skeleton.get_parent ().global_transform.affine_inverse () * po_node.scene.global_transform * po_skeleton.get_transform ())
 set_rest:
  .input_bone_length.request_set_value (0)
 bones_global_rest: = {}
 idx in skeleton_bones [skeleton]:
  po_bone = skeleton_bones [skeleton] [idx]
  set_rest:
   .set_transform (skeleton.get_bone_rest (idx))
   .input_bone_length.request_set_value (0)
   parent_idx = skeleton.get_bone_parent (idx)
   parent_idx > -1 and skeleton_bones [skeleton].has (parent_idx) and bones_global_rest.has (parent_idx):
    parent = skeleton_bones [skeleton] [parent_idx]
    [idx] = bones_global_rest [parent_idx] * skeleton.get_bone_rest (idx)
    length = Vector3.ZERO.distance_to (skeleton.get_bone_rest (idx).origin)
    .input_bone_length.request_set_value (length)
   :
    [idx] = skeleton.get_bone_rest (idx)


  .set_transform (skeleton.get_bone_pose (idx), False)
  ! po_bone.get_transform ().is_equal_approx (skeleton.get_bone_pose (idx)):
   .set_bone_pose (idx, po_bone.get_transform ())

 = False

 set_repeat (value: bool):
 ()
 
 input_materials.get_value () is Array:
  k in input_materials.get_value ():
   .input_repeat.request_set_value (value)

 set_mipmaps (value: bool):
 ()
 
 input_materials.get_value () is Array:
  k in input_materials.get_value ():
   .input_mipmaps.request_set_value (value)

 set_filter (value: bool):
 ()
 
 input_materials.get_value () is Array:
  k in input_materials.get_value ():
   .input_filter.request_set_value (value)

 set_scene3d_animation (value):
 value is String:
  is_instance_valid (animation):
   animation.has_animation (value):
    .assigned_animation = value
    .set_max_value (animation.current_animation_length)
  :
   .set_max_value (0)
  .resync ()

 set_scene3d_animation_position (value: float):
 is_instance_valid (animation) and animation.assigned_animation != '':

  .seek (value, True)
 is_instance_valid (po_node):
  .update_shape_keys ()
 ()



 get_animation_length (anim_name: String) -> float:
 is_instance_valid (animation):
  anim: = animation.get_animation (anim_name)
  anim:
   anim.length
 0.0

 _input_scene_request_set_value (_input, resource):
 ! resource:
  
 ! input_materials.get_value () or input_materials.get_value () is PixelOverResource:
  .request_set_value (resource)

 set_scene3d (resource: PixelOverResourceScene3d):
 resource and po_node:
  resource.is_resource_ready () and resource.scene:
   new_scene: = resource.get_duplicated_scene ()
   .set_scene (new_scene)
   ()
   input_materials.get_value () == None and input_scene.is_importing:
    .set_value_from_imported (resource)
   .resync ()
   (new_scene)
   .visible = ! po_node.skeletons.is_empty ()
   ('init_skeletons')

   ('_update_scene_icon')
   ()
   .emit ()
   ()

 set_mtls (resource):
 ! is_instance_valid (po_node):
  
 .set_materials (input_materials.get_materials ())
 .visible = ! resource is Array
 .visible = input_mipmaps.visible
 .visible = input_mipmaps.visible
 input_repeat.visible:
  ()
 ()


 _calc_flags ():
 filters: = Global.po_image.compute_filter (input_filter, input_mipmaps, input_repeat)
 texture_filter: BaseMaterial3D.TextureFilter = filters.material_texture_filter
 po_node:
  (po_node, filters)
  ()

 _update_flags (from_node: Node, filters: PixelOverImages.Filters):
 k in from_node.get_children ():
  (k, filters)
  k is MeshInstance3D and k.mesh:
   s in k.mesh.get_surface_count ():
    mat: Material = k.mesh.surface_get_material (s)
    mat is BaseMaterial3D:
     .texture_filter = filters.material_texture_filter
     .texture_repeat = filters.repeat

 _get_visibility_settings_input_value ():
 get_project_node ():
  get_project_node ().po_project_settings_manager.input_show_visual3d.get_value ()
 True


 _init ():
 ()
 

 _before_ready ():
 = tr ('Scene')
 = 'scene3d'
 = Global.scene_3d_icon

 _ready ():
 ._ready ()
 ('pixel_over_scene3d_manager')
 ('pixel_over_visual3d_manager')
 .connect ('request_to_set_value', Callable (self, '_input_scene_request_set_value'))

 _awaiting_project_loaded (from_project):

 ('init_skeletons')

 _init_animation (scene):
 ! scene is Node:
  
 = None
 .items = []
 k in scene.get_children ():
  k is Node3D:
   i in k.get_children ():
    i is AnimationPlayer:
     = i
  k is AnimationPlayer:
   = k
 tmp: = []
 animation:
  k in animation.get_animation_list ():
   .push_back ({'text': k, 'value': k})
 .items = tmp
 .resync ()
 .visible = ! input_scene_animation.items.is_empty ()
 .visible = ! input_scene_animation.items.is_empty ()
 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_scene3d.tscn').instantiate ()
 po_node

 create_transform_tool (main_node: Node, selected: = False) -> TransformTool:
 = super.create_transform_tool (main_node, selected)
 transform_tooltip:
  .default_modulate = 0.0
  .show_guizmo_unselected = False
 transform_tooltip



 _update_aabb ():
 ! po_node:
  
 .aabb = AABB (Vector3.ZERO, Vector3.ZERO)
 .aabb = po_node._update_aabb (po_node.scene, po_node.aabb)

 _update_scene_icon ():
 ! is_instance_valid (po_node) or ! is_instance_valid (input_scene):
  
 ()
 .update_icon (po_node.get_aabb ())


 _update_po_node_visibility_layer (bit: int, activated: bool):
 ! is_instance_valid (po_node):
  
 k in po_node.visual_instances:
  .set_layer_mask_value (bit + 1, activated)