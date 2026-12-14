class_name AsepriteExporter
 Node

 HEADER_SIZE_IN_BYTES: = 128
 FRAME_HEADER_SIZE_IN_BYTES: = 16
 CHUNK_HEADER_SIZE: = 6

 frame_buffer: = PackedByteArray ([])
 layers_buffer: = PackedByteArray ([])
 tags_buffer: = PackedByteArray ([])
 final_file_buffer: = PackedByteArray ([])

 current_layer: = 0
 frame_count: = 0
 chunk_count: = 0

 canvas_width = 0
 canvas_height = 0

 frame_duration_ms: = 100.0
 crop_used_rect: = False

 Flags {
 = 1,
 = 2,
 = 4,
 = 8,
 = 16,
 = 32,
 = 64


 set_canvas_size_px (width, height) -> void:
 = width
 = height




 define_tags (tags: Array) -> void:
 k in tags:
  (tags [0], tags [1], tags [2])

 add_tag (tag_name: String, from_frame: int, to_frame: int) -> void:
 .append_array (_create_tag_chunk (tag_name, from_frame, to_frame))
 += 1

 define_layers (layers: Array) -> void:
 layer in layers:
  += 1
  .append_array (_create_layer_chunk (0, layer))

 add_layer (layer_name: String, flags: int = Flags.FLAGS_VISIBLE | Flags.FLAG_EDITABLE, opacity: int = 255, group: int = 0, layer_level: int = 0):
 += 1
 .append_array (_create_layer_chunk (layer_level, layer_name, flags, opacity, group))

 add_cel (image: Image, img_position: = Vector2.ZERO, especific_index: = -1) -> void:
 layer_index: int

 especific_index < 0:
  = current_layer
 :
  = especific_index
 image:
  .append_array (_create_cel_chunk (layer_index, image, img_position))
  += 1
 += 1

 next_frame () -> void:
 buffer: = PackedByteArray ([])


 frame_count == 0:
  .append_array (_create_color_profile_chunk ())
  .append_array (_create_color_palette ())
  .append_array (_create_old_color_palette ())
  += 3

  .append_array (layers_buffer)
  .append_array (tags_buffer)
  = []
  = []

 .append_array (frame_buffer)

 header: = _create_frame (buffer.size (), frame_duration_ms, chunk_count)
 += 1

 .append_array (header)
 .append_array (buffer)

 = []
 = 0
 = 0

 create_file (path: String) -> int:
 file = FileAccess.open (path, FileAccess.WRITE)
 file.get_open_error () == OK:
  .store_buffer (_get_header (final_file_buffer.size (), frame_count, canvas_width, canvas_height))
  .store_buffer (final_file_buffer)

 .close ()
 file.get_error ()

 _get_header (
  : int, frames: int,
  : int, height_in_pixel
 -> PackedByteArray:
 buffer: = PackedByteArray ([])


 .append_array (int_to_dword (file_size_in_bytes + 42464))


 .append_array (int_to_word (42464))


 .append_array (int_to_word (frames))


 .append_array (int_to_word (width_in_pixel))


 .append_array (int_to_word (height_in_pixel))


 .append_array (int_to_word (32))


 .append_array (int_to_dword (1))


 .append_array (int_to_word (100))


 .append_array (int_to_dword (0))


 .append_array (int_to_dword (0))



 .append_array (int_to_dword (0))


 .append_array (int_to_word (2))


 .append (1)

 .append (1)


 .append_array (int_to_word (0))

 .append_array (int_to_word (0))


 .append_array (int_to_word (16))

 .append_array (int_to_word (16))


 i in range (0, 84):
  .append (0)

 buffer

 _create_frame (
  : int, frame_duration_in_milliseconds: int,
  : int
 -> PackedByteArray:
 buffer: = PackedByteArray ([])


 .append_array (int_to_dword (size_in_bytes + FRAME_HEADER_SIZE_IN_BYTES))


 .append_array (int_to_word (61946))


 .append_array (int_to_word (number_of_chuks))


 .append_array (int_to_word (frame_duration_in_milliseconds))


 .append_array (int_to_word (0))



 .append_array (int_to_dword (number_of_chuks))

 buffer

 _create_chunk_header (
 : int, chunk_type: int
 -> PackedByteArray:
 buffer: = PackedByteArray ([])


 .append_array (int_to_dword (chunk_size + CHUNK_HEADER_SIZE))

 .append_array (int_to_word (chunk_type))

 buffer

 _create_layer_chunk (
  : int, layer_name: String, flags: int = 3, opacity: int = 255, type: int = 0
 -> PackedByteArray:
 buffer: = PackedByteArray ([])

 .append_array (int_to_word (flags))

 .append_array (int_to_word (type))


 .append_array (int_to_word (layer_level))



 .append_array (int_to_dword (0))


 .append_array (int_to_word (0))


 .append (opacity)

 i in range (0, 3):
  .append (0)


 .append_array (string_to_asa_string (layer_name))

 header: PackedByteArray = _create_chunk_header (buffer.size (), 8196)
 .append_array (buffer)
 header


 _create_tag_chunk (
  : String, from_frame: int, to_frame: int
 -> PackedByteArray:
 buffer: = PackedByteArray ([])


 .append_array (int_to_word (1))


 i in range (0, 8):
  .append (0)


 .append_array (int_to_word (from_frame))


 .append_array (int_to_word (to_frame))


 .append (0)


 i in range (0, 8):
  .append (0)



 i in range (0, 4):
  .append (0)


 .append_array (string_to_asa_string (tag_name))


 header: PackedByteArray = _create_chunk_header (buffer.size (), 8216)
 .append_array (buffer)
 header

 _create_cel_chunk (
  : int,
  : Image,
  : Vector2

 -> PackedByteArray:
 buffer: = PackedByteArray ([])



 .append_array (int_to_word (layer_index))

 .append_array (int_to_word (img_position.x))

 .append_array (int_to_word (img_position.y))

 .append (255)

 .append_array (int_to_word (2))

 i in range (0, 7):
  .append (0)


 .append_array (image_to_data (image))


 header: PackedByteArray = _create_chunk_header (buffer.size (), 8197)
 .append_array (buffer)

 header

 _create_color_profile_chunk () -> PackedByteArray:
 buffer: = PackedByteArray ([])


 .append_array (int_to_word (1))

 .append_array (int_to_word (0))

 .append_array (int_to_dword (0))

 i in range (0, 8):
  .append (0)

 header: PackedByteArray = _create_chunk_header (buffer.size (), 8199)
 .append_array (buffer)
 header


 _create_color_palette () -> PackedByteArray:
 buffer: = PackedByteArray ([])


 .append_array (int_to_dword (2))

 .append_array (int_to_dword (0))

 .append_array (int_to_dword (1))

 i in range (0, 8):
  .append (0)


 .append_array (int_to_word (0))

 .append (255)
 .append (255)
 .append (255)
 .append (255)


 .append_array (int_to_word (0))

 .append (0)
 .append (0)
 .append (0)
 .append (255)

 header: PackedByteArray = _create_chunk_header (buffer.size (), 8217)
 .append_array (buffer)
 header


 _create_old_color_palette () -> PackedByteArray:
 buffer: = PackedByteArray ([])

 .append_array (int_to_word (1))



 .append (0)

 .append (2)

 .append (255)
 .append (255)
 .append (255)
 .append (0)
 .append (0)
 .append (0)

 header: PackedByteArray = _create_chunk_header (buffer.size (), 4)
 .append_array (buffer)
 header

 string_to_asa_string (string: String) -> PackedByteArray:
 asa_string: = PackedByteArray ([])
 string_in_bytes: = string.to_utf8_buffer ()

 .append_array (int_to_word (string_in_bytes.size ()))
 .append_array (string_in_bytes)

 asa_string




 image_to_data (image: Image) -> PackedByteArray:
 buffer: = PackedByteArray ([])
 ! image is Image:
  = Image.create_empty (1, 1, False, Image.FORMAT_RGBA8)
  .fill (Color (0, 0, 0, 0))
 crop_used_rect:
  used_rect: = image.get_used_rect ()
  = image.get_region (used_rect)

 .append_array (int_to_word (image.get_width ()))

 .append_array (int_to_word (image.get_height ()))

 image_buffer: = image.get_data ().compress (FileAccess.COMPRESSION_DEFLATE)

 .append_array (image_buffer)
 buffer


 int_to_word (number: int = 0) -> PackedByteArray:
 word: = PackedByteArray ([])
 .append (number)
 .append (number >> 8)
 word


 int_to_dword (number: int = 0) -> PackedByteArray:
 dword: = PackedByteArray ([])

 .append (number)
 .append (number >> 8)
 .append (number >> 16)
 .append (number >> 24)

 dword