extends Node




 failures: = 0

 check (label: String, got, expected):
 str (got) == str (expected):
  ('TESTPASS: ' + label)
 :
  += 1
  ('TESTFAIL: ' + label + " -> got '" + str (got) + "' expected '" + str (expected) + "'")

 make_image (w: int, h: int, color: Color) -> Image:
 img: = Image.create_empty (w, h, False, Image.FORMAT_RGBA8)
 .fill (color)
 img


 write_basic_fixture (path: String) -> void:
 ex: = AsepriteExporter.new ()
 .set_canvas_size_px (8, 8)
 .frame_duration_ms = 120.0
 .add_layer ('bg')
 .add_layer ('fg')


 .add_tag ('run', 0, 1)
 .add_cel (make_image (8, 8, Color (1, 0, 0, 1)))
 .add_cel (make_image (8, 8, Color (0, 1, 0, 1)))
 .next_frame ()
 .add_cel (make_image (8, 8, Color (0, 0, 1, 1)))
 .add_cel (make_image (8, 8, Color (1, 1, 0, 1)))
 .next_frame ()
 .create_file (path)


 write_offset_fixture (path: String) -> void:
 ex: = AsepriteExporter.new ()
 .set_canvas_size_px (8, 8)
 .add_layer ('only')
 .add_cel (make_image (2, 2, Color (1, 0, 0, 1)), Vector2 (3, 4))
 .next_frame ()
 .create_file (path)








 write_hidden_group_fixture (path: String) -> void:
 ex: = AsepriteExporter.new ()
 .set_canvas_size_px (4, 4)
 vis: int = AsepriteExporter.Flags.FLAGS_VISIBLE | AsepriteExporter.Flags.FLAG_EDITABLE
 hid: int = AsepriteExporter.Flags.FLAG_EDITABLE
 .add_layer ('base', vis, 255, 0, 0)
 .add_layer ('hid', hid, 255, 1, 0)
 .add_layer ('inner', vis, 255, 0, 1)
 .add_layer ('shown', vis, 255, 1, 0)
 .add_layer ('ghost', hid, 255, 0, 1)
 .add_cel (make_image (4, 4, Color (0, 0, 1, 1)))
 .add_cel (None)
 .add_cel (make_image (4, 4, Color (1, 0, 0, 1)))
 .add_cel (None)
 .add_cel (make_image (4, 4, Color (0, 1, 0, 1)))
 .next_frame ()
 .create_file (path)

 word (v: int) -> PackedByteArray:
 PackedByteArray ([v & 255, (v >> 8) & 255])

 dword (v: int) -> PackedByteArray:
 PackedByteArray ([v & 255, (v >> 8) & 255, (v >> 16) & 255, (v >> 24) & 255])

 ase_string (text: String) -> PackedByteArray:
 bytes: = text.to_utf8_buffer ()
 res: = word (bytes.size ())
 .append_array (bytes)
 res

 chunk (type: int, body: PackedByteArray) -> PackedByteArray:
 res: = dword (body.size () + 6)
 .append_array (word (type))
 .append_array (body)
 res

 normal_layer_body (layer_name: String) -> PackedByteArray:
 body: = word (1)
 .append_array (word (0))
 .append_array (word (0))
 .append_array (word (0))
 .append_array (word (0))
 .append_array (word (0))
 .append (255)
 .append_array (PackedByteArray ([0, 0, 0]))
 .append_array (ase_string (layer_name))
 body

 raw_cel_body (w: int, h: int, pixels: PackedByteArray) -> PackedByteArray:
 body: = word (0)
 .append_array (word (0))
 .append_array (word (0))
 .append (255)
 .append_array (word (0))
 .append_array (word (0))
 .append_array (PackedByteArray ([0, 0, 0, 0, 0]))
 .append_array (word (w))
 .append_array (word (h))
 .append_array (pixels)
 body

 ase_header (w: int, h: int, depth: int, frame_bytes: PackedByteArray) -> PackedByteArray:
 header: = dword (frame_bytes.size () + 128)
 .append_array (word (42464))
 .append_array (word (1))
 .append_array (word (w))
 .append_array (word (h))
 .append_array (word (depth))
 .append_array (dword (1))
 .append_array (word (100))
 .append_array (dword (0))
 .append_array (dword (0))
 .append (0)
 .append_array (PackedByteArray ([0, 0, 0]))
 .append_array (word (0))
 .append_array (PackedByteArray ([1, 1]))
 .append_array (word (0))
 .append_array (word (0))
 .append_array (word (16))
 .append_array (word (16))
 i in 84:
  .append (0)
 .append_array (frame_bytes)
 header

 ase_frame (chunk_count: int, duration: int, chunks: PackedByteArray) -> PackedByteArray:
 frame: = dword (chunks.size () + 16)
 .append_array (word (61946))
 .append_array (word (chunk_count))
 .append_array (word (duration))
 .append_array (word (0))
 .append_array (dword (chunk_count))
 .append_array (chunks)
 frame


 build_indexed_buffer () -> PackedByteArray:
 pal_body: = dword (2)
 .append_array (dword (0))
 .append_array (dword (1))
 .append_array (PackedByteArray ([0, 0, 0, 0, 0, 0, 0, 0]))
 .append_array (word (0))
 .append_array (PackedByteArray ([0, 0, 0, 255]))
 .append_array (word (0))
 .append_array (PackedByteArray ([0, 0, 255, 255]))

 chunks: = chunk (8196, normal_layer_body ('indexed'))
 .append_array (chunk (8217, pal_body))
 .append_array (chunk (8197, raw_cel_body (2, 1, PackedByteArray ([1, 0]))))
 ase_header (2, 1, 8, ase_frame (3, 90, chunks))


 build_grayscale_buffer () -> PackedByteArray:
 chunks: = chunk (8196, normal_layer_body ('gray'))
 .append_array (chunk (8197, raw_cel_body (1, 1, PackedByteArray ([128, 255]))))
 ase_header (1, 1, 16, ase_frame (2, 100, chunks))

 _ready ():
 .load_settings ()
 .start_session ()

 path: = 'user://test_basic.aseprite'
 (path)

 file = AsepriteImporter.parse (path)
 ('parse_error', file.error, OK)
 ('canvas_size', file.size, Vector2i (8, 8))
 ('color_depth', file.color_depth, 32)
 ('frame_count', file.frames.size (), 2)
 ('layer_count', file.layers.size (), 2)
 ('layer_names', [file.layers [0].name, file.layers [1].name], ['bg', 'fg'])
 ('layer_visible', file.layers [0].visible, True)
 ('layer_opacity', file.layers [0].opacity, 255)
 ('layer_is_group', file.layers [0].is_group, False)
 ('layer_level', file.layers [1].level, 0)
 ('frame_duration', file.frames [0].duration_ms, 120)
 ('tag_count', file.tags.size (), 1)


 file.tags.size () > 0:
  ('tag_name', file.tags [0].name, 'run')
  ('tag_range', [file.tags [0].from_frame, file.tags [0].to_frame], [0, 1])
  ('tag_direction', file.tags [0].direction, 0)
 :
  ('tag_name', '<no tags>', 'run')
  ('tag_range', '<no tags>', [0, 1])
  ('tag_direction', '<no tags>', 0)


 bg_img: Image = file.get_layer_image (0, 0)
 ('layer_img_size', bg_img.get_size (), Vector2i (8, 8))
 ('layer_img_bg_px', bg_img.get_pixel (0, 0), Color (1, 0, 0, 1))
 fg_img: Image = file.get_layer_image (1, 0)
 ('layer_img_fg_px', fg_img.get_pixel (0, 0), Color (0, 1, 0, 1))
 flat: Image = file.get_flat_image (0)
 ('flat_top_wins', flat.get_pixel (0, 0), Color (0, 1, 0, 1))
 ('frame_durations', file.get_frame_durations (), PackedInt32Array ([120, 120]))


 hg_path: = 'user://test_hidden_group.aseprite'
 (hg_path)
 hg = AsepriteImporter.parse (hg_path)
 ('hg_parse_error', hg.error, OK)
 ('hg_layer_count', hg.layers.size (), 5)
 hg.layers.size () == 5:
  ('hg_inner_own_flag', hg.layers [2].visible, True)
  ('hg_base_shown', hg.is_layer_visible (hg.layers [0]), True)
  ('hg_inner_hidden_by_group', hg.is_layer_visible (hg.layers [2]), False)
  ('hg_ghost_hidden', hg.is_layer_visible (hg.layers [4]), False)
  ('hg_group_hid_has_shown_layer', hg.group_has_visible_layer (hg.layers [1]), False)
  ('hg_group_shown_has_shown_layer', hg.group_has_visible_layer (hg.layers [3]), False)
  ('hg_flat_skips_hidden_group', hg.get_flat_image (0).get_pixel (0, 0), Color (0, 0, 1, 1))


 offset_path: = 'user://test_offset.aseprite'
 (offset_path)
 offset_file = AsepriteImporter.parse (offset_path)
 ('offset_parse_error', offset_file.error, OK)
 offset_img: Image = offset_file.get_layer_image (0, 0)
 ('offset_inside', offset_img.get_pixel (3, 4), Color (1, 0, 0, 1))
 ('offset_outside', offset_img.get_pixel (0, 0), Color (0, 0, 0, 0))

 indexed = AsepriteImporter.parse_buffer (build_indexed_buffer ())
 ('indexed_error', indexed.error, OK)
 ('indexed_depth', indexed.color_depth, 8)
 ('indexed_palette_size', indexed.palette.size (), 2)
 indexed_img: Image = indexed.get_layer_image (0, 0)
 ('indexed_color', indexed_img.get_pixel (0, 0), Color (0, 0, 1, 1))
 ('indexed_transparent', indexed_img.get_pixel (1, 0), Color (0, 0, 0, 0))

 gray = AsepriteImporter.parse_buffer (build_grayscale_buffer ())
 ('grayscale_error', gray.error, OK)
 gray_img: Image = gray.get_layer_image (0, 0)
 ('grayscale_color', gray_img.get_pixel (0, 0).r8, 128)
 ('grayscale_alpha', gray_img.get_pixel (0, 0).a8, 255)



 real_path: = ProjectSettings.globalize_path ('res://').path_join ('../test/aseprite/sample.aseprite').simplify_path ()
 FileAccess.file_exists (real_path):
  real_file = AsepriteImporter.parse (real_path)
  ('real_file_error', real_file.error, OK)
  ('real_file_has_frames', real_file.frames.size () > 0, True)
  ('real_file_has_layers', real_file.layers.size () > 0, True)
  group_count: = 0
  hidden_count: = 0
  layer in real_file.layers:
   layer.is_group:
    += 1
   ! layer.visible:
    += 1
  ('real file: layers=%d groups=%d hidden=%d frames=%d tags=%d depth=%d warnings=%s' % [
   .layers.size (), group_count, hidden_count,
   .frames.size (), real_file.tags.size (), real_file.color_depth,
   (real_file.warnings)])
 :
  ('real file: SKIPPED (put one at test/aseprite/sample.aseprite)')

 ('TESTDONE failures=' + str (failures))
 ().quit (failures)