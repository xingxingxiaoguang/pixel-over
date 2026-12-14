class_name PixelOverProjectUpdater

 Row:
 section_full_name: String = ''
 section_name: String = ''
 section_tags: Dictionary = {}
 last_section_full_name: String = ''
 last_section_name: String = ''
 last_section_tags: Dictionary = {}
 var_name: String
 var_val
 var_is_custom: = False

 Files:
 path: String
 new_path: String
 old_po_file = PixelOverFile.new ()
 new_po_file = PixelOverFile.new ()
 po_file_ver: String
 object_types: Dictionary = {}

 _init (p: String):
  = p
  = old_po_file.get_file_version (path)


 func get_targetable_ver ():
 ['0.19', '0.18', '0.17', '0.16', '0.15', '0.14', '0.13', '0.12', '0.11', '0.10']

 func apply (path: String, target_version: String = Global.pixelover_version):
 files: Files = Files.new (path)

 .path = path
 .new_path = Global.resources_path.path_join ('tmp.' + path.get_extension ())

 files.po_file_ver == '':
  ''

 smaller_ver_no_update = '0.19.4.1'

 for_rollback = POVersionComparator.is_version_inf (target_version, Global.pixelover_version)
 ! for_rollback and POVersionComparator.is_version_sup_or_equal (files.po_file_ver, smaller_ver_no_update):
  path
 for_rollback and POVersionComparator.is_version_inf (get_targetable_ver ().front (), target_version):
  path

 .old_po_file.allow_section_tags = for_rollback or POVersionComparator.is_version_sup_or_equal (files.po_file_ver, '0.11.2')

 POVersionComparator.is_version_sup_or_equal ('0.10', files.po_file_ver):
  (path, 'Object(Object,"script":Resource( "res://script/path_container.gd"),"absolute_path":"","relative_path":"")', '""')

 old_err = files.old_po_file.start_read (path)
 new_err = files.new_po_file.start_write (files.new_path)
 old_err != OK or new_err != OK:
  ''
 = files.old_po_file.parse_next ()
 last_section_name: = ''
 last_section_full_name: = ''
 last_section_tags: Dictionary = {}
 old_err != ERR_FILE_EOF:
  row = Row.new ()
  .section_full_name = files.old_po_file.get_current_section_name (True)

  .last_section_full_name = last_section_full_name
  row.section_full_name != '':
   = row.section_full_name
  .section_name = files.old_po_file.get_current_section_name ()

  .last_section_name = last_section_name
  row.section_name != '':
   = row.section_name
  .var_name = files.old_po_file.get_current_var_name ()
  .var_val = files.old_po_file.get_current_var_value ()
  .section_tags = files.old_po_file.get_current_section_tags ()

  .last_section_tags = last_section_tags
  ! row.section_tags.is_empty ():
   = row.section_tags

  row.section_name == 'object' and row.section_tags.has ('id'):
   .object_types [row.section_tags ['id']] = row.section_tags.get ('type', '')

  for_rollback:
   POVersionComparator.is_version_sup_or_equal ('0.19.4', target_version):
    (row, files)
   POVersionComparator.is_version_sup_or_equal ('0.19.3', target_version):
    (row, files)
   POVersionComparator.is_version_sup_or_equal ('0.19.2', target_version):
    (row, files)
   POVersionComparator.is_version_sup_or_equal ('0.18.3.3', target_version):
    (row, files)
   POVersionComparator.is_version_sup_or_equal ('0.18.0.2', target_version):
    (row, files)
   POVersionComparator.is_version_sup_or_equal ('0.16.1.3', target_version):
    (row, files)
   POVersionComparator.is_version_sup_or_equal ('0.14', target_version):
    (row, files)
   POVersionComparator.is_version_sup_or_equal ('0.11', target_version):
    (row, files)
   POVersionComparator.is_version_sup_or_equal ('0.10', target_version):
    (row, files)
   row.var_name == 'version':
    .var_val = target_version
  :
   ! files.old_po_file.allow_section_tags:
    .section_name = _get_section_type (row.section_full_name)
   (row, files)
   (row, files)
   (row, files)
   (row, files)
   (row, files)
   (row, files)
  row.section_name != '':
   .new_po_file.insert_section (row.section_name, row.section_tags, row.section_name != 'resource_data')
  row.var_name != '':
   .new_po_file.insert_variable (row.var_name, row.var_val, row.var_is_custom)

  row.section_name == 'resource_data':
   res_tags: Dictionary = row.section_tags
   size: int = res_tags.get ('size', 0)
   key: String = res_tags.get ('key', '')
   size > 0 and key != '':
    files.new_po_file.get_file_ref () and files.old_po_file.get_file_ref ():
     .new_po_file.get_file_ref ().store_buffer (files.old_po_file.get_file_ref ().get_buffer (size))
  = files.old_po_file.parse_next ()
 .new_po_file.end_read_write ()
 files.new_path

 func _replace_text_in_file (
  : String,
  : String,
  : String
 -> bool:

 not FileAccess.file_exists (file_path):
  ('File does not exist: %s' % file_path)
  False


 file: = FileAccess.open (file_path, FileAccess.READ)
 file == None:
  ('Failed to open file for reading')
  False

 content: = file.get_as_text ()
 .close ()


 not content.contains (search_text):
  True

 = content.replace (search_text, replacement_text)


 = FileAccess.open (file_path, FileAccess.WRITE)
 file == None:
  ('Failed to open file for writing')
  False

 .store_string (content)
 .close ()

 True


 func _rollback_to_v0_10 (row: Row, files: Files):
 POVersionComparator.is_version_sup_or_equal ('0.10', files.po_file_ver):
  
 row.var_name == 'version':
  .var_val = '0.10'
 row.var_name == 'shape_size':
  .var_name = 'max_size'
 row.var_name == 'fps':
  .var_val = 1.0 / row.var_val

 func _update_to_v0_10_1 (row: Row, files: Files):
 POVersionComparator.is_version_sup_or_equal (files.po_file_ver, '0.10.1'):
  
 row.var_name == 'version':
  .var_val = '0.10.1'
 row.var_name == 'max_size':
  .var_name = 'shape_size'
 row.var_name == 'fps':
  .var_val = 1.0 / row.var_val
 row.var_name == 'object_pivot':
  .new_po_file.insert_variable ('object_pivot_preset', row.var_val)

 func _rollback_to_v0_11 (row: Row, files: Files):
 POVersionComparator.is_version_sup_or_equal ('0.11', files.po_file_ver):
  
 final_name = row.section_name
 row.section_name == 'object_tracks':
  += '.' + str (row.section_tags.get ('anim_id', -1))
  += '.' + str (row.section_tags.get ('obj_id', -1))
 :
  row.section_tags.has ('id'):
   += '.' + str (row.section_tags ['id'])
 row.section_name == 'resource' or row.section_name == 'object':
  .new_po_file.insert_section (final_name)
  .new_po_file.insert_variable ('type', row.section_tags.get ('type', ''))
  .new_po_file.insert_variable ('parent_id', row.section_tags.get ('parent_id', -1))
  = ''
 row.section_name == 'resource_data' and files.old_po_file.get_file_ref ():
  .new_po_file.insert_variable (row.section_tags.get ('key', 'data'), files.old_po_file.get_file_ref ().get_buffer (row.section_tags.get ('size', 0)))
  = ''
 row.var_name == 'version':
  .var_val = '0.11'
 .section_name = final_name
 .section_tags = {}

 func _update_to_v0_12 (row: Row, files: Files):

 POVersionComparator.is_version_sup_or_equal (files.po_file_ver, '0.11.2'):
  
 row.section_name == 'object_tracks':
  .section_tags ['anim_id'] = _get_section_id (row.section_full_name)
  .section_tags ['obj_id'] = _get_section_subid (row.section_full_name)
 :
  id = _get_section_id (row.section_full_name)
  id != -1:
   .section_tags ['id'] = id
 row.section_name == 'resource' or row.section_name == 'object':

  old_err: = OK
  old_err != ERR_FILE_EOF:
   = files.old_po_file.parse_next ()
   files.old_po_file.get_current_section_name (True) != '':
    .old_po_file.end_read_write ()
   var_name = files.old_po_file.get_current_var_name ()
   var_name == 'type':
    .section_tags ['type'] = files.old_po_file.get_current_var_value ()
   var_name == 'parent_id':
    .section_tags ['parent_id'] = files.old_po_file.get_current_var_value ()

  = files.old_po_file.start_read (files.path)
  valid: = False
  old_err != ERR_FILE_EOF and ! valid:
   = files.old_po_file.parse_next ()
   row.section_full_name == files.old_po_file.get_current_section_name (True):
    = True
 row.var_name == 'version':
  .var_val = '0.12'
 row.var_name == 'type' or row.var_name == 'parent_id':
  .var_name = ''

 func _rollback_to_v0_14 (row: Row, files: Files):
 POVersionComparator.is_version_sup_or_equal ('0.14', files.po_file_ver):
  
 row.last_section_name == 'resource':
  row.section_name == 'resource_data':
   row.last_section_tags ['type']:
    :
     .section_tags ['key'] = 'image'
    :
     .section_tags ['key'] = 'image_frames'
    :
     .section_tags ['key'] = 'mtl_data'
    :
     .section_tags ['key'] = 'obj_data'
 row.var_name == 'version':
  .var_val = '0.14'

 func _update_to_v0_14_1 (row: Row, files: Files):
 POVersionComparator.is_version_sup_or_equal (files.po_file_ver, '0.14.1'):
  
 row.section_name == 'resource_data':
  row.section_tags ['key']:
   , 'image_frames', 'mtl_data', 'obj_data':
    .section_tags ['key'] = 'data'
 row.var_name == 'version':
  .var_val = '0.14.1'

 func _update_to_v0_18_4 (row: Row, files: Files):
 POVersionComparator.is_version_sup_or_equal (files.po_file_ver, '0.18.4'):
  
 row.var_name == 'export_anim_folder':
  .var_name = 'export_anim_folder_structure'
  .var_val = 2 if row.var_val else 0
 row.var_name == 'version':
  .var_val = '0.18.4'

 func _update_to_v0_19_3 (row: Row, files: Files):
 POVersionComparator.is_version_sup_or_equal (files.po_file_ver, '0.19.3'):
  

 row.var_name == 'bone_constraint_select':
  .var_name = 'object_constraint_select'
 row.last_section_name == 'object_tracks' and row.var_name == 'inputs' and row.var_val is Dictionary:
  row.var_val.has ('bone_constraint_select'):
   .var_val ['object_constraint_select'] = row.var_val ['bone_constraint_select']
   .var_val.erase ('bone_constraint_select')
 row.var_name == 'version':
  .var_val = '0.19.3'

 func _update_to_v0_19_4_1 (row: Row, files: Files):
 POVersionComparator.is_version_sup_or_equal (files.po_file_ver, '0.19.4.1'):
  


 row.last_section_name == 'object_tracks' and row.var_name == 'inputs' and row.var_val is Dictionary:
  k in row.var_val:
   row.var_val [k] is Dictionary and row.var_val [k].has ('step'):
    .var_val [k] ['step'] = 0.0
 row.var_name == 'version':
  .var_val = '0.19.4.1'

 func _rollback_to_v0_19_4 (row: Row, files: Files):
 POVersionComparator.is_version_sup_or_equal ('0.19.4', files.po_file_ver):
  
 track_default_settings: Array = ['animation_track_step_position', 'animation_track_step_rotation', 'animation_track_step_scale',
  , 'animation_track_step_rotation_3d', 'animation_track_step_scale_3d',
  , 'animation_track_rotation_modulo_3d']
 row.last_section_name == 'settings' and row.var_name in track_default_settings:
  .var_name = ''
 row.var_name == 'version':
  .var_val = '0.19.4'

 func _rollback_to_v0_19_3 (row: Row, files: Files):
 POVersionComparator.is_version_sup_or_equal ('0.19.3', files.po_file_ver):
  
 camera_types: Array = ['camera2d', 'camera3d']

 row.section_name == 'object':
  row.section_tags.get ('type', '') in camera_types:
   .section_name = ''
   .section_tags = {}
 row.section_name == 'object_tracks':
  files.object_types.get (row.section_tags.get ('obj_id', -1), '') in camera_types:
   .section_name = ''
   .section_tags = {}
 row.last_section_name == 'object' and row.last_section_tags.get ('type', '') in camera_types:
  .var_name = ''
 row.last_section_name == 'object_tracks' and files.object_types.get (row.last_section_tags.get ('obj_id', -1), '') in camera_types:
  .var_name = ''
 row.last_section_name == 'object' and row.var_name == 'layer_camera':
  .var_name = ''
 row.last_section_name == 'object_tracks' and row.var_name == 'inputs' and row.var_val is Dictionary:
  .var_val.erase ('layer_camera')
 row.last_section_name == 'settings' and row.var_name == 'view_camera_result':
  .var_name = ''
 row.last_section_name == 'export' and row.var_name in ['export_use_cameras', 'export_cameras_choose', 'export_cameras', 'export_cameras_combine']:
  .var_name = ''
 row.last_section_name == 'export' and row.var_name == 'export_file_name_order' and row.var_val is Array:
  .var_val.erase ('camera')
 row.var_name == 'version':
  .var_val = '0.19.3'

 func _rollback_to_v0_19_2 (row: Row, files: Files):
 POVersionComparator.is_version_sup_or_equal ('0.19.2', files.po_file_ver):
  
 row.last_section_name == 'object':
  is_bone: bool = row.last_section_tags.get ('type', '') in ['bone2d', 'bone3d']
  row.var_name.begins_with ('object_constraint_copy_') or row.var_name == 'object_constraint_apply_on_rest':
   .var_name = ''
  row.var_name == 'object_constraint_select':
   is_bone:
    .var_name = 'bone_constraint_select'
    row.var_val == 3:
     .var_val = 1
   :
    .var_name = ''
 row.last_section_name == 'object_tracks' and row.var_name == 'inputs' and row.var_val is Dictionary:
  is_bone: bool = files.object_types.get (row.last_section_tags.get ('obj_id', -1), '') in ['bone2d', 'bone3d']
  k in row.var_val.keys ():
   str (k).begins_with ('object_constraint_copy_'):
    .var_val.erase (k)
  row.var_val.has ('object_constraint_select'):
   is_bone:
    .var_val ['bone_constraint_select'] = row.var_val ['object_constraint_select']
   .var_val.erase ('object_constraint_select')
 row.var_name == 'version':
  .var_val = '0.19.2'

 func _rollback_to_v0_18_3_3 (row: Row, files: Files):
 POVersionComparator.is_version_sup_or_equal ('0.18.3.3', files.po_file_ver):
  
 row.var_name == 'export_anim_folder_structure':
  .var_name = 'export_anim_folder'
  .var_val = row.var_val != 0
 row.var_name == 'version':
  .var_val = '0.18.3.3'

 func _rollback_to_v0_16_1_3 (row: Row, files: Files):
 POVersionComparator.is_version_sup_or_equal ('0.16.1.3', files.po_file_ver):
  
 row.last_section_name == 'object_tracks':
  row.var_name == 'inputs':
   .var_val = var_to_str (row.var_val).replace ('&"', '"').replace ('"type": 6,', '"type": 3,')
   .var_is_custom = True
 row.var_name == 'version':
  .var_val = '0.16.1.3'

 func _rollback_to_v0_18_0_2 (row: Row, files: Files):
 POVersionComparator.is_version_sup_or_equal ('0.18.0.2', files.po_file_ver):
  
 row.last_section_name == 'object':
  row.last_section_tags ['type'] == 'bone2d':
   row.var_name == 'object_position':
    .new_po_file.insert_variable ('bone_rest_position', row.var_val)
   row.var_name == 'object_rotation':
    .new_po_file.insert_variable ('bone_rest_rotation', row.var_val)
   row.var_name == 'object_skew':
    .new_po_file.insert_variable ('bone_rest_skew', row.var_val)
   row.var_name == 'object_scale':
    .new_po_file.insert_variable ('bone_rest_scale', row.var_val)
  row.last_section_tags ['type'] == 'bone3d':
   row.var_name == 'object_position_3d':
    .new_po_file.insert_variable ('bone_rest_position_3d', row.var_val)
   row.var_name == 'object_rotation_3d':
    .new_po_file.insert_variable ('bone_rest_rotation_3d', row.var_val)
   row.var_name == 'object_scale_3d':
    .new_po_file.insert_variable ('bone_rest_scale_3d', row.var_val)
 row.var_name == 'version':
  .var_val = '0.18'

 func _get_section_id (section) -> int:
 tmp: Array = section.split ('.', True)
 tmp.size () > 1:
  int (tmp [1])
 -1

 func _get_section_type (section) -> String:
 tmp: Array = section.split ('.', True)
 tmp [0]

 func _get_section_subid (section) -> int:
 tmp: Array = section.split ('.', True)
 tmp.size () > 2:
  int (tmp [2])
 -1