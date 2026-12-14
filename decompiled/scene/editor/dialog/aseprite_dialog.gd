class_name AsepriteDialog extends POWindowDialog






 close_import (import)

 meta: = {}
 po_aseprite: PixelOverResourceAseprite
 import = None

 var preview: = % preview
 var frame_slider: = % frame_slider
 var mode_cont: = % mode_cont
 var label_layers: = % label_layers
 var tree_layers: = % tree_layers
 var tree_tags: = % tree_tags
 var label_warnings: = % label_warnings
 var button_import: = % button_import

 _ready ():
 ()
 .hide_root = True
 .hide_root = True
 .disabled = True


 input in [Settings.aseprite_import_type, Settings.aseprite_import_mode]:
  hud = input.get_packed_hud_input ().instantiate ()
  .input_data = input
  .add_child (hud)
 .aseprite_import_type.value_changed.connect (_on_type_changed)
 .aseprite_import_mode.value_changed.connect (_on_mode_changed)
 ()
 = button_import
 ()

 set_aseprite (path: String):


 meta.get ('type', ''):
  , 'animatedsprite':
   .aseprite_import_type.set_value (0)
  , 'animatedimage3d':
   .aseprite_import_type.set_value (1)
 ()
 = tr ('aseprite_import_title') + ' - ' + path.get_file ()
 = PixelOverResourceAseprite.new ()
 .finish_loading.connect (_resource_loaded, CONNECT_ONE_SHOT)
 .set_resource_from_path (path)

 _resource_loaded (err):
 ase_file = po_aseprite.get_ase_file () if po_aseprite else None
 err != OK or ase_file == None:
  .text = tr ('aseprite_error_parse')
  .visible = True
  
 (ase_file)
 (0, True)
 .disabled = False

 _fill_trees (ase_file):
 .clear ()
 layers_root: TreeItem = tree_layers.create_item ()
 items_by_layer: = {}
 layer in ase_file.layers:
  parent_item: = layers_root
  i in range (layer.index - 1, -1, -1):
   candidate = ase_file.layers [i]
   candidate.is_group and candidate.level < layer.level:
    = items_by_layer.get (i, layers_root)
    


  item: TreeItem = tree_layers.create_item (parent_item, 0)
  .set_cell_mode (0, TreeItem.CELL_MODE_CHECK)
  .set_editable (0, True)


  .set_checked (0, ase_file.group_has_visible_layer (layer) if layer.is_group else ase_file.is_layer_visible (layer))
  .set_text (0, layer.name)
  .set_icon (0, Global.folder_icon if layer.is_group else Global.img_icon)
  .set_metadata (0, layer.index)
  [layer.index] = item

 .clear ()
 tags_root: TreeItem = tree_tags.create_item ()
 tags: Array = ase_file.tags
 tags.is_empty ():
  synthetic: = AsepriteImporter.AseTag.new ()
  .name = tr ('aseprite_all_frames')
  .from_frame = 0
  .to_frame = max (0, ase_file.frames.size () - 1)
  = [synthetic]
 tag in tags:
  item: TreeItem = tree_tags.create_item (tags_root)
  .set_cell_mode (0, TreeItem.CELL_MODE_CHECK)
  .set_editable (0, True)
  .set_checked (0, True)
  .set_text (0, tag.name)
  .set_icon (0, Global.animation_icon)
  .set_metadata (0, tag)


 .set_max_value (max (1, ase_file.frames.size ()))
 .set_value (1)
 .disable_input = ase_file.frames.size () <= 1
 warnings: Array = []
 warning in ase_file.warnings:
  text: String = tr (warning)
  ! text in warnings:
   .push_back (text)
 tag in ase_file.tags:
  tag.direction != 0:
   .push_back (tr ('aseprite_warning_tag_direction'))
   
 .text = '\n'.join (warnings)
 .visible = ! warnings.is_empty ()

 _update_preview (frame_idx: int, reset_view: = False):
 ase_file = po_aseprite.get_ase_file () if po_aseprite else None
 ase_file == None or ase_file.frames.is_empty ():
  
 .texture = ImageTexture.create_from_image (ase_file.get_flat_image (frame_idx))
 reset_view:

  .update_texture ()
 :


  .canvas_cont.texture = preview.texture

 get_import () -> Dictionary:
 layer_indices: Array = []
 is_separated ():
  item in _all_items (tree_layers):
   item.is_checked (0):
    .push_back (item.get_metadata (0))

  .sort ()
 tags: Array = []
 item in _all_items (tree_tags):
  item.is_checked (0):
   .push_back (item.get_metadata (0))
 {
  : po_aseprite,
  : layer_indices,
  : tags,
  : ! is_separated (),
 

 _on_frame_slider_value_changed (value: float):
 (int (value) - 1)

 _on_center_view_button_pressed ():
 .set_zoom (1, False)
 get_tree ().process_frame
 .scroll_to_percent (Vector2.ONE / 2)

 is_3d () -> bool:
 Settings.aseprite_import_type.get_value () == 1


 _on_type_changed (_value = None):
 .type = 'animatedimage3d' if is_3d () else 'animatedsprite'

 is_separated () -> bool:
 Settings.aseprite_import_mode.get_value () == 1

 _on_mode_changed (_value = None):
 separated: bool = is_separated ()
 .visible = separated
 .visible = separated

 _on_button_import_pressed ():
 po_aseprite and po_aseprite.get_ase_file ():
  = get_import ()
 ()

 _on_button_cancel_pressed ():
 = None
 ()

 _visibility_changed ():
 ! visible:
  .emit (import)
 ()

 _all_items (tree: Tree) -> Array:
 res: Array = []
 root: TreeItem = tree.get_root ()
 ! root:
  res
 stack: Array = root.get_children ()
 ! stack.is_empty ():
  item: TreeItem = stack.pop_back ()
  .push_back (item)
  .append_array (item.get_children ())
 res