extends Node





 failures: = 0

 check (label: String, got, expected):
 str (got) == str (expected):
  ('TESTPASS: ' + label)
 :
  += 1
  ('TESTFAIL: ' + label + " -> got '" + str (got) + "' expected '" + str (expected) + "'")

 wait_frames (n: int) -> void:
 i in n:
  get_tree ().process_frame

 count_alive (weaks: Array) -> int:
 n: = 0
 w in weaks:
  w.get_ref ():
   += 1
 n

 weak_registry () -> Array:
 res: = []
 r in PixelOverResources.resources:
  .push_back (weakref (r))
 res

 stroke (drawer: Drawer, draw_node: Node2D, y: int) -> void:
 i in 20:
  p: Vector2 = draw_node.get_global_transform () * (Vector2 (i, y) + draw_node.offset.round () + Vector2 (0.5, 0.5))
  ._draw_lines ([p], False, i == 0)

 new_project () -> SpritesheetEditor:
 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 wait_frames (3)
 project


 case_unused_resource (project) -> void:
 img: = Image.create_empty (8, 8, False, Image.FORMAT_RGBA8)
 r = PixelOverResources.add_and_get_resource (PixelOverResourceImage.new (), {'data': img}, project)
 .synchronize_res ()
 folder: String = r._get_backup_folder ()
 ('unused_folder_created', DirAccess.dir_exists_absolute (folder), True)
 ('unused_registered', r in PixelOverResources.resources, True)
 .register_manager_id (r)
 ('unused_has_id', project.has_manager (r), True)
 id = project.get_manager_id (r, False)
 ('unused_found_by_id', project.get_res_from_id (id) == r, True)
 w: = weakref (r)
 = None
 wait_frames (2)
 ('unused_freed', w.get_ref () == None, True)
 ('unused_folder_deleted', DirAccess.dir_exists_absolute (folder), False)
 ('unused_id_lookup_null', project.get_res_from_id (id) == None, True)

 setup_drawing (project) -> Array:
 po_m = project.create_po_object ('sprite', True, {})
 wait_frames (3)
 img: = Image.create_empty (64, 64, False, Image.FORMAT_RGBA8)
 .fill (Color.RED)
 .get_input ('image').set_value (img)
 wait_frames (3)
 .request_selection (True, True)
 wait_frames (2)
 .set_tool_selected (Global.TOOL.draw)
 wait_frames (3)
 drawer: Drawer = project.drawer
 ._draw_subtool_group_pressed (drawer.eraser_button)
 wait_frames (3)
 brush: = Image.create_empty (1, 1, False, Image.FORMAT_RGBA8)
 .fill (Color.WHITE)
 .brush_eraser_image = brush
 ._update_current_brush ()
 .settings.draw_eraser_opacity.set_value (100.0)
 [po_m, drawer, drawer._get_node_to_draw (po_m)]

 case_drawing (project) -> void:
 setup = await setup_drawing (project)
 po_m = setup [0]
 drawer: Drawer = setup [1]
 draw_node = setup [2]
 before: = weak_registry ()


 i in 10:
  (drawer, draw_node, i)
  wait_frames (2)
 wait_frames (2)
 merged: = weak_registry ()
 alive: = count_alive (merged)
 ('INFO: after 10 merged strokes alive=%d / registered=%d' % [alive, merged.size ()])
 ('merged_intermediate_freed', alive <= before.size () + 2, True)


 i in 5:
  get_tree ().create_timer (0.5).timeout
  (drawer, draw_node, 20 + i)
  wait_frames (2)
 wait_frames (2)
 separate: = weak_registry ()
 ('separate_kept_by_undo', count_alive (separate) >= 5, True)
 i in 5:
  .undo_redo.undo ()
 wait_frames (2)
 undone: Image = po_m.get_input ('image').get_image ()
 ('undo_restores_after_gc', undone.get_pixel (19, 24).is_equal_approx (Color.RED) and is_zero_approx (undone.get_pixel (19, 9).a), True)
 .undo_redo.redo ()
 wait_frames (2)
 ('redo_after_gc', is_zero_approx (po_m.get_input ('image').get_image ().get_pixel (19, 20).a), True)


 .undo_redo.clear_history ()
 .draw_resources.clear ()
 wait_frames (2)
 remaining: = weak_registry ()
 ('INFO: after clear_history alive=%d' % count_alive (remaining))
 ('history_cleared_frees_strokes', count_alive (remaining) <= 2, True)
 ('current_image_kept', po_m.get_input ('image').get_image () != None, True)

 case_project_closed () -> void:
 project = await new_project ()
 setup = await setup_drawing (project)
 i in 3:
  get_tree ().create_timer (0.5).timeout
  (setup [1], setup [2], i)
  wait_frames (2)
 .clear ()
 weaks: = weak_registry ()
 ('project_has_resources', count_alive (weaks) >= 3, True)
 .queue_free ()
 = None
 wait_frames (4)
 ('project_closed_frees_resources', count_alive (weaks), 0)

 _ready ():
 .load_settings ()
 .start_session ()
 project = await new_project ()
 case_unused_resource (project)
 case_drawing (project)
 .queue_free ()
 = None
 wait_frames (4)
 case_project_closed ()
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)