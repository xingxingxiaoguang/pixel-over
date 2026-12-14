extends TransformToolBezier2D

 TransformToolBezierCreate2D





 cursor_tool_pos: = Vector2.ZERO
 hovering_anchor: = False


 _has_point (point: Vector2) -> bool:
 Rect2 (Vector2.ZERO, size).has_point (point)



 _sync_grabbers (grabber_cursor_shape: = CURSOR_MOVE):
 (CURSOR_POINTING_HAND)

 _redraw ():
 is_queued_for_deletion ():
  
 = get_points ()
 = []
 p in bezier_global_points:
  .push_back (get_tool_pos_from_po_pos (p ['pos']))

 main_node:
  = main_node.main_view_container.global_position
  = main_node.main_view_container.size
 ()
 ()
 ()


 super_redraw_base ():
 ()
 ('queue_redraw')

 _close_shape ():
 = False
 linked_po_node and linked_po_node.has_method ('finalize_creation'):
  .finalize_creation ()
 main_node:
  .set_tool_selected (Global.TOOL.deform)


 _on_anchor_gui_input (event: InputEvent, _grabber):
 event is InputEventMouseMotion:
  ! hovering_anchor:
   = True
   ()
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
  ()


 _on_handle_gui_input (_event: InputEvent, _grabber):
 

 _on_tool_gui_input (event):
 = Control.CURSOR_POINTING_HAND
 event is InputEventMouseMotion:

  = False
  = get_global_mouse_position ()
  ()
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
  event.pressed:
   ()
   click_po: Vector2 = get_po_pos_from_tool_pos (get_global_mouse_position ())
   (_snap_new_pos (click_po))
  :
   = False
 pending_append and event is InputEventMouseMotion and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):



  idx = bezier_global_points.size () - 1
  idx >= 0:
   p = bezier_global_points [idx]
   out_handle: Vector2 = get_po_pos_from_tool_pos (get_global_mouse_position ()) - p ['pos']
   ({'edit_idxs': {idx: {'pos': p ['pos'], 'in': - out_handle, 'out': out_handle}}})

 _draw ():

 ! linked_po_node or linked_po_node.is_deleted ():
  
 bezier_global_points.is_empty ():
  
 pts: = []
 p in bezier_global_points:
  .push_back ({'pos': get_tool_pos_from_po_pos (p ['pos']) - global_position, 'in': get_tool_vector_from_po_vector (p ['in']), 'out': get_tool_vector_from_po_vector (p ['out'])})
 tess: PackedVector2Array = InputBezierPointsData.tessellate_points (pts, False)
 tess.size () > 1:
  (tess, selected_color, 1.0, True)
 ! hovering_anchor:
  last: Vector2 = pts [pts.size () - 1] ['pos']
  (last, cursor_tool_pos - global_position, unselected_color)