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

 pause ():
 get_tree ().create_timer (0.5).timeout

 new_project () -> SpritesheetEditor:
 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 wait (2)
 project

 warning (alpha: float) -> Color:
 c: Color = Settings.theme_color_warning.get_value ()
 .a = alpha
 c

 set_raw_mode (project: SpritesheetEditor, raw: bool):
 .po_project_settings_manager.input_view_camera_result.request_set_value (! raw)
 wait (3)


 box_colors (cam) -> Array:
 tool = cam.transform_tooltip
 [tool._get_box_color (False), tool._get_box_color (True)]

 test_2d (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 cam_a = project.create_po_object ('camera2d', False, {'parent': l2})
 cam_b = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (4)
 tool_a = cam_a.transform_tooltip
 ('tool_exists', is_instance_valid (tool_a) and is_instance_valid (cam_b.transform_tooltip), True)
 normal: = [tool_a.unselected_color, tool_a.selected_color]
 ('none_not_assigned', [cam_a.is_assigned (), cam_b.is_assigned ()], [False, False])
 ('none_normal_box', box_colors (cam_a), normal)

 ('unselected_frame_shown', [tool_a.visible, tool_a.modulate.a], [True, 0.5])
 .request_selection (True, True)
 wait (3)
 ('selected_frame_full', tool_a.modulate.a, 1.0)
 .request_selection (False, True)
 wait (3)
 ('deselected_frame_shown', [tool_a.selected, tool_a.modulate.a], [False, 0.5])


 draws: = [0]
 .draw.connect (func (): draws [0] += 1)
 pause ()
 .input_layer_camera.request_set_value (cam_a)
 wait (4)
 ('assigned_layer_var', l2.assigned_camera == cam_a, True)
 ('assigned', [cam_a.is_assigned (), cam_b.is_assigned ()], [True, False])
 ('assigned_warning_box', box_colors (cam_a), [warning (normal [0].a), warning (normal [1].a)])
 ('other_normal_box', box_colors (cam_b), normal)

 ('assigned_hidden_camera_result', tool_a.visible, False)


 [0] = 0
 pause ()
 .input_layer_camera.request_set_value (cam_b)
 wait (4)
 ('switch_assigned', [cam_a.is_assigned (), cam_b.is_assigned ()], [False, True])
 ('switch_old_normal', box_colors (cam_a), normal)
 ('switch_old_redrawn', draws [0] > 0, True)


 set_raw_mode (project, True)
 ('raw_assigned', cam_b.is_assigned (), True)
 ('raw_tool_visible', cam_b.transform_tooltip.visible, True)
 ('raw_warning_box', box_colors (cam_b) [0], warning (normal [0].a))
 [0] = 0
 pause ()
 .input_layer_camera.request_set_value (cam_a)
 wait (4)
 ('raw_assigned_redrawn', [cam_a.is_assigned (), tool_a.visible, draws [0] > 0], [True, True, True])
 set_raw_mode (project, False)


 l2b = project.create_po_object ('shader2dlayer', False, {'parent': l2})
 cam_c = project.create_po_object ('camera2d', False, {'parent': l2b})
 wait (4)
 pause ()
 .input_layer_camera.request_set_value (None)
 wait (3)
 pause ()
 .input_layer_camera.request_set_value (cam_c)
 wait (4)
 ('nested_assigned', [cam_b.is_assigned (), cam_c.is_assigned ()], [False, True])
 pause ()
 .input_layer_camera.request_set_value (None)
 wait (3)
 pause ()
 .input_layer_camera.request_set_value (cam_a)
 wait (4)
 ('inherited_assigned', [l2b.get_assigned_camera () == cam_a, cam_a.is_assigned (), cam_c.is_assigned ()], [True, True, False])


 .create_po_object ('animation', True, {'name': 'anim'})
 wait (2)
 .input_rest_pose_mode_data.request_set_value (1)
 wait (2)
 anim = project.current_animation
 .animation_hud.add_key (l2, l2.input_layer_camera, -1, True, cam_a, anim, 0.0)
 .animation_hud.add_key (l2, l2.input_layer_camera, -1, True, cam_b, anim, 0.5)
 wait (2)
 .animation_hud.set_animation_position (0.25)
 wait (3)
 ('cut_a', [cam_a.is_assigned (), cam_b.is_assigned (), l2.assigned_camera == cam_a], [True, False, True])
 ('cut_a_box', box_colors (cam_b), normal)
 [0] = 0
 .animation_hud.set_animation_position (0.75)
 wait (3)
 ('cut_b', [cam_a.is_assigned (), cam_b.is_assigned (), l2.assigned_camera == cam_b], [False, True, True])
 ('cut_b_box', box_colors (cam_b) [0], warning (normal [0].a))
 ('cut_old_redrawn', draws [0] > 0, True)

 test_3d (project: SpritesheetEditor):
 l3 = project.create_po_object ('shader3dlayer', False)
 cam3 = project.create_po_object ('camera3d', False, {'parent': l3})
 wait (4)
 tool = cam3.transform_tooltip
 ('3d_not_assigned', [cam3.is_assigned (), tool._get_camera_box_color (tool.unselected_color)], [False, tool.unselected_color])
 pause ()
 .input_layer_camera.request_set_value (cam3)
 wait (4)
 ('3d_assigned', cam3.is_assigned (), True)
 ('3d_warning_frustum', tool._get_camera_box_color (tool.unselected_color), warning (tool.unselected_color.a))

 test_deleted_layer (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 cam = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (4)
 .input_layer_camera.request_set_value (cam)
 wait (4)
 ('del_before', cam.is_assigned (), True)

 l_other = project.create_po_object ('shader2dlayer', False)
 cam_other = project.create_po_object ('camera2d', False, {'parent': l_other})
 wait (4)
 pause ()
 .input_layer_camera.request_set_value (cam_other)
 wait (4)
 ('del_cross_layer', cam_other.is_assigned (), True)
 draws: = [0]
 .transform_tooltip.draw.connect (func (): draws [0] += 1)
 pause ()
 ._delete ([l2])
 wait (4)
 ('del_layer_deleted', l2.is_deleted (), True)
 ('del_layer_releases', cam_other.is_assigned (), False)
 ('del_layer_redrawn', draws [0] > 0, True)
 pause ()
 .undo ()
 wait (4)
 ('undel_layer_uses', [l2.is_deleted (), cam_other.is_assigned ()], [False, True])

 _ready ():
 .load_settings ()
 .start_session ()
 test_2d (await new_project ())
 test_3d (await new_project ())
 test_deleted_layer (await new_project ())
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)