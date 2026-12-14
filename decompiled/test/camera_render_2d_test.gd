extends Node







 failures: = 0

 AREA: = Rect2 (20, 10, 64, 48)
 CENTER: = Vector2 (52, 34)
 ODD_AREA: = Rect2 (20, 10, 65, 49)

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


 setup_area (project: SpritesheetEditor, area: = AREA):
 canvas = project.main_canvas
 .input_canvas_fit_childs.request_set_value (False)
 wait (1)
 .input_area_position.request_set_value (area.position)
 .input_area_size.request_set_value (area.size)
 wait (2)

 setup_anim (project: SpritesheetEditor) -> PixelOverAnimation:
 .create_po_object ('animation', True, {'name': 'anim'})
 wait (2)
 .input_rest_pose_mode_data.request_set_value (1)
 wait (2)
 project.current_animation

 raw (project: SpritesheetEditor) -> Transform2D:
 Transform2D (0, project.get_canvas_offset ())

 view (m) -> Transform2D:
 m.po_node.get_view_transform ()

 world_viewports (layer_node) -> Array:
 [layer_node.viewport, layer_node.viewport_buffer, layer_node.viewport_depth_buffer, layer_node.viewport_clipping_mask]

 vps_use (layer_node, xform: Transform2D) -> bool:
 vp in world_viewports (layer_node):
  ! vp.canvas_transform.is_equal_approx (xform):
   False
 True

 cameras_enabled (layer_node) -> bool:
 c in layer_node.cameras_2d:
  ! c.enabled:
   False
 True

 set_raw_mode (project: SpritesheetEditor, value: bool):
 .po_project_settings_manager.input_view_camera_result.request_set_value (! value)
 wait (3)

 test_view_math (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 setup_area (project)
 ('frame_rect', project.get_camera_frame_rect (), AREA)
 .input_object_position.request_set_value (Vector2 (100, 50))
 .input_camera_zoom.request_set_value (2.0)
 .input_layer_camera.request_set_value (cam)
 wait (3)
 v: = view (l2)
 ('cam_to_center', (v * Vector2 (100, 50)).is_equal_approx (CENTER), True)
 ('zoom', (v * Vector2 (101, 50)).is_equal_approx (Vector2 (54, 34)), True)
 ('compute_view', v.is_equal_approx (cam.compute_view_transform (AREA)), True)
 .input_object_rotation.request_set_value (90.0)
 wait (3)
 ('rotation', (view (l2) * Vector2 (101, 50)).is_equal_approx (Vector2 (52, 32)), True)
 vp in world_viewports (l2.po_node):
  ('vp_uses_view_' + vp.name, vp.canvas_transform.is_equal_approx (view (l2)), True)
 .input_object_rotation.request_set_value (0.0)
 .input_camera_zoom.request_set_value (1.0)
 .input_object_position.request_set_value (Vector2 (100.4, 50.6))
 wait (3)
 ('snap_on', (view (l2) * Vector2 (100, 51)).is_equal_approx (CENTER), True)
 .input_camera_pixel_snap.request_set_value (False)
 wait (3)
 ('snap_off', (view (l2) * Vector2 (100.4, 50.6)).is_equal_approx (CENTER), True)


 get_tree ().create_timer (0.5).timeout
 cam_view: = view (l2)
 ._delete ([cam])
 wait (3)
 ('deleted_camera_raw', view (l2), raw (project))
 ('deleted_camera_cameras_on', cameras_enabled (l2.po_node), True)
 .undo ()
 wait (3)
 ('undo_delete_active', l2.active_camera, cam)
 ('undo_delete_view_back', l2.po_node.has_view_transform () and view (l2).is_equal_approx (cam_view), True)
 ('undo_delete_vps', vps_use (l2.po_node, view (l2)), True)

 is_whole (v: Vector2) -> bool:
 v == v.floor ()


 test_odd_area_snap (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 setup_area (project, ODD_AREA)
 ('odd_frame_rect', project.get_camera_frame_rect (), ODD_AREA)
 ('odd_center_half_pixel', ODD_AREA.get_center (), Vector2 (52.5, 34.5))

 origins: = []
 cx in [52, 53, 54, 55]:
  .input_object_position.request_set_value (Vector2 (cx, 30))
  cx == 52:
   .input_layer_camera.request_set_value (cam)
  wait (3)
  .push_back (view (l2).origin)
 ('odd_snap_origins_whole', origins.all (func (o): return is_whole (o)), True)
 ('odd_snap_origins', origins, [Vector2 (1, 5), Vector2 (0, 5), Vector2 (-1, 5), Vector2 (-2, 5)])
 steps: = []
 i in 3:
  .push_back (origins [i + 1] - origins [i])
 ('odd_snap_1px_steps', steps, [Vector2 (-1, 0), Vector2 (-1, 0), Vector2 (-1, 0)])

 ('odd_snap_camera_near_center', view (l2) * Vector2 (55, 30), Vector2 (53, 35))

 .input_camera_zoom.request_set_value (2.0)
 wait (3)
 ('odd_snap_zoom2_origin', view (l2).origin, Vector2 (-57, -25))
 .input_object_rotation.request_set_value (30.0)
 wait (3)
 ('odd_snap_rotated_whole', is_whole (view (l2).origin), True)

 .input_object_rotation.request_set_value (0.0)
 .input_camera_zoom.request_set_value (1.0)
 .input_camera_pixel_snap.request_set_value (False)
 .input_object_position.request_set_value (Vector2 (52.3, 30.7))
 wait (3)
 exact: = Transform2D (0.0, Vector2 (1, 1), 0.0, ODD_AREA.get_center ()) * Transform2D (0.0, - Vector2 (52.3, 30.7))
 ('odd_snap_off_exact', view (l2).is_equal_approx (exact), True)
 ('odd_snap_off_sub_pixel', is_whole (view (l2).origin), False)
 ('odd_snap_off_camera_on_center', (view (l2) * Vector2 (52.3, 30.7)).is_equal_approx (ODD_AREA.get_center ()), True)

 test_raw_matches_legacy (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 child = project.create_po_object ('shader2dlayer', False, {'parent': l2})
 s = project.create_po_object ('node2d', False, {'parent': l2})
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 setup_area (project)
 .input_object_position.request_set_value (Vector2 (13.5, -7))
 .input_object_position.request_set_value (Vector2 (-60, 25))
 .input_camera_zoom.request_set_value (3.0)
 wait (3)
 off: Vector2 = project.get_canvas_offset ()

 ('raw_view', view (l2), Transform2D (0, project.get_canvas_offset ()))
 ('raw_camera_offset', l2.po_node.cameras_2d [0].offset, - project.get_canvas_offset ())
 ('raw_cameras_on', cameras_enabled (l2.po_node), True)
 ('raw_vps', vps_use (l2.po_node, raw (project)), True)
 ('raw_position_on_canvas', s.get_position_on_canvas (), s.get_global_position () + off)
 ('raw_child_no_comp', child.po_node.sprite_result.transform, Transform2D.IDENTITY)
 ('raw_top_no_comp', l2.po_node.sprite_result.transform, Transform2D.IDENTITY)

 .input_layer_camera.request_set_value (cam)
 wait (3)
 v: = view (l2)
 ('camera_view_set', v.is_equal_approx (cam.compute_view_transform (AREA)), True)
 ('camera_vps', vps_use (l2.po_node, v), True)
 ('camera_position_on_canvas', s.get_position_on_canvas ().is_equal_approx (v * s.get_global_position ()), True)

 set_raw_mode (project, True)
 ('raw_mode_view', view (l2), Transform2D (0, project.get_canvas_offset ()))
 ('raw_mode_camera_offset', l2.po_node.cameras_2d [0].offset, - project.get_canvas_offset ())
 ('raw_mode_cameras_on', cameras_enabled (l2.po_node), True)
 ('raw_mode_vps', vps_use (l2.po_node, raw (project)), True)
 ('raw_mode_position_on_canvas', s.get_position_on_canvas (), s.get_global_position () + off)
 ('raw_mode_child_no_comp', child.po_node.sprite_result.transform, Transform2D.IDENTITY)
 ('raw_mode_child_view', view (child), Transform2D (0, project.get_canvas_offset ()))

 test_nested (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 cam_a = project.create_po_object ('camera2d', False, {'parent': l2})
 mask = project.create_po_object ('shader2dlayer', False, {'parent': l2})
 child2 = project.create_po_object ('shader2dlayer', False, {'parent': l2})
 cam_b = project.create_po_object ('camera2d', False, {'parent': child2})
 l3 = project.create_po_object ('shader3dlayer', False, {'parent': l2})
 wait (3)
 setup_area (project)
 .input_object_name.request_set_value ('mask')
 .input_object_name.request_set_value ('child2')
 .input_layer_clipping_mask.request_set_value (True)
 .input_object_position.request_set_value (Vector2 (100, 50))
 .input_camera_zoom.request_set_value (2.0)
 .input_object_position.request_set_value (Vector2 (-30, 20))
 .input_object_rotation.request_set_value (30.0)
 .input_layer_camera.request_set_value (cam_a)
 .input_layer_camera.request_set_value (cam_b)
 wait (3)
 ('mask_inherits_view', view (mask).is_equal_approx (view (l2)), True)
 ('child2_own_view', view (child2).is_equal_approx (cam_b.compute_view_transform (AREA)), True)
 ch in [mask, child2]:
  net = view (l2) * ch.po_node.sprite_result.transform
  ('no_stack_' + ch.get_object_name (), net.is_equal_approx (Transform2D (0, project.get_canvas_offset ())), True)

 ('3d_child_no_camera', l3.active_camera, None)
 ('no_stack_3d_child', (view (l2) * l3.po_node.sprite_result.transform).is_equal_approx (raw (project)), True)
 ('top_layer_no_comp', l2.po_node.sprite_result.transform, Transform2D.IDENTITY)

 .input_object_position.request_set_value (Vector2 (-10, 20))
 wait (3)
 ('child2_follows_own', view (child2).is_equal_approx (cam_b.compute_view_transform (AREA)), True)
 ('no_stack_after_child_move', (view (l2) * child2.po_node.sprite_result.transform).is_equal_approx (raw (project)), True)

 .input_object_position.request_set_value (Vector2 (80, 40))
 wait (3)
 ('mask_follows_parent', view (mask).is_equal_approx (cam_a.compute_view_transform (AREA)), True)
 ('no_stack_after_parent_move', (view (l2) * mask.po_node.sprite_result.transform).is_equal_approx (raw (project)), True)

 late = project.create_po_object ('shader2dlayer', False, {'parent': l2})
 wait (3)
 ('late_child_inherits', view (late).is_equal_approx (view (l2)), True)
 ('late_child_no_stack', (view (l2) * late.po_node.sprite_result.transform).is_equal_approx (raw (project)), True)

 set_raw_mode (project, True)
 ch in [mask, child2, l3, late]:
  ('raw_no_comp_' + str (ch.get_index ()), ch.po_node.sprite_result.transform, Transform2D.IDENTITY)

 test_moved_layer (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 other = project.create_po_object ('shader2dlayer', False)
 wait (3)
 setup_area (project)
 .input_object_position.request_set_value (Vector2 (100, 50))
 .input_camera_zoom.request_set_value (2.0)
 .input_layer_camera.request_set_value (cam)
 wait (3)
 ('other_raw_before_move', view (other), raw (project))
 .po_move (l2)
 wait (3)
 ('moved_inherits', view (other).is_equal_approx (view (l2)), True)
 ('moved_no_stack', (view (l2) * other.po_node.sprite_result.transform).is_equal_approx (raw (project)), True)
 .po_move (project.main_canvas)
 wait (3)
 ('moved_back_raw', view (other), raw (project))
 ('moved_back_no_comp', other.po_node.sprite_result.transform, Transform2D.IDENTITY)

 test_frame_change_updates_view (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 mask = project.create_po_object ('shader2dlayer', False, {'parent': l2})
 wait (3)
 setup_area (project)
 cam_pos: = Vector2 (100, 50)
 .input_object_position.request_set_value (cam_pos)
 .input_layer_camera.request_set_value (cam)
 wait (3)
 ('frame_before', (view (l2) * cam_pos).is_equal_approx (CENTER), True)
 .main_canvas.input_area_position.request_set_value (Vector2.ZERO)
 .main_canvas.input_area_size.request_set_value (Vector2 (100, 100))
 wait (3)
 ('frame_follow', (view (l2) * cam_pos).is_equal_approx (Vector2 (50, 50)), True)
 ('frame_follow_child', view (mask).is_equal_approx (view (l2)), True)

 .main_canvas.input_canvas_fit_childs.request_set_value (True)
 wait (3)
 ('fit_children_full_canvas', (view (l2) * cam_pos).is_equal_approx (project.get_canvas_max_size () / 2), True)

 .main_canvas.input_canvas_max_size.request_set_value (Vector2 (200, 120))
 wait (3)
 ('canvas_size_follow', (view (l2) * cam_pos).is_equal_approx (Vector2 (100, 60)), True)
 ('canvas_size_no_stack', (view (l2) * mask.po_node.sprite_result.transform).is_equal_approx (raw (project)), True)

 test_parent_move_updates_view (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 p = project.create_po_object ('node2d', False, {'parent': l2})
 cam = project.create_po_object ('camera2d', False, {'parent': p})
 wait (3)
 setup_area (project)
 cam_pos: = Vector2 (100, 50)
 .input_object_position.request_set_value (cam_pos)
 .input_layer_camera.request_set_value (cam)
 wait (3)
 anim: = await setup_anim (project)
 .animation_hud.add_key (p, p.input_object_position, -1, True, Vector2.ZERO, anim, 0.0)
 .animation_hud.add_key (p, p.input_object_position, -1, True, Vector2 (40, 0), anim, 1.0)
 wait (2)
 .animation_hud.set_animation_position (0.0)
 wait (3)
 ('follow_parent_start', (view (l2) * cam_pos).is_equal_approx (CENTER), True)
 .animation_hud.set_animation_position (1.0)
 wait (3)
 ('follow_parent', (view (l2) * (cam_pos + Vector2 (40, 0))).is_equal_approx (CENTER), True)
 .animation_hud.set_animation_position (0.5)
 wait (3)
 ('follow_parent_half', (view (l2) * (cam_pos + Vector2 (20, 0))).is_equal_approx (CENTER), True)

 test_camera_in_other_layer (project: SpritesheetEditor):
 la = project.create_po_object ('shader2dlayer', False)
 lb = project.create_po_object ('shader2dlayer', False)
 cam = project.create_po_object ('camera2d', False, {'parent': lb})
 wait (3)
 setup_area (project)
 .input_object_position.request_set_value (Vector2 (100, 50))
 .input_camera_zoom.request_set_value (2.0)
 .input_object_rotation.request_set_value (30.0)

 .input_camera_pixel_snap.request_set_value (False)
 .input_layer_camera.request_set_value (cam)
 wait (3)
 ('other_layer_center', (view (la) * Vector2 (100, 50)).is_equal_approx (CENTER), True)
 ('other_layer_same_view', view (la).is_equal_approx (cam.compute_view_transform (AREA)), True)
 ('owner_layer_raw', view (lb), raw (project))
 .input_object_position.request_set_value (Vector2 (90, 50))
 wait (3)
 ('other_layer_follows', (view (la) * Vector2 (90, 50)).is_equal_approx (CENTER), True)

 square_image (color: Color, size: = 4) -> Image:
 img: = Image.create_empty (size, size, False, Image.FORMAT_RGBA8)
 .fill (color)
 img

 test_sub_layer_follows_view (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 s = project.create_po_object ('sprite', False, {'parent': l2, 'create_shader': True})
 wait (3)
 .input_image.set_value (square_image (Color.RED))
 setup_area (project)
 wait (3)
 ('sub_exists', is_instance_valid (s.sub_po_layer), True)
 ! is_instance_valid (s.sub_po_layer):
  
 g_raw: Transform2D = s.sub_po_layer.sprite_result.global_transform
 ('sub_raw_view', s.sub_po_layer.get_view_transform (), raw (project))
 .input_object_position.request_set_value (Vector2 (100, 50))
 .input_camera_zoom.request_set_value (2.0)
 .input_layer_camera.request_set_value (cam)
 wait (3)
 ('sub_view', s.sub_po_layer.get_view_transform ().is_equal_approx (view (l2)), True)
 ('sub_vps', vps_use (s.sub_po_layer, view (l2)), True)
 ('sub_no_stack', (view (l2) * s.sub_po_layer.sprite_result.global_transform).is_equal_approx (Transform2D (0, project.get_canvas_offset ()) * g_raw), True)

 .input_object_position.request_set_value (Vector2 (7, 3))
 wait (3)
 ('sub_view_after_move', s.sub_po_layer.get_view_transform ().is_equal_approx (view (l2)), True)
 ('sub_no_stack_after_move', (view (l2) * s.sub_po_layer.sprite_result.global_transform).is_equal_approx (raw (project)), True)

 s2 = project.create_po_object ('sprite', False, {'parent': l2})
 wait (3)
 .create_shader_manager ('', s2)
 wait (3)
 ('late_sub_exists', is_instance_valid (s2.sub_po_layer), True)
 is_instance_valid (s2.sub_po_layer):
  ('late_sub_view', s2.sub_po_layer.get_view_transform ().is_equal_approx (view (l2)), True)
  ('late_sub_no_stack', (view (l2) * s2.sub_po_layer.sprite_result.global_transform).is_equal_approx (raw (project)), True)

 set_raw_mode (project, True)
 ('sub_raw_mode_view', s.sub_po_layer.get_view_transform (), raw (project))
 ('sub_raw_mode_no_comp', s.sub_po_layer.sprite_result.transform, Transform2D.IDENTITY)
 ('sub_raw_mode_cameras_on', cameras_enabled (s.sub_po_layer), True)

 test_gradient_follows_view (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 grad = project.create_po_object ('gradient2d', False, {'parent': l2})
 wait (3)
 setup_area (project)
 .input_object_position.request_set_value (Vector2 (30, 20))
 .input_object_rotation.request_set_value (45.0)
 shader = l2.input_shader_manager.get_value ()
 .input_shader_inline_gradient2d.request_set_value (grad)
 wait (3)
 mat: ShaderMaterial = l2.po_node.sprite_indexed.material
 size: = Vector2 (l2.po_node.viewport.size)
 g: Transform2D = grad.get_global_transform ()
 ('gradient_raw_origin', mat.get_shader_parameter ('inline_gradient_transform_origin'), (g.origin - l2.po_node.sprite_result.offset) / size)
 .input_object_position.request_set_value (Vector2 (100, 50))
 .input_camera_zoom.request_set_value (2.0)
 .input_object_rotation.request_set_value (30.0)
 .input_layer_camera.request_set_value (cam)
 wait (3)
 v: = view (l2)
 ('gradient_follows_view', (mat.get_shader_parameter ('inline_gradient_transform_origin') as Vector2).is_equal_approx ((v * g.origin) / size), True)
 ('gradient_basis_follows_view', (mat.get_shader_parameter ('inline_gradient_transform_x') as Vector2).is_equal_approx (v.basis_xform (g.x)), True)
 set_raw_mode (project, True)
 ('gradient_raw_mode_origin', mat.get_shader_parameter ('inline_gradient_transform_origin'), (g.origin - l2.po_node.sprite_result.offset) / size)

 find_by_name (project: SpritesheetEditor, object_name: String):
 k in project.get_po_children_recursive ():
  k.get_object_name () == object_name:
   k
 None

 reload (project: SpritesheetEditor, save_path: String) -> SpritesheetEditor:
 ._save_project (project.get_po_children_recursive (), project.get_all_animations (True), save_path)
 reloaded: SpritesheetEditor = await new_project ()
 .load_project (save_path)
 waited: = 0
 reloaded.loading and waited < 1200:
  wait (1)
  += 1
 wait (10)
 reloaded

 test_reload_view (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 mask = project.create_po_object ('shader2dlayer', False, {'parent': l2})
 wait (3)
 setup_area (project)
 .input_object_name.request_set_value ('cr_layer')
 .input_object_name.request_set_value ('cr_mask')
 .input_object_name.request_set_value ('cr_cam')
 .input_object_position.request_set_value (Vector2 (100, 50))
 .input_camera_zoom.request_set_value (2.0)
 .input_object_rotation.request_set_value (30.0)

 .input_camera_pixel_snap.request_set_value (False)
 .input_layer_camera.request_set_value (cam)
 wait (3)
 save_path: = ProjectSettings.globalize_path ('user://resources/cr_reload.pixelover')
 reloaded = await reload (project, save_path)
 rl2 = find_by_name (reloaded, 'cr_layer')
 rmask = find_by_name (reloaded, 'cr_mask')
 rcam = find_by_name (reloaded, 'cr_cam')
 ('reload_found', rl2 != None and rmask != None and rcam != None, True)
 rl2 and rmask and rcam:
  ('reload_frame', reloaded.get_camera_frame_rect (), AREA)
  ('reload_view', view (rl2).is_equal_approx (rcam.compute_view_transform (AREA)) and (view (rl2) * Vector2 (100, 50)).is_equal_approx (CENTER), True)
  ('reload_vps', vps_use (rl2.po_node, view (rl2)), True)
  ('reload_mask_inherits', view (rmask).is_equal_approx (view (rl2)), True)
  ('reload_mask_no_stack', (view (rl2) * rmask.po_node.sprite_result.transform).is_equal_approx (raw (reloaded)), True)
 .remove_absolute (save_path)
 .queue_free ()
 wait (3)

 test_no_rerender_on_same_view (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 child = project.create_po_object ('shader2dlayer', False, {'parent': l2})
 s = project.create_po_object ('sprite', False, {'parent': l2, 'create_shader': True})
 wait (3)
 setup_area (project)
 .input_object_position.request_set_value (Vector2 (100, 50))
 .input_layer_camera.request_set_value (cam)
 wait (20)
 nodes: = [l2.po_node, child.po_node]
 is_instance_valid (s.sub_po_layer):
  .push_back (s.sub_po_layer)
 idle: = nodes.all (func (n): return n.must_update_viewport_pass == -1)
 ('idle_before', idle, True)
 .apply_camera ()
 .update_layer_cameras ()
 ('same_view_no_rerender', nodes.all (func (n): return n.must_update_viewport_pass == -1), True)

 n in nodes:
  .set_view_transform (n.get_view_transform ())
 ('same_view_set_no_rerender', nodes.all (func (n): return n.must_update_viewport_pass == -1), True)


 before: = view (l2)
 .main_canvas.input_area_position.set_value (AREA.position + Vector2 (2, 0))
 ('changed_view_now', view (l2).is_equal_approx (Transform2D (0, Vector2 (2, 0)) * before), True)
 ('changed_view_schedules_render', nodes.all (func (n): return n.must_update_viewport_pass >= 0), True)
 wait (20)
 ('changed_view_rendered_idle', nodes.all (func (n): return n.must_update_viewport_pass == -1), True)

 .input_object_position.request_set_value (Vector2 (101, 50))
 wait (1)
 ('changed_view_rerenders', view (l2).is_equal_approx (cam.compute_view_transform (project.get_camera_frame_rect ())), True)


 block_rect (v: Transform2D, rect: Rect2) -> Rect2:
 a: = v * rect.position
 b: = v * rect.end
 Rect2 (Vector2 (minf (a.x, b.x), minf (a.y, b.y)), (b - a).abs ())

 render_layer (project: SpritesheetEditor, l2) -> Image:
 wait (25)
 l2.get_viewport_data (Global.View.PREVIEW)


 block_all (img: Image, p: Vector2i, size: int, cond: Callable) -> bool:
 y in size:
  x in size:
   ! cond.call (img.get_pixel (p.x + x, p.y + y)):
    False
 True


 ring_all (img: Image, p: Vector2i, size: int, dist: int, cond: Callable) -> bool:
 i in size:
  q in [Vector2i (p.x + i, p.y - dist), Vector2i (p.x + i, p.y + size - 1 + dist), Vector2i (p.x - dist, p.y + i), Vector2i (p.x + size - 1 + dist, p.y + i)]:
   ! cond.call (img.get_pixelv (q)):
    False
 True

 is_transparent (c: Color) -> bool:
 c.a == 0.0


 test_pixels_odd_area (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 wait (3)
 .create_shader_manager ('', l2)
 s = project.create_po_object ('sprite', False, {'parent': l2})
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 setup_area (project, ODD_AREA)
 color: = Color (1, 0, 0, 1)
 .input_image.set_value (square_image (color))
 .input_object_position.request_set_value (Vector2 (100, 50))
 .input_object_scale.request_set_value (Vector2 (100, 100))
 wait (3)
 rect: Rect2 = s.get_global_rect ()
 .input_object_position.request_set_value (rect.get_center ())
 .input_camera_zoom.request_set_value (2.0)
 .input_layer_camera.request_set_value (cam)
 img: Image = await render_layer (project, l2)
 block: = block_rect (view (l2), rect)

 ('pixels_odd_block_whole_8x8', block, Rect2 (49, 31, 8, 8))
 p: = Vector2i (block.position)
 ('pixels_odd_block_sprite_color', block_all (img, p, 8, func (c): return c == color), True)
 ('pixels_odd_block_hard_edges', ring_all (img, p, 8, 1, is_transparent), True)



 test_pixels_sub_layer (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 wait (3)
 .create_shader_manager ('', l2)
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 setup_area (project)
 .input_object_position.request_set_value (Vector2 (100, 50))
 .input_camera_zoom.request_set_value (2.0)
 .input_layer_camera.request_set_value (cam)
 wait (3)
 s = project.create_po_object ('sprite', False, {'parent': l2, 'create_shader': True})
 wait (3)
 color: = Color (0, 0, 1, 1)
 .input_image.set_value (square_image (color))
 .input_object_position.request_set_value (Vector2 (110, 50))
 .input_object_scale.request_set_value (Vector2 (100, 100))
 own_shader = s.input_shader_manager.get_value ()
 ('pixels_sub_has_shader', own_shader != None and is_instance_valid (s.sub_po_layer), True)
 own_shader == None:
  
 .input_shader_outline_enable.request_set_value (True)
 img: Image = await render_layer (project, l2)
 block: = block_rect (view (l2), s.get_global_rect ())

 ('pixels_sub_block_at_frame_pos', block, Rect2 (CENTER + Vector2 (20, 0) - Vector2 (4, 4), Vector2 (8, 8)))
 p: = Vector2i (block.position)
 outline_color: Color = own_shader.input_shader_outline_color.get_value ()
 ('pixels_sub_block_color', block_all (img, p, 8, func (c): return c == color), True)
 ('pixels_sub_outline_1px', ring_all (img, p, 8, 1, func (c): return c.is_equal_approx (outline_color)), True)
 ('pixels_sub_outline_not_2px', ring_all (img, p, 8, 2, is_transparent), True)




 test_pixels_pixelate (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 wait (3)
 shader = project.create_shader_manager ('', l2)
 s = project.create_po_object ('sprite', False, {'parent': l2})
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 setup_area (project)
 gray: = Color (0.5, 0.5, 0.5, 1)
 .input_image.set_value (square_image (gray))
 .input_object_position.request_set_value (Vector2 (100, 50))
 .input_object_scale.request_set_value (Vector2 (100, 100))
 .input_object_position.request_set_value (Vector2 (100, 50))
 .input_camera_zoom.request_set_value (2.0)
 .input_layer_camera.request_set_value (cam)
 palette: = [Color (0, 0, 0, 1), Color (1, 1, 1, 1)]
 .input_shader_palette.request_set_value (PackedColorArray (palette))
 .input_shader_indexed.request_set_value (True)
 .input_shader_dithering_enable.request_set_value (True)
 .input_shader_dithering_amount.request_set_value (100.0)
 img: Image = await render_layer (project, l2)
 block: = block_rect (view (l2), s.get_global_rect ())
 ('pixels_pixelate_block', block, Rect2 (CENTER - Vector2 (4, 4), Vector2 (8, 8)))
 p: = Vector2i (block.position)
 in_palette: = func (c: Color): return palette.any (func (pc): return pc == c)
 ('pixels_pixelate_palette_only', block_all (img, p, 8, in_palette), True)
 ('pixels_pixelate_hard_edges', ring_all (img, p, 8, 1, is_transparent), True)
 both: = 0
 mixed_cells: = 0
 cy in 4:
  cx in 4:
   cell: = [img.get_pixel (p.x + cx * 2, p.y + cy * 2), img.get_pixel (p.x + cx * 2 + 1, p.y + cy * 2), img.get_pixel (p.x + cx * 2, p.y + cy * 2 + 1), img.get_pixel (p.x + cx * 2 + 1, p.y + cy * 2 + 1)]
   cell.any (func (c): return c != cell [0]):
    += 1
 y in 8:
  x in 8:
   img.get_pixel (p.x + x, p.y + y) == palette [1]:
    += 1
 ('pixels_pixelate_dithered', both > 0 and both < 64, True)
 ('pixels_pixelate_grid_is_output_pixels', mixed_cells > 0, True)

 .input_object_rotation.request_set_value (30.0)
 = await render_layer (project, l2)
 area_ok: = True
 y in range (int (CENTER.y) - 8, int (CENTER.y) + 8):
  x in range (int (CENTER.x) - 8, int (CENTER.x) + 8):
   c: = img.get_pixel (x, y)
   ! (c.a == 0.0 or in_palette.call (c)):
    = False
 ('pixels_pixelate_rotated_hard', area_ok, True)

 test_pixels (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 wait (3)
 shader = project.create_shader_manager ('', l2)
 s = project.create_po_object ('sprite', False, {'parent': l2})
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 setup_area (project)
 color: = Color (1, 0, 0, 1)
 .input_image.set_value (square_image (color))
 .input_object_position.request_set_value (Vector2 (100, 50))
 .input_object_scale.request_set_value (Vector2 (100, 100))
 wait (3)
 rect: Rect2 = s.get_global_rect ()
 ('pixels_sprite_4x4', rect.size, Vector2 (4, 4))
 .input_object_position.request_set_value (rect.get_center ())
 .input_camera_zoom.request_set_value (2.0)
 .input_layer_camera.request_set_value (cam)
 img: Image = await render_layer (project, l2)
 block: = block_rect (view (l2), rect)
 ('pixels_block_8x8_at_center', block, Rect2 (CENTER - Vector2 (4, 4), Vector2 (8, 8)))
 p: = Vector2i (block.position)
 inside_ok: = True
 y in 8:
  x in 8:
   img.get_pixel (p.x + x, p.y + y) != color:
    = False
 ('pixels_block_sprite_color', inside_ok, True)
 outside_ok: = True
 i in 8:
  q in [Vector2i (p.x + i, p.y - 1), Vector2i (p.x + i, p.y + 8), Vector2i (p.x - 1, p.y + i), Vector2i (p.x + 8, p.y + i)]:
   img.get_pixelv (q).a != 0.0:
    = False
 ('pixels_block_hard_edges', outside_ok, True)

 .input_shader_outline_enable.request_set_value (True)
 = await render_layer (project, l2)
 outline_color: Color = shader.input_shader_outline_color.get_value ()
 = True
 y in 8:
  x in 8:
   img.get_pixel (p.x + x, p.y + y) != color:
    = False
 ('pixels_outline_block_kept', inside_ok, True)
 ring1_ok: = True
 ring2_ok: = True
 i in 8:
  q in [Vector2i (p.x + i, p.y - 1), Vector2i (p.x + i, p.y + 8), Vector2i (p.x - 1, p.y + i), Vector2i (p.x + 8, p.y + i)]:
   ! img.get_pixelv (q).is_equal_approx (outline_color):
    = False
  q in [Vector2i (p.x + i, p.y - 2), Vector2i (p.x + i, p.y + 9), Vector2i (p.x - 2, p.y + i), Vector2i (p.x + 9, p.y + i)]:
   img.get_pixelv (q).a != 0.0:
    = False
 ('pixels_outline_1px', ring1_ok, True)
 ('pixels_outline_not_2px', ring2_ok, True)

 .input_shader_outline_enable.request_set_value (False)
 child = project.create_po_object ('shader2dlayer', False, {'parent': l2})
 wait (3)
 .create_shader_manager ('', child)
 .po_move (child)
 wait (3)
 ('pixels_child_inherits', child.active_camera, cam)
 = await render_layer (project, l2)
 = True
 y in 8:
  x in 8:
   img.get_pixel (p.x + x, p.y + y) != color:
    = False
 ('pixels_child_block_at_center', inside_ok, True)
 = True
 i in 8:
  q in [Vector2i (p.x + i, p.y - 1), Vector2i (p.x + i, p.y + 8), Vector2i (p.x - 1, p.y + i), Vector2i (p.x + 8, p.y + i)]:
   img.get_pixelv (q).a != 0.0:
    = False
 ('pixels_child_not_stacked', outside_ok, True)

 set_raw_mode (project, True)
 = await render_layer (project, l2)
 raw_block: = block_rect (raw (project), rect)
 rp: = Vector2i (raw_block.position)
 ('pixels_raw_block_4x4', raw_block.size, Vector2 (4, 4))
 ('pixels_raw_block_color', img.get_pixel (rp.x + 1, rp.y + 1) == color and img.get_pixel (rp.x + 3, rp.y + 3) == color, True)


 run (test: Callable):
 project: = await new_project ()
 test.call (project)
 is_instance_valid (project):
  .queue_free ()
 wait (3)

 _ready ():
 .load_settings ()
 .start_session ()
 run (test_view_math)
 run (test_odd_area_snap)
 run (test_raw_matches_legacy)
 run (test_nested)
 run (test_moved_layer)
 run (test_frame_change_updates_view)
 run (test_parent_move_updates_view)
 run (test_camera_in_other_layer)
 run (test_sub_layer_follows_view)
 run (test_gradient_follows_view)
 run (test_reload_view)
 run (test_no_rerender_on_same_view)
 DisplayServer.get_name () != 'headless':
  run (test_pixels)
  run (test_pixels_odd_area)
  run (test_pixels_sub_layer)
  run (test_pixels_pixelate)
 :
  ('SKIP: test_pixels needs the real renderer (run without --headless)')
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)