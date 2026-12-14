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

 key_count (anim: PixelOverAnimation, m, input: InputData) -> int:
 count: = 0
 track_idx in anim._get_tracks_idx_array (m, input):
  track_idx != -1:
   += anim.animation.track_get_key_count (track_idx)
 count

 find_nodes (root: Node, cond: Callable, res: Array = []) -> Array:
 cond.call (root):
  .push_back (root)
 c in root.get_children ():
  (c, cond, res)
 res

 new_case () -> Dictionary:
 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 wait (2)
 .create_po_object ('animation', True, {'name': 'anim_test'})
 wait (2)
 .input_rest_pose_mode_data.request_set_value (1)
 wait (2)
 a = project.create_po_object ('node2d', False)
 b = project.create_po_object ('node2d', False)
 wait (2)
 .request_selection (True, True)
 .request_selection (True, False)
 wait (3)
 multi = project.po_multi_select_manager
 anim: PixelOverAnimation = project.current_animation

 .input_group_position.add_key ()
 wait (3)
 .animation_hud.set_animation_position (0.5)
 wait (3)
 {'project': project, 'multi': multi, 'anim': anim, 'a': a, 'b': b}

 _ready ():
 .load_settings ()
 .start_session ()


 c: = await new_case ()
 multi = c.multi
 anim: PixelOverAnimation = c.anim
 base_a: = key_count (anim, c.a, c.a.input_object_position)
 base_b: = key_count (anim, c.b, c.b.input_object_position)
 ('tracks_created', base_a > 0 and base_b > 0, True)
 widgets: = find_nodes (c.project, func (n): return n is EditorInput and n.input_data == multi.input_group_position)
 ('group_position_widget_found', widgets.size () > 0, True)
 widgets.size () > 0:
  .front ()._on_button_add_key_pressed (-1)
  wait (3)
  ('widget_key_a', key_count (anim, c.a, c.a.input_object_position), base_a * 2)
  ('widget_key_b', key_count (anim, c.b, c.b.input_object_position), base_b * 2)
 .project.queue_free ()
 wait (2)


 = await new_case ()
 = c.multi
 = c.anim
 = key_count (anim, c.a, c.a.input_object_position)
 = key_count (anim, c.b, c.b.input_object_position)
 collapses: = find_nodes (c.project, func (n): return 'collapse_data' in n and n.collapse_data and multi.input_group_position in n.collapse_data.inputs)
 ('group_collapse_found', collapses.size () > 0, True)
 collapses.size () > 0:
  col = collapses.front ()
  ._update_key_button ()
  ._on_button_add_key_pressed ()
  wait (3)
  ('collapse_key_a', key_count (anim, c.a, c.a.input_object_position), base_a * 2)
  ('collapse_key_b', key_count (anim, c.b, c.b.input_object_position), base_b * 2)
 .project.queue_free ()
 wait (2)


 id in ['group_size', 'group_skew']:
  project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
  (project)
  wait (2)
  .create_po_object ('animation', True, {'name': 'anim_test'})
  wait (2)
  .input_rest_pose_mode_data.request_set_value (1)
  wait (2)
  node2d = project.create_po_object ('node2d', False)
  sprite = project.create_po_object ('sprite', True, {})
  img: = Image.create_empty (8, 8, False, Image.FORMAT_RGBA8)
  .fill (Color.RED)
  .input_image.set_value (img)
  wait (2)
  .request_selection (True, True)
  .request_selection (True, False)
  wait (3)
  = project.po_multi_select_manager
  = project.current_animation
  .get_input (id).add_key ()
  wait (3)
  (id + '_node2d_scale_key', key_count (anim, node2d, node2d.input_object_scale) > 0, True)
  (id + '_sprite_scale_key', key_count (anim, sprite, sprite.input_object_scale) > 0, True)
  .queue_free ()
  wait (2)
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)