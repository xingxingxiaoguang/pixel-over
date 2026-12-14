extends TransformTool

 TransformToolBezier2D

 grabbers_selected (points_idx)

 var grabbers_cont: = $grabbers_cont
 var handles_cont: = $handles_cont
 var grabbers_menu: = $grabbers_menu
 var grabber_hover: = $grabber_hover

 INSERT_THRESHOLD_PX: = 8.0


 HandleConstraint {
 ,
 ,
 


 _get_handle_constraint () -> int:
 main_node and main_node.po_project_settings_manager:
  main_node.po_project_settings_manager.bezier_handle_constraint.get_value ()
 HandleConstraint.SYMMETRIC

 bezier_global_points: = []
 bezier_canvas_points: = []

 pending_append: = False
 moved: = False
 was_selected: = False



 get_points () -> Array:
 ! linked_po_node:
  []
 linked_po_node.get_bezier_global_points ()

 set_points (data: Dictionary):
 linked_po_node:
  .set_bezier_global_points (data)

 unselect_all_grabbers ():
 k in grabbers_cont.get_children ():
  .selected = False

 _get_selected_grabbers_idx () -> Array:
 idxs: = []
 k in grabbers_cont.get_child_count ():
  grabbers_cont.get_child (k).selected:
   .push_back (k)
 idxs

 get_bezier_global_point (idx: int) -> Vector2:
 idx >= 0 and idx < bezier_global_points.size ():
  bezier_global_points [idx] ['pos']
 Vector2.ZERO

 get_bezier_global_point_data (idx: int) -> Dictionary:
 idx >= 0 and idx < bezier_global_points.size ():
  bezier_global_points [idx]
 {'pos': Vector2.ZERO, 'in': Vector2.ZERO, 'out': Vector2.ZERO}


 _closed () -> bool:
 linked_po_node and linked_po_node.has_method ('is_bezier_closed'):
  linked_po_node.is_bezier_closed ()
 True



 _has_point (point: Vector2) -> bool:
 bezier_global_points.size () < 2:
  False
 po_pos: Vector2 = get_po_pos_from_tool_pos (point + global_position)
 hit: Dictionary = InputBezierPointsData.closest_point_on_segments (bezier_global_points, _closed (), po_pos)
 hit.get ('seg_idx', -1) != -1 and hit ['dist'] * _get_tool_zoom () <= INSERT_THRESHOLD_PX



 _ready ():
 ._ready ()
 ()
 = True
 linked_po_node:
  .connect ('transform_changed', Callable (self, 'prepare_redraw'))
 ()


 ()

 _redraw ():
 is_queued_for_deletion ():
  
 = get_points ()
 = []
 p in bezier_global_points:
  .push_back (get_tool_pos_from_po_pos (p ['pos']))
 bezier_canvas_points.is_empty ():

  main_node:
   = main_node.main_view_container.global_position
   = main_node.main_view_container.size
 :
  aabb = POGeometry.new ().bounding_rect (bezier_canvas_points)
  = aabb.grow (64)
  = aabb.position
  = aabb.size
 ._redraw ()
 ()
 ()

 .emit (_get_selected_grabbers_idx ())

 _sync_grabbers (grabber_cursor_shape: = CURSOR_MOVE):
 count = bezier_canvas_points.size ()
 grabbers_cont.get_child_count () > count:
  last = grabbers_cont.get_child (grabbers_cont.get_child_count () - 1)
  .remove_child (last)
  .queue_free ()
 grabbers_cont.get_child_count () < count:
  grabber = preload ('res://scene/editor/tool/grabber.tscn').instantiate ()
  .mouse_default_cursor_shape = grabber_cursor_shape
  .add_child (grabber)
  .corner_radius = 0.7
  .grabber_scale = 0.7
  .grabber.gui_input.connect (_on_anchor_gui_input.bind (grabber))
  .selection_updated.connect (_anchor_selection_updated.bind (grabber))
 k in count:
  .get_child (k).global_position = bezier_canvas_points [k]
 ()

 _sync_handle_grabbers ():
 wanted: = []
 k in grabbers_cont.get_child_count ():
  grabbers_cont.get_child (k).selected and k < bezier_global_points.size ():
   .push_back (k)
 needed = wanted.size () * 2
 handles_cont.get_child_count () > needed:
  last = handles_cont.get_child (handles_cont.get_child_count () - 1)
  .remove_child (last)
  .queue_free ()
 handles_cont.get_child_count () < needed:
  grabber = preload ('res://scene/editor/tool/grabber.tscn').instantiate ()
  .add_child (grabber)
  .corner_radius = 0.0
  .grabber_scale = 0.5
  .grabber.gui_input.connect (_on_handle_gui_input.bind (grabber))
 n in wanted.size ():
  idx = wanted [n]
  p = bezier_global_points [idx]
  h in 2:
   grabber = handles_cont.get_child (n * 2 + h)
   which: = 'in' if h == 0 else 'out'
   .set_meta ('idx', idx)
   .set_meta ('which', which)
   .global_position = get_tool_pos_from_po_pos (p ['pos'] + p [which])

 _anchor_selection_updated (_grabber):
 ()
 ()
 .emit (_get_selected_grabbers_idx ())

 _draw ():
 ._draw ()
 ! linked_po_node or linked_po_node.is_deleted ():
  
 bezier_global_points.is_empty ():
  
 pts: = []
 p in bezier_global_points:
  .push_back ({'pos': get_tool_pos_from_po_pos (p ['pos']) - global_position, 'in': get_tool_vector_from_po_vector (p ['in']), 'out': get_tool_vector_from_po_vector (p ['out'])})
 tess: PackedVector2Array = InputBezierPointsData.tessellate_points (pts, _closed ())
 tess.size () > 1:
  draw_pts: = tess.duplicate ()
  _closed ():
   .push_back (tess [0])
  (draw_pts, selected_color, 1.0, True)
 k in grabbers_cont.get_child_count ():
  grabbers_cont.get_child (k).selected and k < pts.size ():
   a: Vector2 = pts [k] ['pos']
   pts [k] ['in'] != Vector2.ZERO:
    (a, a + pts [k] ['in'], unselected_color)
   pts [k] ['out'] != Vector2.ZERO:
    (a, a + pts [k] ['out'], unselected_color)

 o: Vector2 = get_tool_pos_from_po_pos (linked_po_node.get_global_position ()) - global_position
 r: = 7.0
 (o - Vector2 (r, 0), o + Vector2 (r, 0), unselected_color, 2)
 (o - Vector2 (0, r), o + Vector2 (0, r), unselected_color, 2)

 init_menus ():
 popup = grabbers_menu.get_popup ()
 .clear ()
 .add_icon_item (Global.remove_icon, 'delete_point', 0)
 .set_item_shortcut (popup.get_item_count () - 1, Settings.keybinding_object_delete.get_value (), True)
 ! popup.is_connected ('id_pressed', Callable (self, '_grabbers_menu_pressed')):
  .connect ('id_pressed', Callable (self, '_grabbers_menu_pressed'))

 _grabbers_menu_pressed (id):
 id:
  :
   idxs: = []
   k = grabbers_cont.get_child_count () - 1
   k >= 0:
    grabbers_cont.get_child (k).selected:
     .push_back (k)
    -= 1
   (idxs)

 _remove_points (idxs: Array):

 idxs.is_empty ():
  
 ()
 ({'remove_idxs': idxs})

 _on_anchor_gui_input (event: InputEvent, grabber):
 idx = grabber.get_index ()
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
  event.double_click:
   ([idx])
   
  event.pressed:
   ()
   = False
   = grabber.selected
   ! grabber.selected:
    ! Input.is_key_pressed (KEY_SHIFT) and ! Input.is_key_pressed (KEY_CTRL):
     ()
    .selected = True
   k in grabbers_cont.get_children ():
    .update_mouse_offset ()
  :
   ! moved and was_selected and ! Input.is_key_pressed (KEY_SHIFT) and ! Input.is_key_pressed (KEY_CTRL):
    ()
    .selected = True
 selected and ! multi_selected and event is InputEventMouseMotion and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  = True
  payload: = {'edit_idxs': {}}
  k in grabbers_cont.get_child_count ():
   g = grabbers_cont.get_child (k)
   g.selected and k < bezier_global_points.size ():
    new_pos: Vector2 = get_po_pos_from_tool_pos (g.get_global_mouse_with_offset ())
    = _snap_new_pos (new_pos)
    ['edit_idxs'] [k] = {'pos': new_pos, 'in': bezier_global_points [k] ['in'], 'out': bezier_global_points [k] ['out']}
  (payload)

 _on_handle_gui_input (event: InputEvent, grabber):
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
  ()
 event is InputEventMouseMotion and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  idx: int = grabber.get_meta ('idx', -1)
  which: String = grabber.get_meta ('which', '')
  idx < 0 or idx >= bezier_global_points.size () or which == '':
   
  p = bezier_global_points [idx]
  new_handle: Vector2 = get_po_pos_from_tool_pos (get_global_mouse_position ()) - p ['pos']
  point: = {'pos': p ['pos'], 'in': p ['in'], 'out': p ['out']}
  [which] = new_handle
  other: = 'out' if which == 'in' else 'in'

  (HandleConstraint.NONE if Input.is_key_pressed (KEY_ALT) else _get_handle_constraint ()):
   .SMOOTH:

    length: float = p [other].length ()
    length > 0.0 and new_handle.length () > 0.0:
     [other] = - new_handle.normalized () * length
   .SYMMETRIC:
    [other] = - new_handle
  ({'edit_idxs': {idx: point}})

 _on_tool_gui_input (event):
 = Control.CURSOR_POINTING_HAND
 event is InputEventMouseMotion:
  hover_po: Vector2 = get_po_pos_from_tool_pos (get_global_mouse_position ())
  hover_hit: Dictionary = InputBezierPointsData.closest_point_on_segments (bezier_global_points, _closed (), hover_po)
  on_segment: bool = hover_hit.get ('seg_idx', -1) != -1 and hover_hit ['dist'] * _get_tool_zoom () <= INSERT_THRESHOLD_PX
  .visible = on_segment
  on_segment:
   .corner_radius = 0.7
   .grabber_scale = 1
   .global_position = get_tool_pos_from_po_pos (hover_hit ['pos'])
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
  event.pressed:
   ()
   click_po: Vector2 = get_po_pos_from_tool_pos (get_global_mouse_position ())
   hit: Dictionary = InputBezierPointsData.closest_point_on_segments (bezier_global_points, _closed (), click_po)
   hit.get ('seg_idx', -1) != -1 and hit ['dist'] * _get_tool_zoom () <= INSERT_THRESHOLD_PX:
    (hit)
   :

    ()
  :
   = False

 _append_point (po_pos: Vector2):
 ()
 = True
 ({'push_back_idxs': [InputBezierPointsData.make_point (po_pos)]})

 _insert_on_segment (hit: Dictionary):
 i: int = hit ['seg_idx']
 j: int = (i + 1) % bezier_global_points.size ()
 parts: Array = InputBezierPointsData.split_segment (bezier_global_points [i], bezier_global_points [j], hit ['t'])
 ()


 ({'edit_idxs': {i: parts [0], j: parts [2]}, 'insert_idxs': {i + 1: parts [1]}})

 _on_tool_mouse_exited ():
 .visible = False