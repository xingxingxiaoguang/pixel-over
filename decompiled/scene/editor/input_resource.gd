extends EditorInputDropDownButton

 EditorInputResource

 var ref_cont = $'%ref_cont'
 var inputs_cont: = $'%inputs_cont'

 update_icon (new_icon = None):
 (new_icon)
 '%icon_preview'.texture = new_icon
 input_data:
  .texture_filter = input_data.flags
  '%icon_preview'.texture_filter = input_data.flags
 ()

 _sync_input ():
 input:
  .tooltip_text = ''
  input_data:
   input_data.value is PixelOverResource:
    .tooltip_text = input_data.value.get_path () if input_data.value.get_path () != '' else input_data.value.get_object_name ()
   inputs_cont:





    k in inputs_cont.get_children ():
     .queue_free ()
    is_selected ():
     ()
 ._sync_input ()

 apply_ref_count ():
 ref_cont:
  ref_count = 0
  .hide ()
  _get_value () is PixelOverResource and _get_value ().is_editable ():
   = _get_value ().get_ref_count_cached ()
  ref_count > 1:
   .show ()
   .get_node ('ref_button').text = str (ref_count)




 _on_button_toggled (button_pressed):
 ._on_button_toggled (button_pressed)
 button_pressed:
  ()

 _display_sub_inputs ():
 k in inputs_cont.get_children ():
  ! k.is_queued_for_deletion ():
   
 input_data.value is PixelOverResource and ! external_manage:
  .add_child (input_data.value.get_hud_inputs ())
  input_data and (input_data.collapse != '' or input_data.has_meta ('input')):
   k in inputs_cont.get_children ():
    k is VBoxContainer:
     c in k.get_children ():
      c is Collapse:
       .set ('theme_override_styles/panel', preload ('res://editor-theme/panel/panel_darkest_round_semi_transparent.tres'))

 _metadata_updated ():
 ._metadata_updated ()
 (input_data.icon_texture)
 ()

 _set_dropdown_items (clear: = True):
 ! button_dropdown or ! input_data:
  
 popup: PopupMenu = button_dropdown.get_popup ()
 clear:
  ()



 .add_icon_item (Global.mouse_icon, 'Pick', Items.PICK)
 .set_item_tooltip (popup.get_item_count () - 1, 'Pick a file across the current project')
 ! input_data.only_allow_pick:
  .add_icon_item (Global.load_icon, 'Open', Items.OPEN)
  .set_item_tooltip (popup.get_item_count () - 1, 'Open a file, to replace current file')
  .set_item_disabled (popup.get_item_count () - 1, input_data.load_ext_filters.is_empty ())
  recent_submenu = PopupMenu.new ()
  .set_name ('recent')
  .add_child (recent_submenu)
  .add_submenu_item ('Open Recent', 'recent', Items.OPEN_RECENT)
  .set_item_icon (popup.get_item_count () - 1, Global.load_recent_icon)
  .set_item_tooltip (popup.get_item_count () - 1, 'Open a file from a recent files')
  .set_item_disabled (popup.get_item_count () - 1, input_data.load_ext_filters.is_empty ())
  .add_separator ()
  .add_icon_item (Global.copy_icon, 'Copy', Items.COPY)
  .set_item_disabled (popup.get_item_count () - 1, _get_value () == None)
  .add_icon_item (Global.paste_icon, 'Paste', Items.PASTE)
  .set_item_disabled (popup.get_item_count () - 1, Global.po_res_copied.is_empty ())
  .add_separator ()
  .add_icon_item (Global.saveas_icon, 'Save As', Items.SAVE_AS)
  .set_item_tooltip (popup.get_item_count () - 1, 'Save the current resource as')
  .set_item_disabled (popup.get_item_count () - 1, _get_value () == None or input_data.save_ext_filters.is_empty ())
 ._set_dropdown_items (False)

 _set_recent_resource_items ():
 ! input_data:
  
 recent_submenu = button_dropdown.get_popup ().get_node ('recent')
 ! recent_submenu:
  
 .clear ()
 files: = _recent_resources ()
 path in files:
  recent_submenu.get_item_count () < 10:
   .add_icon_item (Global.get_file_icon (path), Global.get_pretty_file_name (path, True))
   .set_item_tooltip (recent_submenu.get_item_count () - 1, path)
 ! files.is_empty ():
  .add_separator ('')
  .add_icon_item (Global.remove_icon, 'Clear Recent Files')
  .set_item_tooltip (recent_submenu.get_item_count () - 1, 'Open')
 :
  .add_icon_item (Global.load_icon, _empty_recent_item_text ())
  .set_item_tooltip (recent_submenu.get_item_count () - 1, 'empty_recent_list')

 ! recent_submenu.is_connected ('id_pressed', Callable (self, '_recent_resource_item_pressed')):
  .connect ('id_pressed', Callable (self, '_recent_resource_item_pressed'))

 _empty_recent_item_text ():
 'Open'

 _empty_recent_item_path ():
 _get_dialog_path ()

 _recent_resource_item_pressed (id: int):
 id == button_dropdown.get_popup ().get_node ('recent').get_item_count () - 1:
  _recent_resources ().is_empty ():
   (_empty_recent_item_path ())
  :
   path in _recent_resources ():
    .remove_path_recent ('files', path)
   .save_recent_files ()

 :
  path: String = _recent_resources () [id]
  ([path])

 _recent_resources () -> Array:
 ! input_data:
  []
 Global.get_recent_filtered (input_data.load_ext_filters)

 _on_dropdown_item_pressed (id):
 ._on_dropdown_item_pressed (id)
 id:
  .PICK:
   input_data:
    tmp: PickResourceDialog = preload ('res://scene/editor/dialog/pick_resource_dialog.tscn').instantiate ()
    .add_dialog (tmp)
    .pick_po_resource.connect (input_data.request_set_value)
    .init (input_data.get_project_node (), input_data.allowed_types, input_data.accept_all_types)
  .OPEN:
   ()



  .SAVE_AS:
   _get_value () != None:
    dialog = Global.create_save_file_dialog (Global.get_extensions_for_dialog (input_data.save_ext_filters), '', _get_dialog_path ())
    dialog:
     .connect ('file_selected', Callable (self, '_on_save_dialog_file_selected'))
  .COPY:
   _get_value () != None:
    _get_value () is PixelOverResource:
     po_clipboard = PixelOverClipBoard.new ()
     .type = PixelOverClipBoard.TYPE.copy
     .po_manager = _get_value ()
     .po_res_copied = [po_clipboard]
    _get_value () is Array:
     res: = []
     k in _get_value ():
      ! k is PixelOverResource:
       
      po_clipboard = PixelOverClipBoard.new ()
      .type = PixelOverClipBoard.TYPE.copy
      .po_manager = k
      .push_back (po_clipboard)
     .po_res_copied = res
  .PASTE:
   Global.po_res_copied.is_empty ():
    
   Global.po_res_copied.size () == 1:
    tmp = Global.po_res_copied.front ().po_manager
    (tmp)
   :
    res: = []
    k in Global.po_res_copied:
     .push_back (k.po_manager)
    (res)
 _get_dialog_path () -> String:
 input_data:
  input_data.value is PixelOverResource:
   input_data.value.get_path ()
  input_data.value is Array and ! input_data.value.is_empty ():
   input_data.value.front () is PixelOverResource:
    input_data.value.front ().get_path ()
 ''
 _show_load_dialog (path: String = _get_dialog_path ()):
 input_data:
  = path.get_base_dir ()
  dialog = Global.create_open_files_dialog (Global.get_extensions_for_dialog (input_data.load_ext_filters), '', path)
  dialog:
   .connect ('files_selected', Callable (self, '_on_load_dialog_files_selected'))


 _on_load_dialog_files_selected (paths: PackedStringArray):
 (paths)


 _on_button_dropdown_about_to_show ():
 ._on_button_dropdown_about_to_show ()
 ()


 _on_cont_resized ():
 k in $canvas_layer / cont.get_children ():
  k is FileDialog:
   .set_offsets_preset (Control.PRESET_FULL_RECT, Control.PRESET_MODE_MINSIZE)
   k.visible:
    .hide ()
    .popup_centered ()


 _on_save_dialog_file_selected (path):
 _get_value () is PixelOverResource:
  ().export_resource (path)
 _get_value () is Array:
  k in _get_value ().size ():
   res = _get_value () [k]
   res is PixelOverResource:
    .export_resource (path.split ('.') [0] + '_' + str (k + 1).pad_zeros (str (_get_value ().size ()).length ()) + '.' + path.get_extension ())


 _on_ref_button_pressed ():
 dialog = Global.create_confirmation_dialog ('make_resource_unique')
 dialog:
  .connect ('confirmed', Callable (self, '_make_unique_dialog_confirmed'))

 _make_unique_dialog_confirmed ():
 ! _get_value ():
  
 (PixelOverResources.add_and_get_resource (_get_value ().get_script ().new (), _get_value (), input_data.get_project_node (), True))


 _on_icon_preview_resized ():
 texture = $'%icon_preview'.texture
 ! texture:
  '%icon_preview'.custom_minimum_size.y = 0
  

 ratio: float = 9.0 / 16.0
 '%icon_preview'.custom_minimum_size.y = clamp ($'%icon_preview'.size.x * ratio, 50, 200)
 '%icon_preview'.size.y = $'%icon_preview'.custom_minimum_size.y