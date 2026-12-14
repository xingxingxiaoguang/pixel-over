extends Node








 failures: = 0

 CANVAS: = Vector2 (128, 96)
 ODD_CANVAS: = Vector2 (129, 97)

 AREA: = Rect2 (20, 10, 64, 48)
 CENTER: = Vector2 (52, 34)
 ODD_AREA: = Rect2 (20, 10, 65, 49)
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

 setup_canvas (project: SpritesheetEditor, area: = AREA, fit: = False, canvas_size: = CANVAS):
 canvas = project.main_canvas
 .input_canvas_fit_childs.request_set_value (fit)
 .input_canvas_max_size.request_set_value (canvas_size)
 wait (1)
 ! fit:
  .input_area_position.request_set_value (area.position)
  .input_area_size.request_set_value (area.size)
 wait (3)

 new_layer (project: SpritesheetEditor, projection: int, parent = None):
 meta: = {} if parent == None else {'parent': parent}
 l3 = project.create_po_object ('shader3dlayer', False, meta)
 wait (3)
 .input_camera_projection.request_set_value (projection)
 .input_camera_fov.request_set_value (50.0)
 .input_camera_rotation_3d.request_set_value (ROT)
 wait (3)
 l3


 new_camera (project: SpritesheetEditor, parent):
 cam = project.create_po_object ('camera3d', False, {'parent': parent})
 wait (3)
 cam

 use_camera (l3, cam):
 .input_layer_camera.request_set_value (cam)
 wait (5)

 set_raw_mode (project: SpritesheetEditor, value: bool):
 .po_project_settings_manager.input_view_camera_result.request_set_value (! value)
 wait (5)

 setup_anim (project: SpritesheetEditor) -> PixelOverAnimation:
 .create_po_object ('animation', True, {'name': 'anim'})
 wait (2)
 .input_rest_pose_mode_data.request_set_value (1)
 wait (2)
 project.current_animation

 eye (cam) -> Transform3D:
 cam.get_global_transform ().orthonormalized ()

 on_axis (xf: Transform3D, depth: float) -> Vector3:
 xf.origin - xf.basis.z * depth

 unproj (l3, p: Vector3) -> Vector2:
 l3.po_node.camera.unproject_position (p)

 near (a: Vector2, b: Vector2, tolerance: = 0.01) -> bool:
 a.distance_to (b) < tolerance

 is_whole (v: Vector2) -> bool:
 near (v, v.round (), 0.001)

 frame_corners (rect: Rect2) -> Array:
 [rect.position, Vector2 (rect.end.x, rect.position.y), rect.end, Vector2 (rect.position.x, rect.end.y)]


 corners_on_frame (l3, cam, rect: Rect2, distance_px: = 64.0) -> bool:
 corners = cam.get_frustum_corners_3d (distance_px)
 expected: = frame_corners (rect)
 i in 4:
  ! near (unproj (l3, corners [i]), expected [i], 0.05):
   ('  corner %d: %s expected %s' % [i, unproj (l3, corners [i]), expected [i]])
   False
 True


 density (l3, p: Vector3, v: Vector3) -> float:
 unproj (l3, p + v.normalized ()).distance_to (unproj (l3, p))

 layer_origin_px (l3) -> Vector2:
 unproj (l3, l3.po_node.layer_3dposition.global_position)


 camera_state (l3) -> Dictionary:
 node = l3.po_node
 res: = {'root': node.layer_3dposition.transform, 'cont': node.camera.get_parent ().transform, 'pixel_size': node.pixel_size}
 i in node.cameras.size ():
  c: Camera3D = node.cameras [i]
  ['camera_%d' % i] = [c.global_transform, c.projection, c.fov, c.size, c.keep_aspect, c.h_offset, c.v_offset, c.frustum_offset, c.near]
 res

 approx_equal (a, b) -> bool:
 a is Dictionary:
  ! (b is Dictionary) or a.size () != b.size ():
   False
  k in a:
   ! b.has (k) or ! approx_equal (a [k], b [k]):
    False
  True
 a is Array:
  ! (b is Array) or a.size () != b.size ():
   False
  i in a.size ():
   ! approx_equal (a [i], b [i]):
    False
  True
 a is float:
  is_equal_approx (a, b)
 a is Transform3D or a is Vector2 or a is Vector3:
  a.is_equal_approx (b)
 a == b


 test_no_camera_legacy (project: SpritesheetEditor):
 lo = await new_layer (project, 1)
 lp = await new_layer (project, 0)
 setup_canvas (project)
 state_o: = camera_state (lo)
 state_p: = camera_state (lp)
 ('LEGACY ortho: ' + var_to_str (state_o).replace ('\n', ' '))
 ('LEGACY persp: ' + var_to_str (state_p).replace ('\n', ' '))
 l3 in [lo, lp]:
  rc: Camera3D = l3.po_node.camera
  tag: = 'ortho' if l3 == lo else 'persp'
  ('legacy_no_active_' + tag, l3.active_camera, None)
  ('legacy_rotation_' + tag, rc.get_parent ().rotation_degrees.is_equal_approx (ROT), True)
  ('legacy_cont_at_origin_' + tag, rc.get_parent ().position, Vector3.ZERO)
  ('legacy_projection_' + tag, rc.projection, Camera3D.PROJECTION_ORTHOGONAL if l3 == lo else Camera3D.PROJECTION_PERSPECTIVE)
  ('legacy_no_offsets_' + tag, [rc.h_offset, rc.v_offset, rc.frustum_offset], [0.0, 0.0, Vector2.ZERO])
  ('legacy_keep_width_' + tag, rc.keep_aspect, Camera3D.KEEP_WIDTH)
 ('legacy_ortho_size', is_equal_approx (lo.po_node.camera.size, CANVAS.x * lo.po_node.pixel_size), True)
 ('legacy_ortho_distance', is_equal_approx (lo.po_node.camera.position.z, lo.po_node.camera.size), True)
 ('legacy_persp_distance', is_equal_approx (lp.po_node.camera.position.z, CANVAS.x / 2 / tan (deg_to_rad (25.0)) * lp.po_node.pixel_size), True)

 other = await new_layer (project, 1)
 cam = await new_camera (project, lo)
 new_camera (project, lp)
 use_camera (other, cam)
 set_raw_mode (project, True)
 set_raw_mode (project, False)
 ('legacy_ortho_untouched', approx_equal (camera_state (lo), state_o), True)
 ('legacy_persp_untouched', approx_equal (camera_state (lp), state_p), True)

 test_view_math (project: SpritesheetEditor):
 l3 = await new_layer (project, 1)
 setup_canvas (project)
 cam = await new_camera (project, l3)
 cam_layer = l3.po_node
 rc: Camera3D = cam_layer.camera
 legacy: = camera_state (l3)
 light_rel: Basis = rc.global_transform.basis.inverse () * cam_layer.directional_light.global_transform.basis

 .input_object_position_3d.request_set_value (cam.input_object_position_3d.get_value () + Vector3 (0.37, -0.21, 0.5))
 .input_object_rotation_3d.request_set_value (Vector3 (-20, 30, 10))
 .input_camera_zoom.request_set_value (2.0)
 .input_camera_pixel_snap.request_set_value (False)
 wait (3)
 use_camera (l3, cam)
 ('frame_rect', project.get_camera_frame_rect (), AREA)
 ('active_camera', l3.active_camera, cam)
 xf: = eye (cam)
 ('rendering_camera_is_camera', rc.global_transform.is_equal_approx (xf), True)
 ('axis_on_frame_center', near (unproj (l3, on_axis (xf, 5.0)), CENTER), True)
 ('axis_on_frame_center_far', near (unproj (l3, on_axis (xf, 50.0)), CENTER), True)

 ('ortho_density', absf (density (l3, on_axis (xf, 5.0), xf.basis.x) - 2.0 / cam_layer.pixel_size) < 0.01, True)
 ('ortho_size', is_equal_approx (rc.size, CANVAS.x * cam_layer.pixel_size / 2.0), True)
 ('gizmo_frame_on_area', corners_on_frame (l3, cam, AREA), True)
 c in cam_layer.cameras:
  ('same_view_' + c.get_parent ().name, [c.global_transform.is_equal_approx (rc.global_transform), c.projection, c.size, c.h_offset, c.v_offset], [True, rc.projection, rc.size, rc.h_offset, rc.v_offset])
 ('light_under_view', cam_layer.directional_light.get_parent () == rc.get_parent (), True)
 ('light_view_relative', (rc.global_transform.basis.inverse () * cam_layer.directional_light.global_transform.basis).is_equal_approx (light_rel), True)
 ('layer_inputs_untouched', [l3.input_camera_rotation_3d.get_value (), l3.input_camera_projection.get_value (), l3.input_camera_fov.get_value ()], [ROT, 1, 50.0])
 ('in_use', cam.is_in_use (), True)

 .input_object_position_3d.request_set_value (cam.input_object_position_3d.get_value () + Vector3 (0.5, 0.25, 0))
 wait (3)
 = eye (cam)
 ('follows_camera_move', near (unproj (l3, on_axis (xf, 5.0)), CENTER), True)
 ('follows_camera_move_eye', rc.global_transform.is_equal_approx (xf), True)

 .input_camera_rotation_3d.request_set_value (Vector3 (-10, 20, 0))
 .input_camera_projection.request_set_value (0)
 .input_camera_fov.request_set_value (70.0)
 wait (3)
 ('layer_inputs_ignored', rc.global_transform.is_equal_approx (xf) and rc.projection == Camera3D.PROJECTION_ORTHOGONAL and near (unproj (l3, on_axis (xf, 5.0)), CENTER), True)
 .input_camera_rotation_3d.request_set_value (ROT)
 .input_camera_projection.request_set_value (1)
 .input_camera_fov.request_set_value (50.0)
 wait (3)

 set_raw_mode (project, True)
 ('raw_no_active', l3.active_camera, None)
 ('raw_restores_layer_cam', rc.get_parent ().rotation_degrees.is_equal_approx (ROT), True)
 ('raw_restores_state', approx_equal (camera_state (l3), legacy), True)
 set_raw_mode (project, False)
 ('camera_result_again', near (unproj (l3, on_axis (eye (cam), 5.0)), CENTER), True)



 test_perspective (project: SpritesheetEditor):
 l3 = await new_layer (project, 0)
 setup_canvas (project)
 cam = await new_camera (project, l3)
 .input_camera3d_projection.request_set_value (0)
 .input_camera3d_fov.request_set_value (40.0)
 .input_object_position_3d.request_set_value (cam.input_object_position_3d.get_value () + Vector3 (0.3, 0.1, -0.2))
 wait (3)
 legacy_size: float = l3.po_node.camera.size
 use_camera (l3, cam)
 cam_layer = l3.po_node
 rc: Camera3D = cam_layer.camera
 c in cam_layer.cameras:
  ('perspective_fov_' + c.get_parent ().name, c.fov, 40.0)
 xf: = eye (cam)
 ('persp_eye_is_camera', rc.global_transform.is_equal_approx (xf), True)
 ('persp_axis_near', near (unproj (l3, on_axis (xf, 1.0)), CENTER), True)
 ('persp_axis_far', near (unproj (l3, on_axis (xf, 40.0)), CENTER), True)
 ('persp_gizmo_frame_on_area', corners_on_frame (l3, cam, AREA), True)

 pivot: float = CANVAS.x / 2 / tan (deg_to_rad (20.0)) * cam_layer.pixel_size
 ('persp_density_at_pivot', absf (density (l3, on_axis (xf, pivot), xf.basis.x) - 1.0 / cam_layer.pixel_size) < 0.01, True)
 ('persp_pivot_distance', is_equal_approx (rc.position.z, pivot), True)
 ('persp_layer_inputs_untouched', [l3.input_camera_projection.get_value (), l3.input_camera_fov.get_value ()], [0, 50.0])

 .main_canvas.input_canvas_fit_childs.request_set_value (True)
 wait (5)
 ('persp_centered_plain', [rc.projection, rc.keep_aspect, rc.fov], [Camera3D.PROJECTION_PERSPECTIVE, Camera3D.KEEP_WIDTH, 40.0])
 ('persp_centered_axis', near (unproj (l3, on_axis (xf, 3.0)), CANVAS / 2), True)
 ('persp_centered_gizmo', corners_on_frame (l3, cam, Rect2 (Vector2.ZERO, CANVAS)), True)

 set_raw_mode (project, True)
 ('persp_raw', [rc.projection, rc.fov, rc.keep_aspect, rc.frustum_offset, rc.get_parent ().rotation_degrees.is_equal_approx (ROT)], [Camera3D.PROJECTION_PERSPECTIVE, 50.0, Camera3D.KEEP_WIDTH, Vector2.ZERO, True])
 ('persp_raw_size', cam_layer.cameras.map (func (c): return c.size), cam_layer.cameras.map (func (c): return legacy_size))

 same_picture (l3, points: Array, before: Array) -> bool:
 ok: = True
 i in points.size ():
  after: = unproj (l3, points [i])
  ! near (before [i], after, 0.01):
   ('  point %d: %s -> %s' % [i, before [i], after])
   = False
 ok



 test_no_jump (project: SpritesheetEditor, projection: int, canvas_size: Vector2, area: = Rect2 ()):
 tag: = '%s_%dx%d' % ['ortho' if projection == 1 else 'persp', canvas_size.x, canvas_size.y]
 area.has_area ():
  += '_area_%dx%d' % [area.size.x, area.size.y]
 l3 = await new_layer (project, projection)
 setup_canvas (project, area, ! area.has_area (), canvas_size)
 root: Node3D = l3.po_node.layer_3dposition
 points: = [root.global_position, root.global_position + Vector3 (1, 2, -3), root.global_position + Vector3 (-2.5, 0.5, 1)]
 before: = points.map (func (p): return unproj (l3, p))
 cam = await new_camera (project, l3)
 ('no_jump_snap_on_' + tag, cam.input_camera_pixel_snap.get_value (), True)
 use_camera (l3, cam)
 ('no_jump_active_' + tag, l3.active_camera, cam)
 ('no_jump_' + tag, same_picture (l3, points, before), True)


 test_camera_from_camera_view (project: SpritesheetEditor, projection: int):
 tag: = 'ortho' if projection == 1 else 'persp'
 l3 = await new_layer (project, 1 - projection)
 setup_canvas (project)
 cam_a = await new_camera (project, l3)
 .input_camera3d_projection.request_set_value (projection)
 .input_camera3d_fov.request_set_value (40.0)
 .input_camera_zoom.request_set_value (2.0)
 .input_object_position_3d.request_set_value (cam_a.input_object_position_3d.get_value () + Vector3 (0.37, -0.21, 0.5))
 .input_object_rotation_3d.request_set_value (Vector3 (-20, 30, 10))
 wait (3)
 use_camera (l3, cam_a)
 root: Node3D = l3.po_node.layer_3dposition
 points: = [root.global_position, root.global_position + Vector3 (1, 2, -3), root.global_position + Vector3 (-2.5, 0.5, 1)]
 before: = points.map (func (p): return unproj (l3, p))
 cam_b = await new_camera (project, l3)
 ('from_view_settings_' + tag, [cam_b.input_camera3d_projection.get_value (), cam_b.input_camera3d_fov.get_value (), cam_b.input_camera_zoom.get_value (), cam_b.input_camera_pixel_snap.get_value ()], [projection, 40.0, 2.0, True])
 use_camera (l3, cam_b)
 ('from_view_active_' + tag, l3.active_camera, cam_b)
 ('from_view_no_jump_' + tag, same_picture (l3, points, before), True)

 test_pixel_snap_3d (project: SpritesheetEditor):
 l3 = await new_layer (project, 1)
 setup_canvas (project)
 cam = await new_camera (project, l3)
 cam_layer = l3.po_node
 .input_camera_zoom.request_set_value (2.0)
 wait (3)
 step: float = cam_layer.pixel_size / 2.0
 .input_camera_pixel_snap.request_set_value (False)
 wait (2)
 exact: Transform3D = cam.get_view_data ().transform
 b: = exact.basis.orthonormalized ()
 o: = exact.origin
 .input_camera_pixel_snap.request_set_value (True)
 wait (2)
 snapped: Vector3 = cam.get_view_data ().transform.origin
 sx: = snapped.dot (b.x) / step
 sy: = snapped.dot (b.y) / step
 ('snap_whole_steps', is_whole (Vector2 (sx, sy)), True)
 ('snap_nearest', absf (snapped.dot (b.x) - o.dot (b.x)) <= step / 2 + 0.0001 and absf (snapped.dot (b.y) - o.dot (b.y)) <= step / 2 + 0.0001, True)
 ('snap_keeps_depth', is_equal_approx (snapped.dot (b.z), o.dot (b.z)), True)
 ('snap_keeps_basis', cam.get_view_data ().transform.basis.is_equal_approx (exact.basis), True)

 parent_xf: Transform3D = l3.po_node.layer_3dposition.global_transform
 grid: = b.x * sx * step + b.y * sy * step + b.z * o.dot (b.z)
 .set_global_transform (parent_xf * Transform3D (exact.basis, grid + b.x * 0.3 * step))
 wait (3)
 ('snap_0.3px', cam.get_view_data ().transform.origin.is_equal_approx (grid), True)
 .set_global_transform (parent_xf * Transform3D (exact.basis, grid + b.x * 0.6 * step))
 wait (3)
 ('snap_0.6px', cam.get_view_data ().transform.origin.is_equal_approx (grid + b.x * step), True)
 .set_global_transform (parent_xf * Transform3D (exact.basis, grid - b.y * 0.3 * step))
 wait (3)
 ('snap_y_0.3px', cam.get_view_data ().transform.origin.is_equal_approx (grid), True)

 use_camera (l3, cam)
 snapped_eye: Transform3D = parent_xf * cam.get_view_data ().transform
 ('snap_axis_on_center', near (unproj (l3, on_axis (snapped_eye.orthonormalized (), 5.0)), CENTER), True)
 ('snap_layer_origin_whole_px', is_whole (layer_origin_px (l3)), True)
 ('snap_camera_within_half_px', unproj (l3, on_axis (eye (cam), 5.0)).distance_to (CENTER) <= 0.75, True)

 .po_project_settings_manager.input_3d_meter_scale.request_set_value (1.0 / cam_layer.pixel_size * 2.0)
 wait (5)
 = cam_layer.pixel_size / 2.0
 s2: Vector3 = cam.get_view_data ().transform.origin
 ('snap_meter_scale_steps', is_whole (Vector2 (s2.dot (b.x), s2.dot (b.y)) / step), True)
 ('snap_meter_scale_origin_whole_px', is_whole (layer_origin_px (l3)), True)



 test_odd_area_snap_3d (project: SpritesheetEditor):
 l3 = await new_layer (project, 1)
 setup_canvas (project, ODD_AREA)
 ('odd_center_half_pixel', project.get_camera_frame_rect ().get_center (), Vector2 (52.5, 34.5))
 cam = await new_camera (project, l3)
 cam_layer = l3.po_node
 .input_object_rotation_3d.request_set_value (Vector3 (-25, 35, 0))
 wait (3)
 use_camera (l3, cam)
 parent_xf: Transform3D = cam_layer.layer_3dposition.global_transform
 snapped_eye: Transform3D = (parent_xf * cam.get_view_data ().transform).orthonormalized ()
 ('odd_snap_axis_rounded_half_up', near (unproj (l3, on_axis (snapped_eye, 5.0)), Vector2 (53, 35)), True)
 ('odd_snap_layer_origin_whole_px', is_whole (layer_origin_px (l3)), True)

 before: = layer_origin_px (l3)
 xf: = eye (cam)
 .set_global_transform (Transform3D (xf.basis, xf.origin + xf.basis.x * cam_layer.pixel_size))
 wait (3)
 ('odd_snap_1px_step', near (layer_origin_px (l3) - before, Vector2 (-1, 0)), True)

 .input_camera_pixel_snap.request_set_value (False)
 wait (3)
 ('odd_no_snap_axis_exact', near (unproj (l3, on_axis (eye (cam), 5.0)), Vector2 (52.5, 34.5)), True)
 ('odd_no_snap_gizmo_frame', corners_on_frame (l3, cam, ODD_AREA), True)


 test_meter_scale_keeps_density (project: SpritesheetEditor):
 l3 = await new_layer (project, 1)
 setup_canvas (project)
 cam = await new_camera (project, l3)
 .input_camera_zoom.request_set_value (2.0)
 .input_camera_pixel_snap.request_set_value (False)
 wait (3)
 use_camera (l3, cam)
 cam_layer = l3.po_node
 scale: float = project.po_project_settings_manager.input_3d_meter_scale.get_value ()
 xf: = eye (cam)
 ('density_before', absf (density (l3, on_axis (xf, 5.0), xf.basis.x) - 2.0 * scale) < 0.01, True)
 .po_project_settings_manager.input_3d_meter_scale.request_set_value (scale / 2.0)
 wait (5)
 ('meter_scale_pixel_size', is_equal_approx (cam_layer.pixel_size, 2.0 / scale), True)
 ('meter_scale_keeps_density', absf (density (l3, on_axis (xf, 5.0), xf.basis.x) - 2.0 / cam_layer.pixel_size) < 0.01, True)
 ('meter_scale_axis_on_center', near (unproj (l3, on_axis (xf, 5.0)), CENTER), True)
 ('meter_scale_gizmo_frame', corners_on_frame (l3, cam, AREA), True)

 .main_canvas.input_area_position.request_set_value (Vector2 (4, 6))
 .main_canvas.input_area_size.request_set_value (Vector2 (100, 80))
 wait (5)
 ('frame_change_axis', near (unproj (l3, on_axis (xf, 5.0)), Vector2 (54, 46)), True)
 ('frame_change_density', absf (density (l3, on_axis (xf, 5.0), xf.basis.x) - 2.0 / cam_layer.pixel_size) < 0.01, True)

 .main_canvas.input_canvas_fit_childs.request_set_value (True)
 .main_canvas.input_canvas_max_size.request_set_value (Vector2 (96, 140))
 wait (5)
 ('canvas_size_axis', near (unproj (l3, on_axis (xf, 5.0)), Vector2 (48, 70)), True)
 ('canvas_size_density', absf (density (l3, on_axis (xf, 5.0), xf.basis.x) - 2.0 / cam_layer.pixel_size) < 0.01, True)
 ('canvas_size_gizmo_frame', corners_on_frame (l3, cam, Rect2 (0, 0, 96, 140)), True)


 test_camera_in_other_layer (project: SpritesheetEditor):
 la = await new_layer (project, 1)
 lb = await new_layer (project, 1)
 setup_canvas (project)
 cam = await new_camera (project, lb)
 .input_object_rotation_3d.request_set_value (Vector3 (-40, 10, 0))
 .input_camera_pixel_snap.request_set_value (False)
 wait (3)
 lb_state: = camera_state (lb)
 use_camera (la, cam)
 rel: Transform3D = cam.get_view_data ().transform
 expected: Transform3D = (la.po_node.layer_3dposition.global_transform * rel).orthonormalized ()
 ('other_layer_eye', la.po_node.camera.global_transform.is_equal_approx (expected), True)
 ('other_layer_axis', near (unproj (la, on_axis (expected, 5.0)), CENTER), True)
 ('owner_layer_untouched', approx_equal (camera_state (lb), lb_state), True)
 .input_object_position_3d.request_set_value (cam.input_object_position_3d.get_value () + Vector3 (1, 0, 0))
 wait (3)
 = (la.po_node.layer_3dposition.global_transform * cam.get_view_data ().transform).orthonormalized ()
 ('other_layer_follows', la.po_node.camera.global_transform.is_equal_approx (expected), True)


 test_follow_and_cuts (project: SpritesheetEditor):
 l3 = await new_layer (project, 1)
 setup_canvas (project)
 p = project.create_po_object ('node3d', False, {'parent': l3})
 wait (3)
 cam = await new_camera (project, p)
 cam_b = await new_camera (project, l3)
 .input_camera_pixel_snap.request_set_value (False)
 .input_camera_pixel_snap.request_set_value (False)
 .input_camera_zoom.request_set_value (3.0)
 use_camera (l3, cam)
 anim: = await setup_anim (project)
 .animation_hud.add_key (p, p.input_object_position_3d, -1, True, Vector3.ZERO, anim, 0.0)
 .animation_hud.add_key (p, p.input_object_position_3d, -1, True, Vector3 (2, 1, 0), anim, 1.0)
 .animation_hud.add_key (l3, l3.input_layer_camera, -1, True, cam, anim, 0.0)
 .animation_hud.add_key (l3, l3.input_layer_camera, -1, True, cam_b, anim, 1.0)
 wait (2)
 t in [0.0, 0.5, 0.25]:
  .animation_hud.set_animation_position (t)
  wait (3)
  ('follow_parent_%s' % t, [l3.active_camera == cam, near (unproj (l3, on_axis (eye (cam), 5.0)), CENTER), l3.po_node.camera.global_transform.is_equal_approx (eye (cam))], [True, True, True])
 .animation_hud.set_animation_position (1.0)
 wait (3)
 ('cut_to_b', [l3.active_camera == cam_b, l3.po_node.camera.global_transform.is_equal_approx (eye (cam_b)), is_equal_approx (l3.po_node.camera.size, CANVAS.x * l3.po_node.pixel_size / 3.0)], [True, True, True])
 .animation_hud.set_animation_position (0.25)
 wait (3)
 ('cut_back_to_a', [l3.active_camera == cam, l3.po_node.camera.global_transform.is_equal_approx (eye (cam))], [True, True])


 test_delete_undo (project: SpritesheetEditor):
 l3 = await new_layer (project, 1)
 setup_canvas (project)
 legacy: = camera_state (l3)
 cam = await new_camera (project, l3)
 .input_object_position_3d.request_set_value (cam.input_object_position_3d.get_value () + Vector3 (0.5, 0, 0))
 use_camera (l3, cam)

 get_tree ().create_timer (0.5).timeout
 cam_state: = camera_state (l3)
 ._delete ([cam])
 wait (5)
 ('deleted_layer_camera', approx_equal (camera_state (l3), legacy), True)
 .undo ()
 wait (5)
 ('undo_delete_active', l3.active_camera, cam)
 ('undo_delete_view_back', approx_equal (camera_state (l3), cam_state), True)


 test_nested_in_2d_camera_layer (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 cam2 = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 l3 = await new_layer (project, 1, l2)
 setup_canvas (project)
 cam = await new_camera (project, l3)
 .input_camera_pixel_snap.request_set_value (False)
 .input_object_position.request_set_value (Vector2 (100, 50))
 .input_camera_zoom.request_set_value (2.0)
 .input_layer_camera.request_set_value (cam2)
 use_camera (l3, cam)
 ('nested_3d_active', l3.active_camera, cam)
 ('nested_3d_axis', near (unproj (l3, on_axis (eye (cam), 5.0)), CENTER), True)
 raw: = Transform2D (0, project.get_canvas_offset ())
 ('nested_3d_no_stack', (l2.po_node.get_view_transform () * l3.po_node.sprite_result.transform).is_equal_approx (raw), True)


 test_nested_3d_inherits (project: SpritesheetEditor):
 l3 = await new_layer (project, 1)
 setup_canvas (project)
 child = await new_layer (project, 0, l3)
 child_legacy: = camera_state (child)
 cam = await new_camera (project, l3)
 .input_camera_pixel_snap.request_set_value (False)
 use_camera (l3, cam)
 wait (3)
 ('nested_3d_inherits', child.active_camera, cam)
 ('nested_3d_same_view', child.po_node.camera.global_transform.is_equal_approx (l3.po_node.camera.global_transform) and child.po_node.camera.projection == Camera3D.PROJECTION_ORTHOGONAL, True)
 ('nested_3d_axis', near (unproj (child, on_axis (eye (cam), 5.0)), CENTER), True)
 .po_move (project.main_canvas)
 wait (5)
 ('moved_out_no_camera', child.active_camera, None)
 ('moved_out_layer_camera', approx_equal (camera_state (child), child_legacy), True)
 .po_move (l3)
 wait (5)
 ('moved_back_inherits', [child.active_camera == cam, child.po_node.camera.global_transform.is_equal_approx (l3.po_node.camera.global_transform)], [True, True])


 test_no_rerender_on_same_view (project: SpritesheetEditor):
 l3 = await new_layer (project, 1)
 setup_canvas (project)
 cam = await new_camera (project, l3)
 use_camera (l3, cam)
 wait (20)
 ('idle_before', l3.po_node.must_update_viewport_pass, -1)
 .apply_camera ()
 .update_layer_cameras ()
 ('same_view_no_rerender', l3.po_node.must_update_viewport_pass, -1)
 .input_camera_zoom.request_set_value (2.0)
 wait (2)
 ('changed_view_applied', is_equal_approx (l3.po_node.camera.size, CANVAS.x * l3.po_node.pixel_size / 2.0), True)

 find_by_name (project: SpritesheetEditor, object_name: String):
 k in project.get_po_children_recursive ():
  k.get_object_name () == object_name:
   k
 None

 test_reload_view (project: SpritesheetEditor):
 l3 = await new_layer (project, 1)
 setup_canvas (project)
 cam = await new_camera (project, l3)
 .input_object_name.request_set_value ('cr3_layer')
 .input_object_name.request_set_value ('cr3_cam')
 .input_object_rotation_3d.request_set_value (Vector3 (-35, 20, 0))
 .input_camera_zoom.request_set_value (2.0)
 .input_camera_pixel_snap.request_set_value (False)
 use_camera (l3, cam)
 save_path: = ProjectSettings.globalize_path ('user://resources/cr3_reload.pixelover')
 ._save_project (project.get_po_children_recursive (), project.get_all_animations (True), save_path)
 reloaded: SpritesheetEditor = await new_project ()
 .load_project (save_path)
 waited: = 0
 reloaded.loading and waited < 1200:
  wait (1)
  += 1
 wait (10)
 rl3 = find_by_name (reloaded, 'cr3_layer')
 rcam = find_by_name (reloaded, 'cr3_cam')
 ('reload_found', rl3 != None and rcam != None, True)
 rl3 and rcam:
  ('reload_active', rl3.active_camera, rcam)
  ('reload_eye', rl3.po_node.camera.global_transform.is_equal_approx (eye (rcam)), True)
  ('reload_axis', near (unproj (rl3, on_axis (eye (rcam), 5.0)), CENTER), True)
  ('reload_size', is_equal_approx (rl3.po_node.camera.size, CANVAS.x * rl3.po_node.pixel_size / 2.0), True)
 .remove_absolute (save_path)
 .queue_free ()
 wait (3)



 sub_camera_matches (sub: Camera3D, main: Camera3D) -> bool:
 sub.global_transform.is_equal_approx (main.global_transform) and sub.projection == main.projection and is_equal_approx (sub.fov, main.fov) and is_equal_approx (sub.size, main.size) and sub.keep_aspect == main.keep_aspect and is_equal_approx (sub.h_offset, main.h_offset) and is_equal_approx (sub.v_offset, main.v_offset) and sub.frustum_offset.is_equal_approx (main.frustum_offset)


 sub_layer_matches (sub, main) -> bool:
 i in main.cameras.size ():
  ! sub_camera_matches (sub.cameras [i], main.cameras [i]):
   False
 True


 new_shaded_image3d (project: SpritesheetEditor, l3):
 s = project.create_po_object ('image3d', False, {'parent': l3, 'create_shader': True})
 wait (3)
 ! is_instance_valid (s.sub_po_layer):
  .create_shader_manager ('', s)
  wait (3)
 s

 test_sub_layer_sync (project: SpritesheetEditor):
 l3 = await new_layer (project, 1)
 setup_canvas (project)
 s = await new_shaded_image3d (project, l3)
 ('sub_exists', is_instance_valid (s.sub_po_layer) and s.sub_po_layer is PixelOverShader3DLayer, True)
 ! is_instance_valid (s.sub_po_layer):
  
 sub = s.sub_po_layer
 main = l3.po_node
 rc: Camera3D = main.camera
 cam = await new_camera (project, l3)
 .input_object_position_3d.request_set_value (cam.input_object_position_3d.get_value () + Vector3 (0.3, 0.2, 0))
 .input_camera_zoom.request_set_value (2.0)
 use_camera (l3, cam)
 ('sub_layer_sync', sub.camera.global_transform.is_equal_approx (rc.global_transform), True)
 ('sub_layer_all_cameras', sub_layer_matches (sub, main), True)
 ('sub_light_view_relative', sub.directional_light.global_transform.basis.is_equal_approx (main.directional_light.global_transform.basis), True)

 .input_camera3d_projection.request_set_value (0)
 .input_camera3d_fov.request_set_value (40.0)
 wait (5)
 ('sub_layer_persp_frustum', rc.projection, Camera3D.PROJECTION_FRUSTUM)
 ('sub_layer_persp_sync', sub_layer_matches (sub, main), True)
 ('sub_layer_persp_axis', near (sub.camera.unproject_position (on_axis (eye (cam), 7.0)), CENTER), True)

 s2 = await new_shaded_image3d (project, l3)
 wait (3)
 ('late_sub_exists', is_instance_valid (s2.sub_po_layer), True)
 is_instance_valid (s2.sub_po_layer):
  ('late_sub_layer_sync', sub_layer_matches (s2.sub_po_layer, main), True)

 set_raw_mode (project, True)
 ('sub_layer_raw', sub_layer_matches (sub, main), True)
 ('sub_layer_raw_cont', sub.camera.get_parent ().transform.is_equal_approx (rc.get_parent ().transform), True)
 ('sub_layer_raw_layer_cam', [rc.projection, rc.get_parent ().rotation_degrees.is_equal_approx (ROT)], [Camera3D.PROJECTION_ORTHOGONAL, True])

 render_layer (l3) -> Image:
 wait (30)
 l3.get_viewport_data (Global.View.NO_EFFECTS)

 opaque_bounds (img: Image) -> Rect2i:
 r: = Rect2i ()
 first: = True
 y in img.get_height ():
  x in img.get_width ():
   img.get_pixel (x, y).a > 0.5:
    = Rect2i (x, y, 1, 1) if first else r.merge (Rect2i (x, y, 1, 1))
    = False
 r

 square_image (color: Color, size: = 4) -> Image:
 img: = Image.create_empty (size, size, False, Image.FORMAT_RGBA8)
 .fill (color)
 img


 test_pixels (project: SpritesheetEditor, projection: int):
 tag: = 'ortho' if projection == 1 else 'persp'
 l3 = project.create_po_object ('shader3dlayer', False)
 wait (3)
 setup_canvas (project)
 img3d = project.create_po_object ('image3d', False, {'parent': l3})
 wait (3)
 .input_image.set_value (square_image (Color.RED))
 .input_object_position_3d.request_set_value (Vector3.ZERO)
 .input_object_rotation_3d.request_set_value (Vector3.ZERO)
 cam = await new_camera (project, l3)
 ps: float = l3.po_node.pixel_size
 .input_camera3d_projection.request_set_value (projection)
 .input_camera3d_fov.request_set_value (40.0)
 .input_object_rotation_3d.request_set_value (Vector3.ZERO)

 dist: float = 10.0 if projection == 1 else CANVAS.x / 2 / tan (deg_to_rad (20.0)) * ps
 .input_object_position_3d.request_set_value (Vector3 (0, 0, dist))
 .input_camera_zoom.request_set_value (2.0)
 wait (3)
 use_camera (l3, cam)
 img: Image = await render_layer (l3)
 bounds: = opaque_bounds (img)
 expected: = Rect2i (48, 30, 8, 8) if projection == 1 else Rect2i (50, 32, 4, 4)
 ('pixels_block_' + tag, bounds, expected)

 set_raw_mode (project, True)
 = await render_layer (l3)
 ('pixels_raw_moved_' + tag, opaque_bounds (img) != expected, True)


 run (test: Callable):
 project: = await new_project ()
 test.call (project)
 is_instance_valid (project):
  .queue_free ()
 wait (3)

 _ready ():
 .load_settings ()
 .start_session ()
 run (test_no_camera_legacy)
 run (test_view_math)
 run (test_perspective)
 projection in [1, 0]:
  canvas_size in [CANVAS, ODD_CANVAS]:
   run (test_no_jump.bind (projection, canvas_size))
 run (test_no_jump.bind (1, CANVAS, AREA))
 run (test_no_jump.bind (1, CANVAS, ODD_AREA))
 run (test_camera_from_camera_view.bind (1))
 run (test_camera_from_camera_view.bind (0))
 run (test_pixel_snap_3d)
 run (test_odd_area_snap_3d)
 run (test_meter_scale_keeps_density)
 run (test_camera_in_other_layer)
 run (test_follow_and_cuts)
 run (test_delete_undo)
 run (test_nested_in_2d_camera_layer)
 run (test_reload_view)
 run (test_no_rerender_on_same_view)
 run (test_nested_3d_inherits)
 DisplayServer.get_name () != 'headless':
  run (test_sub_layer_sync)
  run (test_pixels.bind (1))
  run (test_pixels.bind (0))
 :
  ('SKIP: test_sub_layer_sync and test_pixels need the real renderer (run without --headless)')
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)