class_name AddTrackDialog extends POWindowDialog

 add_tracks (values)

 var tree_objects: Tree = $panel_container / v_box_container / h_box_container / v_box_container / panel_container / tree_objects
 var tree_inputs: Tree = $panel_container / v_box_container / h_box_container / v_box_container2 / panel_container2 / tree_inputs
 var button_add_track: = $panel_container / v_box_container / control / button_add_track
 var add_track_filter_menu: PopupMenu = $panel_container / v_box_container / h_box_container / v_box_container / title_scene / panel_container3 / add_track_filter_objects.get_popup ()

 add_tracks_selected: = []
 main_canvas: Node
 current_animation: PixelOverAnimation

 _ready ():
 ._ready ()
 .set_column_expand (0, True)
 .set_column_expand (1, False)
 .set_column_custom_minimum_width (1, 150)
 .hide_on_checkable_item_selection = False
 .init_filter_menu (add_track_filter_menu)
 ($'%button_add_track')
 .connect ('id_pressed', Callable (self, '_on_filter_menu_item_pressed').bind (), CONNECT_DEFERRED)

 _on_filter_menu_item_pressed (id: int):
 .set_item_checked (id, ! add_track_filter_menu.is_item_checked (id))
 ()

 init (project_node, select_po_m = None):
 = project_node.main_canvas
 = project_node.current_animation
 ()
 select_po_m:
  .select_by_metadata (select_po_m)

 _update_trees ():
 .smart_clear ()
 .smart_clear ()
 = []
 .disabled = True
 main_canvas:
  (None, main_canvas)
  search: String = $panel_container / v_box_container / h_box_container / v_box_container / title_scene / add_track_search_object.text
  .finish_init (search, add_track_filter_menu)

 _on_add_track_search_object_text_changed (_new_text):
 ()

 _fill_add_track_tree_objects (parent_tree: TreeItem, po_m):
 po_m is PixelOverMultiManager:
  
 po_m is PixelOverNodeManager:
  po_m.is_deleted ():
   
  ! po_m.tree_item:
   
 tree_item: TreeItem = tree_objects.create_item (parent_tree)
 .set_icon (0, po_m.icon)
 .set_text (0, po_m.get_object_name ())
 po_m is PixelOverNodeManager and po_m.input_shader_manager.get_value () != None:
  .set_icon (1, po_m.input_shader_manager.get_value ().icon)
  .set_text (1, po_m.input_shader_manager.get_value ().get_object_name ())
  .set_metadata (1, po_m.input_shader_manager.get_value ())
 :
  .set_tooltip_text (1, 'no_shader_attached')
 .set_metadata (0, po_m)
 po_m is PixelOverNodeManager:
  k in po_m.get_resources_for_export ():
   valid = False
   i in k.inputs:
    i.is_animatable () and i.visible:
     = True
     
   valid:
    (tree_item, k)
  k in po_m.get_po_children ():
   (tree_item, k)

 _on_add_track_input_search_object_text_changed (_new_text):
 ()


 _on_tab_bar_tab_changed (_tab: int) -> void:
 ()

 _on_tree_objects_selection_updated (_old = []):
 search: String = $panel_container / v_box_container / h_box_container / v_box_container2 / title_scene / add_track_input_search_object.text
 .smart_clear ()
 new_add_tracks_selected: = []
 po_m = tree_objects.get_last_selected_item_metadata ()
 po_m:
  root = tree_inputs.create_item (None)
  inputs_sorted: = {}
  tabs: = ['', 'Materials', 'Particles']
  k in po_m.inputs:
   k.is_animatable () and k.visible and k.tab == tabs [% tab_bar.current_tab]:
    inputs_sorted.has (k.collapse):
     [k.collapse].push_back (k)
    :
     [k.collapse] = [k]
  k in inputs_sorted:
   tree_item_collapse: TreeItem
   has_input_without_track: = False
   k != '':
    = tree_inputs.create_item (root)
    .set_cell_mode (0, TreeItem.CELL_MODE_CHECK)
    .set_text (0, tr (k))
    .set_metadata (0, inputs_sorted [k].map (func (i): return i.id))
   i in inputs_sorted [k]:
    i == po_m._get_valid_input_for_animation (i):
     i.id in add_tracks_selected:
      .push_back (i.id)
     tree_item: TreeItem = tree_inputs.create_item (tree_item_collapse if tree_item_collapse else root)
     .set_cell_mode (0, TreeItem.CELL_MODE_CHECK)
     .set_text (0, i.get_pretty_name ())
     .set_metadata (0, i.id)
     has_track: = True
     i.get_sub_indexes (-1).size () > 1:
      idx in i.get_sub_indexes (-1):
       sub_tree_item: TreeItem = tree_inputs.create_item (tree_item)
       .set_cell_mode (0, TreeItem.CELL_MODE_CHECK)
       .set_text (0, i.get_sub_idx_name (idx))
       .set_metadata (0, i.id + ':' + i.get_sub_idx_name (idx))
       sub_has_track: = True
       current_animation:
        = current_animation.has_track (po_m, i, idx)
       .set_editable (0, ! sub_has_track)
       .set_checked (0, sub_has_track)
       ! sub_has_track:
        = False
     current_animation:
      = current_animation.has_track (po_m, i)
     .set_editable (0, ! has_track)
     .set_checked (0, has_track)
     ! has_track:
      = True
   tree_item_collapse:
    .set_editable (0, has_input_without_track)
    .set_checked (0, ! has_input_without_track)
  .finish_init (search)

 = new_add_tracks_selected
 .disabled = add_tracks_selected.is_empty ()
 

 _on_tree_inputs_item_edited ():
 item: TreeItem = tree_inputs.get_selected ()
 item.get_child_count () == 0:
  (item)
 :
  k in tree_inputs.get_all_items (item):
   k.is_editable (0):
    .set_checked (0, item.is_checked (0))
    k.get_child_count () == 0:
     (k)

 _apply_add_track_inputs (item: TreeItem):
 input_path = item.get_metadata (0)
 add_tracks_selected.rfind (input_path) == -1:
  item.is_checked (0):
   .push_back (input_path)
 :
  ! item.is_checked (0):
   .erase (input_path)
 .disabled = add_tracks_selected.is_empty ()

 _on_button_add_track_pressed ():
 res: = []
 k in tree_objects.get_selected_items_metadata ():
  input_path in add_tracks_selected:
   input: InputData = k.get_input (input_path, True)
   input:
    sub_index: = input.get_sub_index_from_path (input_path)
    .push_back ({'po_manager': k, 'input': input, 'sub_track_idx': sub_index})
 .emit (res)
 ()