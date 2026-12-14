extends Node




 failures: = 0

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

 find_by_name (project: SpritesheetEditor, object_name: String):
 k in project.get_po_children_recursive ():
  k.get_object_name () == object_name:
   k
 None

 test_camera2d (project: SpritesheetEditor):
 cam = project.create_po_object ('camera2d', False)
 wait (2)
 ('c2_type', cam.type, 'camera2d')
 ('c2_zoom_default', cam.input_camera_zoom.get_value (), 1.0)
 ('c2_snap_default', cam.input_camera_pixel_snap.get_value (), True)
 k in ['input_object_scale', 'input_object_global_scale', 'input_object_skew', 'input_object_global_skew', 'input_shader_manager']:
  ('c2_hidden_' + k, cam.get (k).visible, False)
 .main_canvas.input_canvas_fit_childs.request_set_value (False)
 .main_canvas.input_area_position.request_set_value (Vector2 (20, 10))
 .main_canvas.input_area_size.request_set_value (Vector2 (64, 48))
 .input_camera_zoom.request_set_value (2.0)
 wait (3)
 ('c2_frame_rect', project.get_camera_frame_rect (), Rect2 (20, 10, 64, 48))
 ('c2_frame_size', cam.get_frame_size (), Vector2 (32, 24))
 ('c2_edges', Array (cam.po_node.get_local_edges ()).all (func (p): return abs (p.x) == 16 and abs (p.y) == 12), True)
 .main_canvas.input_canvas_fit_childs.request_set_value (True)
 wait (3)
 ('c2_frame_fit', project.get_camera_frame_rect ().size, project.get_canvas_max_size ())
 n = project.create_po_object ('node2d', False)
 ('c2_no_children', n.can_be_parent (cam), False)
 .request_selection (True, True)
 created = project.create_po_object ('node2d', True)
 ('c2_not_parent_on_create', created.get_parent () == cam, False)
 .set_object_basis (cam.input_object_basis.get_value ())
 wait (2)
 ('c2_skew_still_hidden', cam.input_object_skew.visible, False)

 .input_object_name.request_set_value ('cam_reload')
 .input_camera_pixel_snap.request_set_value (False)
 wait (2)
 save_path: = ProjectSettings.globalize_path ('user://resources/cam_reload.pixelover')
 ._save_project (project.get_po_children_recursive (), project.get_all_animations (True), save_path)
 reloaded: SpritesheetEditor = await new_project ()
 .load_project (save_path)
 waited: = 0
 reloaded.loading and waited < 1200:
  wait (1)
  += 1
 wait (10)
 reloaded_cam = find_by_name (reloaded, 'cam_reload')
 ('c2_reload_found', reloaded_cam != None, True)
 reloaded_cam:
  ('c2_reload_type', reloaded_cam.type, 'camera2d')
  ('c2_reload_zoom', reloaded_cam.input_camera_zoom.get_value (), 2.0)
  ('c2_reload_snap', reloaded_cam.input_camera_pixel_snap.get_value (), False)
 .remove_absolute (save_path)

 test_camera3d (project: SpritesheetEditor):
 layer = project.create_po_object ('shader3dlayer', False)
 wait (2)
 .input_camera_projection.request_set_value (0)
 .input_camera_fov.request_set_value (50.0)
 .input_camera_rotation_3d.request_set_value (Vector3 (-30, 45, 0))
 wait (3)
 cam = project.create_po_object ('camera3d', True, {'parent': layer})
 wait (3)
 ('c3_type', cam.type, 'camera3d')
 ('c3_proj_from_layer', cam.input_camera3d_projection.get_value (), 0)
 ('c3_fov_from_layer', cam.input_camera3d_fov.get_value (), 50.0)
 ('c3_zoom_default', cam.input_camera_zoom.get_value (), 1.0)
 rel = layer.po_node.layer_3dposition.global_transform.affine_inverse () * layer.po_node.camera.global_transform
 ('c3_xform_from_layer', cam.get_view_data ().transform.is_equal_approx (rel), True)
 ('c3_fov_visible', cam.input_camera3d_fov.visible, True)
 ('c3_zoom_hidden_persp', cam.input_camera_zoom.visible, False)
 corners = cam.get_frustum_corners_3d (64)
 ('c3_frustum_count', corners.size (), 4)
 cam_xf = cam.get_global_transform ()
 ('c3_frustum_in_front', Array (corners).all (func (c): return (cam_xf.affine_inverse () * c).z < 0), True)
 ('c3_clickable_aabb', cam.po_node.get_aabb ().size.x >= 0.4, True)
 tool = cam.transform_tooltip
 ('c3_tool_exists', is_instance_valid (tool), True)
 is_instance_valid (tool):
  ('c3_tool_rect_size', tool.get_global_rect ().size.x > 4 and tool.get_global_rect ().size.y > 4, True)
 ('c3_no_children', project.create_po_object ('node3d', False).can_be_parent (cam), False)

 _ready ():
 .load_settings ()
 .start_session ()
 test_camera2d (await new_project ())
 test_camera3d (await new_project ())
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)