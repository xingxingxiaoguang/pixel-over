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

 stroke (drawer: Drawer, draw_node: Node2D, y: int) -> void:
 i in 20:
  p: Vector2 = draw_node.get_global_transform () * (Vector2 (i, y) + draw_node.offset.round () + Vector2 (0.5, 0.5))
  ._draw_lines ([p], False, i == 0)


 is_loaded (r: PixelOverResourceImage) -> bool:
 r.image != None

 image_resources () -> Array:
 res: = []
 r in PixelOverResources.resources:
  r.get_script () == PixelOverResourceImage:
   .push_back (r)
 res

 count_loaded (resources: Array) -> int:
 n: = 0
 r in resources:
  is_loaded (r):
   += 1
 n

 red_image (size: int) -> Image:
 img: = Image.create_empty (size, size, False, Image.FORMAT_RGBA8)
 .fill (Color.RED)
 img

 case_roundtrip () -> void:
 img: = Image.create_empty (33, 17, False, Image.FORMAT_RGBA8)
 x in 33:
  y in 17:
   .set_pixel (x, y, Color (x / 33.0, y / 17.0, 0.5, 0.75))
 .generate_mipmaps ()
 r: PixelOverResourceImage = PixelOverResources.add_and_get_resource (PixelOverResourceImage.new (), {'data': img.duplicate ()}, None)
 data_before: PackedByteArray = r.get_image ().get_data ()
 ('roundtrip_offloaded', r.offload (), True)
 ('roundtrip_image_dropped', is_loaded (r), False)
 ('roundtrip_texture_dropped', r.texture == None, True)
 back: Image = r.get_image ()
 ('roundtrip_reloaded', back != None, True)
 ('roundtrip_size', back.get_size (), Vector2i (33, 17))
 ('roundtrip_format', back.get_format (), Image.FORMAT_RGBA8)
 ('roundtrip_mipmaps', back.has_mipmaps (), True)
 ('roundtrip_data_equal', back.get_data () == data_before, True)
 ('roundtrip_texture_back', r.get_texture () != None and Vector2i (r.get_texture ().get_size ()) == Vector2i (33, 17), True)
 ('roundtrip_second_offload_after_reload', r.offload (), True)
 ('roundtrip_texture_reload_first', r.get_texture () != None and is_loaded (r), True)

 case_async () -> void:
 r: PixelOverResourceImage = PixelOverResources.add_and_get_resource (PixelOverResourceImage.new (), {'data': red_image (256)}, None)
 ('async_started', r.offload_async (), True)
 ('async_still_loaded_while_packing', is_loaded (r), True)
 wait_frames (5)
 ('async_offloaded', r.is_offloaded () and ! is_loaded (r), True)
 ('async_reload_pixels', r.get_image ().get_pixel (10, 10).is_equal_approx (Color.RED), True)

 r2: PixelOverResourceImage = PixelOverResources.add_and_get_resource (PixelOverResourceImage.new (), {'data': red_image (256)}, None)
 .offload_async ()
 img: = r2.get_image ()
 ('async_read_while_packing', img != None and is_loaded (r2), True)
 wait_frames (8)
 ('async_canceled_state_consistent', is_loaded (r2) != r2.is_offloaded (), True)
 ('async_canceled_pixels', r2.get_image ().get_pixel (3, 3).is_equal_approx (Color.RED) and img.get_pixel (3, 3).is_equal_approx (Color.RED), True)

 r3: PixelOverResourceImage = PixelOverResources.add_and_get_resource (PixelOverResourceImage.new (), {'data': red_image (256)}, None)
 w: = weakref (r3)
 .offload_async ()
 = None
 wait_frames (5)
 ('async_freed_after_task', w.get_ref () == None, True)

 case_drawing () -> void:
 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 wait_frames (3)
 po_m = project.create_po_object ('sprite', True, {})
 other = project.create_po_object ('sprite', True, {})
 wait_frames (3)
 input = po_m.get_input ('image')
 .set_value (red_image (64))
 wait_frames (3)
 original: PixelOverResourceImage = input.get_value ()

 .get_input ('image').set_value (original)
 wait_frames (2)

 .request_selection (True, True)
 wait_frames (2)
 .set_tool_selected (Global.TOOL.draw)
 wait_frames (3)
 drawer: Drawer = project.drawer
 ._draw_subtool_group_pressed (drawer.eraser_button)
 wait_frames (3)
 brush: = Image.create_empty (1, 1, False, Image.FORMAT_RGBA8)
 .fill (Color.WHITE)
 .brush_eraser_image = brush
 ._update_current_brush ()
 .settings.draw_eraser_opacity.set_value (100.0)
 draw_node = drawer._get_node_to_draw (po_m)

 i in 5:
  get_tree ().create_timer (0.5).timeout
  (drawer, draw_node, i)
  wait_frames (2)
 wait_frames (3)
 ('history_has_strokes', project.undo_redo.get_history_count () >= 6, True)

 current: PixelOverResourceImage = input.get_value ()
 resources: = image_resources ()
 ('stroke_resources_kept_by_undo', resources.size () >= 6, True)
 ('current_loaded', is_loaded (current), True)
 ('shared_original_loaded', is_loaded (original), True)
 ('INFO: loaded=%d / %d' % [count_loaded (resources), resources.size ()])
 ('only_used_images_loaded', count_loaded (resources), 2)


 .undo_redo.undo ()
 .undo_redo.undo ()
 wait_frames (3)
 restored: Image = input.get_image ()
 ('undo_restored_value_loaded', is_loaded (input.get_value ()), True)
 ('undo_pixels_kept_stroke_2', is_zero_approx (restored.get_pixel (19, 2).a), True)
 ('undo_pixels_removed_stroke_3', restored.get_pixel (19, 3).is_equal_approx (Color.RED), True)
 ('undo_texture_ready', input.get_texture () != None, True)
 ('replaced_current_offloaded', is_loaded (current), False)
 ('sprite_has_texture', draw_node.texture != None, True)

 .undo_redo.redo ()
 .undo_redo.redo ()
 wait_frames (3)
 ('redo_back_to_current', input.get_value () == current and is_loaded (current), True)
 ('redo_pixels', is_zero_approx (input.get_image ().get_pixel (19, 4).a), True)
 ('only_used_images_loaded_after_redo', count_loaded (image_resources ()), 2)

 .queue_free ()
 wait_frames (3)

 _ready ():
 .load_settings ()
 .start_session ()
 .offload_check_delay_ms = 0
 ()
 case_async ()
 case_drawing ()
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)