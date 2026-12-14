extends Node




 wait_frames (n: int) -> void:
 i in n:
  get_tree ().process_frame

 stroke (drawer: Drawer, draw_node: Node2D, y: int) -> void:
 i in 20:
  p: Vector2 = draw_node.get_global_transform () * (Vector2 (i, y) + draw_node.offset.round () + Vector2 (0.5, 0.5))
  ._draw_lines ([p], False, i == 0)

 mb (v) -> String:
 str (snappedf (float (v) / 1048576.0, 0.1)) + 'MB'

 report (label: String, project) -> void:
 alive: = 0
 packed: = 0
 r in PixelOverResources.resources:
  r is PixelOverResourceImage and r.image:
   += 1
  r.get ('_offloaded'):
   += r._offloaded.data.size ()
 ('PROBE %s: resources=%d images_alive=%d packed=%dKB static=%s tex=%s' % [label, PixelOverResources.resources.size (), alive, packed / 1024, mb (OS.get_static_memory_usage ()), mb (Performance.get_monitor (Performance.RENDER_TEXTURE_MEM_USED))])

 _ready ():
 .load_settings ()
 .start_session ()
 .offload_check_delay_ms = 0
 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 wait_frames (3)
 po_m = project.create_po_object ('sprite', True, {})
 wait_frames (3)
 img: = Image.create_empty (1024, 1024, False, Image.FORMAT_RGBA8)
 .fill (Color.RED)
 .get_input ('image').set_value (img)
 wait_frames (3)
 .request_selection (True, True)
 wait_frames (2)
 .set_tool_selected (Global.TOOL.draw)
 wait_frames (3)
 drawer: Drawer = project.drawer
 draw_node = drawer._get_node_to_draw (po_m)
 ('PROBE undo_redo props: ', project.undo_redo.get_property_list ().map (func (p): return p.name))
 ('PROBE undo_redo methods: ', ClassDB.class_get_method_list ('POUndoRedo', True).map (func (m): return m.name))
 ('start', project)
 i in 20:
  get_tree ().create_timer (0.45).timeout
  (drawer, draw_node, 40 + i)
  wait_frames (3)
  i % 10 == 9:
   ('%d separate strokes' % (i + 1), project)
 i in 10:
  .undo_redo.undo ()
 wait_frames (3)
 ('undo 10', project)
 ().quit (0)