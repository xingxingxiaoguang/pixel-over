class_name PixelOverNodeManager extends PixelOverInputsManager

 requested_selection (select, deselect_all)
 request_shader_selection ()
 shader_selected (pixel_over_shader_manager)
 deletion_updated (value)
 request_move (to_node, shift)
 po_node_ready ()

 direct_transform_changed ()
 transform_changed ()

 TreeButton {
 ,
 


 var auto_add_po_node: = True

 input_shader_manager: = InputExternalObjectData.new ('shader_file')
 tree_item_collapsed: = InputBoolData.new ('tree_item_collapsed')
 input_object_visible: = InputBoolData.new ('object_visible')
 input_blending_mode: = InputSelectData.new ('blending_mode')
 input_shader_enable: = InputBoolData.new ('shader_enable', 'db_shader')
 input_shader_children_apply: = InputBoolData.new ('shader_children_apply', 'db_shader')

 po_node: Node

 tree_item: TreeItem
 is_tree_item_editable: = True
 drag_item: bool = False

 transform_tooltip: TransformTool

 parent_deleted: = False

 deleted: = False


 _cleared_references: Array = []

 visible_by_parent: = True

 is_pass_filter: = True

 po_layer


 ignore_transform_change: = False
 need_emit_transform_changed: = False
 need_update_transform: = False
 need_resync_transform: = False


 sub_po_layer: PixelOverShaderLayer
 bit_activated: int = 0

 _connected_shader_manager: PixelOverShaderManager
 max_layer_bit: int = 17



 get_project_cont () -> Node:
 main = get_project_node ()
 ! main:
  None
 main.po_node_manager_cont

 get_path_in_project () -> NodePath:
 cont = get_project_cont ()
 ! cont:
  NodePath (name)
 cont.get_path_to (self)

 to_parent_local2d (global_pos: Vector2):
 get_parent ().is_in_group ('pixel_over_node_manager'):
  get_parent ().to_local2d (global_pos)
 global_pos

 to_local2d (global_pos: Vector2):
 global_pos

 to_parent_local3d (global_pos: Vector3):
 get_parent ().is_in_group ('pixel_over_node_manager'):
  get_parent ().to_local3d (global_pos)
 global_pos

 to_local3d (global_pos: Vector3):
 global_pos

 set_global_position_from_edge (edge_idx: int, target_edge_pos: Vector2):
 po_node and po_node.has_method ('get_edges'):
  edge_pos = po_node.get_edges () [edge_idx]
  global_pos = get_global_position ()
  ((global_pos + (target_edge_pos - edge_pos)))

 set_global_position (_new_pos: Vector2):
 

 set_global_size (_new_size: Vector3):
 

 set_global_skew (_new_skew: float):
 

 get_global_position () -> Vector2:
 Vector2.ZERO

 get_global_rotation () -> float:
 0.0

 get_global_skew () -> float:
 0.0

 get_position_on_canvas () -> Vector2:
 pos: = get_global_position ()

 view = get_camera_view ()
 view != None:
  view * pos
 get_layer ():
  -= get_layer ().po_node.get_canvas_position ()
 pos



 get_camera_view ():
 layer = get_layer ()
 layer and is_instance_valid (layer.po_node) and layer.po_node is PixelOverShaderLayer and layer.po_node.has_view_transform ():
  layer.po_node.get_view_transform ()
 None


 get_canvas_view_transform () -> Transform2D:
 view = get_camera_view ()
 view != None:
  view
 main = get_project_node ()
 Transform2D (0, main.get_canvas_offset () if main else Vector2.ZERO)


 is_transform_tool_hidden () -> bool:
 False

 update_transform_tool_visibility () -> void:
 is_instance_valid (transform_tooltip):
  ._update_visibility ()
  .prepare_redraw ()

 get_camera_3d () -> Camera3D:
 po_node and po_node.is_inside_tree ():
  po_node.get_viewport ().get_camera_3d ()
 None

 get_unprojected_axes_3d () -> Dictionary:
 ! get_camera_3d ():
  {}
 res: Dictionary = {}
 axes: Dictionary = get_axes_3d ()
 k in axes.keys ():
  [k] = PixelOverGeometry3D.get_unprojected (get_camera_3d (), axes [k])
 res

 get_axes_3d () -> Dictionary:
 {'origin': Vector3.ZERO, 'x': Vector3.ZERO, 'y': Vector3.ZERO, 'z': Vector3.ZERO}

 get_exported_tags (project: Node) -> Dictionary:
 data: Dictionary = super.get_exported_tags (project)
 parent: Node = get_parent ()
 parent and parent is PixelOverNodeManager:
  ['parent_id'] = Global.get_manager_id (parent, project)
 ['path'] = str (get_path_in_project ())
 data

 func is_2d ():
 True

 func is_animation () -> bool:
 False

 get_related_dimension_type (po_node_manager):
 ''

 is_same_dimension (po_node_manager):
 is_2d () == po_node_manager.is_2d ()

 get_layer ():
 is_instance_valid (po_layer):
  po_layer
 parent: Node = get_parent ()
 ! parent:
  None
 parent.is_in_group ('pixel_over_layer_manager'):
  = parent
 ! parent.is_in_group ('pixel_over_node_manager'):
  = None
 :
  = parent.get_layer ()
 po_layer

 get_parent_with_layer ():
 parent: Node = get_parent ()
 ! parent:
  None
 ! parent.is_in_group ('pixel_over_node_manager'):
  None
 (parent.input_shader_manager.get_value () and parent.input_shader_children_apply.get_value ()) or parent.is_in_group ('pixel_over_layer_manager'):
  parent
 parent.get_parent_with_layer ()

 get_viewport_refreshing ():
 result: = 0
 po_manager in get_po_children ():
  += po_manager.get_viewport_refreshing ()
 ! _get_sub_layer_po_node ():
  result
 result + _get_sub_layer_po_node ().viewport_refreshing

 set_shader_enable (value: bool):
 _get_sub_layer_po_node ():

  ().enable_shaders = value and input_shader_manager.get_value () != None
  ()._init_textures ()
  get_parent_with_layer ():
   ().update_sub_layers ()
  ().update_all_viewports ()
 set_blending_mode (value: int):
 .visible = _get_sub_layer_po_node () != None
 _get_sub_layer_po_node ():
  ().sprite_result.material.set_shader_parameter ('blending_mode', value)

  ().update_all_viewports ()

 set_shader_children_apply (_v):
 ()
 ()
 get_parent_with_layer ():
  ().update_sub_layers ()
 ()

 get_object_name () -> String:
 input_object_name:
  input_object_name.get_value ()
 super ()

 set_object_name (value: String):
 tree_item:
  .set_text (0, value)
  .set_tooltip_text (0, value)
 .set_object_name (value)

 get_tooltip_texture () -> Texture2D:


 None

 get_global_rect () -> Rect2:
 Rect2 (0, 0, 0, 0)

 resync_with_canvas ():
 ! project_node:
  
 ! _get_sub_layer_po_node ():
  
 canvas_manager = project_node.main_canvas
 ().set_canvas_position (canvas_manager.get_global_position ())
 ().set_position (- canvas_manager.get_global_position ())
 ().set_canvas_max_size (canvas_manager.input_canvas_max_size.get_value ())
 ()




 _resync_view_with_canvas ():
 ()



 apply_layer_view_to_sub_layer () -> void:
 ! is_instance_valid (sub_po_layer) or ! sub_po_layer.is_node_ready () or sub_po_layer is PixelOverShader3DLayer:
  
 view = get_camera_view ()
 changed: bool = sub_po_layer.set_view_transform (view)
 view != None:
  .set_parent_view_compensation (view.affine_inverse () * sub_po_layer.get_raw_view_transform ())
 :
  .set_parent_view_compensation (Transform2D.IDENTITY)

 changed and project_node:
  .redraw_transform_tools ()

 update_children_parent_layer ():
 c in get_po_children_recursive ():
  ._update_layer_bit_from_parent_layer ()

 _update_layer_bit_from_parent_layer ():
 parent_layer = get_parent_with_layer ()
 ! parent_layer:
  
 i in 19:


  sub_po_layer:
   .set_visibility_layer_bit (i, parent_layer.bit_activated == i)
   .sprite_result.set_visibility_layer_bit (i, parent_layer.bit_activated == i)
   (i, bit_activated == i)
  :
   (i, parent_layer.bit_activated == i)
 c in transform_changed.get_connections ():
  c.get ('signal', None) and c.get ('callable', None):
   c.callable.get_method () == 'update_all_viewports':
    .signal.disconnect (c.callable)
 parent_layer._get_sub_layer_po_node ():
  .connect (parent_layer._get_sub_layer_po_node ().update_all_viewports)

  get_layer () is PixelOverShader3DLayerManager:
   
 ._get_sub_layer_po_node ().update_all_viewports ()



 set_shader_file (pixel_over_shader_manager: PixelOverShaderManager):
 _connected_shader_manager != pixel_over_shader_manager:
  ()
 ! pixel_over_shader_manager or ! _can_add_shader ():
  sub_po_layer:
   .queue_free ()
   = None
  get_parent_with_layer () and bit_activated != get_parent_with_layer ().bit_activated:
   (get_parent_with_layer ().bit_activated)
  .input_text_data = None
  .resync ()
  .resync ()
  get_parent_with_layer ():
   ().update_sub_layers ()
  ()
  
 ()
 .input_text_data = pixel_over_shader_manager.input_object_name
 .mode_2d = is_2d ()
 k in pixel_over_shader_manager.get_signal_list ():
  'shader' in k.name or 'effect' in k.name:
   callable: = Callable (_get_sub_layer_po_node (), k.name.replace ('update_', 'set_'))
   callable.is_valid () and _get_sub_layer_po_node () and ! pixel_over_shader_manager.is_connected (k.name, callable):
    .connect (k.name, callable)
 k in pixel_over_shader_manager.inputs:
  .resync ()
 ()
 ! pixel_over_shader_manager.is_connected ('selection_updated', Callable (self, '_update_tree_buttons')):
  .connect ('selection_updated', Callable (self, '_update_tree_buttons'))



 _get_sub_layer_po_node ():
  .resync ()
  .resync ()
  .palette_set_layer_vp (_get_sub_layer_po_node ().viewport_adjusted)
  ! _get_sub_layer_po_node ().layer_viewports_updated.is_connected (pixel_over_shader_manager._layer_viewports_updated):
   ().layer_viewports_updated.connect (pixel_over_shader_manager._layer_viewports_updated.bind (_get_sub_layer_po_node ().viewport_adjusted), CONNECT_DEFERRED)
 = pixel_over_shader_manager
 ()
 get_parent_with_layer ():
  ().update_sub_layers ()
 ()


 _disconnect_shader_file ():
 old_shader: = _connected_shader_manager
 = None
 ! is_instance_valid (old_shader):
  
 old_shader.selection_updated.is_connected (_update_tree_buttons):
  .selection_updated.disconnect (_update_tree_buttons)
 sub_layer = _get_sub_layer_po_node ()
 ! is_instance_valid (sub_layer):
  
 k in old_shader.get_signal_list ():
  'shader' in k.name or 'effect' in k.name:
   callable: = Callable (sub_layer, k.name.replace ('update_', 'set_'))
   old_shader.is_connected (k.name, callable):
    .disconnect (k.name, callable)
 c in sub_layer.layer_viewports_updated.get_connections ():
  c.callable.get_object () == old_shader:
   .layer_viewports_updated.disconnect (c.callable)
 old_shader.input_shader_palette.layer_viewport == sub_layer.viewport_adjusted:
  .palette_set_layer_vp (None)

 get_layer_available_bit () -> int:
 ! get_layer ():
  0
 layer_bit_activated: int = 1 << 0

 node in get_layer ().get_po_children_recursive ():
  node.input_shader_manager.get_value () and node != self:
   = layer_bit_activated | (1 << node.bit_activated)
 new_layer_bit: = 0
 i in range (1, max_layer_bit + 1):
  (layer_bit_activated & (1 << i)):
   
  = i
  
 new_layer_bit

 _generate_sub_layer_po_node ():
 new_layer_bit: int = get_layer_available_bit ()
 new_layer_bit == 0:
  .create_accept_dialog ('max_sub_layer_reached')
  .request_set_value (None)
  
 ! _get_sub_layer_po_node ():
  = __generate_sub_layer_po_node ()
  .z_as_relative = True
  .z_index = 0

  .add_child (sub_po_layer)
  .move_child (sub_po_layer, 0)
  .layer_viewports_updated.connect (_emit_transform_changed)
  sub_po_layer is PixelOverShader3DLayer:
   .sprite_result.visible = False


  ()
 get_layer () and get_layer ().po_node and sub_po_layer:
  (new_layer_bit)
  .set_main_layer (get_layer ().po_node)
  .viewport.world_2d = get_layer ().po_node.viewport.world_2d
  .viewport.world_3d = get_layer ().po_node.viewport.world_3d
  .sync_vp_worlds ()

  ()


 __generate_sub_layer_po_node ():
 load ('res://scene/custom_nodes/pixel_over_shader_layer.tscn').instantiate ()

 update_sub_layers ():
 ! _get_sub_layer_po_node () is PixelOverShader3DLayer:
  
 ! _can_add_shader ():
  
 sub_layers: Dictionary [int, Array] = {Global.View.NO_EFFECTS: [], Global.View.PREVIEW: [], Global.View.NORMAL_BUFFER: [], Global.View.DEPTH_BUFFER: [], Global.View.DEPTH_BUFFER_NO_EFFECTS: []}
 po_m: PixelOverNodeManager in get_po_children_recursive ():
  po_m.is_deleted ():
   
  layer_po_node = po_m._get_sub_layer_po_node ()
  po_m.get_parent_with_layer () == self and is_instance_valid (layer_po_node) and layer_po_node is PixelOverShader3DLayer and ! po_m is PixelOverShaderLayerManager:
   ! layer_po_node.viewport_textures_updated.is_connected (update_sub_layers):
    .viewport_textures_updated.connect (update_sub_layers)
   key in sub_layers:
    [key].push_back (layer_po_node.get_views_texture ().get (key, None))
 ().update_shader_sub_layers (sub_layers)

 _update_comparison ():
 _get_sub_layer_po_node ():
  ().set_view (get_project_node ().po_project_settings_manager.input_compare.value, get_project_node ().compare_tooltip.get_comparison_pos (), get_project_node ().compare_tooltip.get_compare_left (), get_project_node ().compare_tooltip.get_compare_right ())
  ()

 _update_layer_bit (new_bit: int):
 = new_bit
 i in max_layer_bit + 1:
  sub_po_layer:
   .viewport.set_canvas_cull_mask_bit (i, bit_activated == i)
   sub_po_layer is PixelOverShader3DLayer:
    .viewport_buffer.set_canvas_cull_mask_bit (i, bit_activated == i)
    .viewport_depth_buffer.set_canvas_cull_mask_bit (i, bit_activated == i)
    .directional_light.set_layer_mask_value (i + 1, bit_activated == i)
    camera in sub_po_layer.cameras:
     .set_cull_mask_value (i + 1, bit_activated == i)
    .cache_depth_buffer.set_layer_mask_value (i + 1, bit_activated == i)
  (i, bit_activated == i)
 ().update_children_parent_layer ()

 _update_po_node_visibility_layer (bit: int, activated: bool):
 

 _get_sub_layer_po_node ():
 sub_po_layer

 _init ():
 ()
 = InputTextData.new ('object_name')

 _ready ():
 ._ready ()
 ('pixel_over_node_manager')
 .connect (_child_exiting_tree)

 get_tooltip () -> String:
 ! input_object_name:
  ''
 input_object_name.get_value ()

 can_be_brother (po_node_brother: PixelOverNodeManager) -> bool:
 po_node_brother != None && ! po_node_brother.is_deleted () && ! po_node_brother.is_child_of (self)

 can_be_parent (new_parent: PixelOverNodeManager) -> bool:
 new_parent == None or new_parent.is_deleted ():
  False
 ! new_parent.can_have_children ():
  False
 self != new_parent && ! new_parent.is_child_of (self)


 can_have_children () -> bool:
 True

 is_child_of (new_parent: PixelOverNodeManager) -> bool:
 new_parent == None:
  False
 k in new_parent.get_po_children_recursive ():
  k == self:
   True
 False

 po_add_child (node: PixelOverNodeManager, below: PixelOverNodeManager = None, rename: = ''):
 (node, below, rename)
 ()

 _po_add_child (node: PixelOverNodeManager, below: PixelOverNodeManager = None, rename: String = ''):
 rename != '':
  .name = rename
 below == None:
  (node, True)
 :
  .add_sibling (node, True)
 node.input_object_name:
  rename != '':
   .input_object_name.set_default_value (node.name)
  node.input_object_name.get_value () == '':
   .input_object_name.set_default_value (type)
 po_node and node.po_node:
  po_node_cont = get_po_node_child_cont ()
  node.po_node.get_parent () != po_node_cont:
   below == None or ! below.get_po_node_child_cont ():
    .add_child (node.po_node)
   :
    .get_po_node_child_cont ().add_sibling (node.po_node)
 :
  .create_po_node ()

 (node)
 node.is_in_group ('pixel_over_node2d_manager') or node.is_in_group ('pixel_over_node3d_manager'):
  .resync_to_local ()
  .update_transform ()


 get_project_node () and ! get_project_node ().loading:
  i in inputs:
   i is InputObjectData:
    i.value == None and i.auto_set_to_child:
     .request_set_value (node)
 .input_shader_manager.resync ()
 n in node.get_po_children_recursive ():
  .input_shader_manager.resync ()

 po_remove_child (node: PixelOverNodeManager):
 (node)

 _po_remove_child (node: PixelOverNodeManager):


 (node)
 get_po_node_child_cont () and node.po_node:
  ().remove_child (node.po_node)
 (node)
 ()

 func remove_children_from_selected (new_selected_po_node_managers: Array):
 = new_selected_po_node_managers.duplicate ()
 n in new_selected_po_node_managers:
  k in n.get_po_children_recursive ():
   k in new_selected_po_node_managers:
    .erase (k)
 new_selected_po_node_managers


 po_move (new_parent: PixelOverNodeManager) -> bool:
 can_be_parent (new_parent):
  get_parent () is PixelOverNodeManager:
   ().po_remove_child (self)
  ._po_add_child (self)
  True
 False

 po_move_between_shift (child: PixelOverNodeManager, shift: int):
 shift == -1:
  = 0
 move: = True
 ! (child in get_parent ().get_po_children ()):
  = po_move (child.get_parent ())
 :
  child.get_index () > get_index ():
   -= 1
 move:
  ().move_child (self, child.get_index () + shift)
  po_node and child.po_node:
   .get_parent ().move_child (po_node, child.po_node.get_index () + shift)



 po_move_child_before_child (child: PixelOverNodeManager, target: PixelOverNodeManager):
 child != None:
  self != child.get_parent ():
   .po_move (self)
  position: int = get_child_count () - 1
  is_in_group ('pixel_over_layer_manager') and child.is_in_group ('pixel_over_layer_manager'):
   = 1
  target != None:
   = target.get_index () if target.get_index () < child.get_index () else target.get_index () - 1
  (child, position)

 po_move_child (child: PixelOverNodeManager, position: int):
 child.drag_item:
  .drop_tree_item ()
 po_node_manager = None
 get_child_count () > position:
  = get_child (position)
 po_node_manager and po_node_manager.is_in_group ('pixel_over_node_manager'):
  (child, position)
  get_po_node_child_cont () and child.po_node and po_node_manager.po_node:
   ().move_child (child.po_node, po_node_manager.po_node.get_index ())


  .update_visibility ()
  .po_node_ready.emit ()


 get_po_children () -> Array [PixelOverNodeManager]:
 po_children: Array [PixelOverNodeManager] = []
 k in get_children ():
  k is PixelOverNodeManager:
   .push_back (k)
 po_children

 get_po_children_recursive (nodes = get_po_children ()) -> Array [PixelOverNodeManager]:
 all_children: Array [PixelOverNodeManager] = []
 n: Node in nodes:
  n is PixelOverNodeManager:
   .push_back (n)
   n.get_child_count () > 0:
    += get_po_children_recursive (n.get_po_children ())
 all_children

 deconnect_child_po_node_manager_signal (child_po_node_manager: PixelOverNodeManager):
 

 connect_child_po_node_manager_signal (child_po_node_manager: PixelOverNodeManager):
 

 _enter_tree ():
 = None
 ()

 _child_exiting_tree (node: Node):
 .call_deferred ()

 _exit_tree ():
 = None
 signals_connected = get_signal_connection_list ('transform_changed')
 s in signals_connected:
  callable = s.callable
  sign = s.signal
  sign is Signal and callable is Callable and callable.get_object () is Node and callable.get_object ().is_in_group ('pixel_over_shader_layer_manager'):
   .disconnect (callable)

 create_po_node ():
 = _create_po_node ()
 po_node == None:
  None
 .name = name
 ! auto_add_po_node:
  .emit ()
  po_node
 child_of: = get_parent ()
 child_of.get ('po_node'):
  = get_parent ().get_po_node_child_cont ()
 .add_child (po_node)
 get_index () < get_parent ().get_child_count () - 1:
  below = get_parent ().get_child (get_index () + 1)
  below and below.get ('po_node'):
   index: int = below.po_node.get_index ()
   .move_child (po_node, index)
 ()
 .emit ()
 po_node

 _create_po_node () -> Node:
 None

 get_po_node_child_cont () -> Node:
 po_node

 create_transform_tool (main_node: Node, selected: = False) -> TransformTool:
 selected:
  None
 = load ('res://scene/editor/tool/transform_tool_visual_2d.tscn').instantiate ()
 .main_node = main_node
 .linked_po_node = self
 transform_tooltip

 create_item (object_tree: Tree, child_of: TreeItem):
 ! input_object_name:
  
 ! auto_add_po_node:
  
 = object_tree.create_item (child_of)
 .set_text (0, input_object_name.get_value () if input_object_name != None else type)
 .set_tooltip_text (0, get_tooltip ())
 .set_icon (0, icon)
 .set_metadata (0, self)
 .set_collapsed (tree_item_collapsed.get_value ())
 .set_editable (0, is_tree_item_editable)
 ()
 ! object_tree.item_edited.is_connected (_rename_from_tree_item):
  .item_edited.connect (_rename_from_tree_item)
 n in get_po_children ():
  ! n.deleted and n.is_pass_filter:
   .create_item (object_tree, tree_item)

 set_tree_item_collapsed (value: bool):
 tree_item:
  tree_item.is_collapsed () != value:
   .set_collapsed (value)

 _rename_from_tree_item ():
 is_selected () and tree_item:
  .request_set_value (tree_item.get_text (0))

 update_selection ():

 is_selected ():
  (False)
 is_instance_valid (transform_tooltip):
  is_selected ():
   ()
  .display (is_selected (), is_multi_selected ())

 move_transform_tooltip_to_top ():
 is_instance_valid (transform_tooltip):
  .move_before ()



 request_selection (select, deselect_all: bool):


 .emit (select, deselect_all)

 select (new_multi_selected = False):
 .select (new_multi_selected)
 ()

 deselect ():
 .deselect ()
 ()

 is_deletable () -> bool:
 True

 delete ():
 deleted or ! is_deletable ():
  
 = name.md5_text ()
 (False, False)
 = True
 ()
 ()
 get_parent ().is_in_group ('pixel_over_node_manager'):
  ().update_transform ()
 get_parent_with_layer ():
  ().update_sub_layers ()

 _delete_rec ():
 k in get_po_children ():
  .parent_deleted = True
  ._delete_rec ()
 .emit (True)
 tree_item:
  .free ()
  = None
 is_instance_valid (transform_tooltip):
  .queue_free ()
  = None
 is_instance_valid (po_node):
  p_po_node: Node
  get_parent ().is_in_group ('pixel_over_node_manager') and is_instance_valid (get_parent ().get_po_node_child_cont ()):
   = get_parent ().get_po_node_child_cont ()
  p_po_node == None:
   = po_node.get_parent ()
  po_node.is_inside_tree ():
   .remove_child (po_node)
  .queue_free ()
  = None


 undelete ():
 ! deleted:
  
 parent_deleted:
  
 = False
 input_object_name:
  .resync ()
 ()
 _get_sub_layer_po_node () and input_shader_manager.get_value ():
  .get_value ().palette_set_layer_vp (_get_sub_layer_po_node ().viewport_adjusted)
 (True, False)
 ()
 .emit (False)
 ()


 add_cleared_reference (input: InputData):
 .push_back (weakref (input))


 _restore_cleared_references ():
 refs: Array = _cleared_references
 = []
 k in refs:
  input = k.get_ref ()
  input:
   .set_value (self)
 k in get_po_children ():
  ! k.is_deleted ():
   ._restore_cleared_references ()

 _undelete ():
 ! po_node and ! deleted and ! parent_deleted:

  ()
  ()
  ()
  k in get_po_children ():
   .parent_deleted = False
   ._undelete ()
  _get_sub_layer_po_node ():
   ()
   ().set_activated (True)

 is_deleted () -> bool:
 deleted or parent_deleted

 is_visible () -> bool:
 input_object_visible.get_value () and visible_by_parent

 _get_visibility_settings_input_value ():
 True

 set_object_visible (_value: bool):
 ()

 update_visibility ():
 is_instance_valid (po_node) and po_node.has_method ('set_visible'):
  .set_visible (is_visible () and _get_visibility_settings_input_value ())
 is_instance_valid (transform_tooltip):
  ._update_visibility ()
 ()
 po_node_manager in get_po_children ():
  .visible_by_parent = is_visible ()
  .update_visibility ()

 tree_button_pressed (id: int):
 column: int = 0
 ! tree_item:
  



 id:
  .SHADER:
   (True)
  .VISIBILITY:
   .request_set_value (! input_object_visible.get_value ())

   .requested_set_value_from_interface.emit ()

 _create_tree_buttons ():
 column: int = 0
 ! tree_item:
  
 idx in tree_item.get_button_count (column):
  .erase_button (column, 0)
 curr_idx: = 0
 _can_add_shader ():
  .add_button (column, Global.shader_icon, TreeButton.SHADER, False, 'Select shader')

  += 1
 input_object_visible.visible:
  .add_button (column, Global.visible_icon, TreeButton.VISIBILITY, False, 'Toggle visibility')
  .set_button_color (column, curr_idx, Settings.theme_color_text.get_value ())

  += 1
 ()

 _can_add_shader () -> bool:
 True

 _update_tree_buttons ():
 column: int = 0
 ! tree_item:
  
 idx in tree_item.get_button_count (column):
  tree_item.get_button_id (column, idx):
   .SHADER:
    shader = input_shader_manager.get_value ()



    shader_selected: bool = self in get_project_node ().selected_managers_shader if get_project_node () else False
    .set_button_color (column, idx, Settings.theme_color_primary.get_value () if shader_selected else Settings.theme_color_text.get_value ())
    .set_button (column, idx, Global.shader_icon if shader != None else Global.no_shader_icon)

   .VISIBILITY:
    .set_button (column, idx, Global.visible_icon)

    .set_button_color (column, idx, Settings.theme_color_text.get_value ())
    ! input_object_visible.get_value ():
     .set_button (0, idx, Global.hide_icon)

    ! is_visible ():
     valpha = Settings.theme_color_text.get_value ()
     .a = 0.25
     .set_button_color (column, idx, valpha)


 unselect_shader ():
 input_shader_manager.get_value () != None and input_shader_manager.get_value ().is_selected ():
  .emit (None)

 select_shader (from_button: bool = True):
 from_button:
  .emit ()




 input_shader_manager.get_value ():
  .emit ()
 :
  layer = get_layer ()
  ! layer or layer == self:
   
  .select_shader ()

 prepare_selection (value: bool):
 transform_tooltip:
  .prepare_selection = value
  .display (False, False)



 resync_to_inputs ():
 .resync_to_inputs ()
 input_shader_manager.get_value () != None:
  .get_value ().resync_to_inputs ()

 resync_from_po_node ():

 

 get_transform_inputs () -> Array:
 []

 get_global_transform_inputs () -> Array:
 []

 update_transform ():
 is_deleted ():
  
 sub_po_layer:
  .global_transform = Transform2D (0, Vector2.ZERO)


  .update_all_viewports ()
 = True

 = True
 .emit ()


 _before_update_transform ():
 

 _update_transform ():
 is_instance_valid (transform_tooltip):
  .prepare_redraw ()
 k in get_po_children ():

  .need_update_transform = True
  k.sub_po_layer:
   .sub_po_layer.global_transform = Transform2D (0, Vector2.ZERO)
   .sub_po_layer.update_all_viewports ()

 resync_children_transform ():
 k in get_po_children ():
  .need_resync_transform = True

 _emit_transform_changed ():
 is_deleted ():
  
 .emit ()

 _process (delta):
 is_deleted ():
  
 need_resync_transform:
  ()

  ()
  = True
  = False
 need_update_transform:
  ()
  ()
  = False

  ()
  = False