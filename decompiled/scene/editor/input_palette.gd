class_name EditorInputPalette extends EditorInputDropDownButton

 start_loading ()
 finish_loading ()

 color_container_packed = preload ('res://scene/editor/color_container.tscn')

 var imported_colors_number: = manage_cont.get_node ('generated/colors_number')

 var generated_cont: = manage_cont.get_node ('generated')
 var colors_cont: = manage_cont.get_node ('colors')
 var color_grid_container: = get_node ('%color_grid_container')
 var dropdown_sort: = colors_cont.get_node ('h_box_container/dropdown_sort')
 var dropdown_manage: = colors_cont.get_node ('h_box_container/dropdown_manage')
 var button_transtive: = colors_cont.get_node ('h_box_container/button_transitive')
 var button_pipette: = $'%button_pipette'
 var button_create_color: = color_grid_container.get_node ('button_create_color')
 var rect_selection: = $canvas_layer / rect_selection

 color_picker: = False
 color_mode: = ColorPicker.ColorModeType.MODE_RGB
 presets: PackedColorArray


 color_select_by_color (color: Color):
 get_tree ().process_frame
 node_colors: Array = get_node_colors_from_color (color)
 ! node_colors.is_empty ():
  node_color in node_colors:
   (node_color)
  .button_pressed = True

 get_node_colors_from_color (color: Color) -> Array:
 res: = []
 node_color in color_grid_container.get_color_containers ():
  abs (node_color.color.r - color.r) < 0.005 and abs (node_color.color.g - color.g) < 0.005 and abs (node_color.color.b - color.b) < 0.005:
   .push_back (node_color)
 res

 handle_event (event):
 is_visible_in_tree () and has_input_focused () and event.is_pressed ():
  button_pipette and Settings.keybinding_tool_pipette.is_match (event):
   .button_pressed = True
  Settings.keybinding_color_add.is_match (event):
   ()
  Settings.keybinding_color_delete.is_match (event):
   ()
  Settings.keybinding_color_copy.is_match (event):
   ()
  Settings.keybinding_color_paste.is_match (event):
   ()

 color_delete ():
 input_data.manage and input.button_pressed:
  ()

 color_copy ():
 input_data.manage and input.button_pressed:
  ()

 color_paste ():
 input_data.manage and input.button_pressed:
  old_selected: = colors_selected ().duplicate ()
  (DisplayServer.clipboard_get ())
  k in old_selected:
   .deselect ()





 _metadata_updated ():
 ._metadata_updated ()
 input_data:
  icon:
   .material.set_shader_parameter ('shift', input_data.color_shift)
  input_data.manage:
   ()
  :
   ()

 _ready ():
 ._ready ()
 input_data:
  .set_input_data (input_data.imported_colors_number)
  .connect ('handle_event', Callable (self, 'handle_event'))
  .connect ('color_selected_by_color', Callable (self, 'color_select_by_color'))

 ()
 ()
 ()
 .connect ('changed', Callable (self, '_add_tooltips'))



 .connect (_on_input_palette_visibility_changed)

 _po_theme_changed ():
 ()
 button_create_color:
  .get_node ('texture_rect').modulate = Settings.theme_color_text.get_value ()

 _add_tooltips ():
 button_transtive:
  .set_tooltip_text (tr ('add_transitive_color_tooltip'))
  Settings.keybinding_color_add.is_valid ():
   .set_tooltip_text ('(' + Settings.keybinding_color_add.get_as_text () + ')\n' + button_transtive.get_tooltip ())
 button_pipette:
  .set_tooltip_text (tr ('palette_color_picker_tooltip'))
  Settings.keybinding_tool_pipette.is_valid ():
   .set_tooltip_text ('(' + Settings.keybinding_tool_pipette.get_as_text () + ')\n' + button_pipette.get_tooltip ())

 _set_dropdown_items (clear: = True):
 popup: PopupMenu = button_dropdown.get_popup ()
 clear:
  ()
 .add_icon_item (Global.add_icon, 'Create')
 .set_item_tooltip (0, 'Create an empty palette')
 .add_icon_item (Global.img_icon, 'Generate with adjustments')
 .set_item_tooltip (1, 'Generate a palette from the image with color adjustments')
 ! input_data:
  .set_item_disabled (popup.get_item_count () - 1, True)
 :
  .set_item_disabled (popup.get_item_count () - 1, ! input_data.can_be_generated ())
 .add_separator ()
 .add_icon_item (Global.load_icon, 'Open')
 .set_item_tooltip (3, 'Create the palette from an image')


 recent_submenu = PopupMenu.new ()
 .set_name ('recent')
 .add_child (recent_submenu)
 .add_submenu_item ('Open Recent', 'recent')
 .set_item_icon (4, Global.load_recent_icon)
 .set_item_tooltip (4, 'Create the palette from a recent image')
 .connect ('id_pressed', Callable (self, '_recent_palette_item_pressed'))
 .add_separator ()
 .add_icon_item (Global.copy_icon, 'Copy', 6)
 .set_item_tooltip (popup.get_item_count () - 1, 'Copy palette')
 .set_item_disabled (popup.get_item_count () - 1, _get_value () == None)
 .add_icon_item (Global.paste_icon, 'Paste', 7)
 .set_item_tooltip (popup.get_item_count () - 1, 'Paste copied palette')
 .set_item_disabled (popup.get_item_count () - 1, ColorContainer.fix_clipboard ().is_empty () and ! DisplayServer.clipboard_has_image () and Global.po_res_copied.is_empty ())
 .add_separator ()
 .add_icon_item (Global.saveas_icon, 'Save As', 8)
 .set_item_tooltip (popup.get_item_count () - 1, 'Save the current palette as')
 .set_item_disabled (popup.get_item_count () - 1, _get_value () == None)
 .add_separator ()
 .add_icon_item (Global.settings_icon, 'Close' if input.button_pressed else 'Manage', 5)
 .set_item_tooltip (popup.get_item_count () - 1, 'Manage the palette' if ! input.button_pressed else 'Close palette management')
 .set_item_disabled (popup.get_item_count () - 1, _get_value () == None)
 ! popup.is_connected ('id_pressed', Callable (self, '_on_dropdown_palette_item_pressed')):
  .connect ('id_pressed', Callable (self, '_on_dropdown_palette_item_pressed'))
 ()

 _on_dropdown_palette_item_pressed (id):
 ! input_data:
  
 id:
  :
   .request_set_value (Color.WHITE)
  :
   input_data.external_generation:
    .request_generation.emit ()
   :
    ._generate_from_layer ()
  :
   ()
  :
   _get_value () != None:
    .button_pressed = ! input.button_pressed
  :
   _get_value () != None:
    (False)
  :
   ! ColorContainer.fix_clipboard ().is_empty ():
    .request_set_value (DisplayServer.clipboard_get ())
    ._manage ()
    
   img: = DisplayServer.clipboard_get_image ()
   img:
    .generate_from_img (img)
    
   Global.po_res_copied.is_empty ():
    
   Global.po_res_copied.size () == 1:
    tmp = Global.po_res_copied.front ().po_manager
    tmp is PixelOverResourceImage:
     .generate_from_img (tmp.image)
  :
   _get_value () != None:
    dialog = Global.create_save_file_dialog (['*.png ; PNG Images'])
    ! dialog:
     
    ! _get_recents ().is_empty ():
     dialog is FileDialog:
      .current_path = _get_recents ().front ()
    .connect ('file_selected', Callable (self, '_on_palette_save_dialog_file_selected'))

 _open_file_dialog (path: String = '' if _get_recents ().is_empty () else _get_recents ().front ()):
 dialog = Global.create_open_file_dialog (Global.get_extensions_for_dialog (Global.img_ext), '', path)
 dialog:
  .connect ('file_selected', Callable (self, '_on_palette_load_dialog_file_selected'))

 _get_recents ():
 Global.get_paths_recent ('palettes')

 _recent_palette_item_pressed (id: int):
 button_dropdown.get_popup ().get_node_or_null ('recent'):
  id == button_dropdown.get_popup ().get_node ('recent').get_item_count () - 1:
   Global.get_paths_recent ('palettes').is_empty ():
    ('palette')
   :
    .clear_paths_recents ('palettes')
    .save_recent_files ()
  :
   _get_recents ().size () > id:
    (_get_recents () [id])

 _set_recent_palette_items ():
 button_dropdown.get_popup ().get_node_or_null ('recent'):
  recent_submenu = button_dropdown.get_popup ().get_node ('recent')
  .clear ()
  path in _get_recents ():
   .add_icon_item (Global.img_icon, Global.get_pretty_file_name (path, True))
   .set_item_tooltip (recent_submenu.get_item_count () - 1, path)
  ! _get_recents ().is_empty ():
   .add_separator ('')
   .add_icon_item (Global.remove_icon, 'Clear Recent Palettes')
   .set_item_tooltip (recent_submenu.get_item_count () - 1, 'Remove all recent palettes in the list')
  :
   .add_icon_item (Global.remove_icon, 'Open Example Palettes')
   .set_item_tooltip (recent_submenu.get_item_count () - 1, 'empty_recent_list')


 _on_palette_load_dialog_file_selected (path: String):
 input_data and path != '':
  .generate_from_file (path)


 _on_palette_save_dialog_file_selected (path: String):
 input_data and input_data.value is ImageTexture and path != '':
  .value.get_image ().save_png (path)



 _sync_input ():
 input and input_data:
  ._sync_input ()
  .texture = input_data.value
  input_data.manage and input_data.value != None:
   .disabled = input_data.value.get_width () >= input_data.max_color
   ('update_colors_container', input_data.value.get_image ())

 _on_button_import_pressed ():
 input_data:
  ._manage ()

 _manage ():
 input_data and input_data.value:
  .hide ()
  .show ()
  ()
  ('update_colors_container', input_data.value.get_image ())
  .get_popup ().set_item_disabled (0, input_data._is_already_palette (input_data.from_img))


 _unmanage ():
 .show ()
 .hide ()




 update_image_from_colors_container ():
 img: Image = Image.create_empty (color_grid_container.get_color_count (), 1, False, Image.FORMAT_RGBA8)
 k in color_grid_container.get_color_count ():
  .set_pixel (k, 0, color_grid_container.get_child (k).color if color_grid_container.get_child (k) is ColorContainer else Color ('#FFFFFF'))
 ('update_colors_container', img)
 .change_image (img)

 update_colors_container (img: Image):

 img != None:
  k in img.get_width ():
   color = img.get_pixel (k, 0)
   color_grid_container.get_color_count () > k:
    child = color_grid_container.get_child (k)
    child.id != k:
     .set_id (k)
    ! Global.is_color_equal (child.color, color):
     .set_color (color)
    .color_mode = color_mode
    .presets = presets




   :
    tmp = color_container_packed.instantiate ()
    (tmp)
    .add_color (tmp)
    .init (k, color)
    .color_mode = color_mode
    .presets = presets


  idx in range (img.get_width (), color_grid_container.get_color_count ()):
   .get_child (idx).queue_free ()

 _color_connect_signals (color_node: ColorContainer):
 .connect ('move', Callable (self, '_color_move'))
 .connect ('add_below', Callable (self, '_color_add_below'))
 .connect ('delete', Callable (self, '_color_delete'))
 .connect ('selected', Callable (self, '_color_select'))
 .connect ('changed', Callable (self, '_color_changed'))
 .connect ('copy', Callable (self, '_color_copy'))

 .connect ('start_drag', Callable (self, '_color_start_drag'))

 .connect ('focus_entered', Callable (self, '_input_focus_entered'))
 .connect ('focus_exited', Callable (self, '_input_focus_exited'))
 .connect ('update_picker_data', Callable (self, '_color_update_picker_data'))


 _color_update_picker_data (color_cont: ColorContainer):
 = color_cont.color_mode
 = color_cont.presets
 k in color_grid_container.get_color_containers ():
  k is ColorContainer:
   .color_mode = color_mode
   .presets = presets

 color_last_selected: ColorContainer
 color_overed: ColorContainer
 dragging: = False

 selection_start_pos: = Vector2 ()
 _on_input_palette_gui_input (event):
 input_data.manage and input.button_pressed:
  event is InputEventMouseButton:
   (event.button_index == MOUSE_BUTTON_LEFT):
    event.pressed:

     ! Input.is_key_pressed (KEY_CTRL) and ! Input.is_key_pressed (KEY_SHIFT) and ! color_picker and _color_container_get_nearest_or_null () == None:
      ok: = True
      node_color in color_grid_container.get_color_containers ():
       node_color.is_popup_open ():
        = False
      ok:
       ()


 _input (event):
 Settings.keybinding_undo.is_match (event) or Settings.keybinding_redo.is_match (event):
  event.is_pressed ():
   ()
 is_visible_in_tree () and input_data.manage and input.button_pressed:
  event is InputEventMouseButton:
   (event.button_index == MOUSE_BUTTON_LEFT):
    ! event.pressed:
     rect_selection.visible and (rect_selection.size.x > 16 or rect_selection.size.y > 16):
      node_color in color_grid_container.get_color_containers ():
       node_color.get_global_rect ().intersects (rect_selection.get_global_rect ()):
        .select ()
       ! Input.is_key_pressed (KEY_CTRL) and ! Input.is_key_pressed (KEY_SHIFT):
        .deselect ()

     .visible = False
     dragging:
      color_overed != None:
       color_overed.over == ColorContainer.OVER.left:
        (color_overed)
       :
        (color_overed, True)
      k in color_grid_container.get_color_containers ():
       .dragging (False)
       .set_custom_mouse_cursor (None)
       = False
       .self_modulate.a = 1
    color_grid_container._is_mouse_inside (event):
     tmp = _color_container_get_nearest_or_null ()
     tmp == None or ! tmp.button_pressed:
      .visible = True
      .size = Vector2.ZERO
      .global_position = get_global_mouse_position ()
      = get_global_mouse_position ()
  event is InputEventMouseMotion:
   dragging:
    .visible = False
    selected = _color_container_get_nearest_or_null (True)
    = selected
    k in color_grid_container.get_color_containers ():
     k == color_overed:
      .start_over ()
      = k
     :
      .stop_over ()
   rect_selection.visible and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
    mouse_pos: Vector2 = get_global_mouse_position ()
    .x = clamp (mouse_pos.x, global_position.x, global_position.x + size.x)
    .y = clamp (mouse_pos.y, global_position.y, global_position.y + size.y)
    mouse_pos.x < selection_start_pos.x:
     .global_position.x = mouse_pos.x
     .size.x = selection_start_pos.x - rect_selection.global_position.x
    :
     .global_position.x = selection_start_pos.x
     .size.x = mouse_pos.x - selection_start_pos.x
    mouse_pos.y < selection_start_pos.y:
     .global_position.y = mouse_pos.y
     .size.y = selection_start_pos.y - rect_selection.global_position.y
    :
     .global_position.y = selection_start_pos.y
     .size.y = mouse_pos.y - selection_start_pos.y

 _color_container_get_nearest_or_null (unselected_only = False, max_distance: float = 25):
 min_distance: = max_distance + 1
 selected: ColorContainer
 k in color_grid_container.get_color_containers ():
  ! unselected_only or ! (k in colors_selected ()):
   coef = k.size.y / k.size.x
   pos: Vector2 = k.get_global_rect ().position + k.size / 2
   .x *= coef
   mouse: Vector2 = get_global_mouse_position ()
   .x *= coef
   dis: = pos.distance_to (mouse)
   dis < min_distance and dis < max_distance:
    = dis
    = k
 selected

 _color_changed (node: ColorContainer, log_value: bool):
 input_data and input_data.value is Texture2D:
  img: Image = input_data.value.get_image ().duplicate ()
  .set_pixel (node.id, 0, node.color)
  node_color in colors_selected ():
   node_color == node:
    
   .color = node.color
   .set_pixel (node_color.id, 0, node_color.color)
  .change_image (img)

 _add_transitive_color ():
 input_data.manage and input.button_pressed:
  colors_selected ().size () == 0:
   ()
  ()

 _color_move (targeted_node: ColorContainer, after = False):
 tmp: = colors_selected ()
 after:
  .reverse ()
 node_color in tmp:
  pos: int = -1
  before_pos: int = -1
  k in color_grid_container.get_child_count ():
   color_grid_container.get_child (k) == targeted_node:
    = k + 1 if after else k
   color_grid_container.get_child (k) == node_color:
    = k
  pos != -1:
   -= 1 if before_pos < pos else 0
   .move_child (node_color, pos)
 ()

 _color_start_drag ():
 .set_custom_mouse_cursor (Global.mouse_drag_icon)
 = True
 k in colors_selected ():
  .self_modulate.a = 0.25
 k in color_grid_container.get_color_containers ():
  .dragging ()








 _color_copy (selected_only: = True):
 res: = []
 selected_only:
  colors_selected ().size () == 1:
   .clipboard_set (colors_selected ().front ().color.to_html ())
   False
  :
   color_cont in colors_selected ():
    .push_back (color_cont.color.to_html ())
 :
  _get_value () is Texture2D:
   img: Image = input_data.value.get_image ()
   img.get_width () == 1:
    .clipboard_set (img.get_pixel (0, 0).to_html ())
    False
   :
    k in img.get_width ():
     .push_back (img.get_pixel (k, 0).to_html ())
 .clipboard_set (JSON.stringify (res))


 _color_add_below (color = None):
 pos: = -1
 color is String:
  = ColorContainer.fix_clipboard (color)
 old_colors_selected: = colors_selected ().duplicate ()
 old_colors_selected.is_empty () and color_grid_container.get_color_count () > 0:
  node_color = color_grid_container.get_color_containers () [color_grid_container.get_color_count () - 1]
  color == None:
   (node_color, color_grid_container.get_child ((pos + 1) % color_grid_container.get_color_count ()))
  color is Color:
   (node_color, color)
  color is Array:
   .invert ()
   k in color:
    (node_color, k)
 :
  i in old_colors_selected.size ():
   node_color: ColorContainer = old_colors_selected [i]
   color_grid_container.get_color_count () < input_data.max_color:
    k in color_grid_container.get_color_count ():
     color_grid_container.get_child (k) == node_color:
      = k
    pos != -1:

     color == None:
      (node_color, color_grid_container.get_child ((pos + 1) % color_grid_container.get_color_count ()))
     color is Color:
      i == old_colors_selected.size () - 1:
       (node_color, color)
     color is Array:
      color.size () > i:
       i < old_colors_selected.size () - 1:
        (node_color, color [i])
       :
        arr: = range (i, color.size ())
        .reverse ()
        j in arr:
         (node_color, color [j])
 ()

 _create_color ():
 target: = color_grid_container.get_child (0)
 node_color: = color_grid_container.get_child (color_grid_container.get_color_count () - 1)
 (node_color, target)
 ()

 _add_color (node_color: ColorContainer, target):
 input_data and input_data.value and input_data.value.get_width () < input_data.max_color:
  col: Color = Color.WHITE
  node_color and target is ColorContainer:
   = node_color.color.lerp (target.color, 0.5)
  target is Color:
   = target
  tmp: = color_container_packed.instantiate ()
  (tmp)
  node_color:
   ! Input.is_key_pressed (KEY_CTRL) and ! Input.is_key_pressed (KEY_SHIFT):
    .deselect ()
   .add_sibling (tmp)
  :
   .add_color (tmp)
  node_color:
   .init (node_color.id + 1, col)
  :
   .init (0, col)

  .button_pressed = True

 _color_select (selected_node: ColorContainer, value: bool = True):
 ! Input.is_key_pressed (KEY_CTRL) and ! Input.is_key_pressed (KEY_SHIFT):
  ()
 input_data and input_data.value and ! selected_node.button_pressed:
  .select ()
  Input.is_key_pressed (KEY_SHIFT):
   color_last_selected != None:
    node_color in color_grid_container.get_color_containers ():
     node_color.id in range (color_last_selected.id, selected_node.id, 1 if selected_node.id > color_last_selected.id else -1):
      .select ()

  = selected_node
 :
  .deselect ()
  = None

 colors_selected () -> Array:
 tmp: = []
 node_color in color_grid_container.get_color_containers ():
  node_color.button_pressed:
   .push_back (node_color)
 tmp

 colors_unselected ():
 tmp: = []
 node_color in color_grid_container.get_color_containers ():
  ! node_color.button_pressed:
   .push_back (node_color)
 tmp

 _color_unselect_all ():
 node_color in color_grid_container.get_color_containers ():
  .deselect ()

 _color_select_all ():
 node_color in color_grid_container.get_color_containers ():
  .select ()


 _color_delete ():
 input_data:
  tmp = []
  k in colors_unselected ():
   .push_back (k.id)
  tmp.size () > 0:
   img: Image = input_data.value.get_image ()
   new_img: = Image.create_empty (tmp.size (), 1, False, Image.FORMAT_RGBA8)
   k in new_img.get_width ():
    .set_pixel (k, 0, img.get_pixel (tmp [k], 0))
   .change_image (new_img)
  :
   .change_image (None)
  ()

 _on_input_palette_resized ():
 color_grid_container:



  



 _dropdown_managed_items ():
 popup: PopupMenu = dropdown_manage.get_popup ()



 .add_icon_item (Global.reset_icon, 'Reimport', 0)
 .set_item_tooltip (popup.get_item_count () - 1, 'Return to the import menu to regenerate the palette from an image')
 .connect ('id_pressed', Callable (self, '_on_dropdown_managed_item_pressed'))
 _on_dropdown_managed_item_pressed (id: int):
 input_data:
  id:



   :
    ._unmanage ()

 _dropdown_sort_items ():
 popup: PopupMenu = dropdown_sort.get_popup ()
 .add_item ('Invert')
 .set_item_tooltip (popup.get_item_count () - 1, 'Reverse the palette colors order')
 .add_separator ()
 .add_item ('Sort by distance CIELAB')
 .set_item_metadata (popup.get_item_count () - 1, 'cielab')
 .set_item_tooltip (popup.get_item_count () - 1, 'Sort selected colors by their distance in CIELAB space')
 .add_item ('Sort by distance HSB')
 .set_item_metadata (popup.get_item_count () - 1, 'hsv')
 .set_item_tooltip (popup.get_item_count () - 1, 'Sort selected colors by their distance in HSB space')
 .add_item ('Sort by distance RGB')
 .set_item_metadata (popup.get_item_count () - 1, 'rgb')
 .set_item_tooltip (popup.get_item_count () - 1, 'Sort selected colors by their distance in RGB space')
 .add_separator ()
 .add_item ('Sort by Hue')
 .set_item_metadata (popup.get_item_count () - 1, '_sort_colors_hue')
 .set_item_tooltip (popup.get_item_count () - 1, 'Sort selected colors by their hue value')
 .add_item ('Sort by Saturation')
 .set_item_metadata (popup.get_item_count () - 1, '_sort_colors_saturation')
 .set_item_tooltip (popup.get_item_count () - 1, 'Sort selected colors by their saturation value')
 .add_item ('Sort by Brightness')
 .set_item_metadata (popup.get_item_count () - 1, '_sort_colors_brightness')
 .set_item_tooltip (popup.get_item_count () - 1, 'Sort selected colors by their brightness value')
 .add_separator ()
 .add_item ('Sort by Red')
 .set_item_metadata (popup.get_item_count () - 1, '_sort_colors_red')
 .set_item_tooltip (popup.get_item_count () - 1, 'Sort selected colors by their red value')
 .add_item ('Sort by Green')
 .set_item_metadata (popup.get_item_count () - 1, '_sort_colors_green')
 .set_item_tooltip (popup.get_item_count () - 1, 'Sort selected colors by their green value')
 .add_item ('Sort by Blue')
 .set_item_metadata (popup.get_item_count () - 1, '_sort_colors_blue')
 .set_item_tooltip (popup.get_item_count () - 1, 'Sort selected colors by their blue value')
 .connect ('id_pressed', Callable (self, '_on_dropdown_sort_item_pressed'))

 _on_dropdown_sort_item_pressed (id: int):
 colors_selec: = colors_selected ()
 tmp: = []
 colors_selec.size () > 1:
  node_color in colors_selec:
   .push_back (node_color.color)
 :
  = color_grid_container.get_color_containers ()
  node_color in colors_selec:
   .push_back (node_color.color)
 metadata = dropdown_sort.get_popup ().get_item_metadata (id)
 metadata is String:
  metadata.begins_with ('_sort_'):
   .sort_custom (Callable (PixelOverColor.new (), metadata))
  :
   = PixelOverColor.new ().sort_colors (tmp, metadata)
 :
  .reverse ()
 k in tmp.size ():
  [k].color = tmp [k]
 ()




 _on_input_palette_visibility_changed ():
 input_data and input_data.value == None and is_visible_in_tree ():
  .requiert_focus ()
  get_tree ().process_frame
  .show_popup ()


 _on_button_pipette_toggled (button_pressed):
 ! button_pressed:
  
 ! input_data.manage or ! input.button_pressed:
  
 r = get_tree ().get_root ()
 picker = Control.new ()
 .add_child (picker)
 .set_as_top_level (True)
 .set_anchors_and_offsets_preset (PRESET_FULL_RECT)
 .set_default_cursor_shape (CURSOR_POINTING_HAND)
 .connect ('gui_input', Callable (self, '_color_picker_input').bind (picker))
 .call_deferred ('connect', 'hidden', button_pipette, 'set_pressed_no_signal', [False])
 .move_to_front ()

 .set_cursor_color_picker (Input.CURSOR_POINTING_HAND)
 .connect ('hidden', Callable (picker, 'queue_free'))
 .connect ('hidden', Callable (Global, 'init_cursors'))

 _color_picker_input (event, picker):
 event is InputEventMouseButton and event.get_button_index () == MOUSE_BUTTON_LEFT and ! event.pressed:
  r = get_tree ().get_root ()
  ! r.get_visible_rect ().has_point (event.get_global_position ()):
   .hide ()
   
  img: Image = r.get_texture ().get_image ()
  ! img.is_empty ():
   ofs: Vector2 = event.get_global_position () - r.get_visible_rect ().position
   c: Color = img.get_pixel (ofs.x, r.get_visible_rect ().size.y - ofs.y)
   input_data:
    .color_select_by_color (c)
  .hide ()
  