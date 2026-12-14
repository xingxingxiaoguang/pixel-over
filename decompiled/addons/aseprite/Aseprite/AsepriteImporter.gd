class_name AsepriteImporter
 RefCounted






 CHUNK_LAYER: = 8196
 CHUNK_CEL: = 8197
 CHUNK_TAGS: = 8216
 CHUNK_PALETTE: = 8217
 CHUNK_PALETTE_OLD_A: = 4
 CHUNK_PALETTE_OLD_B: = 17

 AseLayer extends RefCounted:
 index: = 0
 name: = ''
 level: = 0
 is_group: = False
 visible: = True
 opacity: = 255
 blend_mode: = 0

 AseCel extends RefCounted:
 layer_index: = 0
 pos: = Vector2i.ZERO
 image: Image

 AseFrame extends RefCounted:
 duration_ms: = 100
 cels: = {}

 AseTag extends RefCounted:
 name: = ''
 from_frame: = 0
 to_frame: = 0
 direction: = 0
 repeat: = 0

 AsepriteFile extends RefCounted:
 size: = Vector2i.ZERO
 color_depth: = 32
 palette: = PackedColorArray ()
 transparent_index: = 0
 layers: Array = []
 frames: Array = []
 tags: Array = []
 warnings: Array = []
 error: = OK

 get_layer_image (layer_index: int, frame_index: int) -> Image:
  img: = Image.create_empty (max (1, size.x), max (1, size.y), False, Image.FORMAT_RGBA8)
  .fill (Color (0, 0, 0, 0))
  frame_index < 0 or frame_index >= frames.size ():
   img
  frame: AseFrame = frames [frame_index]
  ! frame.cels.has (layer_index):
   img
  cel: AseCel = frame.cels [layer_index]
  cel.image == None:
   img
  .blit_rect (cel.image, Rect2i (Vector2i.ZERO, cel.image.get_size ()), cel.pos)
  img





 is_layer_visible (layer: AseLayer) -> bool:
  ! layer.visible:
   False
  level: = layer.level
  i in range (layer.index - 1, -1, -1):
   level == 0:
    
   candidate: AseLayer = layers [i]
   candidate.is_group and candidate.level < level:
    ! candidate.visible:
     False
    = candidate.level
  True



 group_has_visible_layer (group: AseLayer) -> bool:
  i in range (group.index + 1, layers.size ()):
   layer: AseLayer = layers [i]
   layer.level <= group.level:
    
   ! layer.is_group and is_layer_visible (layer):
    True
  False

 get_flat_image (frame_index: int) -> Image:
  img: = Image.create_empty (max (1, size.x), max (1, size.y), False, Image.FORMAT_RGBA8)
  .fill (Color (0, 0, 0, 0))
  frame_index < 0 or frame_index >= frames.size ():
   img
  frame: AseFrame = frames [frame_index]
  layer in layers:
   layer.is_group or ! is_layer_visible (layer):
    
   ! frame.cels.has (layer.index):
    
   cel: AseCel = frame.cels [layer.index]
   cel.image == None:
    
   .blend_rect (cel.image, Rect2i (Vector2i.ZERO, cel.image.get_size ()), cel.pos)
  img

 get_frame_durations () -> PackedInt32Array:
  res: = PackedInt32Array ()
  frame in frames:
   .push_back (frame.duration_ms)
  res

 func parse (path: String) -> AsepriteFile:
 f: = FileAccess.open (path, FileAccess.READ)
 f == None:
  None
 buffer: = f.get_buffer (f.get_length ())
 .close ()
 parse_buffer (buffer)

 func parse_buffer (buffer: PackedByteArray) -> AsepriteFile:
 file: = AsepriteFile.new ()
 s: = StreamPeerBuffer.new ()
 .big_endian = False
 .data_array = buffer
 buffer.size () < 128:
  .error = ERR_FILE_CORRUPT
  file

 .get_u32 ()
 s.get_u16 () != 42464:
  .error = ERR_FILE_UNRECOGNIZED
  file
 frame_count: = s.get_u16 ()
 .size = Vector2i (s.get_u16 (), s.get_u16 ())
 .color_depth = s.get_u16 ()
 .get_u32 ()
 .get_u16 ()
 .get_u32 ()
 .get_u32 ()
 .transparent_index = s.get_u8 ()
 .get_u8 (); s.get_u8 (); s.get_u8 ()
 .get_u16 ()
 .get_u8 (); s.get_u8 ()
 .get_16 (); s.get_16 ()
 .get_u16 (); s.get_u16 ()
 .seek (128)

 frame_idx in frame_count:
  s.get_available_bytes () < 16:
   .error = ERR_FILE_CORRUPT
   file
  frame_start: = s.get_position ()
  frame_size: = s.get_u32 ()
  s.get_u16 () != 61946:
   .error = ERR_FILE_CORRUPT
   file
  old_chunks: = s.get_u16 ()
  frame: = AseFrame.new ()
  .duration_ms = s.get_u16 ()
  .get_u8 (); s.get_u8 ()
  new_chunks: = s.get_u32 ()
  chunks: = new_chunks if new_chunks > 0 else old_chunks
  .frames.push_back (frame)

  chunk_idx in chunks:
   chunk_start: = s.get_position ()
   chunk_size: = s.get_u32 ()
   chunk_type: = s.get_u16 ()
   chunk_type:
    :
     (s, file)
    :
     (s, file, frame, chunk_start + chunk_size)
    :
     (s, file)
    :
     (s, file)
    , CHUNK_PALETTE_OLD_B:
     (s, file)
    :
     


   .seek (chunk_start + chunk_size)
  .seek (frame_start + frame_size)

 layer in file.layers:
  layer.blend_mode != 0:
   .warnings.push_back ('aseprite_warning_blend_mode')
   

 file

 func _read_layer (s: StreamPeerBuffer, file: AsepriteFile) -> void:
 layer: = AseLayer.new ()
 flags: = s.get_u16 ()
 layer_type: = s.get_u16 ()
 .level = s.get_u16 ()
 .get_u16 (); s.get_u16 ()
 .blend_mode = s.get_u16 ()
 .opacity = s.get_u8 ()
 .get_u8 (); s.get_u8 (); s.get_u8 ()
 .name = _read_string (s)
 .visible = (flags & 1) != 0
 .is_group = layer_type == 1
 .index = file.layers.size ()
 .layers.push_back (layer)

 func _read_cel (s: StreamPeerBuffer, file: AsepriteFile, frame: AseFrame, chunk_end: int) -> void:
 cel: = AseCel.new ()
 .layer_index = s.get_u16 ()
 .pos = Vector2i (s.get_16 (), s.get_16 ())
 .get_u8 ()
 cel_type: = s.get_u16 ()
 .get_16 ()
 i in 5:
  .get_u8 ()

 cel_type:
  , 2:
   w: = s.get_u16 ()
   h: = s.get_u16 ()
   bpp: = file.color_depth / 8
   expected: = w * h * bpp
   raw: PackedByteArray
   cel_type == 0:
    = s.get_data (expected) [1] as PackedByteArray
   :
    packed: PackedByteArray = s.get_data (chunk_end - s.get_position ()) [1]
    = _inflate (packed, expected)
   raw.size () < expected:
    .warnings.push_back ('aseprite_warning_corrupt_cel')
    
   .image = _raw_to_image (raw, w, h, file)
  :
   linked_frame: = s.get_u16 ()
   linked_frame >= 0 and linked_frame < file.frames.size ():
    source: AseFrame = file.frames [linked_frame]
    source.cels.has (cel.layer_index):
     .image = source.cels [cel.layer_index].image
     .pos = source.cels [cel.layer_index].pos
   cel.image == None:
    
  :
   .warnings.push_back ('aseprite_warning_tilemap')
   
  :
   
 .cels [cel.layer_index] = cel






 func _inflate (packed: PackedByteArray, expected: int) -> PackedByteArray:
 packed.decompress (expected, FileAccess.COMPRESSION_DEFLATE)

 func _read_palette (s: StreamPeerBuffer, file: AsepriteFile) -> void:
 new_size: = s.get_u32 ()
 first: = s.get_u32 ()
 last: = s.get_u32 ()
 i in 8:
  .get_u8 ()
 file.palette.size () < new_size:
  .palette.resize (new_size)
 i in range (first, last + 1):
  flags: = s.get_u16 ()
  r: = s.get_u8 ()
  g: = s.get_u8 ()
  b: = s.get_u8 ()
  a: = s.get_u8 ()
  flags & 1:
   (s)
  i < file.palette.size ():
   .palette [i] = Color8 (r, g, b, a)

 func _read_palette_old (s: StreamPeerBuffer, file: AsepriteFile) -> void:
 packets: = s.get_u16 ()
 index: = 0
 p in packets:
  += s.get_u8 ()
  count: = s.get_u8 ()
  count == 0:
   = 256
  i in count:
   r: = s.get_u8 ()
   g: = s.get_u8 ()
   b: = s.get_u8 ()
   file.palette.size () <= index:
    .palette.resize (index + 1)
   .palette [index] = Color8 (r, g, b, 255)
   += 1

 func _raw_to_image (raw: PackedByteArray, w: int, h: int, file: AsepriteFile) -> Image:
 file.color_depth:
  :
   Image.create_from_data (w, h, False, Image.FORMAT_RGBA8, raw)
  :
   gray: = PackedByteArray ()
   .resize (w * h * 4)
   i in w * h:
    v: = raw [i * 2]
    a: = raw [i * 2 + 1]
    [i * 4] = v
    [i * 4 + 1] = v
    [i * 4 + 2] = v
    [i * 4 + 3] = a
   Image.create_from_data (w, h, False, Image.FORMAT_RGBA8, gray)
  :
   out: = PackedByteArray ()
   .resize (w * h * 4)
   i in w * h:
    idx: = raw [i]
    col: = Color (0, 0, 0, 0)
    idx != file.transparent_index and idx < file.palette.size ():
     = file.palette [idx]
    [i * 4] = col.r8
    [i * 4 + 1] = col.g8
    [i * 4 + 2] = col.b8
    [i * 4 + 3] = col.a8
   Image.create_from_data (w, h, False, Image.FORMAT_RGBA8, out)
 .warnings.push_back ('aseprite_warning_color_depth')
 Image.create_empty (w, h, False, Image.FORMAT_RGBA8)

 func _read_tags (s: StreamPeerBuffer, file: AsepriteFile) -> void:
 count: = s.get_u16 ()
 i in 8:
  .get_u8 ()
 i in count:
  tag: = AseTag.new ()
  .from_frame = s.get_u16 ()
  .to_frame = s.get_u16 ()
  .direction = s.get_u8 ()
  .repeat = s.get_u16 ()
  j in 6:
   .get_u8 ()
  .get_u8 (); s.get_u8 (); s.get_u8 ()
  .get_u8 ()
  .name = _read_string (s)
  .tags.push_back (tag)

 func _read_string (s: StreamPeerBuffer) -> String:
 length: = s.get_u16 ()
 length == 0:
  ''
 s.get_data (length) [1].get_string_from_utf8 ()