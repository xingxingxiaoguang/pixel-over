extends PixelOverResource

 PixelOverResourceScene3d

 python_script = "\r\n\r\nimport bpy, sys\r\nopts = %s\r\nif bpy.app.version < (3, 0, 0):\r\n  print('Blender 3.0 or higher is required.', file=sys.stderr)\r\nbpy.ops.wm.open_mainfile(filepath=opts['path'])\r\nif opts['unpack_all']:\r\n  bpy.ops.file.unpack_all(method='USE_LOCAL')\r\nbpy.ops.export_scene.gltf(**opts['gltf_options'])\r\n\r\n"












 scene: Node3D
 mesh_instances: Array
 materials: Array

 original_materials: = {}

 func get_type () -> String:
 'scene3d'

 func get_external_ext () -> Array:
 Global.scene_3d_ext

 func get_internal_ext () -> Array:
 ['scn', 'tscn']


 func get_exclude_ext () -> Array:

 ['gltf', 'fbx', 'blend']

 get_export_ext () -> Array:
 res: Array = super.get_export_ext ()
 ! 'glb' in res:
  .push_back ('glb')
 ! 'gltf' in res:
  .push_back ('gltf')
 res

 get_materials () -> Dictionary:
 tmp = {}
 k in materials.size ():
  [str (k)] = materials [k]
 tmp

 get_arr_materials () -> Array:
 materials.duplicate ()

 get_scene () -> Node3D:
 is_resource_ready ():
  scene
 :
  None

 get_duplicated_scene () -> Node3D:
 is_resource_ready ():
  new_scene = scene.duplicate (0)
  (new_scene, True)
  new_scene
 :
  None



 _set_resource (new_resource):
 resource == new_resource:
  
 ._set_resource (new_resource)
 ()

 _is_valid_resource_type (new_res: Variant):
 new_res is PackedScene

 _init ():
 ._init ()


 _thread_export_resource (export_path: String):
 err: int = _copy_synchronized_path (export_path)
 err != OK and (export_path.get_extension ().to_lower () == 'glb' or export_path.get_extension ().to_lower () == 'gltf'):
  s = get_scene ()
  s:
   gltf_document = GLTFDocument.new ()
   state = GLTFState.new ()
   = gltf_document.append_from_scene (s, state)
   err == OK:
    = gltf_document.write_to_filesystem (state, export_path)
 ('_finalize_export', err)

 _handle_set_resource_from_data_err (data: Dictionary, err: int):
 k in data:
  new_data = data [k]
  new_data is PackedScene:
   (new_data)
   ()
   ()

 _set_scene ():
 ! resource:
  
 = []
 = []
 = {}
 = resource.instantiate ()
 scene:
  (scene)
 = {}

 _init_scene (node, duplicate: = False):
 k in node.get_children ():
  ! k is MeshInstance3D:
   (k, duplicate)
   
  ! duplicate:
   .push_back (k)
  ! k.mesh is Mesh:
   (k, duplicate)
   
  .mesh = k.mesh.duplicate ()
  ! duplicate:
   i in k.mesh.get_surface_count ():
    original_mat: Material = k.mesh.surface_get_material (i)
    mat: Material = original_materials.get (original_mat, original_mat.duplicate ())
    [original_mat] = mat
    .mesh.surface_set_material (i, mat)
    mat:
     .push_back (mat)
  (k, duplicate)

 _init_dependencies_dialogs (dependency: = ''):
 dialog = None
 dependency:
  :
   = load ('res://scene/editor/dialog/download_fbx2gltf_dialog.tscn').instantiate ()
  :
   = load ('res://scene/editor/dialog/download_blender_dialog.tscn').instantiate ()
 dialog:
  .add_dialog (dialog)
  dialog.hide

 missing_dependency (new_path: String) -> String:
 new_path.get_extension ().to_lower () == 'fbx' and Settings.scene3d_fbx2gltf_location.get_value () == '':
  'fbx2gltf'
 new_path.get_extension ().to_lower () == 'blend' and Settings.scene3d_blender_location.get_value () == '':
  'blender'
 ''

 set_resource_from_import (data: Dictionary):
 k in data:
  ! data [k] is PackedByteArray:
   
  k.get_extension () != '' and k.get_extension () in get_external_ext () + get_internal_ext ():
   dependency = missing_dependency (k)
   dependency != '':
    _init_dependencies_dialogs (dependency)
 .set_resource_from_import (data)

 set_resource_from_path (new_path: String):
 dependency = missing_dependency (new_path)
 dependency != '':
  _init_dependencies_dialogs (dependency)
 .set_resource_from_path (new_path)

 _load_resource_from_path (path, path_over: = ''):
 = _load_fbx_from_path (path)
 = _load_blend_from_path (path)
 super._load_resource_from_path (path, path_over)

 _load_fbx_from_path (path: String):
 path.get_extension ().to_lower () != 'fbx' or Settings.scene3d_fbx2gltf_location.get_value () == '':
  path

 destination_path: = _get_backup_path (path.get_basename ()) + '.glb'
 args: = []
 .push_back ('--pbr-metallic-roughness')
 .push_back ('--input')
 .push_back (ProjectSettings.globalize_path (path))
 .push_back ('--output')
 .push_back (ProjectSettings.globalize_path (destination_path))
 .push_back ('--binary')
 fbx2gltf_path = Settings.scene3d_fbx2gltf_location.get_value ()
 output: = []
 ret = OS.execute (fbx2gltf_path, args, output, True)
 (output)
 ret != 0:
  ('err fbx to glb conversion')
  path
 :
  destination_path

 _load_blend_from_path (path: String):
 path.get_extension ().to_lower () != 'blend' or Settings.scene3d_blender_location.get_value () == '':
  path

 destination_path: = _get_backup_path (path.get_basename ()) + '.glb'
 request_options: Dictionary
 parameters_map: Dictionary
 ['filepath'] = ProjectSettings.globalize_path (destination_path)
 ['export_keep_originals'] = True
 ['export_format'] = 'GLB'
 ['export_yup'] = True












 ['path'] = ProjectSettings.globalize_path (path)
 ['gltf_options'] = parameters_map
 ['unpack_all'] = True

 python: = python_script % _dict_to_python (request_options)

 output: = []
 ret: = _start_blender (python, output, True)
 (output)
 ret != 0:
  ('err blend to glb conversion')
  path
 :
  destination_path

 _start_blender (python: String, output: Array, blocking: = True) -> int:
 args: = []
 (python)
 .push_back ('--background')
 .push_back ('--python-expr')
 .push_back (python)
 blender_path: String = Settings.scene3d_blender_location.get_value ()
 blocking:
  OS.execute (blender_path, args, output, True)
 :
  1

 _dict_to_python (p_dict: Dictionary) -> String:
 entries: String
 dict_keys: Array = p_dict.keys ()
 i in dict_keys.size ():
  key: String = dict_keys [i]
  value: String
  raw_value = p_dict [key]

  typeof (raw_value):
   :
    = 'True' if raw_value else 'False'
   :
    = raw_value
    = "'%s'" % value.c_escape ()
   :
    = _dict_to_python (raw_value)
   :
    '{}'
  += "'%s': %s," % [key, value]

 '{%s}' % entries

 blender_pid: = 0
 _is_blender_running () -> bool:
 blender_pid != 0 and OS.is_process_running (blender_pid)