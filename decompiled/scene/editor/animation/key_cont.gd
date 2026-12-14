extends Control

 KeyCont

 tree: Tree
 tree_item: TreeItem

 linked_keys: Array

 po_m
 input: InputData
 sub_track_idx: = -1
 track_selected: = False
 for_graph: = False

 h_scrollbar_value: = 0.0
 lines: Array [AnimationRuler.TimeLine]
 highlighted_range_computed: Vector2

 graph_points: Array [Vector2]
 graph_colors: Array [Color]

 _init (new_po_m = None, new_input = None, new_sub_track_idx: = -1):
 = new_po_m
 = new_input
 = new_sub_track_idx

 _ready ():
 ()
 .connect ('po_theme_changed', Callable (self, '_update_size'))
 update_linked_keys (arr: Array):
 = arr
 ()

 _draw ():
 for_graph:
  graph_points.size () > 1:
   (graph_points, graph_colors, 1)
  
 alight = Settings.theme_color_light.get_value ()
 .a *= 0.5
 highlighted_rect = Rect2 (Vector2 (highlighted_range_computed.x + h_scrollbar_value, 0), Vector2 (highlighted_range_computed.y + h_scrollbar_value, size.y))
 track_selected:
  (Rect2 (Vector2.ZERO, size), Settings.theme_color_normal.get_value ())
 is_instance_valid (tree_item) and (tree_item.get_child_count () == 0 or tree_item.collapsed):
  (highlighted_rect, Settings.theme_color_darkest.get_value ())
 :
  (highlighted_rect, Settings.theme_color_darker.get_value ())
 (Vector2 (0, size.y), Vector2 (size.x, size.y), alight, 1)
 keys in linked_keys:
  keys is Array and keys.size () == 2:
   k1 = keys [0]
   k2 = keys [1]
   is_instance_valid (k1) and is_instance_valid (k2):
    (Vector2 (k1.position.x, size.y / 2), Vector2 (k2.position.x, size.y / 2), Settings.theme_color_light.get_value (), 12 if True else 8)
 l in lines:
  l.is_main:
   c = Settings.theme_color_light.get_value ()
   .a = 0.5
   pos = l.position + h_scrollbar_value
   (Vector2 (pos, 0), Vector2 (pos, size.y), c, l.thickness)

 get_key (pos: float) -> KeyHud:
 k in get_children ():
  is_instance_valid (k) and ! k.is_queued_for_deletion () and k.position.x == pos:
   k
 None

 _update_size ():
 for_graph:
  
 height = Settings.theme_tree_vseparation.get_value () * 2 + get_theme_default_font_size ()
 is_instance_valid (tree) and is_instance_valid (tree_item):
  = tree.get_item_area_rect (tree_item).size.y
 .y = height
 .y = custom_minimum_size.y
 ()

 _to_string () -> String:
 str ({'name': name, 'po_m': po_m, 'input': input, 'sub_track_idx': sub_track_idx})