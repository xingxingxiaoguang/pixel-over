class_name ImportAnimationsDialog extends POWindowDialog

 import_animations (path, animations_id, objects_binding, resource_binding)

 var tree_animations: = % tree_animations

 path: String
 project_node: SpritesheetEditor

 po_animations: Dictionary = {}
 po_managers: Dictionary = {}
 po_resources: Dictionary = {}

 object_tracks: Dictionary = {}

 POObject:
 id: int
 main_type: String
 type: String
 parent_id: int
 parent: POObject
 data: Dictionary = {}
 path: = ''
 object
 _init (new_id: int, new_type: String) -> void:
  = new_id
  = new_type

 init (new_path: String, new_project_node: SpritesheetEditor):
 = new_path
 = new_project_node
 (path)
 ()

 _update_animation_tree ():
 id in po_resources:
  po_res: POObject = po_resources [id]
  .object = PixelOverResources.get_resource_from_path (None, po_res.path)
  ! po_res.object:
   res in PixelOverResources.resources:
    res.get_type () == po_res.type:
     .object = res
 id in po_managers:
  po_m: POObject = po_managers [id]
  project_node:
   po_m.type == 'shader':
    best_shader_manager: PixelOverShaderManager
    shader_manager in project_node.shader_manager_cont.get_children ():
     po_m.path == shader_manager.get_object_name ():
      = shader_manager
     best_shader_manager == None:
      = shader_manager
    .object = best_shader_manager
   :
    best_po_m: PixelOverNodeManager = project_node.get_manager_from_path (po_m.path)
    best_po_m == None:
     po_manager in project_node.get_po_children_recursive ():
      po_m.data.get ('object_name', '') == po_manager.get_object_name ():
       = po_manager
      best_po_m == None and po_m.type == po_manager.type:
       = po_manager
    .object = best_po_m
  po_m.parent_id != -1:
   parent_id in po_managers:
    parent_po_m: POObject = po_managers [parent_id]
    po_m.parent_id == parent_po_m.id:
     .parent = parent_po_m
 .smart_clear ()
 keys: = po_animations.keys ()
 id in keys:
  type: String = po_animations [id].type
  parent_tree: TreeItem
  parent_id: int = po_animations [id].parent_id
  parent_id != -1:
   item in tree_animations.get_all_items ():
    item.get_metadata (0) == parent_id:
     = item
  tree_item: TreeItem = tree_animations.create_item (parent_tree)
  .set_icon (0, Global.animation_icon if type == 'animation' else Global.animation_folder_icon)
  .set_text (0, po_animations [id].data.get ('object_name', ''))
  .set_metadata (0, id)
  (tree_item)
 .finish_init ()
 tree_animations.get_root ():
  .select (tree_animations.get_root (), 0)
 button_apply.disabled = _get_selected_po_animations ().is_empty ()

 _update_anim_item_buttons (tree_item: TreeItem):
 .clear_buttons ()
 has_unbinded: = False
 obj in _get_animation_objects (tree_item):
  obj.object == None:
   = True
 has_unbinded:
  .add_button (0, Global.alert_icon, 0, True, 'missing_track_binding', 'missing_track_binding')
 .add_button (0, Global.check_on_icon, 1, False, 'Import this animation', 'Import this animation')


 _load_objects_from_files (path: String):
 = {}
 po_file = PixelOverFile.new ()
 err = po_file.start_read (path)
 = po_file.parse_next ()
 err:
  ()
  
 curr_type: = ''
 curr_id: = 0
 curr_tags: = {}
 curr_pos: int = po_file.get_file_ref ().get_position () if po_file.get_file_ref () else 0
 err == OK:
  = po_file.get_current_section_name ()
  = po_file.get_current_section_tags ()
  curr_type != '':
   = Global.get_dict_value (curr_tags, 'id', -1)
   curr_type:
    , 'shader', 'object', 'animation':
     type: String = Global.get_dict_value (curr_tags, 'type', '')
     parent_id: int = Global.get_dict_value (curr_tags, 'parent_id', -1)
     dict = po_managers
     curr_type:
      :
       = po_animations
      :
       = po_resources
     [curr_id] = POObject.new (curr_id, type)
     [curr_id].main_type = curr_type
     [curr_id].parent_id = parent_id
     [curr_id].path = Global.get_dict_value (curr_tags, 'path', '')
     = po_file.parse_next ()
     err != ERR_FILE_EOF and po_file.get_current_var_name () != '':
      [curr_id].data [po_file.get_current_var_name ()] = po_file.get_current_var_value ()
      = po_file.parse_next ()
     dict [curr_id].path == '':
      dict [curr_id].data.has ('path'):
       [curr_id].path = dict [curr_id].data.path
      dict [curr_id].path == '' and dict [curr_id].data.has ('object_name'):
       [curr_id].path = dict [curr_id].data.object_name
    :
     res_tags: = po_file.get_current_section_tags ()
     res_size: int = Global.get_dict_value (res_tags, 'size', 0)
     key: String = Global.get_dict_value (res_tags, 'key', '')
     res_size > 0 and key != '' and po_file.get_file_ref ():
      .get_file_ref ().get_buffer (res_size)
     = po_file.parse_next ()
    :
     obj_id: int = Global.get_dict_value (curr_tags, 'obj_id', -1)
     anim_id: int = Global.get_dict_value (curr_tags, 'anim_id', -1)
     dict: Dictionary
     obj_id != -1:
      = po_managers
     :
      res_id: int = Global.get_dict_value (curr_tags, 'res_id', -1)
      res_id != -1:
       = res_id
       = po_resources
     id in dict:
      id == obj_id:
       ! object_tracks.has (anim_id):
        [anim_id] = []
       [anim_id].push_back (dict [id])

  ! po_file.is_reading () or ! po_file.get_file_ref ():
   = ERR_FILE_EOF
  :
   curr_pos == po_file.get_file_ref ().get_position ():
    = po_file.parse_next ()
   ! po_file.is_reading () or ! po_file.get_file_ref ():
    = ERR_FILE_EOF
   :
    = po_file.get_file_ref ().get_position ()

 _load_error ():
 .create_accept_dialog ('project_error', 'Warning')

 _update_buttons_color (item: TreeItem, disabled: bool):
 idx: int = item.get_button_by_id (0, 1)
 .set_button_color (0, idx, Color (1, 1, 1, 0.5) if disabled else Color (1, 1, 1, 1))
 sub_item in item.get_children ():
  (sub_item, item.get_button (0, idx) == Global.check_off_icon or disabled)

 _on_tree_animations_button_clicked (item: TreeItem, column: int, id: int, mouse_button_index: int) -> void:
 id == 1:
  idx: int = item.get_button_by_id (0, 1)
  item.get_button (0, idx) == Global.check_off_icon:
   .set_button (0, idx, Global.check_on_icon)
   sub_item in item.get_children ():
    (sub_item, item.get_button_color (0, idx).a < 1)
  :
   .set_button (0, idx, Global.check_off_icon)
   sub_item in item.get_children ():
    (sub_item, True)
  button_apply.disabled = _get_selected_po_animations ().is_empty ()
 :
  .select (item, 0)

 _get_selected_po_animations () -> Array:
 res: = []
 item in tree_animations.get_all_items ():
  idx: int = item.get_button_by_id (0, 1)
  item.get_button (0, idx) == Global.check_on_icon and item.get_button_color (0, idx).a == 1.0:
   .push_back (item.get_metadata (0))
 res

 _on_button_apply_pressed () -> void:
 has_unbinded: = False
 obj in _get_animation_objects (tree_animations.get_root ()):
  obj.object == None:
   = True
 has_unbinded:
  dialog = Global.create_confirmation_dialog (tr ('confirm_missing_track_binding'))
  dialog:
   .confirmed.connect (_continue_apply)
 :
  ()


 _continue_apply ():
 po_managers_bind: = {}
 id in po_managers:
  [id] = po_managers [id].object
 po_resources_bind: = {}
 id in po_resources:
  obj in _get_animation_objects (tree_animations.get_root ()):
   obj == po_resources [id]:
    [id] = po_resources [id].object
 .emit (path, _get_selected_po_animations (), po_managers_bind, po_resources_bind)
 ()

 _get_animation_objects (item: TreeItem) -> Array:
 objects: = []
 sub_item in tree_animations.get_all_items (item):
  anim_id: int = sub_item.get_metadata (0)
  obj in object_tracks.get (anim_id, []):
   ! objects.has (obj):
    .push_back (obj)
 objects

 _on_tree_animations_selection_updated (old_items: Variant) -> void:
 label_no_animation_selected.visible = tree_animations.get_selected_items ().is_empty ()
 n in % rebind_track_object_cont.get_children ():
  .queue_free ()
 objects: = []
 item in tree_animations.get_selected_items ():
  obj in _get_animation_objects (item):
   ! objects.has (obj):
    .push_back (obj)
 obj in objects:
  tmp = preload ('res://scene/editor/dialog/track_object_rebind_control.tscn').instantiate ()
  .project_node = project_node
  .po_object = obj
  .binding_updated.connect (_update_anim_selected_item_buttons)
  rebind_track_object_cont.add_child (tmp)

 _update_anim_selected_item_buttons ():
 item in tree_animations.get_selected_items ():
  (item)
  sub_item in tree_animations.get_all_items (item):
   (sub_item)