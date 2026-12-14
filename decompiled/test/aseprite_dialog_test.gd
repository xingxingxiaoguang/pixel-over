extends Node




 failures: = 0

 check (label: String, got, expected):
 str (got) == str (expected):
  ('TESTPASS: ' + label)
 :
  += 1
  ('TESTFAIL: ' + label + " -> got '" + str (got) + "' expected '" + str (expected) + "'")

 make_image (w: int, h: int, color: Color) -> Image:
 img: = Image.create_empty (w, h, False, Image.FORMAT_RGBA8)
 .fill (color)
 img


 write_fixture (path: String) -> void:
 ex: = AsepriteExporter.new ()
 .set_canvas_size_px (8, 8)
 .add_layer ('bg')
 .add_layer ('fg')
 .add_tag ('run', 0, 1)
 i in 2:
  .add_cel (make_image (8, 8, Color (1, 0, 0, 1)))
  .add_cel (make_image (8, 8, Color (0, 1, 0, 1)))
  .next_frame ()
 .create_file (path)


 write_group_fixture (path: String) -> void:
 ex: = AsepriteExporter.new ()
 .set_canvas_size_px (8, 8)
 visible_flags: int = AsepriteExporter.Flags.FLAGS_VISIBLE | AsepriteExporter.Flags.FLAG_EDITABLE
 .add_layer ('body', visible_flags, 255, 1, 0)
 .add_layer ('arm', visible_flags, 255, 0, 1)
 .add_layer ('top', visible_flags, 255, 0, 0)
 .add_tag ('all', 0, 1)
 i in 2:
  .add_cel (None)
  .add_cel (make_image (8, 8, Color (1, 0, 0, 1)))
  .add_cel (make_image (8, 8, Color (0, 0, 1, 1)))
  .next_frame ()
 .create_file (path)








 write_hidden_group_fixture (path: String) -> void:
 ex: = AsepriteExporter.new ()
 .set_canvas_size_px (4, 4)
 vis: int = AsepriteExporter.Flags.FLAGS_VISIBLE | AsepriteExporter.Flags.FLAG_EDITABLE
 hid: int = AsepriteExporter.Flags.FLAG_EDITABLE
 .add_layer ('base', vis, 255, 0, 0)
 .add_layer ('hid', hid, 255, 1, 0)
 .add_layer ('inner', vis, 255, 0, 1)
 .add_layer ('shown', vis, 255, 1, 0)
 .add_layer ('ghost', hid, 255, 0, 1)
 .add_cel (make_image (4, 4, Color (0, 0, 1, 1)))
 .add_cel (None)
 .add_cel (make_image (4, 4, Color (1, 0, 0, 1)))
 .add_cel (None)
 .add_cel (make_image (4, 4, Color (0, 1, 0, 1)))
 .next_frame ()
 .create_file (path)

 open_dialog (path: String, meta: = {'type': 'sprite'}) -> AsepriteDialog:
 dialog: AsepriteDialog = load ('res://scene/editor/dialog/aseprite_dialog.tscn').instantiate ()
 .meta = meta.duplicate ()
 (dialog)
 .set_aseprite (path)

 i in 600:
  ! dialog.button_import.disabled:
   
  get_tree ().process_frame
 dialog

 top_level_texts (tree: Tree) -> Array:
 res: = []
 root: = tree.get_root ()
 root:
  item in root.get_children ():
   .push_back (item.get_text (0))
 res

 _ready ():
 .load_settings ()
 .start_session ()

 path: = 'user://dialog_fixture.aseprite'
 (path)


 previous_mode = Settings.aseprite_import_mode.get_value ()
 previous_type = Settings.aseprite_import_type.get_value ()
 .aseprite_import_mode.set_value (0)

 dialog: = await open_dialog (path)
 ('settings_widgets_embedded', dialog.mode_cont.get_child_count (), 2)
 bound: = []
 child in dialog.mode_cont.get_children ():
  .push_back (child.input_data)
 ('type_widget_bound_to_settings', Settings.aseprite_import_type in bound, True)
 ('mode_widget_bound_to_settings', Settings.aseprite_import_mode in bound, True)
 ('dialog_loaded', dialog.button_import.disabled, False)
 ('dialog_meta_type', dialog.meta.get ('type', ''), 'animatedsprite')
 ('dialog_layers_top_first', top_level_texts (dialog.tree_layers), ['fg', 'bg'])
 ('dialog_tags', top_level_texts (dialog.tree_tags), ['run'])
 ('dialog_layers_hidden_when_flat', dialog.tree_layers.visible, False)


 ('preview_is_scroll_view', dialog.preview is ScrollViewContainer, True)
 ('preview_has_texture', dialog.preview.texture != None, True)
 dialog.preview.texture:
  ('preview_texture_size', dialog.preview.texture.get_size (), Vector2 (8, 8))
 :
  ('preview_texture_size', '<no texture>', Vector2 (8, 8))

 ('frame_input_is_slider_edit', dialog.frame_slider is SliderEdit, True)
 ('frame_input_range', [dialog.frame_slider.min_value, dialog.frame_slider.max_value], [1.0, 2.0])
 ('frame_input_starts_at_1', dialog.frame_slider.value, 1.0)
 ('frame_input_enabled', dialog.frame_slider.disable_input, False)


 .preview.set_zoom (4.0, False)
 first_texture = dialog.preview.texture
 .frame_slider._change_value (2)
 ('preview_frame_swapped', dialog.preview.texture != first_texture, True)
 ('preview_shown_texture_follows', dialog.preview.canvas_cont.texture == dialog.preview.texture, True)
 ('preview_zoom_kept', is_equal_approx (dialog.preview.zoom, 4.0), True)

 flat_import: Dictionary = dialog.get_import ()
 ('flat_payload_flatten', flat_import.get ('flatten'), True)
 ('flat_payload_layers', flat_import.get ('layer_indices'), [])
 ('flat_payload_tag_count', flat_import.get ('tags', []).size (), 1)
 ('flat_payload_resource', flat_import.get ('aseprite_resource') is PixelOverResourceAseprite, True)

 .aseprite_import_mode.set_value (1)
 ('dialog_layers_shown_when_separated', dialog.tree_layers.visible, True)
 sep_import: Dictionary = dialog.get_import ()
 ('sep_payload_flatten', sep_import.get ('flatten'), False)
 ('sep_payload_layers_bottom_up', sep_import.get ('layer_indices'), [0, 1])


 .tree_layers.get_root ().get_child (0).set_checked (0, False)
 ('sep_payload_unchecked', dialog.get_import ().get ('layer_indices'), [0])


 .tree_tags.get_root ().get_child (0).set_checked (0, False)
 ('payload_no_tags', dialog.get_import ().get ('tags', []).size (), 0)


 emitted: = []
 .close_import.connect (func (value): emitted.push_back (value))
 ._on_button_import_pressed ()
 ('import_emitted_once', emitted.size (), 1)
 ('import_emitted_dict', emitted.size () == 1 and emitted [0] is Dictionary, True)


 cancel_dialog: = await open_dialog (path)
 cancel_emitted: = []
 .close_import.connect (func (value): cancel_emitted.push_back (value))
 ._on_button_cancel_pressed ()
 ('cancel_emitted_null', cancel_emitted, [None])


 close_dialog: = await open_dialog (path)
 close_emitted: = []
 .close_import.connect (func (value): close_emitted.push_back (value))
 .hide ()
 ('close_emitted_null', close_emitted, [None])


 remembered_dialog: = await open_dialog (path)
 ('mode_remembered_layers_shown', remembered_dialog.tree_layers.visible, True)
 ('mode_remembered_payload', remembered_dialog.get_import ().get ('flatten'), False)
 .hide ()


 dialog_3d: = await open_dialog (path, {'type': 'image3d'})
 ('type_from_menu_3d', Settings.aseprite_import_type.get_value (), 1)
 ('type_from_menu_3d_meta', dialog_3d.meta.get ('type', ''), 'animatedimage3d')
 .hide ()

 dialog_dropped: = await open_dialog (path, {})
 ('type_dropped_uses_setting', dialog_dropped.meta.get ('type', ''), 'animatedimage3d')

 .aseprite_import_type.set_value (0)
 ('type_switch_to_2d_meta', dialog_dropped.meta.get ('type', ''), 'animatedsprite')
 .hide ()

 .aseprite_import_mode.set_value (previous_mode)
 .aseprite_import_type.set_value (previous_type)



 ('settings_mode_collapse_name', Settings.aseprite_import_mode.collapse, 'Importer')
 ('settings_type_collapse_name', Settings.aseprite_import_type.collapse, 'Importer')
 settings_hud: = PixelOverInputGenerator.create_hud_inputs (Settings, 'Import')
 in_collapse: = False
 child in settings_hud.get_children ():
  child is Collapse and child.collapse_data.title == 'Aseprite' and child.collapse_data.display_name == 'Importer':
   = True
 ('settings_mode_rendered_in_collapse', in_collapse, True)
 .free ()


 group_path: = 'user://dialog_group_fixture.aseprite'
 (group_path)
 icon_dialog: = await open_dialog (group_path)
 top_item: TreeItem = None
 body_item: TreeItem = None
 item in icon_dialog.tree_layers.get_root ().get_children ():
  item.get_text (0) == 'top':
   = item
  item.get_text (0) == 'body':
   = item
 arm_item: TreeItem = body_item.get_child (0) if body_item and body_item.get_child_count () > 0 else None
 ('icon_layer_is_image', top_item != None and top_item.get_icon (0) == Global.img_icon, True)
 ('icon_group_is_folder', body_item != None and body_item.get_icon (0) == Global.folder_icon, True)
 ('icon_nested_layer_is_image', arm_item != None and arm_item.get_icon (0) == Global.img_icon, True)
 tag_item: TreeItem = icon_dialog.tree_tags.get_root ().get_child (0)
 ('icon_tag_is_animation', tag_item.get_icon (0) == Global.animation_icon, True)
 .hide ()


 hg_path: = 'user://dialog_hidden_group.aseprite'
 (hg_path)
 .aseprite_import_mode.set_value (1)
 hg_dialog: = await open_dialog (hg_path)
 checked: = {}
 item in hg_dialog._all_items (hg_dialog.tree_layers):
  [item.get_text (0)] = item.is_checked (0)
 ('hg_checked_base', checked.get ('base'), True)
 ('hg_unchecked_hidden_group', checked.get ('hid'), False)
 ('hg_unchecked_layer_in_hidden_group', checked.get ('inner'), False)
 ('hg_unchecked_group_showing_nothing', checked.get ('shown'), False)
 ('hg_unchecked_hidden_layer', checked.get ('ghost'), False)
 ('hg_payload_default', hg_dialog.get_import ().get ('layer_indices'), [0])
 .hide ()
 .aseprite_import_mode.set_value (previous_mode)



 previous_locale: = TranslationServer.get_locale ()
 .set_locale ('en')
 ('tr_en_title', tr ('aseprite_import_title'), 'Import Aseprite file')
 ('tr_en_input_name', tr ('Flatten layers'), 'Flatten layers')
 .set_locale ('fr')
 ('tr_fr_mode', tr ('aseprite_mode_separated'), 'Calques séparés')
 ('tr_fr_semicolon_field', tr ('aseprite_warning_tag_direction'), "Les directions de lecture des tags ne sont pas prises en charge ; les animations sont jouées vers l'avant.")
 .set_locale ('ja')
 ('tr_ja_all_frames', tr ('aseprite_all_frames'), '全フレーム')
 .set_locale (previous_locale)

 ('TESTDONE failures=' + str (failures))
 ().quit (failures)