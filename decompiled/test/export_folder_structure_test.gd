extends Node




 FakeLayer:
 layer_name: String
 _init (n: String):
  = n
 get_object_name () -> String:
  layer_name

 failures: = 0

 check (label: String, got, expected):
 str (got) == str (expected):
  ('TESTPASS: ' + label)
 :
  += 1
  ('TESTFAIL: ' + label + " -> got '" + str (got) + "' expected '" + str (expected) + "'")

 _ready ():
 .load_settings ()
 .start_session ()

 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 get_tree ().process_frame


 root_folder: = PixelOverAnimationFolder.new ()
 .animation_manager_cont.add_child (root_folder)
 .main_animation_folder = root_folder
 outer: = PixelOverAnimationFolder.new ()
 .add_child (outer)
 .input_object_name.value = 'attacks'
 inner: = PixelOverAnimationFolder.new ()
 .add_child (inner)
 .input_object_name.value = 'swords'
 anim: = PixelOverAnimation.new ()
 .add_child (anim)
 .input_animation_name.value = 'run'

 anim_no_folder: = PixelOverAnimation.new ()
 .add_child (anim_no_folder)
 .input_animation_name.value = 'idle'

 ('folder_chain', anim.get_animation_folder_names (), ['attacks', 'swords'])
 ('folder_chain_root_only', anim_no_folder.get_animation_folder_names (), [])

 em: PixeloverExportManager = project.po_exporter
 .project_node = project
 .input_path.value = 'C:/tmp/out/hero.png'
 .input_animation.value = True
 .input_file_separator.value = '_'
 .input_export_3d_auto_rotate.value = False
 .input_current_view.value = True
 .input_export_3d_dir_combine.value = False

 .input_anim_folder_structure.value = 0
 ('flat', em._get_unique_path (False, None, Global.View.VIEW_MAX, -1, anim, -1),
  )

 .input_anim_folder_structure.value = 1
 ('per_anim_folder', em._get_unique_path (False, None, Global.View.VIEW_MAX, -1, anim, -1),
  )

 .input_anim_folder_structure.value = 2
 ('per_animation', em._get_unique_path (False, None, Global.View.VIEW_MAX, -1, anim, -1),
  )

 .input_anim_folder_structure.value = 1
 ('per_anim_folder_no_folders', em._get_unique_path (False, None, Global.View.VIEW_MAX, -1, anim_no_folder, -1),
  )

 .input_anim_folder_structure.value = 2
 ('per_animation_no_folders', em._get_unique_path (False, None, Global.View.VIEW_MAX, -1, anim_no_folder, -1),
  )

 .input_object_name.value = 'sw/or:ds'
 .input_anim_folder_structure.value = 1
 ('sanitized_folder', em._get_unique_path (False, None, Global.View.VIEW_MAX, -1, anim, -1),
  )


 fixture_path: = ProjectSettings.globalize_path ('res://test/fixture_old_export_anim_folder.pixelover')
 updated_path: String = PixelOverProjectUpdater.apply (fixture_path)
 updated_text: = FileAccess.get_file_as_string (updated_path)
 ('updater_renamed_key', updated_text.contains ('export_anim_folder_structure=0'), True)
 ('updater_old_key_removed', updated_text.contains ('export_anim_folder='), False)

 ('updater_version_bumped', updated_text.contains ('"0.19.4.1"'), True)


 upgraded_copy: = ProjectSettings.globalize_path ('user://resources/tmp_upgraded_copy.pixelover')
 .copy_absolute (updated_path, upgraded_copy)
 rolled_back_path: String = PixelOverProjectUpdater.apply (upgraded_copy, '0.18')
 rolled_back_text: = FileAccess.get_file_as_string (rolled_back_path)
 ('rollback_restored_key', rolled_back_text.contains ('export_anim_folder=false'), True)
 ('rollback_new_key_removed', rolled_back_text.contains ('export_anim_folder_structure'), False)


 .input_object_name.value = 'swords'
 .input_anim_choose.value = 2
 candidates: Array = em.input_anims.get_candidates ()
 ('pick_candidates', candidates, [outer, anim_no_folder])

 .input_anims.set_value ([outer])
 ('pick_folder_includes_nested', em.input_anims.is_object_picked (anim), True)
 ('pick_folder_excludes_outside', em.input_anims.is_object_picked (anim_no_folder), False)
 ('pick_get_anims', em.get_anims (), [anim])

 late_anim: = PixelOverAnimation.new ()
 .add_child (late_anim)
 .input_animation_name.value = 'late'
 ('pick_folder_dynamic', em.input_anims.is_object_picked (late_anim), True)

 .input_anims.set_value ([anim_no_folder])
 ('pick_single_anim', em.input_anims.is_object_picked (anim_no_folder), True)
 ('pick_single_excludes_others', em.input_anims.is_object_picked (anim), False)

 .input_anims.set_value ({anim: True})
 ('pick_legacy_dict_discarded', em.input_anims.value, [])

 .input_anims.set_value ([outer, anim, 'junk', None])
 ('pick_filters_invalid', em.input_anims.value, [outer, anim])


 .input_anim_choose.value = 1
 .input_anim_folder_structure.value = 0
 ('order_default', em.input_file_name_order.get_value (),
  'base_name', 'layer', 'view', 'animation', 'camera', 'direction', 'frame'])
 ('order_default_path', em._get_unique_path (False, None, Global.View.VIEW_MAX, -1, anim, -1),
  )

 .input_file_name_order.set_value (['animation', 'base_name', 'layer', 'view', 'direction', 'frame'])
 ('order_anim_first', em._get_unique_path (False, None, Global.View.VIEW_MAX, -1, anim, -1),
  )

 .input_file_name_order.set_value (['frame', 'junk_part'])
 ('order_self_heals', em.input_file_name_order.get_value (),
  'frame', 'base_name', 'layer', 'view', 'animation', 'camera', 'direction'])
 ('order_healed_path', em._get_unique_path (False, None, Global.View.VIEW_MAX, -1, anim, -1),
  )

 .input_file_name_order.set_value (['base_name', 'layer', 'view', 'animation', 'direction', 'frame'])


 fake_layer: = FakeLayer.new ('shadow')
 .input_anim_folder_structure.value = 2
 ('layer_folder_off', em._get_unique_path (False, fake_layer, Global.View.VIEW_MAX, -1, anim, -1),
  )
 .input_layer_folder.value = True
 ('layer_folder_in_anim_path', em._get_unique_path (False, fake_layer, Global.View.VIEW_MAX, -1, anim, -1),
  )
 .input_anim_folder_structure.value = 0
 ('layer_folder_flat_anims', em._get_unique_path (False, fake_layer, Global.View.VIEW_MAX, -1, anim, -1),
  )
 dirty_layer: = FakeLayer.new ('sh/ad:ow')
 ('layer_folder_sanitized', em._get_unique_path (False, dirty_layer, Global.View.VIEW_MAX, -1, anim, -1).get_base_dir (),
  )
 .input_layer_folder.value = False


 .input_export_3d_auto_rotate.value = True
 .input_export_3d_dir.value = 4
 .input_export_3d_axes.value = {'x': False, 'y': True, 'z': False}
 ('axes_default_metas', em.get_export_3d_axes (), ['y'])
 ('axes_single_name', em.get_direction_name (2), 'dir3')
 ('axes_single_rotation', em.get_direction_rotation (2), Vector3 (0, 180, 0))

 .input_export_3d_axes.value = {'x': True, 'y': True, 'z': False}
 ('axes_multi_steps', em.get_direction_steps (6), [1, 2])
 ('axes_multi_name', em.get_direction_name (6), 'dirx2y3')
 ('axes_multi_rotation', em.get_direction_rotation (6), Vector3 (90, 180, 0))
 ('axes_multi_name_first', em.get_direction_name (0), 'dirx1y1')
 ('axes_multi_name_last', em.get_direction_name (15), 'dirx4y4')

 .input_export_3d_axes.value = {'x': False, 'y': False, 'z': False}
 ('axes_none_disables', em.is_3d_rotate_enabled (), False)
 .input_export_3d_axes.value = {'y': True}
 .input_export_3d_auto_rotate.value = False

 ('TESTRESULT: ' + ('OK' if failures == 0 else str (failures) + ' FAILURES'))
 ().quit (failures)