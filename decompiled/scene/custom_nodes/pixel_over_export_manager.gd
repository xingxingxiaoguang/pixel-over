class_name PixeloverExportManager extends PixelOverInputsManager

 updated_text (text)

 export_frame_ready (animation, frame_idx: int, direction: int)

 AnimFolderStructure {
 ,
 ,
 



 CameraChoice {
 ,
 ,
 


 db_export: = DbExport.new ()

 input_path: = InputPathData.new ('export_path', db_export)
 input_folder: = InputPathData.new ('export_folder', db_export)
 input_file_name: = InputTextData.new ('export_file_name', db_export)
 input_file_extension: = InputSelectData.new ('export_file_extension', db_export)

 input_file_separator: = InputTextData.new ('export_file_separator', db_export)
 input_file_name_order: = InputOrderData.new ('export_file_name_order', db_export)

 input_layer_separated: = InputBoolData.new ('export_layer_separated', db_export)
 input_layer_folder: = InputBoolData.new ('export_layer_folder', db_export)

 input_current_view: = InputBoolData.new ('export_current_view', db_export)
 input_views: = InputMultiBoolData.new ('export_views', db_export)
 input_current_background: = InputColorData.new ('export_current_background', db_export)
 input_no_effect_background: = InputColorData.new ('export_no_effect_background', db_export)
 input_preview_background: = InputColorData.new ('export_preview_background', db_export)
 input_normal_background: = InputColorData.new ('export_normal_background', db_export)
 input_depth_background: = InputColorData.new ('export_depth_background', db_export)

 input_area: = InputSelectData.new ('export_area', db_export)
 input_scale: = InputNumberData.new ('export_scale', db_export)
 input_export_size: = InputVec2Data.new ('export_size', db_export)
 input_export_autoresize: = InputBoolData.new ('export_anim_resize', db_export)
 input_use_cameras: = InputBoolData.new ('export_use_cameras', db_export)
 input_cameras_choose: = InputSelectData.new ('export_cameras_choose', db_export)
 input_cameras: = InputMultiObjectData.new ('export_cameras', db_export)
 input_cameras_combine: = InputBoolData.new ('export_cameras_combine', db_export)

 input_animation: = InputBoolData.new ('export_animation', db_export)
 input_animation_speed: = InputBoolData.new ('export_animation_speed', db_export)
 input_anim_combine: = InputBoolData.new ('export_anim_combine', db_export)
 input_anim_folder_structure: = InputSelectData.new ('export_anim_folder_structure', db_export)
 input_anim_choose: = InputSelectData.new ('export_anim_choose', db_export)
 input_anims: = InputMultiObjectData.new ('export_anims', db_export)

 input_export_3d_auto_rotate: = InputBoolData.new ('export_3d_auto_rotate', db_export)
 input_export_3d_axes: = InputMultiBoolData.new ('export_3d_axes', db_export)
 input_export_3d_dir: = InputNumberData.new ('export_3d_dir', db_export)
 input_export_3d_dir_combine: = InputBoolData.new ('export_3d_dir_combine', db_export)

 input_anim_spritesheet: = InputBoolData.new ('export_anim_spritesheet', db_export)
 input_spritesheet_margin: = InputVec2Data.new ('export_spritesheet_margin', db_export)
 input_spritesheet_padding: = InputVec2Data.new ('export_spritesheet_padding', db_export)
 input_anim_spritesheet_constraint: = InputSelectData.new ('export_anim_spritesheet_constraint', db_export)
 input_anim_spritesheet_size: = InputNumberData.new ('export_anim_spritesheet_size', db_export)
 input_anim_spritesheet_rows: = InputNumberData.new ('export_anim_spritesheet_rows', db_export)
 input_anim_spritesheet_json: = InputBoolData.new ('export_anim_spritesheet_json', db_export)

 input_export_reveal: = InputBoolData.new ('export_reveal', db_export)

 total_frames: = 1
 export_text: = ''

 export_progress_dialog: ExportProgressDialog
 thread = Thread.new ()


 _view_camera_result_before_export = None



 camera_pass = None
 camera_pass_cameras: Array = []

 TempImgCollection:
 temp_imgs: Array
 layer
 layer_idx: int
 view: Global.View
 view_idx: int
 combined_direction: = False
 direction: int
 combined_camera: = False
 camera
 animation
 combined_animation: = False
 palette: PackedColorArray
 is_same (t: TempImgCollection) -> bool:
  layer != t.layer:
   False
  view != t.view:
   False
  direction != t.direction and ! combined_direction:
   False
  camera != t.camera and ! combined_camera:
   False
  animation != t.animation and ! combined_animation:
   False
  True

 TempImg:
 temp_path: String = ''
 duration: float = 0.0
 rect: Rect2
 direction: int
 camera
 animation


 export_project () -> Error:


 valid: = False
 d in Global.get_dialogs ():
  d is ExportDialog:
   = True
  :
   .hide ()
 ! valid:
  ERR_INVALID_DATA
 ()
 to_delete: = []
 file_exist: = False
 k in get_all_folders () + get_all_folders (True):
  err: = DirAccess.make_dir_recursive_absolute (k)
  err == OK:
   .push_back (k)
 k in get_all_paths () + get_all_paths (True):
  FileAccess.file_exists (k):
   = True
  ! PixelOverFile.can_write_file (k):
   .display_error (ERR_FILE_CANT_WRITE)
   i in to_delete:
    .remove_absolute (i)
   ERR_FILE_CANT_WRITE
 file_exist:
  tmp = Global.create_confirmation_dialog ('files_exist_dialog')
  .confirmed.connect (_start_export_project)
  OK
 ()
 OK

 _start_export_project ():
 ! project_node:
  
 project_node.loading:
  
 ! project_node.main_canvas:
  
 thread.is_alive () or thread.is_started ():
  .wait_to_finish ()
  
 .emit ()
 = preload ('res://scene/editor/dialog/export_progress_dialog.tscn').instantiate ()
 .add_dialog (export_progress_dialog)
 ()


 get_spritesheet_cell_rect (columns_and_rows: Vector2, cell_size: Vector2, cell_idx: int) -> Rect2:
 rect: = Rect2 (input_spritesheet_margin.get_value (), cell_size)
 pos: = Vector2.ZERO
 .x = cell_idx % int (columns_and_rows.x)
 .y = int (cell_idx / int (columns_and_rows.x))
 .position += pos * (cell_size + input_spritesheet_padding.get_value ())
 rect

 get_spritesheet_size (columns_and_rows: Vector2, cell_size: Vector2) -> Vector2:
 ((cell_size + input_spritesheet_padding.get_value ()) * columns_and_rows + input_spritesheet_margin.get_value ()).round ()


 get_scaled_frame_size (area_size: Vector2) -> Vector2:
 scale = input_scale.get_value ()
 scale == 100:
  area_size
 scale_fixed: float = scale / 100
 region_size: = Vector2i (area_size)
 Vector2 (int (region_size.x * scale_fixed), int (region_size.y * scale_fixed))

 get_spritesheet_json_data (temp_collection: TempImgCollection, max_canvas_rect: Rect2) -> String:
 data: = {'frames': [],
  : {
   : Website.get_base_url (),
   : Global.pixelover_version,
   : get_final_unique_path (temp_collection.layer, temp_collection.view, temp_collection.direction, temp_collection.animation, -1, temp_collection.camera),
   : []
 }
 sp_col_row: Vector2 = get_spritesheet_columns_and_rows (temp_collection.temp_imgs.size ())
 cell_size: Vector2 = get_scaled_frame_size (max_canvas_rect.size)
 sp_size: Vector2 = get_spritesheet_size (sp_col_row, cell_size)

 ['meta'] ['size'] = var_to_dict (sp_size)
 temp_collection.layer != None:
  ['meta'] ['layer'] = temp_collection.layer.get_object_name ()
 temp_collection.view != Global.View.VIEW_MAX:
  ['meta'] ['view'] = input_views.get_name_from_meta (temp_collection.view)
 is_3d_rotate_enabled () and ! input_export_3d_dir_combine.get_value ():
  ['meta'] ['direction'] = temp_collection.direction
 is_instance_valid (temp_collection.camera):
  ['meta'] ['camera'] = temp_collection.camera.get_object_name ()
 start_pos: = 0
 idx in temp_collection.temp_imgs.size ():
  temp_img: TempImg = temp_collection.temp_imgs [idx]
  temp_img.animation:
   next_idx: = idx + 1
   next_animation
   next_idx < temp_collection.temp_imgs.size ():
    = temp_collection.temp_imgs [next_idx].animation
   next_animation == None or next_animation != temp_img.animation:
    ['meta'] ['frameAnimations'].push_back (animation_to_dict (temp_img.animation, start_pos, idx))
    = next_idx

  rect: = get_spritesheet_cell_rect (sp_col_row, cell_size, idx)
  img_data: = {
   : var_to_dict (rect),
   : temp_img.duration
  
  input_export_3d_dir_combine.get_value ():
   ['direction'] = temp_img.direction
  temp_collection.combined_camera and is_instance_valid (temp_img.camera):
   ['camera'] = temp_img.camera.get_object_name ()
  ['frames'].push_back (img_data)
 JSON.stringify (data, '\t')

 var_to_dict (v):
 v is Vector2:
  {'w': v.x, 'h': v.y}
 v is Rect2:
  {'x': v.position.x, 'y': v.position.y, 'w': v.size.x, 'h': v.size.y}

 animation_to_dict (animation: PixelOverAnimation, from: int, to: int):
 {'name': animation.input_animation_name.value, 'fps': animation.input_fps.get_value (), 'speed_scale': animation.input_speed_scale.get_value (), 'from': from, 'to': to}

 get_spritesheet_columns_and_rows (frames: int) -> Vector2:
 v: = 0
 invert: = False
 input_anim_spritesheet_constraint.get_value ():
  :
   = ceil (sqrt (frames))
  :
   = input_anim_spritesheet_size.get_value ()
  :
   = input_anim_spritesheet_rows.get_value ()
   = True
 = int (min (v, frames))
 v2: = int (ceil (float (frames) / v))
 Vector2 (v, v2) if ! invert else Vector2 (v2, v)

 has_anims () -> bool:
 ! project_node:
  False
 ! project_node.get_all_animations ().is_empty ()

 has_3d () -> bool:
 k in project_node.get_all_po_layers_recursive ():
  k is PixelOverShader3DLayerManager:
   True
 False

 is_spritesheet () -> bool:
 input_anim_spritesheet.value and Global.is_image (input_path.get_value ())

 is_anim_enabled () -> bool:
 has_anims () and input_animation.value

 is_3d_rotate_enabled () -> bool:
 has_3d () and input_export_3d_auto_rotate.value and input_export_3d_dir.value > 1 and ! get_export_3d_axes ().is_empty ()


 get_export_3d_axes () -> Array:
 input_export_3d_axes.get_metas_checked ()


 get_total_dirs () -> int:
 ! is_3d_rotate_enabled ():
  1
 dirs: int = input_export_3d_dir.value
 total: = 1
 k in get_export_3d_axes ().size ():
  *= dirs
 total


 get_direction_steps (d: int) -> Array:
 axes: Array = get_export_3d_axes ()
 dirs: int = input_export_3d_dir.value
 steps: = []
 .resize (axes.size ())
 i in range (axes.size () - 1, -1, -1):
  [i] = d % dirs
  /= dirs
 steps

 get_direction_rotation (d: int) -> Vector3:
 rot: = Vector3.ZERO
 d < 0:
  rot
 axes: Array = get_export_3d_axes ()
 dirs: int = input_export_3d_dir.value
 steps: Array = get_direction_steps (d)
 i in axes.size ():
  angle: float = steps [i] * 360.0 / dirs
  axes [i]:
   :
    .x = angle
   :
    .y = angle
   :
    .z = angle
 rot

 get_direction_name (d: int) -> String:
 axes: Array = get_export_3d_axes ()
 dirs: int = input_export_3d_dir.value
 pad: int = str (dirs).length ()
 axes.size () <= 1:
  'dir' + str (d + 1).pad_zeros (pad)
 steps: Array = get_direction_steps (d)
 res: = 'dir'
 i in axes.size ():
  += str (axes [i]) + str (steps [i] + 1).pad_zeros (pad)
 res


 get_all_cameras () -> Array:
 res: = []
 ! project_node or ! project_node.main_canvas:
  res
 k in project_node.main_canvas.get_po_children_recursive ():
  (k is PixelOverCamera3DManager or k is PixelOverCamera2DManager) and ! k.is_deleted ():
   .push_back (k)
 res


 is_each_camera_enabled () -> bool:
 input_use_cameras.get_value () and input_cameras_choose.get_value () != CameraChoice.CURRENT

 is_cameras_combined () -> bool:
 is_each_camera_enabled () and input_cameras_combine.get_value ()


 get_cameras () -> Array:
 ! is_each_camera_enabled ():
  [None]
 res: = []
 k in get_all_cameras ():
  input_cameras_choose.get_value () == CameraChoice.ALL or input_cameras.is_directly_picked (k):
   .push_back (k)
 res


 get_camera_name (camera) -> String:
 ! is_instance_valid (camera):
  ''
 sep: String = input_file_separator.get_value ()
 regex: = input_path.get_invalid_characters_regex ()
 camera_name: String = regex.sub (camera.get_object_name (), sep, True)
 cameras: Array = get_cameras ()
 number: = 0
 shared: = False
 k in cameras:
  k == camera:
   
  regex.sub (k.get_object_name (), sep, True) == camera_name:
   = True
   cameras.find (k) < cameras.find (camera):
    += 1
 shared:
  += sep + str (number + 1)
 camera_name



 _set_camera_pass (camera, cameras: Array = []):
 = camera
 = cameras if camera != None else []
 project_node:
  .update_layer_cameras ()

 get_animation_fixed_fps (animation: PixelOverAnimation) -> float:
 ! animation:
  0.0
 frame_duration: float = animation.get_fps ()
 input_animation_speed.get_value ():
  /= animation.input_speed_scale.get_value ()
 frame_duration

 get_anims () -> Array:
 ! is_anim_enabled ():
  [None]
 input_anim_choose.get_value () == 1:
  project_node.get_all_animations ()
 input_anim_choose.get_value () == 0:
  curr_anim = project_node.current_animation
  curr_anim == None:
   []
  [curr_anim]
 res: = []
 k in project_node.get_all_animations ():
  input_anims.is_object_picked (k):
   .push_back (k)
 res

 get_views () -> Array:
 input_current_view.value and project_node and project_node.get_node_or_null ('po_project_settings_manager'):
  [project_node.get_node_or_null ('po_project_settings_manager').input_view_select.get_selected_item ().get ('value', Global.View.PREVIEW)]
 input_views.get_metas_checked ()

 get_layers () -> Array:
 input_layer_separated.value:
  project_node.get_all_po_layers ()
 [None]

 get_all_folders (is_temp: = False) -> Array:
 res: = []
 k in get_all_paths (is_temp):
  folder: String = k.get_base_dir ()
  ! folder in res:
   .push_back (folder)
 res

 get_all_paths (is_temp: = False) -> Array:
 path: String = input_path.get_value ()

 Global.is_aseprite_file (path):
  [path]

 views: Array = get_views ()
 export_layers = get_layers ()
 dirs: int = get_total_dirs ()
 cameras: Array = get_cameras ()
 paths: = []

 is_anim_enabled ():
  combined_index: = 0
  animation in get_anims ():
   animation:
    view: int in views:
     layer in export_layers:
      d in dirs:
       camera in cameras:
        curr_animation = animation if ! input_anim_combine.get_value () else None
        input_anim_spritesheet.value or Global.is_aimage (path):
         .push_back (_get_unique_path (is_temp, layer, view, d, curr_animation, -1, camera))
        :
         all_pos = project_node.animation_hud.get_animation_all_positions (animation)
         i in all_pos.size ():
          .push_back (_get_unique_path (is_temp, layer, view, d, curr_animation, i if curr_animation else combined_index, camera))
          += 1
 :
  d in dirs:
   camera in cameras:
    view: int in views:
     layer in export_layers:
      .push_back (_get_unique_path (is_temp, layer, view, d, None, -1, camera))
 paths

 _get_temp_folder ():
 ! project_node:
  Global.export_path
 Global.export_path.path_join (str (project_node.get_instance_id ()))

 reset_temp_folder ():
 .delete_dir_rec (_get_temp_folder ())
 .make_dir_recursive_absolute (_get_temp_folder ())

 get_temp_unique_path (layer = None, view: = Global.View.VIEW_MAX, dir: int = 1, animation = None, pos: int = -1, camera = None):
 _get_unique_path (True, layer, view, dir, animation, pos, camera)

 get_final_unique_path (layer = None, view: = Global.View.VIEW_MAX, dir: int = 1, animation = None, pos: int = -1, camera = None):
 _get_unique_path (False, layer, view, dir, animation, pos, camera)

 _get_unique_path (is_temp: = False, layer = None, view: = Global.View.VIEW_MAX, dir: int = 1, animation = None, pos: int = -1, camera = None):
 path: String = input_path.get_value ()
 ! is_temp and Global.is_aseprite_file (path):
  path
 folder = path.get_base_dir ()
 is_temp:
  = _get_temp_folder ()
 anim_name: = ''
 sep: String = input_file_separator.get_value ()
 is_anim_enabled ():
  animation:

   = input_path.get_invalid_characters_regex ().sub (animation.input_animation_name.value, sep, True)

 get_anim_folder_structure () != AnimFolderStructure.FLAT and anim_name != '':
  invalid_characters_regex: = input_path.get_invalid_characters_regex ()
  folder_name in animation.get_animation_folder_names ():
   = folder.path_join (invalid_characters_regex.sub (folder_name, sep, True))
  get_anim_folder_structure () == AnimFolderStructure.PER_ANIMATION:
   = folder.path_join (anim_name)
 input_layer_folder.value and layer != None:
  = folder.path_join (input_path.get_invalid_characters_regex ().sub (layer.get_object_name (), sep, True))
 extension: String = path.get_extension ().to_lower () if ! is_temp else 'png'
 dirs: int = get_total_dirs ()
 combined_in_file: bool = is_spritesheet () or Global.is_aimage (path)
 input_export_3d_dir_combine.get_value () and combined_in_file:
  = 1
 parts: Dictionary = {
  : path.get_basename ().get_file (),
  : '',
  : '',
  : anim_name,
  : '',
  : '',
  : '',
 
 layer != None:
  ['layer'] = input_path.get_invalid_characters_regex ().sub (layer.get_object_name (), sep, True)
 view != Global.View.VIEW_MAX and ! input_current_view.get_value ():
  ['view'] = input_views.get_name_from_meta (view)
 ! (is_cameras_combined () and combined_in_file):
  ['camera'] = get_camera_name (camera)
 dirs > 1 and dir != -1:
  ['direction'] = get_direction_name (dir)

 pos >= 0 and (is_anim_enabled () or is_temp):
  size = 0
  animation:
   = project_node.animation_hud.get_animation_all_positions (animation).size ()
  ['frame'] = str (pos + 1).pad_zeros (str (size).length ())
 order = input_file_name_order.get_value ()
 ! order is Array or order.is_empty ():
  = input_file_name_order.get_item_ids ()
 name_parts: PackedStringArray = []
 k in order:
  parts.get (k, '') != '':
   .push_back (parts [k])
 final_path: String = folder.path_join (sep.join (name_parts))
 += '.' + extension
 final_path

 get_layers_viewport_palette (layers: Array, view: Global.View) -> PackedColorArray:
 view != Global.View.PREVIEW:
  []
 palette: Array = []
 l in layers:
  c in l.get_viewport_palette (view):
   ! palette.has (c):
    .push_back (c)
    palette.size () > 256:
     []
 palette


 get_layers_viewport_data (layers: Array, view: Global.View, with_opacity: = False):
 img: Image
 with_opacity and project_node and project_node.main_canvas:
  has_blending_mode: = False
  l in layers:
   l.input_blending_mode.get_value () != 0:
    = True
    
  has_blending_mode:
   old_view = project_node.po_project_settings_manager.input_view_select.get_value ()
   old_view != view:
    .po_project_settings_manager.input_view_select.set_value (view)
    _wait_next_refresh ()
   = project_node.main_canvas.get_viewport_data ()
   img
 l in layers:
  img is Image:
   .blend_rect (l.get_viewport_data (view, with_opacity), Rect2 (Vector2.ZERO, img.get_size ()), Vector2.ZERO)
  :
   = l.get_viewport_data (view, with_opacity)
 img

 _finalise_img (img: Image, area: Rect2, view: = Global.View.VIEW_MAX):
 .convert (Image.FORMAT_RGBA8)
 path: String = input_path.get_value ()
 = img.get_region (area)
 input_bg: = input_current_background
 ! input_current_view.get_value ():
  view:
   .View.NO_EFFECTS:
    = input_no_effect_background
   .View.PREVIEW:
    = input_preview_background
   .View.NORMAL_BUFFER:
    = input_normal_background
   .View.DEPTH_BUFFER:
    = input_depth_background
 input_bg.value is Color and input_bg.value.a != 0:
  i: = Image.create_empty (img.get_width (), img.get_height (), False, Image.FORMAT_RGBA8)
  .fill (input_bg.value)
  .blend_rect (img, Rect2 (Vector2.ZERO, img.get_size ()), Vector2.ZERO)
  .data = i.data
 scaled_size: = Vector2i (get_scaled_frame_size (Vector2 (img.get_size ())))
 scaled_size != img.get_size ():
  .resize (scaled_size.x, scaled_size.y, Image.INTERPOLATE_NEAREST)
 img

 update_export_path (project_save_path: String, resource_path: String, project_name: String):
 input_path.get_value () == None or input_path.get_value () == '':
  folder = PixelOverFile._get_app_folder ()
  file_name = project_name
  PixelOverFile.is_path_accessible (project_save_path):
   = project_save_path.get_base_dir ()
   = project_save_path.get_basename ().get_file ()
  PixelOverFile.is_path_accessible (resource_path):
   = resource_path.get_base_dir ()
   = resource_path.get_basename ().get_file ()
  Settings.export_output_folder_mode.get_value () == 1:
   custom_folder: String = str (Settings.export_output_folder.get_value ())
   custom_folder != '' and DirAccess.dir_exists_absolute (custom_folder):
    = custom_folder
  .set_default_value (folder)
  .set_default_value (file_name + input_file_separator.get_value () + 'export')
 :
  .set_value (input_path.get_value ().get_base_dir ())
  .set_value (input_path.get_value ().get_basename ().get_file ())
  .set_value (input_path.get_value ().get_extension ())
  .set_default (input_path.default_value.get_base_dir ())
  .set_default (input_path.default_value.get_basename ().get_file ())
  .set_default (input_path.default_value.get_extension ())
 ()
 ()

 update_inputs ():
 path: String = input_path.get_value ()
 k in collapses:
  k.display_name == 'Animation':
   .visible = has_anims ()
  k.display_name == '3D Rotation':
   .visible = has_3d ()
  k.display_name == 'Layers':
   .visible = ! Global.is_aseprite_file (path)
 .metadata_updated.emit ()
 ()


 set_export_path (_value):
 ()

 set_export_folder (value):
 .toggle_alert = ! input_path.is_path_valid (value.path_join ('tmp'))
 ()

 set_export_file_name (value):
 .toggle_alert = ! value.is_valid_filename ()
 ()

 set_export_file_extension (_value):
 ()

 set_export_file_separator (value):
 .toggle_alert = ! value.is_valid_filename ()










 _update_base_path ():
 path: = _get_new_base_path ()
 path != '':
  .set_value (path)

 _get_new_base_path (input = None, new_value = None) -> String:
 folder_value = input_folder.get_value ()
 file_name_value = input_file_name.get_value ()
 extension_value = input_file_extension.get_value ()
 input:
  :
   = new_value
  :
   = new_value
  :
   = new_value
 folder_value == '':
  ''
 file_name_value == '':
  ''
 folder_value.path_join (file_name_value + '.' + extension_value)

 set_export_animation (value):
 .visible = value
 .visible = value
 .visible = value and ! input_anim_combine.get_value ()
 .visible = value
 .visible = value and input_anim_choose.get_value () == 2

 set_export_anim_choose (value):
 .visible = input_animation.value and value == 2

 set_export_anim_combine (value):
 .visible = ! value and input_animation.value

 get_anim_folder_structure () -> int:
 value = input_anim_folder_structure.get_value ()
 ! value is int:
  AnimFolderStructure.FLAT
 value

 get_area_rect (img: Image = None) -> Rect2:
 rect: Rect2 = Rect2 (0, 0, 1, 1)
 ! project_node:
  rect
 canvas = project_node.main_canvas
 ! canvas:
  rect
 input_area.get_value ():
  :
   canvas.input_canvas_fit_childs.get_value ():
    .position = canvas.get_global_position ()
    ! img:
     = canvas.get_viewport_data ()
    img:
     = rect.merge (img.get_used_rect ())
   :
    = canvas.get_export_area_rect ()
  :
   tmp = project_node.get_po_node_selected_or_group ()
   tmp:
    = tmp.get_global_rect ()
    tmp != canvas and ! tmp.is_in_group ('pixel_over_node3d_manager') and ! tmp.is_in_group ('pixel_over_multi_3d_select_manager'):

     view = tmp.get_camera_view ()
     view != None:
      = _get_rect_through_view (tmp, rect, view)
     :
      .position += canvas.get_global_position ()

  :
   = Rect2 (Vector2.ZERO, project_node.get_canvas_max_size ())
 rect.size.x < 1:
  .size.x = 1
 rect.size.y < 1:
  .size.y = 1
 rect



 func _get_rect_through_view (po_m: PixelOverNodeManager, rect: Rect2, view: Transform2D) -> Rect2:
 corners: Array = []
 is_instance_valid (po_m.po_node) and po_m.po_node.has_method ('get_edges'):
  = Array (po_m.po_node.get_edges ())
 corners.is_empty ():
  = [rect.position, Vector2 (rect.end.x, rect.position.y), rect.end, Vector2 (rect.position.x, rect.end.y)]
 res: = Rect2 (view * corners [0], Vector2.ZERO)
 corner in corners:
  = res.expand (view * corner)
 NOISE: = Vector2 (0.001, 0.001)
 start: = (res.position + NOISE).floor ()
 Rect2 (start, (res.end - NOISE).ceil () - start)

 set_export_area (_value):
 ()

 set_export_scale (_value):
 ()


 _update_final_size ():
 ! project_node:
  
 scale: float = input_scale.get_value ()
 size: Vector2 = get_area_rect ().size
 .set_value (size * scale / 100)

 set_export_layer_separated (value):
 .visible = value

 set_export_3d_auto_rotate (value):
 .visible = value
 .visible = value
 .visible = value

 set_export_use_cameras (_value):
 ()

 set_export_cameras_choose (_value):
 ()

 _update_cameras_visibility ():
 ! input_cameras_choose or ! input_cameras or ! input_cameras_combine:
  
 use_cameras: bool = input_use_cameras.get_value ()
 .visible = use_cameras
 .visible = use_cameras and input_cameras_choose.get_value () == CameraChoice.PICK
 .visible = is_each_camera_enabled ()

 set_export_current_view (value):
 input_views:
  .visible = ! value
  .visible = value
  ()

 set_export_views (_v = {}):
 .visible = False
 .visible = False
 .visible = False
 .visible = False
 input_views.visible:
  k in input_views.get_names_checked ():
   k.to_lower ():
    :
     .visible = True
    :
     .visible = True
    :
     .visible = True
    :
     .visible = True

 set_export_anim_spritesheet (value):
 .visible = value and input_anim_spritesheet.visible
 .visible = input_anim_spritesheet_json.visible
 .visible = input_anim_spritesheet_json.visible
 .visible = input_anim_spritesheet_json.visible
 .resync ()

 set_export_anim_spritesheet_constraint (value):
 v = input_anim_spritesheet.visible and input_anim_spritesheet.get_value ()
 .visible = v and value == 1
 .visible = v and value == 2

 _exit_tree ():
 thread.is_alive () or thread.is_started ():
  .wait_to_finish ()

 _init ():
 ()
 = None

 _get_anim_pick_candidates () -> Array:
 ! project_node or ! project_node.main_animation_folder:
  []
 project_node.main_animation_folder.get_po_children ()

 init_inputs ():
 .init_inputs ()
 .candidates_provider = Callable (self, '_get_anim_pick_candidates')
 .candidates_provider = Callable (self, 'get_all_cameras')
 k in [input_anim_spritesheet, input_anim_combine, input_anim_spritesheet_json, input_export_3d_auto_rotate, input_export_3d_axes, input_export_3d_dir, input_export_3d_dir_combine, input_animation, input_anim_folder_structure, input_anim_choose, input_anims, input_current_view, input_views, input_layer_separated, input_layer_folder, input_animation_speed, input_file_name_order, input_use_cameras, input_cameras_choose, input_cameras, input_cameras_combine]:
  .connect ('value_changed', Callable (self, '_on_export_input_changed'))
 = False

 _on_export_input_changed (_value):
 ()

 _update_files ():
 path: String = input_path.get_value ()
 f_number: = 1
 mul: = 1
 nb_view: = 0
 layers: = get_layers ().size ()
 txt: String
 anims: = 0
 enable_3d_rotate: bool = is_3d_rotate_enabled ()
 enable_anim: bool = is_anim_enabled ()
 each_camera: bool = is_each_camera_enabled ()
 cams: int = get_cameras ().size ()
 has_speed_anim: bool = False
 enable_anim:
  .input_rest_pose_mode_data.request_set_value (1)
 enable_3d_rotate:
  = get_total_dirs ()
 ! input_current_view.value:
  k in input_views.get_names_checked ():
   += 1
 enable_anim:
  tot: = []
  = get_anims ().size ()
  k in get_anims ():
   get_animation_fixed_fps (k) < 0.02:
    = True
   += project_node.animation_hud.get_animation_all_positions (k)
  *= tot.size ()
 = 1
 = tr ('export_will_create') + ' '
 Global.is_aseprite_file (path):
  += str (f_number) + ' ' + tr ('frame_in') + ' ' + tr ('aseprite_file')
 :
  Global.is_aimage (path) and enable_anim:
   += str (f_number) + ' ' + tr ('frame_in') + ' '
   input_anim_combine.get_value ():
    += tr ('combined_animated_image')
   :
    += str (anims) + ' ' + tr ('different_animated_image')
  is_spritesheet () and f_number > 1:
   += str (f_number) + ' ' + tr ('frame_in') + ' '
   input_anim_combine.get_value ():
    += tr ('combined_sprite_sheet')
   :
    += str (anims) + ' ' + tr ('different_sprite_sheet')
   input_anim_spritesheet_json.get_value ():
    += ' ' + tr ('plus_sprite_sheet_data')
  :
   += str (f_number) + ' ' + tr ('image(s)')
  nb_view > 1:
   += ' ' + tr ('by_views') % str (nb_view)
  input_layer_separated.value:
   += ' ' + tr ('by_layers') % str (layers)
  enable_3d_rotate:
   += ' ' + tr ('by_directions') % str (mul)
  each_camera:
   += ' ' + tr ('by_cameras') % str (cams)
 *= int (f_number * max (1, nb_view) * mul * cams)
 enable_anim and get_anim_folder_structure () != AnimFolderStructure.FLAT and ! Global.is_aseprite_file (path) and ! input_anim_combine.get_value ():
  += ' ' + tr ('separated_different_folder') % str (anims)
 :
  += ' ' + tr ('in_specific_folder')
 .toggle_alert = False
 input_file_extension.get_value () == 'gif' and enable_anim and has_speed_anim:
  .toggle_alert = True
  .alert_tooltip = 'gif_speed_warning'
 = txt
 .visible = True

 frames_per_file: int = f_number
 enable_3d_rotate and input_export_3d_dir_combine.get_value ():
  *= mul
 is_cameras_combined ():
  *= cams
 .visible = Global.is_image (path) and frames_per_file > 1
 (input_anim_spritesheet.value)
 ()
 .emit (txt)




 _wait_next_refresh ():
 RenderingServer.frame_post_draw
 count: = 0
 project_node and project_node.main_canvas and ! project_node.main_canvas.is_canvas_refreshed () and count < 1000:
  is_instance_valid (export_progress_dialog):
   export_progress_dialog.canceled:
    
  :
   
  RenderingServer.frame_post_draw
  += 1
 count >= 1000:
  ('Issue when computing next frame')

 _updated_export (progress, err, text: = ''):
 err != OK and err != ERR_ALREADY_EXISTS:
  False
 is_instance_valid (export_progress_dialog):
  export_progress_dialog.canceled:
   False
  tot: = max (1, total_frames)
  .update_progress (floor (progress / tot * 100), text)
  True
 False

 _finalize_export (err):
 err != OK:
  ('export err : ', err)
 thread.is_alive () or thread.is_started ():
  .wait_to_finish ()

 ! project_node:
  = None
  = None
  = []
  .emit (err)
  

 camera_pass != None:
  (None)

 layers: Array = project_node.get_all_po_layers_ordered ()
 layers_3d: = []
 k in layers:
  k is PixelOverShader3DLayerManager:
   .push_back (k)
 rot_3d: bool = is_3d_rotate_enabled ()
 rot_3d:
  l in layers_3d:
   .auto_rotate_value = Vector3.ZERO
   .input_camera_rotation_3d.resync ()
 ()
 is_instance_valid (export_progress_dialog):
  .delete ()
  = None
 .emit (err)



 _switch_view_for_export () -> bool:
 input_view: InputBoolData = project_node.po_project_settings_manager.input_view_camera_result
 use_cameras: bool = input_use_cameras.get_value ()
 input_view.get_value () == use_cameras:
  False
 = input_view.get_value ()
 .set_value (use_cameras)
 True


 _restore_view_after_export ():
 _view_camera_result_before_export == None:
  
 value: bool = _view_camera_result_before_export
 = None
 project_node and project_node.po_project_settings_manager:
  .po_project_settings_manager.input_view_camera_result.set_value (value)

 _thread_export_project ():
 ! project_node or ! project_node.main_canvas:
  ('_finalize_export', ERR_BUG)
  

 _switch_view_for_export ():
  _wait_next_refresh ()
 canvas = project_node.main_canvas
 path: String = input_path.get_value ()
 extension: = path.get_extension ().to_lower ()
 err: = OK
 ase_ex: AsepriteExporter = AsepriteExporter.new ()
 max_canvas_rect: Rect2 = get_area_rect ()
 auto_crop: bool = canvas.input_canvas_fit_childs.get_value () and input_area.get_value () == 0
 align_size: bool = Global.is_aimage (path) or input_export_autoresize.value or input_anim_spritesheet.value or Global.is_aseprite_file (path)
 layers: Array = project_node.get_all_po_layers_ordered ()
 flat_layers: Array = project_node.get_all_flat_po_layers_ordered ()

 animation_enabled: bool = is_anim_enabled ()
 animation_enabled:
  .input_rest_pose_mode_data.request_set_value (1)
 layers_3d: = []
 k in layers:
  k is PixelOverShader3DLayerManager:
   .push_back (k)
 rot_3d: bool = is_3d_rotate_enabled ()
 dirs: int = get_total_dirs ()
 views: Array = get_views ()
 each_camera: bool = is_each_camera_enabled ()
 cameras: Array = get_cameras ()

 anims: Array = get_anims ()

 separate_layers: bool = input_layer_separated.value or Global.is_aseprite_file (path)
 export_layers: Array = flat_layers if separate_layers else [None]
 is_spritesheet: bool = is_spritesheet ()
 is_anims_combined: bool = input_anim_combine.get_value () or Global.is_aseprite_file (path)
 is_directions_combined: bool = input_export_3d_dir_combine.get_value () or Global.is_aseprite_file (path)
 is_cameras_combined: bool = is_cameras_combined () or Global.is_aseprite_file (path)
 final_path: = ''

 progress: = 0.0

 temp_collections: = []
 cumulated_frames: = 0



 animation in anims:
  all_pos = [0]
  animation is PixelOverAnimation:
   .input_object_visible.set_value (True)
   .animation_hud.play (False)
   = project_node.animation_hud.get_animation_all_positions (animation)
  d in dirs:
   rot_3d:
    l in layers_3d:
     .auto_rotate_value = get_direction_rotation (d)
     .input_camera_rotation_3d.resync ()
   c in cameras.size ():
    camera = cameras [c]
    each_camera:
     (camera, cameras)

    i in all_pos.size ():
     animation is PixelOverAnimation:
      .animation_hud.set_animation_position (all_pos [i])
     text = ''
     frame_idx = i + all_pos.size () * (d * cameras.size () + c)
     total_frame = all_pos.size () * dirs * cameras.size ()
     animation:
      += tr ('animation_name_dialog') % [animation.input_animation_name.get_value ()] + ' : ' + tr ('frames_computed') % [frame_idx, total_frame]
     :
      += tr ('frames_computed') % [frame_idx, total_frame]
     (progress, err, text)
     _wait_next_refresh ()
     .emit (animation, i, d)
     view_idx: int in views.size ():
      view: Global.View = views [view_idx]
      layer_idx in export_layers.size ():
       layer = export_layers [layer_idx]
       palette: PackedColorArray
       += 1

       img: Image
       separate_layers:
        = layer.get_viewport_data (view, True)
        = layer.get_viewport_palette (view)
       :
        = await get_layers_viewport_data (flat_layers, view, True)
        = get_layers_viewport_palette (flat_layers, view)

       rect: Rect2 = max_canvas_rect

       auto_crop:
        = img.get_used_rect ()
        = max_canvas_rect.merge (rect)

       collection_animation = animation if ! is_anims_combined else None
       collection_direction = d if ! is_directions_combined else -1
       collection_camera = camera if ! is_cameras_combined else None

       temp_collection: TempImgCollection = TempImgCollection.new ()
       .layer = layer
       .view = view
       .combined_direction = is_directions_combined
       .direction = collection_direction
       .combined_camera = is_cameras_combined
       .camera = collection_camera
       .animation = collection_animation
       .combined_animation = is_anims_combined
       .view_idx = view_idx
       .layer_idx = layer_idx
       .palette = palette
       exist: bool = False
       t in temp_collections:
        t.is_same (temp_collection):
         = t
         = True
         
       ! exist:
        .push_back (temp_collection)

       export_index = temp_collection.temp_imgs.size ()
       = get_temp_unique_path (layer, view, d, collection_animation, export_index, collection_camera)

       temp_image: TempImg = TempImg.new ()
       .temp_path = final_path
       .duration = get_animation_fixed_fps (animation)
       .rect = rect
       .direction = d
       .camera = camera
       .animation = animation

       = img.save_png (final_path)
       ! _updated_export (progress, err):
        ('_finalize_export', err)
        
       :
        .temp_imgs.push_back (temp_image)
 (progress, err, 'Saving file(s)...')
 _wait_next_refresh ()


 Global.is_aseprite_file (path):


  animation in (anims if animation_enabled else [None]):
   frames: int = 1
   animation:
    = int (max (1, project_node.animation_hud.get_animation_all_positions (animation).size ()))
    .add_tag (animation.input_animation_name.value, cumulated_frames, cumulated_frames + frames * dirs * cameras.size () - 1)
   d in dirs:
    camera in cameras:
     tag_parts: PackedStringArray = []
     is_instance_valid (camera):
      .push_back (camera.get_object_name ())
     rot_3d:
      .push_back (str (d + 1).pad_zeros (str (dirs).length ()))
     ! tag_parts.is_empty ():
      .add_tag (' '.join (tag_parts), cumulated_frames, cumulated_frames + frames - 1)
     += frames
  scale = input_scale.get_value ()
  scale_fixed: float = 1
  scale != 100:
   = scale / 100
  .set_canvas_size_px (max_canvas_rect.size.x * scale_fixed, max_canvas_rect.size.y * scale_fixed)
  idx: int in views.size ():
   view: Global.View = views [idx]
   views.size () > 1:
    .add_layer (input_views.get_name_from_meta (view), 2 + (1 if idx == 0 else 32), 255, 1, 0)
   layer in layers:
    flag: = 2 + (1 if layer.is_visible () else 0)
    .add_layer (layer.get_object_name (), flag, layer.input_object_opacity.get_value () / 100.0 * 255, 0, 1 if views.size () > 1 else 0)


 Global.is_aseprite_file (path):

  idx: int in cumulated_frames:
   temp_collection: TempImgCollection in temp_collections:
    += 1
    idx > temp_collection.temp_imgs.size () - 1:
     = ERR_BUG
     ('_finalize_export', err)
     
    temp_image: TempImg = temp_collection.temp_imgs [idx]
    img: Image = Image.new ()
    = img.load (temp_image.temp_path)
    ! _updated_export (progress, err):
     ('_finalize_export', err)
     
    rect = temp_image.rect if ! align_size else max_canvas_rect
    = _finalise_img (img, rect, temp_collection.view)
    .frame_duration_ms = temp_image.duration * 1000
    views.size () > 1 and temp_collection.layer_idx == 0:
     .add_cel (None)
    .add_cel (img)
   .next_frame ()

  = get_final_unique_path ()
  = ase_ex.create_file (final_path)
 :

  temp_collection: TempImgCollection in temp_collections:
   _wait_next_refresh ()
   img_frames: = ImageFrames.new ()

   spritesheet_img: Image
   sp_col_row: Vector2

   cell_size: Vector2 = get_scaled_frame_size (max_canvas_rect.size)
   is_spritesheet:
    = get_spritesheet_columns_and_rows (temp_collection.temp_imgs.size ())
    size: Vector2 = get_spritesheet_size (sp_col_row, cell_size)
    = Image.create_empty (size.x, size.y, False, Image.FORMAT_RGBA8)
   idx in temp_collection.temp_imgs.size ():

    temp_image: TempImg = temp_collection.temp_imgs [idx]
    img: Image = Image.new ()
    = img.load (temp_image.temp_path)
    ! _updated_export (progress, err):
     ('_finalize_export', err)
     
    rect = temp_image.rect if ! align_size else max_canvas_rect
    = _finalise_img (img, rect, temp_collection.view)

    = get_final_unique_path (temp_collection.layer, temp_collection.view, temp_image.direction, temp_collection.animation, idx, temp_image.camera)

    ! is_spritesheet and Global.is_image (path):
     = img.save_png (final_path)

    Global.is_aimage (path):
     .add_frame (img, temp_image.duration)

    is_spritesheet:
     .blit_rect (img, Rect2 (Vector2.ZERO, img.get_size ()), get_spritesheet_cell_rect (sp_col_row, cell_size, idx).position)
    :
     = ERR_BUG
    ! _updated_export (progress, err):
     ('_finalize_export', err)
     

   is_spritesheet or Global.is_aimage (path):
    = get_final_unique_path (temp_collection.layer, temp_collection.view, temp_collection.direction, temp_collection.animation, -1, temp_collection.camera)
    Global.is_aimage (path):
     = img_frames.save_gif (final_path, temp_collection.palette)
    is_spritesheet:
     = spritesheet_img.save_png (final_path)
     err == OK and input_anim_spritesheet_json.get_value ():
      json: String = get_spritesheet_json_data (temp_collection, max_canvas_rect)
      json_final_path = final_path.get_basename () + '.json'
      file: = FileAccess.open (json_final_path, FileAccess.WRITE)
      file.get_open_error () == OK:
       .store_string (json)
       .close ()
    ! _updated_export (progress, err):
     ('_finalize_export', err)
     


 _updated_export (progress, err):
  input_export_reveal.value:
   new_path = path.get_base_dir ()
   .shell_open (new_path)
 ('_finalize_export', err)