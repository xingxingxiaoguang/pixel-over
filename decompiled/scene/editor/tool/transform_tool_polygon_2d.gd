extends TransformTool

 TransformToolPolygon2D

 grabbers_selected (points_idx)

 var grabbers_cont: = $grabbers_cont
 var grabbers_link_cont: = $grabbers_link_cont
 var grabbers_menu: = $grabbers_menu

 mesh2d_global_points = []
 mesh2d_canvas_global_points = []
 mesh2d_clusters: = []
 mesh2d_edges_count: = 0
 mesh2d_bones: = {}

 selected_bone_idx: = -1

 is_linked_po_node_shape ():
 linked_po_node.is_in_group ('pixel_over_shape_manager')

 is_edit_tool ():
 main_node.main_deform_tool_button.get_selected_id () == 0

 is_deform_tool ():
 main_node.main_deform_tool_button.get_selected_id () == 1

 is_bones_tool ():
 main_node.main_deform_tool_button.get_selected_id () == 2

 show_menu ():
 .get_popup ().popup (Rect2 (get_screen_transform () * get_local_mouse_position (), Vector2.ONE * 50))

 unselect_all_grabbers ():
 k in grabbers_cont.get_children ():
  .selected = False

 select_all_grabbers ():
 k in grabbers_cont.get_children ():
  .selected = True



 _ready ():
 ._ready ()
 ()
 = True
 linked_po_node:
  .connect ('transform_changed', Callable (self, 'prepare_redraw'))
 ()
 main_node:
  .deform_subtool_cont.connect ('main_mode_updated', Callable (self, '_main_mode_updated'))
 linked_po_node:
  linked_po_node.input_mesh2d_default_points.get_value ().is_empty ():
   .deform_subtool_cont.create_generation_dialog ()


 .set_mesh2d_mode (main_node.main_deform_tool_button.get_selected_id (), False)

 _exit_tree ():
 .set_mesh2d_mode (-1, True)

 _main_mode_updated ():
 .set_mesh2d_mode (main_node.main_deform_tool_button.get_selected_id (), False)
 ()

 get_mesh2d_global_points ():
 ! linked_po_node:
  []
 linked_po_node.get_mesh2d_global_points ()


 set_mesh2d_global_points (data: Dictionary):
 ! linked_po_node:
  
 .set_mesh2d_global_points (data)

 _mesh_bone_clicked (bone_tool):
 idx = linked_po_node.mesh2d_get_sorted_bones ().find (bone_tool.linked_po_node)
 = idx if selected_bone_idx != idx or Input.is_mouse_button_pressed (MOUSE_BUTTON_RIGHT) else -1
 ()
 ()

 _grabber_bones_weight_gui_changed (offset: float):
 ! linked_po_node:
  
 grabber in grabbers_cont.get_children ():
  grabber is GrabberWeight and grabber.selected and grabber.old_weights.size () > selected_bone_idx:
   curr_offset = offset
   main_node.po_project_settings_manager.mesh_smooth_enabled.get_value ():
    s = main_node.po_project_settings_manager.mesh_smooth_size.get_value ()
    dist = get_po_pos_from_tool_pos (grabber.global_position).distance_to (cursor_global_position)
    = POInterpolator.interpolate_value (offset, 0 - offset, clamp (dist / s, 0, 1), 1, main_node.po_project_settings_manager.mesh_smooth_transition.get_value (), main_node.po_project_settings_manager.mesh_smooth_easing.get_value ())
   new_weight = clamp (grabber.old_weights [selected_bone_idx] + curr_offset * 0.01, 0, 1)
   delta_weight = grabber.old_weights [selected_bone_idx] - new_weight
   grabber.old_weights [selected_bone_idx] != 1:
    /= (1 - grabber.old_weights [selected_bone_idx])
    .bones_weight [selected_bone_idx] = new_weight
    k in grabber.old_weights.size ():
     grabber.old_weights [k] > 0 and k != selected_bone_idx:
      .bones_weight [k] = grabber.old_weights [k] + grabber.old_weights [k] * delta_weight
    .set_point_weight (grabber.get_index (), grabber.bones_weight)

 _grabber_bones_weight_changed (new_weights):
 ! linked_po_node:
  
 grabber in grabbers_cont.get_children ():
  grabber is GrabberWeight and grabber.selected:
   .set_point_weight (grabber.get_index (), new_weights)

 _has_point (point):
 linked_po_node and linked_po_node.is_global_point_in_mesh2d_polygon (get_po_pos_from_tool_pos (point + global_position))

 _redraw ():
 is_queued_for_deletion ():
  
 = get_mesh2d_global_points ()

 = []
 k in mesh2d_global_points.size ():
  .push_back (get_tool_pos_from_po_pos (mesh2d_global_points [k]))
 aabb = POGeometry.new ().bounding_rect (mesh2d_canvas_global_points)
 = aabb.position
 = aabb.size
 = linked_po_node.input_mesh2d_clusters.get_value ()
 = 0
 = linked_po_node.input_mesh2d_bones.get_value ()
 k in mesh2d_clusters:
  += k
 ._redraw ()
 main_node.bone_tool_cont.get_child_count () <= selected_bone_idx:
  = -1
 k in main_node.bone_tool_cont.get_children ():
  ! k is TransformBoneTool2D:
   
  idx = linked_po_node.mesh2d_get_sorted_bones ().find (k.linked_po_node)
  ! k.is_connected ('mesh_bone_clicked', Callable (self, '_mesh_bone_clicked')):
   .connect ('mesh_bone_clicked', Callable (self, '_mesh_bone_clicked').bind (k))
  .mesh_highlight = idx == selected_bone_idx
  .mesh_po_node = linked_po_node


 child_link_counts = grabbers_link_cont.get_child_count ()

 mesh2d_edges_count > child_link_counts:
  k in mesh2d_edges_count - child_link_counts:
   grabber = preload ('res://scene/editor/tool/grabber.tscn').instantiate ()

   .add_child (grabber)
   .grabber.connect ('gui_input', Callable (self, '_on_grabber_gui_input').bind (grabber))
   .set_meta ('edge', True)
   .corner_radius = 0.7
   .grabber_scale = 0.2
 :
  k in child_link_counts - mesh2d_edges_count:
   last_child = grabbers_link_cont.get_child (grabbers_link_cont.get_child_count () - 1)
   .queue_free ()
   .remove_child (last_child)

 child_counts = grabbers_cont.get_child_count ()
 old_selection: = []
 child_counts > 0:
  valid = True
  grabbers_cont.get_child (0) is GrabberWeight:
   = is_bones_tool ()
  :
   = ! is_bones_tool ()
  ! valid:
   k in grabbers_cont.get_children ():
    .push_back (k.selected)
    .queue_free ()
    .remove_child (k)
   = 0
 mesh2d_canvas_global_points.size () > child_counts:
  k in mesh2d_canvas_global_points.size () - child_counts:
   grabber: Grabber
   is_bones_tool ():
    = preload ('res://scene/editor/tool/grabber_weight_cont.tscn').instantiate ()
    .add_child (grabber)
    .request_bones_weight_gui_change.connect (_grabber_bones_weight_gui_changed)
    .request_bones_weight_change.connect (_grabber_bones_weight_changed)
    .request_auto_weight.connect (_auto_weight_points)
   :
    = preload ('res://scene/editor/tool/grabber.tscn').instantiate ()
    .add_child (grabber)
    .grabber.gui_input.connect (_on_grabber_gui_input.bind (grabber))
   .selection_updated.connect (_grabber_selection_updated.bind (grabber))
   .set_meta ('point_idx', k)
   .set_meta ('points_idx', [k])
 :
  k in child_counts - mesh2d_canvas_global_points.size ():
   last_child = grabbers_cont.get_child (grabbers_cont.get_child_count () - 1)
   .queue_free ()
   .remove_child (last_child)
 grabbers_cont.get_child_count () > 0:
  k in grabbers_cont.get_child_count ():
   grabber = grabbers_cont.get_child (k)
   .global_position = mesh2d_canvas_global_points [k]

   is_bones_tool ():
    .grabber_scale = 0.4
    .corner_radius = 0.0
    .bones_weight = _get_point_bones_weight (k)
    .selected_bone_idx = selected_bone_idx
    .bone_objects = linked_po_node.mesh2d_get_sorted_bones ()
   :
    .corner_radius = 0.7 if k >= mesh2d_edges_count else 0.0
    .grabber_scale = 0.7 if k >= mesh2d_edges_count else 0.5


  k in grabbers_cont.get_child_count ():
   (k)
   grabber = grabbers_cont.get_child (k)
   old_selection.size () > k:
    .selected = old_selection [k]
   :
    (grabber)

 _auto_weight_points (bone_idx: = -1):
 linked_po_node:
  .auto_weight_points (bone_idx, _get_selected_grabbers_idx ())

 _get_selected_grabbers_idx () -> Array:
 idxs: = []
 grabber in grabbers_cont.get_children ():
  grabber is Grabber and grabber.selected:
   .push_back (grabber.get_meta ('point_idx', -1))
 idxs

 _get_point_bones_weight (idx):
 res: = []
 k in mesh2d_bones:
  mesh2d_bones [k].size () > idx:
   .push_back (mesh2d_bones [k] [idx])
  :
   .push_back (0)
 res

 _draw ():
 ._draw ()
 ! linked_po_node:
  
 linked_po_node.is_deleted ():
  
 ! linked_po_node.is_in_group ('pixel_over_visual2d_manager'):
  
 = linked_po_node.input_mesh2d.get_value ()
 is_edit_tool ():
  linked_po_node.polygon and ! mesh2d_global_points.is_empty ():
   col = unselected_color
   .a /= 2
   k in linked_po_node.polygon.polygons:
    i in k.size ():
     idx = k [i]
     idx2 = k [(i + 1) % k.size ()]
     mesh2d_canvas_global_points.size () > idx2 and mesh2d_canvas_global_points.size () > idx:
      p = mesh2d_canvas_global_points [idx] - global_position
      p2 = mesh2d_canvas_global_points [idx2] - global_position
      (p, p2, col)
 ()
 _previous_idx_cluster (k) -> int:
 cidx = linked_po_node.get_mesh2d_cluster_from_idx (k)
 previous_k = posmod (k - 1 - linked_po_node.get_mesh2d_cluster_start_idx (cidx), linked_po_node.input_mesh2d_clusters.get_value () [cidx])
 += linked_po_node.get_mesh2d_cluster_start_idx (cidx)
 previous_k

 _next_idx_cluster (k) -> int:
 cidx = linked_po_node.get_mesh2d_cluster_from_idx (k)
 next_k = posmod (k + 1 - linked_po_node.get_mesh2d_cluster_start_idx (cidx), linked_po_node.input_mesh2d_clusters.get_value () [cidx])
 += linked_po_node.get_mesh2d_cluster_start_idx (cidx)
 next_k

 _update_grabber_link (k):
 k < grabbers_link_cont.get_child_count ():
  previous_k = _previous_idx_cluster (k)
  grabber = grabbers_link_cont.get_child (k)
  .grabber.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if is_edit_tool () else Control.CURSOR_MOVE
  .disabled = ! is_deform_tool ()
  .grabber.mouse_filter = Control.MOUSE_FILTER_STOP if ! is_bones_tool () else Control.MOUSE_FILTER_IGNORE
  .visible = ! k == previous_k and grabbers_cont.get_child_count () > previous_k and grabbers_cont.get_child_count () > k
  .set_meta ('points_idx', [previous_k, k])
  ! grabber.visible:
   
  .rotation = grabbers_cont.get_child (k).global_position.angle_to_point (grabbers_cont.get_child (previous_k).global_position)
  .global_position = (grabbers_cont.get_child (previous_k).global_position + grabbers_cont.get_child (k).global_position) / 2
  .grabber.custom_minimum_size.x = grabbers_cont.get_child (previous_k).global_position.distance_to (grabbers_cont.get_child (k).global_position) + 24
  ._animate (0)
  grabber_hover.visible = False

 _grabber_selection_updated (grabber):
 k = grabber.get_index ()
 k < grabbers_link_cont.get_child_count ():
  previous_k = _previous_idx_cluster (k)
  next_k = _next_idx_cluster (k)
  grabbers_cont.get_child_count () > previous_k and grabbers_cont.get_child_count () > k:
   .get_child (k).selected = grabbers_cont.get_child (k).selected and grabbers_cont.get_child (previous_k).selected
  grabbers_link_cont.get_child_count () > next_k and grabbers_cont.get_child_count () > next_k and grabbers_cont.get_child_count () > k:
   .get_child (next_k).selected = grabbers_cont.get_child (k).selected and grabbers_cont.get_child (next_k).selected
 ()
 .emit (_get_selected_grabbers_idx ())
 moved = False
 was_selected = False

 _select_grabber (grabber, value):

 grabber.has_meta ('edge'):
  idx = grabber.get_index ()
  .get_child (idx).selected = value
  grabber.disabled:
   
  .get_child (_previous_idx_cluster (idx)).selected = value
 :
  .selected = value

 _on_grabber_gui_input (event: InputEvent, grabber):





 event is InputEventMouseMotion:
  grabber_hover.visible = False
  grabber.has_meta ('edge') and is_edit_tool ():
   k = grabber.get_index ()
   k < grabbers_link_cont.get_child_count ():
    previous_k = _previous_idx_cluster (k)
    pos = grabbers_cont.get_child (k).global_position
    pos2 = grabbers_cont.get_child (previous_k).global_position

    grabber_hover.visible = True
    grabber_hover.corner_radius = 0
    grabber_hover.grabber_scale = 1
    grabber_hover.global_position = Geometry2D.get_closest_point_to_segment (get_global_mouse_position (), pos, pos2)

 event is InputEventMouseButton and (event.button_index == MOUSE_BUTTON_LEFT or event.button_index == MOUSE_BUTTON_RIGHT):
  event.pressed:
   ()
   grabber.has_meta ('edge') and is_edit_tool ():
    k = grabber.get_index ()
    k < grabbers_link_cont.get_child_count ():
     previous_k = _previous_idx_cluster (k)
     pos = grabbers_cont.get_child (k).global_position
     pos2 = grabbers_cont.get_child (previous_k).global_position
     new_pos = get_po_pos_from_tool_pos (Geometry2D.get_closest_point_to_segment (get_global_mouse_position (), pos, pos2))


     ()
     ({'insert_idxs': {k: new_pos}})
     
   = False
   = True
   ! grabber.selected:
    = False
    ! Input.is_key_pressed (KEY_SHIFT) and ! Input.is_key_pressed (KEY_CTRL) and event.button_index == MOUSE_BUTTON_LEFT:
     k in grabbers_cont.get_children ():
      .selected = False
    (grabber, True)
   k in grabbers_cont.get_child_count ():
    .get_child (k).update_mouse_offset ()

  :
   ! moved and was_selected and event.button_index == MOUSE_BUTTON_LEFT:
    (grabber, False)
   k in grabbers_cont.get_children ():
    ! Input.is_key_pressed (KEY_SHIFT) and ! Input.is_key_pressed (KEY_CTRL) and event.button_index == MOUSE_BUTTON_LEFT:
     ! moved and was_selected:
      .selected = False
    .update_mouse_offset ()
 disabled: = True
 p in grabber.get_meta ('points_idx', -1):
  linked_po_node.get_mesh2d_locks () is Array:
   linked_po_node.get_mesh2d_locks ().size () == 2:
    ! linked_po_node.get_mesh2d_locks () [0] or ! linked_po_node.get_mesh2d_locks () [1]:
     = False
   :
    = False
  :
   = False
 .grabber.mouse_default_cursor_shape = Control.CURSOR_FORBIDDEN if disabled else Control.CURSOR_MOVE
 selected and ! multi_selected and event is InputEventMouseMotion and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):

  = True
  tmp: = {'edit_idxs': {}}
  count = 0
  i = 0
  .grabber.mouse_default_cursor_shape = Control.CURSOR_MOVE
  i < grabbers_cont.get_child_count () and count < 2:
   grabbers_cont.get_child (i).selected:
    += 1
   += 1
  k in grabbers_cont.get_child_count ():
   grabbers_cont.get_child (k).selected:
    new_pos = Vector2.ZERO
    offset_pos = Vector2.ZERO
    final_pos = Vector2.ZERO
    old_pos = get_po_pos_from_tool_pos (grabbers_cont.get_child (k).old_global_position)
    count == 1:
     = get_po_pos_from_tool_pos (grabbers_cont.get_child (k).get_global_mouse_with_offset ())
     = _snap_new_pos (new_pos)
    :
     = get_po_pos_from_tool_pos (get_global_mouse_position ())
     = get_po_pos_from_tool_pos (grabbers_cont.get_child (k).get_global_mouse_with_offset ())
     = offset_pos + _snap_new_pos (new_pos) - new_pos
     main_node.po_project_settings_manager.mesh_smooth_enabled.get_value ():
      s = main_node.po_project_settings_manager.mesh_smooth_size.get_value ()
      dist = old_pos.distance_to (cursor_global_position)
      = POInterpolator.interpolate_value (old_pos, offset_pos - old_pos, clamp (1 - dist / s, 0, 1), 1, main_node.po_project_settings_manager.mesh_smooth_transition.get_value (), main_node.po_project_settings_manager.mesh_smooth_easing.get_value ())
     = offset_pos
    linked_po_node.get_mesh2d_locks () is Array:
     linked_po_node.get_mesh2d_locks ().size () == 2:
      linked_po_node.get_mesh2d_locks () [0]:
       .x = old_pos.x
      linked_po_node.get_mesh2d_locks () [1]:
       .y = old_pos.y
    ['edit_idxs'] [k] = final_pos
  (tmp)

 _delete_grabbers ():
 is_edit_tool ():
  k = grabbers_cont.get_child_count () - 1
  idx_to_remove: = []
  k >= 0:
   grabbers_cont.get_child (k).selected:
    .get_child (k).selected = False
    .push_back (k)
   -= 1
  .input_mesh2d_default_points.request_set_value ({'value': linked_po_node.input_mesh2d_default_points.get_value (), 'remove_idxs': idx_to_remove})


 last_dir: Vector2


 _input (event):







 = Control.MOUSE_FILTER_STOP if is_edit_tool () else Control.MOUSE_FILTER_IGNORE
 ()
 main_node.tool_selected == Global.TOOL.deform:
  event.is_action ('ui_left') or event.is_action ('ui_right') or event.is_action ('ui_up') or event.is_action ('ui_down'):
   event.is_action_released ('ui_left') or event.is_action_released ('ui_right') or event.is_action_released ('ui_up') or event.is_action_released ('ui_down'):
    last_dir != Vector2.ZERO:
     = Vector2.ZERO
   selected and ! multi_selected and main_node._is_mouse_inside (main_node.main_view_container):
    ()
    event.is_action_pressed ('ui_left'):
     last_dir != Vector2.LEFT:
      = Vector2.LEFT
    event.is_action_pressed ('ui_right'):
     last_dir != Vector2.RIGHT:
      = Vector2.RIGHT
    event.is_action_pressed ('ui_up'):
     last_dir != Vector2.UP:
      = Vector2.UP
    event.is_action_pressed ('ui_down'):
     last_dir != Vector2.DOWN:
      = Vector2.DOWN


    tmp: = {'edit_idxs': {}}
    k in grabbers_cont.get_child_count ():
     grabbers_cont.get_child (k).selected:
      k < mesh2d_global_points.size ():
       ['edit_idxs'] [k] = mesh2d_global_points [k] + last_dir
    (tmp)

   has_focus ():
    ()

 cursor_global_position: Vector2
 _update_cursor ():
 i = 0
 count = 0
 i < grabbers_cont.get_child_count () and count < 2:
  grabbers_cont.get_child (i).selected:
   += 1
  += 1
 count > 1 and main_node.po_project_settings_manager.mesh_smooth_enabled.get_value ():
  ! Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
   = get_po_pos_from_tool_pos (get_global_mouse_position ())
  cursor / color_rect.global_position = get_tool_pos_from_po_pos (cursor_global_position)
  cursor / color_rect.queue_redraw ()
  $cursor / color_rect.draw

  s = main_node.po_project_settings_manager.mesh_smooth_size.get_value () * _get_tool_zoom ()
  cursor / color_rect.draw_circle (Vector2.ZERO, s, Settings.theme_color_text.get_value (), False)
 :
  cursor / color_rect.queue_redraw ()


 _on_transform_tool_polygon_2d_gui_input (event):
 is_bones_tool ():
  selected_bone_idx == -1:
   = Control.CURSOR_FORBIDDEN
  :
   = Control.CURSOR_VSIZE
 :
  = Control.CURSOR_ARROW
 is_edit_tool () and ! is_linked_po_node_shape ():
  = Control.CURSOR_POINTING_HAND
  event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
   event.pressed:
    main_node.deform_subtool_cont.edit_mode == 0:

     tmp: = {'push_back_idxs': [get_po_pos_from_tool_pos (get_global_mouse_position ())]}
     ()
     (tmp)
     





  event is InputEventMouseMotion:
   grabber_hover.grabber_scale = 1
   grabber_hover.corner_radius = 0.7
   grabber_hover.global_position = get_global_mouse_position ()

 init_menus ():
 popup = grabbers_menu.get_popup ()
 .clear ()
 is_edit_tool ():
  .add_icon_item (Global.deform_icon, 'merge_points', 0)
  .add_separator ()
  .add_icon_item (Global.remove_icon, 'delete_point', 1)
  .set_item_shortcut (popup.get_item_count () - 1, Settings.keybinding_object_delete.get_value (), True)

 is_deform_tool ():
  .add_icon_item (Global.reset_icon, 'Reset', 0)
 is_bones_tool ():
  .add_icon_item (Global.auto_weight_icon, 'auto_weight_bone', 0)
  .add_icon_item (Global.remove_icon, 'remove_bone', 1)
  .set_item_shortcut (popup.get_item_count () - 1, Settings.keybinding_object_delete.get_value (), True)
 ! popup.is_connected ('id_pressed', Callable (self, '_grabbers_menu_pressed')):
  .connect ('id_pressed', Callable (self, '_grabbers_menu_pressed'))
 ()

 update_menus ():
 popup = grabbers_menu.get_popup ()
 selected: = 0
 last_idx: = -1
 valid = True
 k in grabbers_cont.get_child_count ():
  grabbers_cont.get_child (k).selected:
   k != last_idx + 1 and last_idx != -1:
    = False
   = k
   += 1
 k in popup.get_item_count ():
  popup.get_item_id (k):
   :
    last_idx == -1:
     = False
    is_edit_tool ():
     .set_item_disabled (k, ! valid)
    is_deform_tool ():
     .set_item_disabled (k, selected == 0)
    is_bones_tool ():
     .set_item_disabled (k, selected_bone_idx == -1)
   :
    is_edit_tool ():
     .set_item_disabled (k, selected == 0)
    is_bones_tool ():
     .set_item_disabled (k, selected_bone_idx == -1)

 _grabbers_menu_pressed (id):
 id:
  :
   is_edit_tool ():
    k = grabbers_cont.get_child_count () - 1
    idx_to_remove: = []
    res: = []
    k >= 0:
     grabbers_cont.get_child (k).selected:
      .get_child (k).selected = False
      .push_back (k)
      mesh2d_global_points.size () > k:
       .push_back (mesh2d_global_points [k])
     -= 1
    ! idx_to_remove.is_empty ():
     .reverse ()
     r = Vector2.ZERO
     i in res:
      += i
     /= res.size ()
     ({'insert_idxs': {idx_to_remove [-1] + 1: r}, 'remove_idxs': idx_to_remove})
   is_deform_tool ():
    points = linked_po_node.input_mesh2d_points.get_duplicated_value ()
    default_points = linked_po_node.input_mesh2d_default_points.get_value ()
    k in grabbers_cont.get_child_count ():
     grabbers_cont.get_child (k).selected:
      [k] = default_points [k]
    .input_mesh2d_points.request_set_value (points)
   is_bones_tool ():
    (selected_bone_idx)
  :
   is_edit_tool ():
    ()
   is_bones_tool ():
    .mesh2d_remove_bone (linked_po_node.mesh2d_get_sorted_bones () [selected_bone_idx])




 _on_transform_tool_polygon_2d_mouse_entered ():
 grabber_hover.visible = is_edit_tool () and ! is_linked_po_node_shape ()


 _on_transform_tool_polygon_2d_mouse_exited ():
 grabber_hover.visible = False