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
 i in 3:
  .add_cel (make_image (8, 8, Color (1, 0, 0, 1)))
  .add_cel (make_image (8, 8, Color (0, 1, 0, 1)))
  .next_frame ()
 .create_file (path)



 write_other_fixture (path: String) -> void:
 ex: = AsepriteExporter.new ()
 .set_canvas_size_px (8, 8)
 .add_layer ('bg')
 .add_layer ('fg')
 i in 5:
  .add_cel (make_image (8, 8, Color (0, 0, 1, 1)))
  .add_cel (make_image (8, 8, Color (1, 1, 0, 1)))
  .next_frame ()
 .create_file (path)

 find_sprite (project: SpritesheetEditor, object_name: String):
 o in animated_sprites (project):
  o.get_object_name () == object_name:
   o
 None

 shown_pixel (obj):
 tex: = shown_texture (obj)
 tex.get_image ().get_pixel (0, 0) if tex else None

 wait (frames: int):
 i in frames:
  get_tree ().process_frame

 new_project () -> SpritesheetEditor:
 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 wait (2)
 project

 wait_not_loading (project: SpritesheetEditor, label: String) -> bool:
 waited: = 0
 project.loading:
  wait (1)
  += 1
  waited > 1200:
   (label, False, True)
   False
 True

 animated_sprites (project: SpritesheetEditor) -> Array:
 res: = []
 k in project.get_po_children_recursive ():
  k is PixelOverAnimatedSpriteManager:
   .push_back (k)
 res


 shown_texture (obj) -> Texture2D:
 ! is_instance_valid (obj.sprite):
  None
 tex = obj.sprite.texture
 tex is CanvasTexture:
  tex.diffuse_texture
 tex

 describe (obj) -> String:
 frames_res = obj.input_image_frames.value
 ! frames_res is PixelOverResourceAsepriteImageFrames:
  '%s: frames resource = %s' % [obj.get_object_name (), str (frames_res)]
 src = frames_res.input_from_aseprite.value
 '%s: shown=%s frames=%d flatten=%s layer=%s ready=%s | source=%s source_ready=%s source_file=%s source_path=%s' % [
  .get_object_name (), str (shown_texture (obj) != None), obj.input_image_frames.get_frame_count (),
  (frames_res.input_aseprite_flatten.get_value ()), str (frames_res.input_aseprite_layer.get_value ()),
  (frames_res.is_resource_ready ()),
  (src), str (src.is_resource_ready ()) if src else '-',
  (src.get_ase_file () != None) if src else '-', src.get_path () if src else '-']

 _ready ():
 .load_settings ()
 .start_session ()

 ase_path: = ProjectSettings.globalize_path ('user://reload_fixture.aseprite')
 save_path: = ProjectSettings.globalize_path ('user://aseprite_reload_test.pixelover')
 (ase_path)
 ('resource_saving_mode setting: ', Settings.resource_saving_mode.get_value ())


 project: SpritesheetEditor = await new_project ()
 source: = PixelOverResourceAseprite.new ()
 .set_resource_from_path (ase_path)
 ! source.is_resource_ready ():
  wait (1)
 .create_po_objects_from_aseprite ({
  : source, 'layer_indices': [], 'tags': [], 'flatten': True,
 , ase_path, {'type': 'animatedsprite'})
 .create_po_objects_from_aseprite ({
  : source, 'layer_indices': [0, 1], 'tags': [], 'flatten': False,
 , ase_path, {'type': 'animatedsprite'})
 wait (10)
 obj in animated_sprites (project):
  ('BEFORE SAVE  ', describe (obj))
 ('before_save_frames', animated_sprites (project).map (func (o): return o.input_image_frames.get_frame_count ()), [3, 3, 3])
 ('before_save_shown', animated_sprites (project).map (func (o): return shown_texture (o) != None), [True, True, True])


 .save_project (save_path)
 ! await wait_not_loading (project, 'project_saved'):
  finish ()
 ('project_saved', FileAccess.file_exists (save_path), True)



 source_id: = source.get_instance_id ()
 = None
 .queue_free ()
 = None
 wait (10)
 ('old_source_released', is_instance_id_valid (source_id), False)

 reloaded: SpritesheetEditor = await new_project ()
 .load_project (save_path)
 ! await wait_not_loading (reloaded, 'project_reloaded'):
  finish ()
 wait (60)
 obj in animated_sprites (reloaded):
  ('AFTER RELOAD ', describe (obj))
 ('after_reload_frames', animated_sprites (reloaded).map (func (o): return o.input_image_frames.get_frame_count ()), [3, 3, 3])
 ('after_reload_shown', animated_sprites (reloaded).map (func (o): return shown_texture (o) != None), [True, True, True])

 shown_px: = {}
 o in animated_sprites (reloaded):
  tex: = shown_texture (o)
  [o.get_object_name ()] = tex.get_image ().get_pixel (0, 0) if tex else None
 ('after_reload_fg_is_green', shown_px.get ('fg'), Color (0, 1, 0, 1))
 ('after_reload_bg_is_red', shown_px.get ('bg'), Color (1, 0, 0, 1))


 other_path: = ProjectSettings.globalize_path ('user://reload_fixture_other.aseprite')
 (other_path)
 flat_obj = find_sprite (reloaded, 'reload_fixture')
 fg_obj = find_sprite (reloaded, 'fg')
 ('swap_objects_found', [flat_obj != None, fg_obj != None], [True, True])
 flat_obj and fg_obj:
  obj in [flat_obj, fg_obj]:

   .input_image_frames.value.input_from_aseprite.request_set_value (PackedStringArray ([other_path]))
  waited: = 0
  waited < 600 and (flat_obj.input_image_frames.get_frame_count () != 5 or fg_obj.input_image_frames.get_frame_count () != 5):
   wait (1)
   += 1
  wait (10)
  ('AFTER SWAP   ', describe (flat_obj))
  ('AFTER SWAP   ', describe (fg_obj))
  swapped_source = flat_obj.input_image_frames.value.input_from_aseprite.value
  ('swap_source_is_resource', swapped_source is PixelOverResourceAseprite, True)
  ('swap_source_path', swapped_source.get_path () if swapped_source is PixelOverResourceAseprite else str (swapped_source), other_path)
  ('swap_frames', [flat_obj.input_image_frames.get_frame_count (), fg_obj.input_image_frames.get_frame_count ()], [5, 5])

  ('swap_flat_shown', shown_pixel (flat_obj), Color (1, 1, 0, 1))
  ('swap_fg_shown', shown_pixel (fg_obj), Color (1, 1, 0, 1))

  swap_icon: Texture2D = flat_obj.input_image_frames.value.input_from_aseprite.icon_texture
  ('swap_input_icon', swap_icon.get_image ().get_pixel (0, 0) if swap_icon else None, Color (1, 1, 0, 1))
 :
  label in ['swap_source_is_resource', 'swap_source_path', 'swap_frames', 'swap_flat_shown', 'swap_fg_shown', 'swap_input_icon']:
   (label, '<missing object>', 'ok')

 .remove_absolute (save_path)
 .remove_absolute (other_path)
 ()

 finish ():
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)