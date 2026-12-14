extends Control

 _ready ():
 ('C:/Users/vince/AppData/Roaming/PixelOver/.a'.get_basename ())
 
 err = DirAccess.remove_absolute ('C:/Users/vince/AppData/Roaming/PixelOver/recent_files.cfg')
 (err)
 
 file = 'C:/Users/vince/Documents/projects/softwares/app_topixelart/export/PixelOver_steam_0.15.0.2_mac/PixelOver.app/Contents/MacOS/PixelOver.64'
 (ProjectSettings.globalize_path ('example'))
 (PixelOverFile.find_macos_root_app_path (file))
 (file.rsplit ('.', True, 2) [0])

 

 ()
 ()
 
 ()





 test_native_file ():
 path = 'C:/Users/vince/Documents/projects/assets/untitled.glb'
 file = FileAccess.open (path, FileAccess.READ)

 data = file.get_buffer (file.get_length ())
 .close ()
 .open ('user://test_store_var.txt', FileAccess.WRITE)
 .store_line ('this is a test')
 .store_double (5.5)
 .store_var (data)
 .close ()
 .open ('user://test_buffer.txt', FileAccess.WRITE)
 .store_double (5.5)
 .store_buffer (data)
 .close ()
 .open ('user://test_store_var.txt', FileAccess.READ)
 (file.get_line ())
 (file.get_double ())
 (file.get_var ().get_string_from_utf8 ())
 .close ()
 .open ('user://test_buffer.txt', FileAccess.READ)
 (file.get_double ())
 (file.get_var ())
 .close ()

 ID:
 type: = 'test'
 id: = 1

 test_write_po_file ():
 po_file: PixelOverFile = PixelOverFile.new ()
 r = Mesh.new ()
 err = po_file.start_write ('user://test.cfg')
 (err)
 .parse_next ()
 .insert_section ('test', {'id': 4, 'test': Vector2 (45, 5)})
 .insert_variable ('varr', [4, 5, 6, 6])
 .insert_section ('test2', {'id': Vector2 (4, 5)})
 .insert_variable ('var2', {'test': 4})
 .insert_section ('test3')
 .insert_variable ('var3', Color.ALICE_BLUE)
 .insert_section ('test4')
 .insert_variable ('var4', Mesh.new ())
 .end_read_write ()

 test_read_po_file ():
 po_file = POFile.new ()
 .parse_next ()
 .insert_variable ('var2', {'test': 4})
 .start_read ('user://test.cfg')
 .insert_variable ('var2', {'test': 4})
 po_file.parse_next () == OK:
  po_file.get_current_section_name () != '':
   (po_file.get_current_section_name (), '   ', po_file.get_current_section_tags ())
  po_file.get_current_var_name () != '':
   (typeof (po_file.get_current_var_value ()))
   (po_file.get_current_var_name (), ' = ', po_file.get_current_var_value ())
 .end_read_write ()
 .parse_next ()


 test_normal_file ():
 file: = FileAccess.open ('user://test.txt', FileAccess.WRITE)

 arr = [1.5, 2, 'aa']
 .store_string ('test')
 .store_var (arr)

 .close ()