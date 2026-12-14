var file: FileAccess;
 chunk_size = 0;

 _init (file: FileAccess):
 .file = file;
 .chunk_size = 0;

 has_data_to_read (): return file.get_position () < file.get_length ()

 set_chunk_size (size):
 = size;

 get_8 ():
 -= 1;
 file.get_8 ();
 get_32 ():
 -= 4;
 file.get_32 ();
 get_buffer (length):
 -= length;
 file.get_buffer (length);

 read_remaining ():
 (chunk_size);
 = 0;

 get_string (length):
 get_buffer (length).get_string_from_ascii ()

 get_vox_string ():
 length = get_32 ();
 get_string (length);

 get_vox_dict ():
 result = {};
 pairs = get_32 ();
 _p in range (pairs):
  key = get_vox_string ();
  value = get_vox_string ();
  [key] = value;
 result;