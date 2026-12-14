extends Node








 failures: = 0

 CANVAS: = Vector2 (128, 96)
 ROT: = Vector3 (-30, 45, 0)

 check (label: String, got, expected):
 str (got) == str (expected):
  ('TESTPASS: ' + label + ' -> ' + str (got))
 :
  += 1
  ('TESTFAIL: ' + label + " -> got '" + str (got) + "' expected '" + str (expected) + "'")

 wait (frames: int):
 i in frames:
  get_tree ().process_frame

 new_project () -> SpritesheetEditor:
 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 wait (2)
 project

 square_image (color: Color, size: = Vector2i (4, 4)) -> Image:
 img: = Image.create_empty (size.x, size.y, False, Image.FORMAT_RGBA8)
 .fill (color)
 img

 new_camera_3d (project: SpritesheetEditor, parent, cam_name: String, offset: Vector3):
 cam = project.create_po_object ('camera3d', False, {'parent': parent})
 wait (3)
 .input_object_name.request_set_value (cam_name)
 .input_camera3d_projection.request_set_value (Camera3D.PROJECTION_PERSPECTIVE)
 .input_camera3d_fov.request_set_value (50.0)
 .input_camera_pixel_snap.request_set_value (False)
 .input_object_position_3d.request_set_value (cam.input_object_position_3d.get_value () + offset)
 wait (3)
 cam



 setup_scene (project: SpritesheetEditor) -> Dictionary:

 l3 = project.create_po_object ('shader3dlayer', False)
 wait (3)
 canvas = project.main_canvas
 .input_canvas_fit_childs.request_set_value (False)
 .input_canvas_max_size.request_set_value (CANVAS)
 wait (1)
 .input_area_position.request_set_value (Vector2.ZERO)
 .input_area_size.request_set_value (CANVAS)
 wait (3)
 .input_camera_projection.request_set_value (0)
 .input_camera_rotation_3d.request_set_value (ROT)
 wait (3)
 img3d = project.create_po_object ('image3d', False, {'parent': l3})
 wait (3)
 .input_image.set_value (square_image (Color.GREEN, Vector2i (24, 24)))
 wait (3)
 left = await new_camera_3d (project, l3, 'Left eye', Vector3 (-0.3, 0, 0))
 right = await new_camera_3d (project, l3, 'Right eye', Vector3 (0.3, 0, 0))
 .input_layer_camera.request_set_value (left)
 wait (3)
 l2 = project.create_po_object ('shader2dlayer', False)
 wait (3)
 cam2d = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 .input_object_name.request_set_value ('Cam 2D')
 .input_layer_camera.request_set_value (cam2d)
 free3d = project.create_po_object ('shader3dlayer', False)
 wait (3)
 .po_project_settings_manager.input_view_camera_result.request_set_value (True)
 wait (5)
 {'l3': l3, 'left': left, 'right': right, 'l2': l2, 'cam2d': cam2d, 'free3d': free3d}

 out_dir (sub: String) -> String:
 ProjectSettings.globalize_path ('user://resources/camera_each_export_test').path_join (sub)

 prepare_export (project: SpritesheetEditor, sub: String, file: = 'out.png') -> String:
 em = project.po_exporter
 folder: = out_dir (sub)
 .delete_dir_rec (folder)
 .make_dir_recursive_absolute (folder)
 .input_export_reveal.set_value (False)
 .input_anim_folder_structure.set_value (0)
 .input_path.set_value (folder.path_join (file))
 .input_use_cameras.set_value (True)
 folder

 run_export (project: SpritesheetEditor, on_frame: = Callable ()) -> Dictionary:
 em = project.po_exporter
 state: = {'done': False, 'err': -1}
 done_cb: = func (err):
  .done = True
  .err = err
 .finish_loading.connect (done_cb, CONNECT_ONE_SHOT)
 frame_cb: = func (animation, frame_idx, direction):
  on_frame.is_valid ():
   .call (animation, frame_idx, direction)
 .export_frame_ready.connect (frame_cb)
 .reset_temp_folder ()
 ._start_export_project ()
 waited: = 0
 ! state.done and waited < 900:
  wait (1)
  += 1
 em.export_frame_ready.is_connected (frame_cb):
  .export_frame_ready.disconnect (frame_cb)
 ! state.done:
  += 1
  ('TESTFAIL: export never finished')
 wait (3)
 state

 names (objects: Array) -> Array:
 res: = []
 k in objects:
  .push_back (k.get_object_name () if k else None)
 res

 files_in (folder: String) -> Array:
 res: = Array (DirAccess.get_files_at (folder))
 .sort ()
 res

 same_pixels (a: Image, b: Image) -> bool:
 a == None or b == None or a.get_size () != b.get_size ():
  False
 .convert (Image.FORMAT_RGBA8)
 .convert (Image.FORMAT_RGBA8)
 a.get_data () == b.get_data ()


 test_choice_and_paths (project: SpritesheetEditor):
 sc: = await setup_scene (project)
 em = project.po_exporter
 .input_path.set_value (out_dir ('paths').path_join ('out.png'))
 ('all_cameras_tree_order', names (em.get_all_cameras ()), ['Left eye', 'Right eye', 'Cam 2D'])
 ('default_current', [em.input_cameras_choose.get_value (), em.is_each_camera_enabled (), em.get_cameras ()], [0, False, [None]])
 ('default_hidden', [em.input_cameras_choose.visible, em.input_cameras.visible, em.input_cameras_combine.visible], [True, False, False])
 ('default_paths', em.get_all_paths ().map (func (p): return p.get_file ()), ['out.png'])
 .input_cameras_choose.set_value (em.CameraChoice.ALL)
 wait (1)
 ('all', names (em.get_cameras ()), ['Left eye', 'Right eye', 'Cam 2D'])
 ('all_shown', [em.input_cameras.visible, em.input_cameras_combine.visible], [False, True])
 ('all_paths', em.get_all_paths ().map (func (p): return p.get_file ()), ['out_Left eye.png', 'out_Right eye.png', 'out_Cam 2D.png'])
 .input_cameras_choose.set_value (em.CameraChoice.PICK)
 .input_cameras.set_value ([sc.right, sc.left])
 wait (1)
 ('pick_tree_order', names (em.get_cameras ()), ['Left eye', 'Right eye'])
 ('pick_shown', [em.input_cameras.visible, em.input_cameras_combine.visible], [True, True])

 .input_use_cameras.set_value (False)
 wait (1)
 ('raw_no_pass', [em.is_each_camera_enabled (), em.get_cameras ()], [False, [None]])
 ('raw_hidden', [em.input_cameras_choose.visible, em.input_cameras.visible, em.input_cameras_combine.visible], [False, False, False])
 .input_use_cameras.set_value (True)
 wait (1)

 .right.input_object_name.request_set_value ('Left eye')
 wait (2)
 dup_names: = [em.get_camera_name (sc.left), em.get_camera_name (sc.right)]
 ('same_names_numbered', dup_names [0] != dup_names [1] and dup_names [0].begins_with (sc.left.get_object_name ()), True)
 .right.input_object_name.request_set_value ('Right eye')
 wait (2)

 .input_cameras_combine.set_value (True)
 .input_anim_spritesheet.set_value (True)
 wait (1)
 combined_paths: = []
 p in em.get_all_paths ():
  ! (p.get_file () in combined_paths):
   .push_back (p.get_file ())
 ('combined_sheet_one_file', combined_paths, ['out.png'])
 ('combined_sheet_shown', em.input_anim_spritesheet.visible, True)
 .input_anim_spritesheet.set_value (False)
 wait (1)
 ('combined_no_sheet_files', em.get_all_paths ().map (func (p): return p.get_file ()), ['out_Left eye.png', 'out_Right eye.png'])

 .input_file_name_order.set_value (['camera', 'base_name'])
 .input_cameras_combine.set_value (False)
 wait (1)
 ('name_order_camera_first', em.get_all_paths () [0].get_file (), 'Left eye_out.png')


 test_camera_pass (project: SpritesheetEditor):
 sc: = await setup_scene (project)
 em = project.po_exporter
 l3 = sc.l3
 left_eye: Vector3 = l3.po_node.camera.global_position
 ('left_in_use', [l3.active_camera == sc.left, sc.l2.active_camera == sc.cam2d, sc.free3d.active_camera], [True, True, None])
 .set_project_saved (True)
 undo_version: int = project.undo_redo.get_version ()
 all: = [sc.left, sc.right, sc.cam2d]
 ._set_camera_pass (sc.right, all)
 wait (5)
 right_eye: Vector3 = l3.po_node.camera.global_position
 ('pass_right', [l3.get_assigned_camera () == sc.right, l3.active_camera == sc.right, sc.l2.active_camera == sc.cam2d, sc.free3d.active_camera], [True, True, True, None])
 ('pass_right_moves_eye', right_eye.is_equal_approx (left_eye), False)
 ('pass_keeps_input', l3.input_layer_camera.get_value () == sc.left, True)

 ._set_camera_pass (sc.cam2d, all)
 wait (5)
 ('pass_2d', [l3.active_camera == sc.left, sc.l2.active_camera == sc.cam2d], [True, True])

 ._set_camera_pass (sc.right, [sc.right])
 wait (5)
 ('pass_not_exported_kept', l3.active_camera == sc.left, True)
 ._set_camera_pass (sc.right, all)
 wait (5)
 ._finalize_export (OK)
 wait (5)
 ('restored', [em.camera_pass, em.camera_pass_cameras, l3.active_camera == sc.left, l3.po_node.camera.global_position.is_equal_approx (left_eye)], [None, [], True, True])
 ('no_undo_entry', project.undo_redo.get_version (), undo_version)
 ('still_saved', project.project_saved, True)


 test_export_each (project: SpritesheetEditor):
 sc: = await setup_scene (project)
 em = project.po_exporter
 l3 = sc.l3

 folder: = prepare_export (project, 'ref_left')
 run_export (project)
 ref_left: = Image.load_from_file (folder.path_join ('out.png'))
 .input_layer_camera.request_set_value (sc.right)
 wait (5)
 = prepare_export (project, 'ref_right')
 run_export (project)
 ref_right: = Image.load_from_file (folder.path_join ('out.png'))
 .input_layer_camera.request_set_value (sc.left)
 wait (5)
 ('refs_differ', same_pixels (ref_left, ref_right), False)
 .set_project_saved (True)
 undo_version: int = project.undo_redo.get_version ()
 = prepare_export (project, 'each')
 .input_cameras_choose.set_value (em.CameraChoice.PICK)
 .input_cameras.set_value ([sc.left, sc.right])
 seen: = []
 res = await run_export (project, func (_a, _i, _d):
  .push_back (names ([l3.active_camera]) [0]))
 ('each_ok', res.err, OK)
 ('each_frames_through', seen, ['Left eye', 'Right eye'])
 ('each_files', files_in (folder), ['out_Left eye.png', 'out_Right eye.png'])
 ('each_left_pixels', same_pixels (Image.load_from_file (folder.path_join ('out_Left eye.png')), ref_left), True)
 ('each_right_pixels', same_pixels (Image.load_from_file (folder.path_join ('out_Right eye.png')), ref_right), True)
 ('each_restored', [l3.active_camera == sc.left, em.camera_pass], [True, None])
 ('each_no_undo_entry', project.undo_redo.get_version (), undo_version)
 ('each_still_saved', project.project_saved, True)

 = prepare_export (project, 'stereo')
 .input_cameras_combine.set_value (True)
 .input_anim_spritesheet.set_value (True)
 .input_anim_spritesheet_constraint.set_value (1)
 .input_anim_spritesheet_size.set_value (2)
 .input_anim_spritesheet_json.set_value (True)
 = await run_export (project)
 ('stereo_files', files_in (folder), ['out.json', 'out.png'])
 sheet: = Image.load_from_file (folder.path_join ('out.png'))
 w: int = ref_left.get_width ()
 ('stereo_size', sheet.get_size (), Vector2i (w * 2, ref_left.get_height ()))
 ('stereo_left_half', same_pixels (sheet.get_region (Rect2i (0, 0, w, ref_left.get_height ())), ref_left), True)
 ('stereo_right_half', same_pixels (sheet.get_region (Rect2i (w, 0, w, ref_left.get_height ())), ref_right), True)
 json = JSON.parse_string (FileAccess.get_file_as_string (folder.path_join ('out.json')))
 ('stereo_json_cameras', json.frames.map (func (f): return f.get ('camera', '')), ['Left eye', 'Right eye'])

 = prepare_export (project, 'ase', 'out.aseprite')
 = await run_export (project)
 ('ase_ok', [res.err, FileAccess.file_exists (folder.path_join ('out.aseprite'))], [OK, True])


 test_export_anim (project: SpritesheetEditor):
 sc: = await setup_scene (project)
 em = project.po_exporter
 l3 = sc.l3
 .create_po_object ('animation', True, {'name': 'anim'})
 wait (2)
 .input_rest_pose_mode_data.request_set_value (1)
 wait (2)
 anim: PixelOverAnimation = project.current_animation
 .input_fps.request_set_value (2.0)
 wait (2)
 .input_length.request_set_value (1.0)
 wait (2)
 folder: = prepare_export (project, 'anim')
 .input_animation.set_value (True)
 .input_anim_choose.set_value (1)
 .input_cameras_choose.set_value (em.CameraChoice.PICK)
 .input_cameras.set_value ([sc.left, sc.right])
 seen: = []
 res = await run_export (project, func (_a, i, _d):
  .push_back ([names ([l3.active_camera]) [0], i]))
 ('anim_ok', res.err, OK)
 ('anim_frames_through', seen, [['Left eye', 0], ['Left eye', 1], ['Right eye', 0], ['Right eye', 1]])
 ('anim_files', files_in (folder), ['out_anim_Left eye_1.png', 'out_anim_Left eye_2.png', 'out_anim_Right eye_1.png', 'out_anim_Right eye_2.png'])
 = prepare_export (project, 'anim_sheet')
 .input_cameras_combine.set_value (True)
 .input_anim_spritesheet.set_value (True)
 .input_anim_spritesheet_constraint.set_value (1)
 .input_anim_spritesheet_size.set_value (2)
 .input_anim_spritesheet_json.set_value (True)
 = await run_export (project)
 ('anim_sheet_files', files_in (folder), ['out_anim.json', 'out_anim.png'])
 json = JSON.parse_string (FileAccess.get_file_as_string (folder.path_join ('out_anim.json')))
 ('anim_sheet_cameras', json.frames.map (func (f): return f.get ('camera', '')), ['Left eye', 'Left eye', 'Right eye', 'Right eye'])
 sheet: = Image.load_from_file (folder.path_join ('out_anim.png'))
 cell: Vector2i = Vector2i (CANVAS)
 ('anim_sheet_rows_differ', same_pixels (sheet.get_region (Rect2i (Vector2i.ZERO, cell)), sheet.get_region (Rect2i (Vector2i (0, cell.y), cell))), False)

 run (test: Callable):
 project: = await new_project ()
 test.call (project)
 is_instance_valid (project):
  .queue_free ()
 wait (3)

 _ready ():
 .load_settings ()
 .start_session ()
 run (test_choice_and_paths)
 run (test_camera_pass)
 DisplayServer.get_name () != 'headless':
  run (test_export_each)
  run (test_export_anim)
 :
  ('SKIP: test_export_each, test_export_anim export and need the real renderer (run without --headless)')
 .delete_dir_rec (ProjectSettings.globalize_path ('user://resources/camera_each_export_test'))
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)