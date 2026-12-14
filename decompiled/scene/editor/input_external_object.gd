class_name EditorInputExternalObject extends EditorInputDropDownButton

 var line_edit: LineEdit = $'%line_edit'

 _ready ():
 ._ready ()
 = True
 = True

 _set_dropdown_items (clear: = True):
 ! button_dropdown or ! input_data:
  
 popup: PopupMenu = button_dropdown.get_popup ()
 clear:
  ()



 _get_recent_folder () == 'shaders':
  .add_icon_item (Global.add_icon, 'New', Items.CREATE)
  .set_item_tooltip (popup.get_item_count () - 1, 'New')
  .add_separator ()
  .add_icon_item (Global.load_icon, 'Open', Items.OPEN)
  .set_item_tooltip (popup.get_item_count () - 1, 'Open a file, to replace current file')
  recent_submenu = PopupMenu.new ()
  .set_name ('recent')
  .add_child (recent_submenu)
  .add_submenu_item ('Open Recent', 'recent', Items.OPEN_RECENT)
  .set_item_icon (popup.get_item_count () - 1, Global.load_recent_icon)
  .set_item_tooltip (popup.get_item_count () - 1, 'Open a file from a recent files')

  .add_separator ()
  .add_icon_item (Global.copy_icon, 'Copy', Items.COPY)
  .set_item_disabled (popup.get_item_count () - 1, _get_value () == None)
  .add_icon_item (Global.paste_icon, 'Paste', Items.PASTE)
  .set_item_disabled (popup.get_item_count () - 1, Global.po_inputs_copied.is_empty ())
  .add_separator ()
 .add_icon_item (Global.saveas_icon, 'Save As', Items.SAVE_AS)
 .set_item_tooltip (popup.get_item_count () - 1, 'Save the current resource as')
 .set_item_disabled (popup.get_item_count () - 1, _get_value () == None)

 ._set_dropdown_items (False)

 _on_dropdown_item_pressed (id):
 ._on_dropdown_item_pressed (id)
 ! input_data:
  
 id:
  .CREATE:
   input_data is InputExternalObjectData:
    .request_create_new.emit ()
   :
    .custom_signal.emit ('request_create_new', None)
  .COPY:
   input_data is InputExternalObjectData:
    .po_inputs_copied = _get_value ().inputs
   :
    get_project_node ():
     ()._copy (get_project_node ().MENU.copy)
  .PASTE:
   input_data is InputExternalObjectData:
    ! _get_value ():
     .request_create_new.emit ()
    _get_value () != None:
     k in Global.po_inputs_copied:
      ! k is InputData:
       
      i in _get_value ().inputs:
       k.id == i.id and ! i.disabled and i.visible:
        .request_set_value (k.get_value ())
   :
    .custom_signal.emit ('request_paste', None)
  .OPEN:
   ()
  .SAVE_AS:
   exts: Array = _get_save_extensions ()
   exts.is_empty ():
    
   dialog = Global.create_save_file_dialog (Global.get_extensions_for_dialog (exts), '', get_default_path ())
   dialog:
    .connect ('file_selected', Callable (self, '_on_save_dialog_file_selected'))

 _get_related_object ():
 input_data is InputExternalObjectData:
  input_data.get_value ()
 input_data.inputs_manager

 _get_allowed_object_type () -> Array:
 input_data is InputExternalObjectData:
  input_data.allowed_object_types
 input_data.inputs_manager:
  [input_data.inputs_manager.type]
 []

 _get_save_extensions () -> Array:
 _get_related_object () is PixelOverShaderManager:
  exts: = Global.shader_ext
  .erase ('shadercfg')
  exts
 _get_related_object () is PixelOverAnimation or _get_related_object () is PixelOverAnimationFolder:
  Global.animation_ext
 []

 _get_load_extensions () -> Array:
 'shader' in _get_allowed_object_type ():
  Global.shader_ext
 _get_related_object () is PixelOverAnimation or _get_related_object () is PixelOverAnimationFolder:
  Global.animation_ext + Global.project_ext
 []

 _get_recent_folder () -> String:
 _get_related_object () is PixelOverShaderManager:
  'shaders'
 _get_related_object () is PixelOverAnimation or _get_related_object () is PixelOverAnimationFolder:
  'animations'
 'shader' in _get_allowed_object_type ():
  'shaders'
 'files'

 _set_recent_items ():
 ! input_data:
  
 recent_submenu = button_dropdown.get_popup ().get_node ('recent')
 ! recent_submenu:
  
 .clear ()
 files: Array = Global.get_paths_recent (_get_recent_folder ())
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

 ! recent_submenu.is_connected ('id_pressed', Callable (self, '_recent_shader_item_pressed')):
  .connect ('id_pressed', Callable (self, '_recent_shader_item_pressed'))

 _empty_recent_item_text ():
 'Open'

 shader_import_popup (start_path: String = get_default_path ()):
 dialog = Global.create_open_file_dialog (Global.get_extensions_for_dialog (_get_load_extensions ()), 'Open', start_path)
 dialog:
  .connect ('file_selected', Callable (self, '_on_file_importshader_file_selected'))

 _recent_shader_item_pressed (id: int):
 recent_popup = button_dropdown.get_popup ().get_node ('recent')
 id == recent_popup.get_item_count () - 1:
  Global.get_paths_recent (_get_recent_folder ()).is_empty ():
   ()
  :
   .clear_paths_recents (_get_recent_folder ())
   .save_recent_files ()
 :
  idx = recent_popup.get_item_index (id)
  (recent_popup.get_item_tooltip (idx))

 _on_file_importshader_file_selected (path):
 get_project_node () != None:
  _get_recent_folder () == 'shaders':
   ().load_shader (path)
  _get_recent_folder () == 'animations':
   ().load_animation (path)
  .add_path_recents (_get_recent_folder (), path)
  .save_recent_files ()

 _on_save_dialog_file_selected (path):
 get_project_node () != None:
  _get_recent_folder () == 'shaders':
   ().save_current_shader (path)
  _get_recent_folder () == 'animations':
   ().save_animation (_get_related_object (), path)
  get_project_node ().project_loaded
  .add_path_recents (_get_recent_folder (), path)
  .save_recent_files ()

 get_default_path () -> String:
 _get_recent_folder () == 'shaders':
  path: = ''
  get_project_node () != None:
   = get_project_node ().get_current_shader_path ()
  path == '':
   = ('shader')
  path
 _get_recent_folder () == 'animations':
  _get_related_object ():
   _get_related_object ().input_object_name.get_value () + '.' + _get_save_extensions ().front ()
 ''

 _get_text_value ():
 input_data is InputTextData:
  input_data.get_value ()
 input_data is InputExternalObjectData and input_data.input_text_data:
  input_data.input_text_data.get_value ()
 None

 _sync_input ():
 ._sync_input ()
 line_edit:
  .visible = _get_value () != None
  new_text = _get_text_value ()
  ! new_text is String:
   = ''
  new_text != line_edit.text:
   .text = new_text

 _on_line_edit_text_changed (new_text):
 input_data is InputTextData:
  input_data.request_set_value (new_text)
 input_data is InputExternalObjectData and input_data.input_text_data:
  .input_text_data.request_set_value (new_text)


 _on_line_edit_focus_exited ():
 .deselect ()


 _on_line_edit_text_entered (_new_text):
 .release_focus ()


 _on_line_edit_focus_entered ():
 get_tree ().process_frame
 .select_all ()

 _metadata_updated ():
 ._metadata_updated ()
 disabled: bool = input_data == None
 input_data is InputTextData:
  = input_data.disabled
 input_data is InputExternalObjectData:
  = input_data.input_text_data == None or input_data.input_text_data.disabled
 line_edit:
  .set_editable (! disabled)
  .focus_mode = Control.FOCUS_ALL if ! disabled else Control.FOCUS_NONE
  .selecting_enabled = ! disabled

 _on_button_dropdown_about_to_show ():
 ._on_button_dropdown_about_to_show ()
 ()