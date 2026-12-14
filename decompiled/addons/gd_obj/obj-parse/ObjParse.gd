class_name ObjParse

 debug: = False













 func load_obj (obj_path: String, mtl_path: String = '') -> Mesh:
 mtl_path == '':
  = search_mtl_path (obj_path)
 obj: = get_data (obj_path)
 mats: = {}
 mtl_path != '':
  = _create_mtl (get_data (mtl_path), get_mtl_tex (mtl_path))
 _create_obj (obj, mats) if obj != None and mats is Dictionary else None


 func load_obj_from_buffer (obj_data: String, materials: Dictionary) -> Mesh:
 _create_obj (obj_data, materials)


 func load_mtl_from_buffer (mtl_data: String, textures: Dictionary) -> Dictionary:
 _create_mtl (mtl_data, textures)


 func get_data (path: String) -> String:
 path != '':
  file: = FileAccess.open (path, FileAccess.READ)
  file.get_open_error () == OK:
   res: = file.get_as_text ()
   .close ()
   res
 ''


 func get_mtl_tex (mtl_path: String) -> Dictionary:
 file_paths: = get_mtl_tex_paths (mtl_path)
 textures: = {}
 k in file_paths:
  img = _get_image (mtl_path, k)
  ! img is Image or img.is_empty ():
   
  [k] = img.save_png_to_buffer ()
 textures


 func get_mtl_tex_paths (mtl_path: String, global: = False) -> Array:
 file: = FileAccess.open (mtl_path, FileAccess.READ)
 paths: = []
 file.get_open_error () == OK:
  lines: = file.get_as_text ().split ('\n', False)
  .close ()
  line in lines:
   parts = line.split (' ', False, 1)
   parts.size () < 2:
    
   [1] = parts [1].strip_escapes ()
   global:
    parts [1].is_relative_path ():
     [1] = mtl_path.get_base_dir ().path_join (parts [1])
   key = parts [0].to_lower ().strip_escapes ()
   key in _get_map_keys ():
    ! parts [1] in paths:
     .push_back (parts [1])
 paths


 func search_mtl_path (obj_path: String):
 mtl_path = obj_path.get_base_dir ().path_join (obj_path.get_file ().rsplit ('.', False, 1) [0] + '.mtl')
 ! FileAccess.file_exists (mtl_path):
  = obj_path.get_base_dir ().path_join (obj_path.get_file () + '.mtl')
 ! FileAccess.file_exists (mtl_path):
  ''
 mtl_path




 func _create_mtl (obj: String, textures: Dictionary) -> Dictionary:
 mats: = {}
 currentMat: StandardMaterial3D = None

 lines = obj.split ('\n', False)
 count_mtl: = 0
 line in lines:
  parts = line.split (' ', False)
  key = parts [0].to_lower ().strip_escapes ()
  key:
   :


    
   :
    += 1

    debug:
     ('Adding new material ' + parts [1])
    = StandardMaterial3D.new ()
    .resource_name = parts [1] if parts.size () > 1 else str (count_mtl)
    [currentMat.resource_name] = currentMat
   :


    
   :

    currentMat and parts.size () > 3:
     .albedo_color = Color (float (parts [1]), float (parts [2]), float (parts [3]))
    debug:
     ('Setting material color ' + str (currentMat.albedo_color))
    
   :
    parts.size () < 2:
     
    key in _get_map_keys ():
     path: String = parts [1].strip_escapes ()
     textures.has (path) and currentMat:
      key:
       , 'map_disp':
        .depth_enabled = True
        .depth_texture = _create_texture (textures [path])
       :
        .ao_enabled = True
        .ao_texture = _create_texture (textures [path])
       :
        .albedo_texture = _create_texture (textures [path])
       , 'map_normal', 'bump':
        .normal_enabled = True
        .normal_texture = _create_texture (textures [path])
       :
        .roughness_texture = _create_texture (textures [path])
 mats

 func _get_map_keys ():
 ['disp', 'map_disp', 'map_ao', 'map_kd', 'map_bump', 'map_normal', 'bump', 'map_ks']

 func _parse_mtl_file (path):
 _create_mtl (get_data (path), get_mtl_tex (path))

 func _get_image (mtl_filepath: String, tex_filename: String) -> Image:
 debug:
  ('    Debug: Mapping texture file ' + tex_filename)
 texfilepath: = tex_filename
 tex_filename.is_relative_path ():
  = mtl_filepath.get_base_dir ().path_join (tex_filename)

 filetype: = texfilepath.get_extension ()
 debug:
  ('    Debug: texture file path: ' + texfilepath + ' of type ' + filetype)

 img: Image = Image.load_from_file (texfilepath)
 img

 func _create_texture (data) -> Texture2D:
 data is Texture2D:
  data
 data is PackedByteArray:
  img: Image = Image.new ()
  .load_png_from_buffer (data)
  tex: ImageTexture = ImageTexture.create_from_image (img)
  tex
 None

 func _get_texture (mtl_filepath, tex_filename) -> Texture2D:
 tex = ImageTexture.create_from_image (_get_image (mtl_filepath, tex_filename))
 debug:
  ('    Debug: texture is ' + str (tex))
 tex


 func _create_obj (obj: String, mats: Dictionary) -> Mesh:

 mesh: = ArrayMesh.new ()
 vertices: = PackedVector3Array ()
 normals: = PackedVector3Array ()
 uvs: = PackedVector2Array ()
 faces: = {}
 fans: = []

 firstSurface: = True
 mat_name: = 'default'
 count_mtl: = 0


 lines: = obj.split ('\n', False)
 line in lines:
  parts = line.split (' ', False)
  key = parts [0].to_lower ().strip_escapes ()
  key:
   :


    
   :

    n_v = Vector3 (float (parts [1]), float (parts [2]), float (parts [3]))
    .append (n_v)
   :

    n_vn = Vector3 (float (parts [1]), float (parts [2]), float (parts [3]))
    .append (n_vn)
   :

    n_uv = Vector2 (float (parts [1]), 1 - float (parts [2]))
    .append (n_uv)
   :

    += 1
    = parts [1] if parts.size () > 1 else str (count_mtl)
    (not faces.has (mat_name)):
     mats_keys: = mats.keys ()
     ! mats.has (mat_name):
      mats_keys.size () > count_mtl:
       = mats_keys [count_mtl]
     [mat_name] = []
   :
    (not faces.has (mat_name)):
     mats_keys: = mats.keys ()
     mats_keys.size () > count_mtl:
      = mats_keys [count_mtl]
     [mat_name] = []

    (parts.size () == 4):

     face = {'v': [], 'vt': [], 'vn': []}
     map in parts:
      vertices_index = map.split ('/')
      (str (vertices_index [0]) != 'f'):
       ['v'].append (int (vertices_index [0]) - 1)
       ['vt'].append (int (vertices_index [1]) - 1)
       (vertices_index.size () > 2):
        ['vn'].append (int (vertices_index [2]) - 1)
     (faces.has (mat_name)):
      [mat_name].append (face)
    (parts.size () > 4):

     points = []
     map in parts:
      vertices_index = map.split ('/')
      ! vertices_index.size () > 2:
       
      (str (vertices_index [0]) != 'f'):
       point = []
       .append (int (vertices_index [0]) - 1)
       (vertices_index.size () > 1):
        .append (int (vertices_index [1]) - 1)
       (vertices_index.size () > 2):
        .append (int (vertices_index [2]) - 1)
       .append (point)
     i in (points.size ()):
      (i != 0):
       face = {'v': [], 'vt': [], 'vn': []}
       point0 = points [0]
       point1 = points [i]
       point2 = points [i - 1]
       ['v'].append (point0 [0])
       ['v'].append (point2 [0])
       ['v'].append (point1 [0])
       (point0.size () > 1):
        ['vt'].append (point0 [1])
       (point2.size () > 1):
        ['vt'].append (point2 [1])
       (point1.size () > 1):
        ['vt'].append (point1 [1])
       (point0.size () > 2):
        ['vn'].append (point0 [2])
       (point2.size () > 2):
        ['vn'].append (point2 [2])
       (point1.size () > 2):
        ['vn'].append (point1 [2])
       [mat_name].append (face)


 matgroup in faces.keys ():
  debug:
   ('Creating surface for matgroup ' + matgroup + ' with ' + str (faces [matgroup].size ()) + ' faces')


  st = SurfaceTool.new ()
  .begin (Mesh.PRIMITIVE_TRIANGLES)
  ! mats.has (matgroup):
   [matgroup] = StandardMaterial3D.new ()
  .set_material (mats [matgroup])
  face in faces [matgroup]:
   (face ['v'].size () > 2):

    fan_v = PackedVector3Array ()
    .append (vertices [face ['v'] [0]])
    .append (vertices [face ['v'] [2]])
    .append (vertices [face ['v'] [1]])


    fan_vn = PackedVector3Array ()
    face ['vn'].size () > 2:
     .append (normals [face ['vn'] [0]])
     .append (normals [face ['vn'] [2]])
     .append (normals [face ['vn'] [1]])


    fan_vt = PackedVector2Array ()
    face ['vt'].size () > 2:
     k in [0, 2, 1]:
      f = face ['vt'] [k]
      f > -1 and f < uvs.size ():
       uv = uvs [f]
       .append (uv)

    .add_triangle_fan (fan_v, fan_vt, PackedColorArray (), PackedVector2Array (), fan_vn, [])
  = st.commit (mesh)
 k in mesh.get_surface_count ():
  mat = mesh.surface_get_material (k)
  = ''
  m in mats:
   mats [m] == mat:
    = m
  .surface_set_name (k, mat_name)

 mesh