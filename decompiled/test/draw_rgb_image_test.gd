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

 _ready ():
 .load_settings ()
 .start_session ()
 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 wait_frames (3)

 rgb: = Image.create_empty (16, 16, False, Image.FORMAT_RGB8)
 .fill (Color.RED)
 sprite = project.create_po_object ('sprite', True, {})
 wait_frames (3)
 .input_image.set_value (rgb)
 wait_frames (3)
 ('source_is_rgb', sprite.input_image.get_image ().get_format (), Image.FORMAT_RGB8)

 .set_tool_selected (Global.TOOL.draw)
 wait_frames (3)
 drawer: Drawer = project.drawer
 ('drawer_created', drawer != None, True)
 .select ()
 wait_frames (2)
 ('sprite_selected', sprite in project.selected_po_node_managers, True)
 ._draw_subtool_group_pressed (drawer.eraser_button)
 wait_frames (10)

 draw_image: Image = drawer._get_draw_image (sprite, True)
 ('draw_image_has_alpha', draw_image.get_format (), Image.FORMAT_RGBA8)


 local: = Vector2 (5, 5)
 draw_node: Sprite2D = drawer._get_node_to_draw (sprite)
 global_pos: Vector2 = draw_node.get_global_transform () * (local + draw_node.offset.round () + Vector2 (0.5, 0.5))

 brush: = Image.create_empty (1, 1, False, Image.FORMAT_RGBA8)
 .fill (Color.WHITE)
 .brush_eraser_image = brush
 ._update_current_brush ()
 .settings.draw_eraser_opacity.set_value (100.0)
 ._draw_lines ([global_pos], False, True)
 wait_frames (3)
 result: Image = sprite.input_image.get_image ()
 ('pixel_erased', is_zero_approx (result.get_pixelv (local).a), True)
 ('other_pixel_kept', result.get_pixel (0, 0).is_equal_approx (Color.RED), True)

 .queue_free ()
 wait_frames (2)
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)