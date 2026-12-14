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
 .frame_duration_ms = 100.0
 .add_layer ('bg')
 .add_layer ('fg')


 .add_tag ('run', 0, 1)
 i in 3:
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

 find_by_name (objects: Array, object_name: String):
 o in objects:
  o.get_object_name () == object_name:
   o
 None

 _ready ():
 .load_settings ()
 .start_session ()

 path: = 'user://objects_fixture.aseprite'
 (path)

 ('global_is_aseprite', Global.is_aseprite_file (path), True)
 ('global_ext_listed', 'aseprite' in Global.get_all_files_extensions (), True)

 res: = PixelOverResourceAseprite.new ()
 .set_resource_from_path (path)
 ! res.is_resource_ready ():
  get_tree ().process_frame
 ('res_type', res.get_type (), 'aseprite')
 ('res_file_ok', res.get_ase_file () != None, True)
 ('res_frame_count', res.get_frame_durations ().size (), 3)
 ('res_layer_images', res.get_layer_images (0).size (), 3)
 ('res_layer_pixel', res.get_layer_images (1) [0].get_pixel (0, 0), Color (0, 1, 0, 1))
 ('res_flat_pixel', res.get_flat_images () [0].get_pixel (0, 0), Color (0, 1, 0, 1))
 ('res_registered_class', PixelOverResourceAseprite in PixelOverResources.get_all_resources_class (), True)

 frames_res: = PixelOverResourceAsepriteImageFrames.new ()
 .input_from_aseprite.set_value (res)
 .input_aseprite_flatten.set_value (False)
 .input_aseprite_layer.set_value (2)
 .regenerate ()
 ('frames_type', frames_res.get_type (), 'aseprite_image_frames')
 ('frames_count', frames_res.get_image_frames ().get_frame_count (), 3)
 ('frames_pixel', frames_res.get_image (0).get_pixel (0, 0), Color (0, 1, 0, 1))

 ('frames_delay', is_equal_approx (frames_res.get_image_frames ().get_frame_delay (0), 0.1), True)

 flat_res: = PixelOverResourceAsepriteImageFrames.new ()
 .input_from_aseprite.set_value (res)
 .input_aseprite_flatten.set_value (True)
 .regenerate ()
 ('flat_frames_count', flat_res.get_image_frames ().get_frame_count (), 3)
 ('flat_frames_pixel', flat_res.get_image (0).get_pixel (0, 0), Color (0, 1, 0, 1))
 ('frames_registered_class', PixelOverResourceAsepriteImageFrames in PixelOverResources.get_all_resources_class (), True)

 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 get_tree ().process_frame

 flat_objects: Array = project.create_po_objects_from_aseprite ({
  : res,
  : [],
  : [],
  : True,
 , 'user://objects_fixture.aseprite', {'type': 'animatedsprite'})
 ('flat_object_count', flat_objects.size (), 1)
 flat_objects.size () == 1:
  ('flat_object_type', flat_objects [0].type, 'animatedsprite')
  ('flat_object_frames', flat_objects [0].input_image_frames.get_frame_count (), 3)
 :
  ('flat_object_type', '<no object>', 'animatedsprite')
  ('flat_object_frames', '<no object>', 3)


 flat_objects.size () == 1:
  used_source = flat_objects [0].input_image_frames.value.get_source ()
  ('source_registered', used_source in PixelOverResources.resources, True)
  ('source_has_file', used_source.get_ase_file () != None, True)
 :
  ('source_registered', '<no object>', True)
  ('source_has_file', '<no object>', True)

 layer_objects: Array = project.create_po_objects_from_aseprite ({
  : res,
  : [0, 1],
  : [],
  : False,
 , 'user://objects_fixture.aseprite', {'type': 'animatedsprite'})
 ('layer_object_count', layer_objects.size (), 2)
 layer_objects.size () == 2:
  ('layer_object_names', [layer_objects [0].get_object_name (), layer_objects [1].get_object_name ()], ['bg', 'fg'])
  ('layer_object_frames', layer_objects [0].input_image_frames.get_frame_count (), 3)
  ('layer_object_visible', layer_objects [0].input_object_visible.get_value (), True)

  ('layer_object_opacity', is_equal_approx (layer_objects [0].input_object_opacity.get_value (), 100.0), True)
  ('shared_source_resource', layer_objects [0].input_image_frames.value.get_source () == layer_objects [1].input_image_frames.value.get_source (), True)

  second_source = layer_objects [0].input_image_frames.value.get_source ()
  ('reimport_source_registered', second_source in PixelOverResources.resources, True)
  flat_objects.size () == 1:
   ('reimport_reuses_source', second_source == flat_objects [0].input_image_frames.value.get_source (), True)
  :
   ('reimport_reuses_source', '<no flat object>', True)
 :
  ('layer_object_names', '<wrong count>', ['bg', 'fg'])
  ('layer_object_frames', '<wrong count>', 3)
  ('layer_object_visible', '<wrong count>', True)
  ('layer_object_opacity', '<wrong count>', True)
  ('shared_source_resource', '<wrong count>', True)
  ('reimport_source_registered', '<wrong count>', True)
  ('reimport_reuses_source', '<wrong count>', True)

 ase_file_for_tags = res.get_ase_file ()
 tagged: Array = project.create_po_objects_from_aseprite ({
  : res,
  : [0, 1],
  : ase_file_for_tags.tags,
  : False,
 , 'user://objects_fixture.aseprite', {'type': 'animatedsprite'})

 animations: Array = []
 objects: Array = []
 item in tagged:
  item is PixelOverAnimation:
   .push_back (item)
  :
   .push_back (item)
 ('tag_animation_count', animations.size (), 1)
 animations.size () == 1:
  ('tag_animation_name', animations [0].input_animation_name.get_value (), 'run')
  ('tag_animation_fps', is_equal_approx (animations [0].input_fps.get_value (), 10.0), True)
  ('tag_animation_length', snapped (animations [0].input_length.get_value (), 0.001), 0.2)

  ('tag_animation_track_count', animations [0].get_track_count (), objects.size ())
  ('tag_animation_has_key', animations [0].track_has_key (objects [0], objects [0].input_frames), True)
 :
  ('tag_animation_name', '<no animation>', 'run')
  ('tag_animation_fps', '<no animation>', True)
  ('tag_animation_length', '<no animation>', 0.2)
  ('tag_animation_track_count', '<no animation>', objects.size ())
  ('tag_animation_has_key', '<no animation>', True)


 objects_3d: Array = project.create_po_objects_from_aseprite ({
  : res,
  : [0, 1],
  : [],
  : False,
 , 'user://objects_fixture.aseprite', {'type': 'animatedimage3d'})
 ('objects_3d_count', objects_3d.size (), 2)
 types_3d: = []
 o in objects_3d:
  .push_back (o.type)
 ('objects_3d_type', types_3d, ['animatedimage3d', 'animatedimage3d'])


 ('node2d_type_registered', Global.get_type_script ('node2d') != '', True)
 ('node2d_type_is_2d', Global.is_type_2d ('node2d'), True)
 container_2d = project.create_po_object ('node2d', False)
 ('node2d_created', container_2d is PixelOverNode2DManager, True)
 ('node2d_created_type', container_2d.type if container_2d else '<none>', 'node2d')


 group_path: = 'user://objects_group_fixture.aseprite'
 (group_path)
 group_res: = PixelOverResourceAseprite.new ()
 .set_resource_from_path (group_path)
 ! group_res.is_resource_ready ():
  get_tree ().process_frame
 group_file = group_res.get_ase_file ()
 ('group_parsed', [group_file.layers [0].is_group, group_file.layers [1].level], [True, 1])

 group_2d: Array = project.create_po_objects_from_aseprite ({
  : group_res,
  : [0, 1, 2],
  : group_file.tags,
  : False,
 , group_path, {'type': 'animatedsprite'})
 body_2d = find_by_name (group_2d, 'body')
 arm_2d = find_by_name (group_2d, 'arm')
 top_2d = find_by_name (group_2d, 'top')
 ('group_2d_objects', [body_2d != None, arm_2d != None, top_2d != None], [True, True, True])
 body_2d and arm_2d and top_2d:
  ('group_2d_is_container', body_2d.type, 'node2d')
  ('group_2d_child_parented', arm_2d in body_2d.get_po_children (), True)
  ('group_2d_root_not_parented', top_2d in body_2d.get_po_children (), False)

  group_anims: Array = group_2d.filter (func (o): return o is PixelOverAnimation)
  group_anims.size () == 1:
   ('group_2d_anim_tracks', group_anims [0].get_track_count (), 2)
   ('group_2d_no_track_on_group', group_anims [0].has_track (body_2d), False)
  :
   ('group_2d_anim_tracks', '<%d animations>' % group_anims.size (), 2)
   ('group_2d_no_track_on_group', '<no animation>', False)
 :
  label in ['group_2d_is_container', 'group_2d_child_parented', 'group_2d_root_not_parented', 'group_2d_anim_tracks', 'group_2d_no_track_on_group']:
   (label, '<missing object>', 'ok')


 group_3d: Array = project.create_po_objects_from_aseprite ({
  : group_res,
  : [0, 1, 2],
  : [],
  : False,
 , group_path, {'type': 'animatedimage3d'})
 body_3d = find_by_name (group_3d, 'body')
 arm_3d = find_by_name (group_3d, 'arm')
 body_3d and arm_3d:
  ('group_3d_is_container', body_3d.type, 'node3d')
  ('group_3d_child_parented', arm_3d in body_3d.get_po_children (), True)
 :
  ('group_3d_is_container', '<missing object>', 'node3d')
  ('group_3d_child_parented', '<missing object>', True)




 previous_ask = Settings.aimage_add_anim_ask.get_value ()
 previous_add = Settings.aimage_add_anim.get_value ()
 .aimage_add_anim_ask.set_value (True)
 .aimage_add_anim.set_value (3)
 anims_before: int = project.get_all_animations ().size ()
 .create_po_objects_from_aseprite ({
  : res,
  : [0, 1],
  : ase_file_for_tags.tags,
  : False,
 , 'user://objects_fixture.aseprite', {'type': 'animatedsprite'})

 i in 30:
  get_tree ().process_frame
 ('no_auto_anim_per_layer', project.get_all_animations ().size () - anims_before, 1)
 .aimage_add_anim_ask.set_value (previous_ask)
 .aimage_add_anim.set_value (previous_add)



 hg_path: = 'user://objects_hidden_group.aseprite'
 (hg_path)
 hg_res: = PixelOverResourceAseprite.new ()
 .set_resource_from_path (hg_path)
 ! hg_res.is_resource_ready ():
  get_tree ().process_frame
 alone: Array = project.create_po_objects_from_aseprite ({
  : hg_res, 'layer_indices': [2], 'tags': [], 'flatten': False,
 , hg_path, {'type': 'animatedsprite'})
 alone_inner = find_by_name (alone, 'inner')
 ('hg_alone_inner_hidden', alone_inner != None and alone_inner.input_object_visible.get_value () == False, True)
 grouped: Array = project.create_po_objects_from_aseprite ({
  : hg_res, 'layer_indices': [1, 2], 'tags': [], 'flatten': False,
 , hg_path, {'type': 'animatedsprite'})
 grouped_hid = find_by_name (grouped, 'hid')
 grouped_inner = find_by_name (grouped, 'inner')
 ('hg_grouped_container_hidden', grouped_hid != None and grouped_hid.input_object_visible.get_value () == False, True)
 ('hg_grouped_inner_own_flag', grouped_inner != None and grouped_inner.input_object_visible.get_value () == True, True)

 ('TESTDONE failures=' + str (failures))
 ().quit (failures)