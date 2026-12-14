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

 select (m):
 .request_selection (True, True)
 get_tree ().create_timer (0.2).timeout
 wait (3)

 item_texts (button: OptionButton) -> Array:
 res: = []
 i in button.item_count:
  .push_back ('-' if button.is_item_separator (i) else button.get_item_text (i))
 res

 pick (widget: EditorInputObjectSelect, index: int):
 .input.select (index)
 .input.item_selected.emit (index)

 test_row (project: SpritesheetEditor):
 cont: Control = project.get_node ('%camera_cont')
 cont_3d: Control = project.get_node ('%camera3d_cont')
 row: Control = project.get_node ('%layer_camera_row')
 w: EditorInputObjectSelect = project.get_node ('%layer_camera_select')
 toggle: Button = None
 b in row.get_children ():
  b.get ('linked_input_id') == 'view_camera_result':
   = b
 ('panels_order', [cont.get_index (), cont_3d.get_index ()], [0, 1])
 ('row_in_camera_cont', row.get_parent () == cont, True)
 ('toggle_in_row', toggle != None, True)
 ('toggle_before_select', toggle.get_index () < w.get_index (), True)

 ('select_flat', w.input.flat, True)

 l2 = project.create_po_object ('shader2dlayer', False)
 cam_a = project.create_po_object ('camera2d', False, {'parent': l2})
 cam_b = project.create_po_object ('camera2d', False, {'parent': l2})
 s2 = project.create_po_object ('node2d', False, {'parent': l2})
 wait (3)
 .input_object_name.request_set_value ('vp_cam_a')
 .input_object_name.request_set_value ('vp_cam_b')
 wait (2)


 select (s2)
 ('2d_panels', [cont.visible, cont_3d.visible], [True, False])
 ('2d_toggle_shown', toggle.is_visible_in_tree (), True)
 ('2d_bound', w.input_data == l2.input_layer_camera, True)
 ('2d_items', item_texts (w.input), ['None', 'vp_cam_a', 'vp_cam_b', '-', 'New'])
 ('2d_none', w.input.text, 'None')

 item_icons: = []
 i in w.input.item_count:
  .push_back (w.input.get_item_icon (i) != None)
 ('2d_no_item_icons', item_icons, [False, False, False, False, False])


 pause ()
 (w, 2)
 wait (3)
 ('pick_sets_layer', l2.input_layer_camera.get_value () == cam_b, True)
 ('pick_text', w.input.text, 'vp_cam_b')


 select (l2)
 ('layer_panels', [cont.visible, cont_3d.visible], [True, False])
 ('layer_bound', w.input_data == l2.input_layer_camera, True)


 l2b = project.create_po_object ('shader2dlayer', False, {'parent': l2})
 s2b = project.create_po_object ('node2d', False, {'parent': l2b})
 wait (3)
 select (s2b)
 ('nested_bound', w.input_data == l2b.input_layer_camera, True)
 ('nested_none', w.input.text, 'None')
 ('nested_inherits', l2b.get_assigned_camera () == cam_b, True)


 l3 = project.create_po_object ('shader3dlayer', False)
 cam3 = project.create_po_object ('camera3d', False, {'parent': l3})
 n3 = project.create_po_object ('node3d', False, {'parent': l3})
 wait (3)
 .input_object_name.request_set_value ('vp_cam_3d')
 wait (2)
 select (n3)
 ('3d_panels', [cont.visible, cont_3d.visible], [True, True])
 ('3d_bound', w.input_data == l3.input_layer_camera, True)
 ('3d_items', item_texts (w.input), ['None', 'vp_cam_3d', '-', 'New'])
 ('old_input_released', l2.input_layer_camera.is_connected ('update', Callable (w, '__sync_input')), False)

 pause ()
 .input_layer_camera.request_set_value (cam_a)
 wait (3)
 ('old_input_no_sync', w.input.text, 'None')
 pause ()
 (w, 1)
 wait (3)
 ('3d_pick', l3.input_layer_camera.get_value () == cam3, True)
 ('2d_layer_untouched', l2.input_layer_camera.get_value () == cam_a, True)


 select (s2)
 ('back_2d_panels', [cont.visible, cont_3d.visible], [True, False])
 ('back_2d_bound', w.input_data == l2.input_layer_camera, True)


 select (project.main_canvas)
 ('canvas_hidden', [cont.visible, cont_3d.visible], [False, False])

 _ready ():
 .load_settings ()
 .start_session ()
 test_row (await new_project ())
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)