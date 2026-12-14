extends Tree

 DragTree

 drop_tree_item (items: Array, to_item: TreeItem, position: int)
 selection_updated (old_items)
 show_menu (menu, rect)
 items_clicked ()
 empty_tree_button_pressed ()

 var default_drop_mode: int = 2

 var show_buttons_only_selected: bool = False

 var search_parent_show_children: bool = False
 var search_children_show_parent: bool = True

 var custom_filter_parent_show_children: bool = False
 var custom_filter_children_show_parent: bool = True

 var ignore_root_search_filter: bool = False

 var search_disable_item = False
 var custom_filter_disable_item = True

 var assure_visiblity: bool = True

 var change_color_button: bool = True

 var popup_menu_display: bool = True

 var reselect_by_metadata: bool = True

 var deselect_when_click_nothing: bool = True

 var deselect_when_mouse_up: bool = False

 var empty_tree_display_text: = ''
 var empty_tree_display_button: = ''

 selected_items: = []

 old_relevant_items: = []

 menu: PopupMenu

 last_hover_item: TreeItem = None
 last_hover_column: int = 0

 drag_pos: Vector2
 drag: bool = False

 tree_v_scrollbar: VScrollBar

 TreeitemData:
 selected: = []
 checked: = []
 metadata: = []
 is_selected (column: int):
  array_value (selected, column)
 is_checked (column: int):
  array_value (checked, column)
 get_metadata (column: int):
  array_value (metadata, column)
 array_value (array: Array, column: int):
  array.size () > column:
   array [column]
  None

 DragData:
 items: = []
 tree: Tree
 _init (new_tree, new_items):
  = new_items
  = new_tree



 smart_clear ():
 .clear ()
 item in get_all_items ():
  relevant: = False
  item in get_selected_items ():
   = True
  :
   k in columns:
    item.is_checked (k):
     = True
  relevant:
   tmp: = TreeitemData.new ()
   k in columns:
    .selected.push_back (item.is_selected (k))
    .checked.push_back (item.is_checked (k))
    .metadata.push_back (item.get_metadata (k))
   .push_back (tmp)
 .clear ()
 ()
 ()

 get_item_children (parent_item: TreeItem = get_root ()) -> Array:
 parent_item != None:
  parent_item.get_children ()
 []

 get_all_items (from_item: TreeItem = get_root ()) -> Array [TreeItem]:
 items: Array [TreeItem] = []
 from_item != None:
  .push_back (from_item)
  k in get_item_children (from_item):
   += get_all_items (k)
 items

 get_ordered_items (items: Array, inverted: = False):
 new_items: = []
 item in get_all_items ():
  item in items:
   .push_back (item)
 inverted:
  .reverse ()
 new_items

 toggle_collapse_all (from_item: TreeItem = get_root ()):
 .collapsed = ! from_item.collapsed
 k in get_all_items (from_item):
  .collapsed = from_item.collapsed


 toggle_collapse_selected ():
 k in _selected_items_without_children ():
  (k)

 select (item, column):
 is_instance_valid (item):
  .select (column)
  (item, column, True)

 select_by_metadata (metadata):
 i in get_all_items ():
  column in columns:
   m = i.get_metadata (column)
   typeof (m) == typeof (metadata) and m == metadata and ! i.is_selected (column):
    (i, column)

 select_all ():
 i in get_all_items ():
  column in columns:
   (i, column)

 deselect_all_items ():
 item in get_all_items ():
  c in columns:
   (item, c)

 deselect (item, column):
 is_instance_valid (item):
  .deselect (column)
  (item, column, False)

 deselect_by_metadata (metadata):
 i in get_selected_items ():
  column in columns:
   m = i.get_metadata (column)
   m == metadata and i.is_selected (column):
    (i, column)

 finish_init (new_search_text: String = '', custom_filters = None, additional_selected_metadata: = []):
 item: TreeItem in get_all_items ():
  ('_update_icon_color', item)
  k in old_relevant_items:
   i in columns:
    reselect_by_metadata and item.get_metadata (i) != None and typeof (item.get_metadata (i)) == typeof (k.get_metadata (i)):
     valid: = False
     = item.get_metadata (i) == k.get_metadata (i)
     ! valid:
      = _custom_metadata_check (item.get_metadata (i), k.get_metadata (i))
     valid:
      .set_checked (i, k.is_checked (i))
      k.is_selected (i):
       (item, i)
  k in additional_selected_metadata:
   i in columns:
    reselect_by_metadata and item.get_metadata (i) != None and typeof (item.get_metadata (i)) == typeof (k) and item.get_metadata (i) == k:
     valid: = False
     = item.get_metadata (i) == k
     ! valid:
      = _custom_metadata_check (item.get_metadata (i), k)
     valid:
      (item, i)
  show_buttons_only_selected:
   column in columns:
    k in item.get_button_count (column):
     .set_button_visible (column, k, item.is_button_toggled (column, k))
 (new_search_text, custom_filters)
 ()

 _custom_metadata_check (a, b):
 False

 get_selected_items () -> Array:
 selected_items.filter (func (item): return _is_item_valid (item))

 get_selected_items_by_pos (without_children: = False) -> Array:
 new_selected_items: Array = _selected_items_without_children () if without_children else get_selected_items ()
 .sort_custom (Callable (self, '_sort_by_pos'))
 new_selected_items

 get_selected_items_metadata_by_column (column: int, without_children: = False) -> Array:
 tmp: = []
 new_selected_items: Array = _selected_items_without_children () if without_children else get_selected_items ()
 i in new_selected_items:
  m = i.get_metadata (column)
  m != None and i.is_selected (column):
   .push_back (m)
 tmp

 get_selected_items_metadata (without_children: = False) -> Array:
 tmp: = []
 new_selected_items: Array = _selected_items_without_children () if without_children else get_selected_items ()
 i in new_selected_items:
  column in columns:
   m = i.get_metadata (column)
   m != None and i.is_selected (column):
    .push_back (m)
 tmp

 _selected_items_without_children () -> Array:
 get_items_without_children (get_selected_items ())

 get_items_without_children (items: Array) -> Array:
 new_selected_items: = items.filter (func (item): return _is_item_valid (item))
 n in new_selected_items:
  k in get_item_children (n):
   k in items:
    .erase (k)
 new_selected_items

 get_items_metadata (items: Array, column: = -1) -> Array:
 tmp: = []
 i in items:
  is_instance_valid (i):
   column != -1:
    m = i.get_metadata (column)
    m != None:
     .push_back (m)
   :
    c in columns:
     m = i.get_metadata (c)
     m != None:
      .push_back (m)
 tmp

 get_last_selected () -> TreeItem:
 valid_seleted_items: = get_selected_items ()
 is_instance_valid (last_hover_item) and last_hover_item in valid_seleted_items and last_hover_item.is_selected (last_hover_column):
  last_hover_item
 ! valid_seleted_items.is_empty ():
  is_instance_valid (valid_seleted_items.back ()):
   valid_seleted_items.back ()
 None

 get_last_selected_item_metadata () -> Variant:
 last_selected: TreeItem = get_last_selected ()
 last_selected:
  last_hover_column != -1 and last_selected.is_selected (last_hover_column) and last_selected.get_metadata (last_hover_column):
   last_selected.get_metadata (last_hover_column)
  :
   column in columns:
    m = last_selected.get_metadata (column)
    m != None and last_selected.is_selected (column):
     m
 None

 create_item (parent: Object = None, idx: int = -1) -> TreeItem:
 item: TreeItem = super.create_item (parent, idx)
 ()
 item

 apply_filter (new_search_text: String, custom_filters = None):
 (get_root (), new_search_text, custom_filters)





 _is_pass_search (item: TreeItem, column: int, new_search_text: String) -> bool:
 new_search_text == '' or new_search_text.to_lower () in item.get_text (column).to_lower ()

 _apply_filter (item: TreeItem, new_search_text: String, custom_filters):
 ! item:
  False
 is_pass_filter: = False
 is_pass_search: = False
 parent = item.get_parent ()
 k in columns:
  is_parent_pass_search = False if ! parent else _is_pass_search (parent, k, new_search_text)
  is_parent_pass_filter = False if ! parent else _apply_custom_filter (parent, k, custom_filters)
  item == get_root () and hide_root:
   = True
   = True
  parent == get_root () and hide_root:
   = True
   = True
  ! is_pass_search:
   parent and is_parent_pass_search and search_parent_show_children and (parent != get_root () or (! hide_root)):
    = True
   is_parent_pass_search or search_children_show_parent:
    _is_pass_search (item, k, new_search_text):
     = True
  ! is_pass_filter:
   parent and is_parent_pass_filter and custom_filter_parent_show_children and (parent != get_root () or (! hide_root)):
    = True
   is_parent_pass_filter or custom_filter_children_show_parent:
    _apply_custom_filter (item, k, custom_filters):
     = True
 ((is_pass_filter or custom_filter_children_show_parent) and (search_children_show_parent or is_pass_search)):
  child in get_item_children (item):
   _apply_filter (child, new_search_text, custom_filters):
    ! is_pass_filter and custom_filter_disable_item:
     .set_selectable (0, False)
    ! is_pass_search and search_disable_item:
     .set_selectable (0, False)
    custom_filter_children_show_parent:
     = True
    search_children_show_parent:
     = True
 ! is_pass_filter or ! is_pass_search:
  .erase (item)
  .free ()
 is_pass_filter and is_pass_search

 _apply_custom_filter (item: TreeItem, column: int, custom_filters) -> bool:
 True

 _ready ():
 .connect (_gui_input)
 .connect (_mouse_exited)
 .connect (_multi_selected)
 .connect (_item_selected)
 .connect (_item_button_pressed)
 .connect (_nothing_selected)
 .connect (_item_mouse_selected)
 .connect (_item_collapsed)
 k in get_children (True):
  k is MenuButton or k is PopupMenu:
   k is MenuButton:
    = k.get_popup ()
   :
    = k
  k is VScrollBar:
   = k
 .po_theme_changed.connect (_po_theme_changed)
 ()

 _po_theme_changed ():
 item in get_all_items ():
  (item)
  change_color_button:
   column in columns:
    id in item.get_button_count (column):
     .set_button_color (column, id, Settings.theme_color_primary.get_value () if item.is_button_toggled (column, id) else Settings.theme_color_text.get_value ())

 _nothing_selected ():
 deselect_when_click_nothing and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  ()

 _item_mouse_selected (mouse_position: Vector2, mouse_button_index: int):
 mouse_button_index == MOUSE_BUTTON_RIGHT:
  (get_screen_transform () * mouse_position)

 _show_menu (menu_position: Vector2):
 menu:
  popup_menu_display:
   .popup (Rect2 (menu_position, Vector2.ONE))
  .emit (menu, Rect2 (menu_position, Vector2.ONE))

 _item_button_pressed (item: TreeItem, column: int, id: int, mouse_button_index: int):
 item and item.is_button_toggle_mode (column, id):
  k in get_selected_items () if item in selected_items else [item]:
   k.is_button_toggle_mode (column, id):
    .set_button_toggled (column, id, item.is_button_toggled (column, id))
   change_color_button:
    .set_button_color (column, id, Settings.theme_color_primary.get_value () if k.is_button_toggled (column, id) else Settings.theme_color_text.get_value ())

 _sort_by_pos (a: TreeItem, b: TreeItem):
 get_item_area_rect (a).position.y < get_item_area_rect (b).position.y

 _multi_selected (item: TreeItem, column: int, selected: bool):
 old_selected_items: = get_selected_items ()
 selected and _is_item_valid (item):
  assure_visiblity:
   parent: = item.get_parent ()
   parent:
    .collapsed = False
    = parent.get_parent ()
  ! selected_items.has (item):
   .push_back (item)
  ('_update_icon_color', item)



  assure_visiblity:
   (item)
 :
  valid: = True
  i in selected_items:
   k in columns:
    _is_item_valid (i) and i.is_selected (k) and i == item and k != column:
     = False
  valid:
   .erase (item)
  ('_update_icon_color', item)
 show_buttons_only_selected:
  k in item.get_button_count (column):
   .set_button_visible (column, k, selected or item.is_button_toggled (column, k))
 .emit (old_selected_items)

 _is_item_valid (item):
 is_instance_valid (item) and item.get_tree () == self

 _item_selected ():
 old_selected_items: = get_selected_items ()
 k in old_selected_items:
  ('_update_icon_color', k)
 item: TreeItem = get_selected ()
 ('_update_icon_color', item)
 = [item]
 .emit (old_selected_items)

 _item_collapsed (item: TreeItem):
 tree_item in selected_items.duplicate ():
  ! _is_item_valid (tree_item):
   .erase (tree_item)
   
  k in columns:
   ! tree_item.is_selected (k):
    .erase (tree_item)
  ('_update_icon_color', tree_item)

 _gui_input (event):
 select_mode == Tree.SELECT_MULTI and Settings.keybinding_select_all.is_match (event) and event.is_pressed ():
  has_focus ():
   ()
 event is InputEventMouseButton:
  event.button_index == MOUSE_BUTTON_LEFT:
   ! event.pressed:
    get_item_at_position (event.position) == None:
     .emit ()
    :
     valid = False
     k in get_selected_items ():
      k == get_item_at_position (event.position):
       = True
     valid:
      .emit ()
    deselect_when_mouse_up:
     ()
  event.button_index == MOUSE_BUTTON_RIGHT:
   event.pressed:
    get_item_at_position (event.position) == None:
     .emit ()
   :
    allow_rmb_select and deselect_when_mouse_up:
     ()
 event is InputEventMouseMotion:
  item: = get_item_at_position (event.position)
  column: = get_column_at_position (event.position)
  item != last_hover_item or last_hover_column != column:
   show_buttons_only_selected:
    is_instance_valid (last_hover_item) and ! last_hover_item.is_selected (last_hover_column):
     k in last_hover_item.get_button_count (last_hover_column):
      ! last_hover_item.is_button_toggled (last_hover_column, k):
       .set_button_visible (last_hover_column, k, False)
    item:
     k in item.get_button_count (column):
      .set_button_visible (column, k, True)
   = item
   = column

 _mouse_exited ():
 show_buttons_only_selected:
  last_hover_item and is_instance_valid (last_hover_item) and ! last_hover_item.is_selected (last_hover_column):
   k in last_hover_item.get_button_count (last_hover_column):
    ! last_hover_item.is_button_toggled (last_hover_column, k):
     .set_button_visible (last_hover_column, k, False)
 _update_icon_color (tree_item):
 is_instance_valid (tree_item) and tree_item is TreeItem:
  k in columns:
   modulate: Color = Settings.theme_color_text.get_value ()
   ! tree_item.is_selectable (k):
    .a = 0.5
   tree_item.is_selected (k):
    = Settings.theme_color_primary.get_value ()
   .set_icon_modulate (k, modulate)

 _get_drag_data (position):
 items: = get_selected_items_by_pos ()
 ! can_drag_data (items):
  (DROP_MODE_DISABLED)
  None
 :
  (default_drop_mode)

  preview = preload ('res://scene/editor/tooltip/tooltip_multi_drag.tscn').instantiate ()
  k in items:
   is_instance_valid (k):
    .add_data (k.get_text (0), k.get_icon (0))
  (preview)


  DragData.new (self, items)

 can_drag_data (items):
 items.is_empty () or default_drop_mode == DROP_MODE_DISABLED:
  False
 True

 _can_drop_data (position, data):
 data is DragData:
  drop_mode_flags != 0:
   data.tree == self
 False

 _drop_data (position, data):
 items = data.items


 to_item: TreeItem
 shift = get_drop_section_at_position (position)
 (shift != 0 and (drop_mode_flags & DROP_MODE_INBETWEEN != 0)) || (shift == 0 and (drop_mode_flags & DROP_MODE_ON_ITEM != 0)):
  = get_item_at_position (position)
 shift > 0:
  .reverse ()
 .emit (items, to_item, shift)
 (DROP_MODE_DISABLED)

 _init_display_if_empty ():
 k in get_children ():
  k.has_meta ('empty_tree_display') and ! k is PopupMenu and ! k is MenuButton:
   .queue_free ()
 empty_tree_display_button == '' and empty_tree_display_text == '':
  
 ! get_item_children ().is_empty () or (get_root () and ! hide_root):
  
 vbox = VBoxContainer.new ()
 .set_meta ('empty_tree_display', True)
 .alignment = BoxContainer.ALIGNMENT_CENTER
 .size_flags_horizontal = Control.SIZE_EXPAND_FILL
 .size_flags_vertical = Control.SIZE_EXPAND_FILL
 .anchor_bottom = 1
 .anchor_right = 1
 (vbox)
 empty_tree_display_text != '':
  label = Label.new ()
  .align = HORIZONTAL_ALIGNMENT_CENTER
  .valign = VERTICAL_ALIGNMENT_CENTER
  .autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
  .text = empty_tree_display_text
  .add_child (label)
 empty_tree_display_button != '':
  button = Button.new ()
  .text = empty_tree_display_button
  .size_flags_horizontal = Control.SIZE_SHRINK_CENTER
  .connect ('pressed', Callable (self, '_empty_tree_button_pressed'))
  .add_child (button)

 _empty_tree_button_pressed ():
 .emit ()