extends Node





 failures: = 0

 check (label: String, got, expected):
 str (got) == str (expected):
  ('TESTPASS: ' + label)
 :
  += 1
  ('TESTFAIL: ' + label + " -> got '" + str (got) + "' expected '" + str (expected) + "'")

 wait_frames (n: int) -> void:
 i in n:
  get_tree ().process_frame

 red_image () -> Image:
 img: = Image.create_empty (32, 32, False, Image.FORMAT_RGBA8)
 .fill (Color.RED)
 img

 stroke (drawer: Drawer, draw_node: Node2D, points: Array) -> void:
 i in points.size ():
  p: Vector2 = draw_node.get_global_transform () * (points [i] + draw_node.offset.round () + Vector2 (0.5, 0.5))
  ._draw_lines ([p], False, i == 0)

 run_case (type: String, input_id: String, value) -> void:
 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 wait_frames (3)
 po_m = project.create_po_object (type, True, {})
 wait_frames (3)
 input = po_m.get_input (input_id)
 .set_value (value)
 wait_frames (3)


 .request_selection (True, True)
 wait_frames (2)
 .set_tool_selected (Global.TOOL.draw)
 wait_frames (3)
 drawer: Drawer = project.drawer
 (type + '_selected', project.selected_po_node_managers.size () == 1 and project.selected_po_node_managers [0] == po_m, True)
 ._draw_subtool_group_pressed (drawer.eraser_button)
 wait_frames (3)
 brush: = Image.create_empty (1, 1, False, Image.FORMAT_RGBA8)
 .fill (Color.WHITE)
 .brush_eraser_image = brush
 ._update_current_brush ()
 .settings.draw_eraser_opacity.set_value (100.0)
 draw_node = drawer._get_node_to_draw (po_m)

 before_res: int = PixelOverResources.resources.size ()


 points_a: = []
 points_b: = []
 i in 20:
  .push_back (Vector2 (i, 2))
  .push_back (Vector2 (i, 6))
 (drawer, draw_node, points_a)
 wait_frames (2)
 (drawer, draw_node, points_b)
 wait_frames (2)

 added: int = PixelOverResources.resources.size () - before_res
 ('INFO: ' + type + ' resources added for 2 strokes x 20 moves = ' + str (added))
 (type + '_at_most_one_resource_per_stroke', added <= 2, True)

 result: Image = input.get_image ()
 (type + '_stroke_a_erased', is_zero_approx (result.get_pixel (19, 2).a), True)
 (type + '_stroke_b_erased', is_zero_approx (result.get_pixel (19, 6).a), True)
 (type + '_untouched_kept', result.get_pixel (0, 10).is_equal_approx (Color.RED), True)
 DisplayServer.get_name () != 'headless':
  (type + '_texture_matches_image', input.get_texture ().get_image ().get_pixel (19, 6).is_equal_approx (result.get_pixel (19, 6)), True)
 input is InputResImgFramesData:
  (type + '_other_frame_kept', input.get_image (1).get_pixel (19, 6).is_equal_approx (Color.RED), True)


 .undo_redo.undo ()
 .undo_redo.undo ()
 wait_frames (2)
 undone: Image = input.get_image ()
 (type + '_undo_restores_pixels', undone.get_pixel (19, 2).is_equal_approx (Color.RED) and undone.get_pixel (19, 6).is_equal_approx (Color.RED), True)
 .queue_free ()
 wait_frames (2)

 _ready ():
 .load_settings ()
 .start_session ()
 run_case ('animatedsprite', 'image_frames', [red_image (), red_image ()])
 run_case ('sprite', 'image', red_image ())
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)