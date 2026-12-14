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

 find_nodes (root: Node, cond: Callable, res: Array = []) -> Array:
 cond.call (root):
  .push_back (root)
 c in root.get_children ():
  (c, cond, res)
 res

 item_texts (button: OptionButton) -> Array:
 res: = []
 i in button.item_count:
  .push_back ('-' if button.is_item_separator (i) else button.get_item_text (i))
 res


 panel_widget (project: SpritesheetEditor, layer) -> EditorInputObjectSelect:
 w = layer.input_layer_camera.get_packed_hud_input ().instantiate ()
 .input_data = layer.input_layer_camera
 .add_child (w)
 wait (3)
 w as EditorInputObjectSelect


 pause ():
 get_tree ().create_timer (0.5).timeout

 open_list (widget: EditorInputObjectSelect):
 .input.get_popup ().about_to_popup.emit ()

 pick (widget: EditorInputObjectSelect, index: int):
 .input.select (index)
 .input.item_selected.emit (index)

 test_panel (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 cam_a = project.create_po_object ('camera2d', False, {'parent': l2})
 l3 = project.create_po_object ('shader3dlayer', False)
 cam3 = project.create_po_object ('camera3d', False, {'parent': l3})
 wait (3)
 .input_object_name.request_set_value ('cs_cam_a')
 .input_object_name.request_set_value ('cs_cam_3d')
 .input_object_name.request_set_value ('cs_layer')
 wait (2)
 ('hud_scene', l2.input_layer_camera.get_packed_hud_input ().resource_path, 'res://scene/editor/input_object_select.tscn')
 ('other_object_input_unchanged', InputObjectData.new ().get_packed_hud_input ().resource_path, 'res://scene/editor/input_object.tscn')

 w: = await panel_widget (project, l2)
 ('panel_widget_found', w != None, True)
 w == None:
  
 b: OptionButton = w.input
 ('items_2d_only', item_texts (b), ['None', 'cs_cam_a', '-', 'New'])
 ('none_selected', [b.selected, b.text], [0, 'None'])
 ('camera_name_not_translated', b.get_item_auto_translate_mode (1), Node.AUTO_TRANSLATE_MODE_DISABLED)


 cam_b = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 .input_object_name.request_set_value ('cs_cam_b')
 wait (2)
 (w)
 ('added_listed', item_texts (b), ['None', 'cs_cam_a', 'cs_cam_b', '-', 'New'])


 pause ()
 (w, 2)
 wait (3)
 ('pick_sets_value', l2.input_layer_camera.get_value () == cam_b, True)
 ('pick_active', l2.active_camera == cam_b, True)
 ('pick_shown', [b.selected, b.text], [2, 'cs_cam_b'])
 pause ()
 (w, 1)
 wait (3)
 ('switch_value', l2.input_layer_camera.get_value () == cam_a, True)
 pause ()
 .undo ()
 wait (4)
 ('undo_value', l2.input_layer_camera.get_value () == cam_b, True)
 ('undo_shown', b.text, 'cs_cam_b')
 pause ()
 (w, 0)
 wait (3)
 ('none_clears', l2.input_layer_camera.get_value (), None)
 ('none_inherits_nothing', l2.active_camera, None)


 pause ()
 .input_layer_camera.request_set_value (cam_a)
 wait (3)
 .input_object_name.request_set_value ('cs_cam_a2')
 wait (2)
 (w)
 ('rename_listed', [item_texts (b), b.text], [['None', 'cs_cam_a2', 'cs_cam_b', '-', 'New'], 'cs_cam_a2'])


 before: = project.get_po_children_recursive ()
 pause ()
 (w, item_texts (b).find ('New'))
 wait (6)
 created: = project.get_po_children_recursive ().filter (func (k): return ! before.has (k))
 ('new_created_camera', created.size () == 1 and created [0].is_in_group ('pixel_over_camera2d_manager'), True)
 created.size () == 1:
  ('new_used', l2.input_layer_camera.get_value () == created [0], True)
  w:
   (w)
   ('new_shown', b.text, created [0].get_object_name ())


 pause ()
 .input_layer_camera.request_set_value (cam_b)
 wait (3)
 pause ()
 ._delete ([cam_b])
 wait (4)
 w:
  (w)
  ('deleted_not_listed', item_texts (b).has ('cs_cam_b'), False)
  ('deleted_shows_none', [b.selected, b.text], [0, 'None'])
 ('deleted_reference_kept', l2.input_layer_camera.get_value () == cam_b, True)


 w3: = await panel_widget (project, l3)
 ('panel_widget_3d_found', w3 != None, True)
 w3:
  ('items_3d_only', item_texts (w3.input), ['None', 'cs_cam_3d', '-', 'New'])

 test_key_widget (project: SpritesheetEditor):
 l2 = project.create_po_object ('shader2dlayer', False)
 cam_a = project.create_po_object ('camera2d', False, {'parent': l2})
 cam_b = project.create_po_object ('camera2d', False, {'parent': l2})
 wait (3)
 .input_object_name.request_set_value ('ck_cam_a')
 .input_object_name.request_set_value ('ck_cam_b')
 wait (2)
 .create_po_object ('animation', True, {'name': 'anim'})
 wait (2)
 .input_rest_pose_mode_data.request_set_value (1)
 wait (2)
 anim: PixelOverAnimation = project.current_animation
 hud = project.animation_hud
 .add_key (l2, l2.input_layer_camera, -1, True, None, anim, 0.0)
 .add_key (l2, l2.input_layer_camera, -1, True, cam_a, anim, 0.5)
 .need_update_tree = True
 wait (4)
 idx: int = anim._get_tracks_idx_array (l2, l2.input_layer_camera) [0]
 key_id: int = anim.animation.track_get_key_id (idx, 1)
 key_huds: = find_nodes (hud, func (n): return n is KeyHud and n.po_m == l2 and n.input == l2.input_layer_camera and n.multi_key.is_empty () and n.id == key_id)
 ('key_hud_found', key_huds.size () > 0, True)
 key_huds.is_empty ():
  
 ._select_key (key_huds [0], True)
 ._update_hud_selected ()
 wait (3)
 w = hud.key_cont.get_node_or_null ('input_key_value')
 ('key_widget_is_select', w is EditorInputObjectSelect, True)
 not w is EditorInputObjectSelect:
  
 b: OptionButton = w.input
 ('key_items_no_new', item_texts (b), ['None', 'ck_cam_a', 'ck_cam_b'])
 ('key_shown', b.text, 'ck_cam_a')
 (w, 2)
 wait (3)
 ('key_value_set', anim.animation.track_get_key_value (idx, 1) == cam_b, True)
 ('key_other_kept', anim.animation.track_get_key_value (idx, 0), None)


 test_new_in_layer (project: SpritesheetEditor):
 l2a = project.create_po_object ('shader2dlayer', False)
 l2b = project.create_po_object ('shader2dlayer', False)
 l3a = project.create_po_object ('shader3dlayer', False)
 l3b = project.create_po_object ('shader3dlayer', False)
 wait (3)
 case in [[l2a, 'pixel_over_camera2d_manager', '2d'], [l3a, 'pixel_over_camera3d_manager', '3d']]:
  layer = case [0]
  w: = await panel_widget (project, layer)
  ('new_%s_other_shader_selected' % case [2], project.get_po_layer_when_active_shader () != layer, True)
  before: = project.get_po_children_recursive ()
  pause ()
  (w, item_texts (w.input).find ('New'))
  wait (6)
  created: = project.get_po_children_recursive ().filter (func (k): return ! before.has (k))
  ('new_%s_created' % case [2], created.size (), 1)
  created.size () == 1:
   ('new_%s_in_layer' % case [2], [created [0].is_in_group (case [1]), created [0].get_layer () == layer, layer.input_layer_camera.get_value () == created [0]], [True, True, True])

 _ready ():
 .load_settings ()
 .start_session ()
 test_panel (await new_project ())
 test_key_widget (await new_project ())
 test_new_in_layer (await new_project ())
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)