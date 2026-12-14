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


 child_local_origin (parent, child) -> Vector3:
 parent.po_node.to_local (child.po_node.global_transform.origin)

 covers (parent, child) -> bool:
 parent.po_node.aabb.has_point (child_local_origin (parent, child))

 test_shaded_node3d (project: SpritesheetEditor):
 l3 = project.create_po_object ('shader3dlayer', False)
 wait (3)
 n3 = project.create_po_object ('node3d', False, {'parent': l3})
 wait (3)
 child = project.create_po_object ('node3d', False, {'parent': n3})
 wait (3)
 .input_object_position_3d.request_set_value (Vector3 (2, 0, 0))
 wait (3)
 ._update_aabb ()
 ('covers_child_without_shader', covers (n3, child), True)

 ('rendering_method=' + RenderingServer.get_current_rendering_method () + ' can_add_shader=' + str (n3._can_add_shader ()))
 .create_shader_manager ('', n3)
 wait (3)
 sub = n3.sub_po_layer
 ('sub_layer_exists', is_instance_valid (sub) and sub is PixelOverShader3DLayer, True)
 ('sub_layer_is_node3d_child', is_instance_valid (sub) and sub.get_parent () == n3.po_node, True)


 .input_object_position_3d.request_set_value (Vector3 (0, 3, 0))
 wait (3)
 ._update_aabb ()
 ('covers_moved_child_with_shader', covers (n3, child), True)
 ('aabb_not_default', n3.po_node.aabb.size.y > 2.9, True)


 img = project.create_po_object ('image3d', False, {'parent': n3})
 wait (3)
 .input_object_position_3d.request_set_value (Vector3 (-4, 0, 0))
 wait (3)
 ._update_aabb ()
 ('covers_image3d_child_with_shader', covers (n3, img), True)
 ('still_covers_node3d_child', covers (n3, child), True)

 _ready ():
 .load_settings ()
 .start_session ()
 test_shaded_node3d (await new_project ())
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)