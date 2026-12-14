extends Node




 failures: = 0

 check (label: String, got, expected):
 str (got) == str (expected):
  ('TESTPASS: ' + label)
 :
  += 1
  ('TESTFAIL: ' + label + " -> got '" + str (got) + "' expected '" + str (expected) + "'")

 _ready ():
 ()
 ()
 ()
 ('editor_script_compiles', load ('res://scene/spritesheet_editor.gd') != None, True)
 ()
 ()
 ()
 ('TESTRESULT: ' + ('OK' if failures == 0 else str (failures) + ' FAILURES'))
 ().quit (failures)

 _test_registration ():
 script_path: String = Global.get_type_script ('beziershape')
 ('reg_script_path', script_path, 'res://scene/custom_nodes/pixel_over_bezier_shape_manager.gd')
 ('reg_script_loads', load (script_path) != None, True)
 ('reg_icon', Global.get_icon_by_type ('beziershape') == Global.bezier_shape_icon, True)
 ('reg_is_2d', Global.is_type_2d ('beziershape'), True)
 ('reg_is_animation', Global.is_type_animation ('beziershape'), False)

 _test_node_scene ():
 node = load ('res://scene/custom_nodes/pixel_over_bezier_shape.tscn').instantiate ()
 (node)
 ('node_shape_child', node.get_node_or_null ('shape') is Polygon2D, True)
 .queue_free ()

 _test_manager ():
 manager = load ('res://scene/custom_nodes/pixel_over_bezier_shape_manager.gd').new ()
 ('mgr_input', manager.input_bezier_points is InputBezierPointsData, True)

 .input_bezier_points.set_value ([
  .make_point (Vector2 (4, 6)),
  .make_point (Vector2 (20, 6)),
  .make_point (Vector2 (20, 30)),
 )

 .input_object_pivot_percent.set_value (Vector2 (0, 0))
 ('mgr_max_size_topleft', manager.get_max_size (), Vector2 (16, 24))
 .input_object_pivot_percent.set_value (Vector2 (0.5, 0.5))
 ('mgr_max_size_center', manager.get_max_size (), Vector2 (16, 24))
 .input_bezier_points.set_value ([
  .make_point (Vector2 (-5, 0)),
  .make_point (Vector2 (3, 0)),
  .make_point (Vector2 (0, 4)),
 )
 ('mgr_max_size_leftpoint', manager.get_max_size ().x, 8.0)

 ('smooth_hi_lt_lo', PixelOverBezierShapeManager.smoothness_to_tolerance (100) < PixelOverBezierShapeManager.smoothness_to_tolerance (10), True)
 ('smooth_clamped_min', PixelOverBezierShapeManager.smoothness_to_tolerance (100000) >= 0.5, True)

 .input_bezier_points.set_value ([
  .make_point (Vector2 (10, 0)),
  .make_point (Vector2 (30, 0)),
  .make_point (Vector2 (20, 8)),
 )
 .align_points_to_origin (0, 0.5)
 aligned: Array = manager.input_bezier_points.get_value ()

 ('align_center_point', aligned [2] ['pos'].x, 0.0)
 ('align_edges_symmetric', aligned [0] ['pos'].x + aligned [1] ['pos'].x, 0.0)
 ('align_keeps_y', aligned [2] ['pos'].y, 8.0)

 .input_bezier_points.set_value ([])
 .input_object_pivot_percent.set_value (Vector2 (0.5, 0.5))
 .generate_from_rect (Vector2 (40, 20))
 rect: Array = manager.input_bezier_points.get_value ()
 ('gen_rect_count', rect.size (), 4)
 ('gen_rect_topleft', rect [0] ['pos'], Vector2 (-20, -10))
 ('gen_rect_botright', rect [2] ['pos'], Vector2 (20, 10))

 .input_bezier_points.set_value ([])
 .input_object_pivot_percent.set_value (Vector2 (0, 0))
 .generate_from_rect (Vector2 (40, 20), 50.0, False)
 rrect: Array = manager.input_bezier_points.get_value ()
 ('gen_round_count', rrect.size (), 8)

 ('gen_round_inset', rrect [0] ['pos'], Vector2 (5, 0))
 ('gen_round_circular_handle', abs (rrect [0] ['in'].x), abs (rrect [2] ['in'].y))

 .input_bezier_points.set_value ([])
 .generate_from_rect (Vector2 (40, 20), 100.0, True)
 erect: Array = manager.input_bezier_points.get_value ()
 ('gen_ellip_inset_x', erect [0] ['pos'], Vector2 (20, 0))
 ('gen_ellip_inset_y', erect [2] ['pos'], Vector2 (40, 10))
 .input_bezier_points.set_value ([])
 ('mgr_max_size_empty', manager.get_max_size (), Vector2 (2, 2))

 .input_bezier_points.set_value ([
  .make_point (Vector2 (0, 0)),
  .make_point (Vector2 (10, 0)),
  .make_point (Vector2 (0, 10)),
 )
 seed: Array = manager.get_mesh_seed_points ()
 ('mgr_mesh_seed_size', seed.size (), 3)
 ('mgr_mesh_seed_type', seed [0] is Vector2, True)
 ('mgr_mesh2d_visible', manager.input_mesh2d.visible, True)
 .free ()

 _test_line ():
 ('line_script_path', Global.get_type_script ('line'), 'res://scene/custom_nodes/pixel_over_line_manager.gd')
 ('line_script_loads', load (Global.get_type_script ('line')) != None, True)
 ('line_is_2d', Global.is_type_2d ('line'), True)
 node = load ('res://scene/custom_nodes/pixel_over_line.tscn').instantiate ()
 (node)
 ('line_node_child', node.get_node_or_null ('line') is Line2D, True)
 .queue_free ()
 mgr = load ('res://scene/custom_nodes/pixel_over_line_manager.gd').new ()
 ('line_mgr_input', mgr.input_bezier_points is InputBezierPointsData, True)

 .input_bezier_points.set_value ([
  .make_point (Vector2 (0, 0)),
  .make_point (Vector2 (10, 0)),
  .make_point (Vector2 (10, 6)),
 )
 ('line_max_size', mgr.get_max_size (), Vector2 (10, 6))
 .free ()

 _test_pen_tool_scene ():
 tool_node = load ('res://scene/editor/tool/transform_tool_bezier_2d.tscn').instantiate ()
 (tool_node)
 ('tool_is_bezier', tool_node is TransformToolBezier2D, True)
 ('tool_grabbers_cont', tool_node.get_node_or_null ('grabbers_cont') != None, True)
 ('tool_handles_cont', tool_node.get_node_or_null ('handles_cont') != None, True)
 .queue_free ()

 _test_points_widget ():
 input: = InputBezierPointsData.new ('bezier_points')
 .set_value ([
  .make_point (Vector2 (1, 2), Vector2 (-3, 0), Vector2 (3, 0)),
  .make_point (Vector2 (10, 20)),
 )
 widget = load ('res://scene/editor/input_bezier_points.tscn').instantiate ()
 .input_data = input
 (widget)
 ('widget_rows', widget._rows.size (), 2)
 ('widget_pos', widget._rows [0] ['datas'] ['pos'].get_value (), Vector2 (1, 2))
 ('widget_in', widget._rows [0] ['datas'] ['in'].get_value (), Vector2 (-3, 0))
 .queue_free ()



 arr: = InputVec2ArrayData.new ('mesh2d_default_points')
 .set_value ([Vector2 (5, 6), Vector2 (7, 8), Vector2 (9, 10)])
 arr_widget = load ('res://scene/editor/input_vec2_array.tscn').instantiate ()
 .input_data = arr
 (arr_widget)
 ('vec2arr_rows', arr_widget._rows.size (), 3)
 ('vec2arr_pos', arr_widget._rows [1] ['datas'] ['pos'].get_value (), Vector2 (7, 8))
 ('vec2arr_deletable_default', arr_widget.button_add.visible, True)
 .queue_free ()


 arr2: = InputVec2ArrayData.new ('mesh2d_points')
 .set_value ([Vector2 (1, 1), Vector2 (2, 2)])
 arr2_widget = load ('res://scene/editor/input_vec2_array.tscn').instantiate ()
 .input_data = arr2
 (arr2_widget)
 ('vec2arr_add_hidden', arr2_widget.button_add.visible, False)
 row_children: int = arr2_widget._rows [0] ['root'].container.get_child_count ()

 ('vec2arr_no_remove', row_children, 1)
 .queue_free ()