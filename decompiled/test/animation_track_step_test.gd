extends Node





 failures: = 0

 check (label: String, got, expected):
 str (got) == str (expected):
  ('TESTPASS: ' + label + ' -> ' + str (got))
 :
  += 1
  ('TESTFAIL: ' + label + " -> got '" + str (got) + "' expected '" + str (expected) + "'")

 wait (frames: int):
 i in frames:
  get_tree ().process_frame

 new_project () -> SpritesheetEditor:
 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 wait (2)
 project

 setup_anim (project: SpritesheetEditor) -> PixelOverAnimation:
 .create_po_object ('animation', True, {'name': 'anim'})
 wait (2)
 .input_rest_pose_mode_data.request_set_value (1)
 wait (2)
 project.current_animation


 expected_stepped (raw: float, last_key: float, step: float) -> float:
 snapped (raw, step) - (snapped (last_key, step) - last_key)

 is_on_grid (value: float, last_key: float, step: float) -> bool:
 r: = fposmod (value - last_key, step)
 is_zero_approx (r) or is_equal_approx (r, step)

 test_float_track (project: SpritesheetEditor, anim: PixelOverAnimation, sprite):
 input: InputData = sprite.input_object_rotation
 .animation_hud.add_key (sprite, input, -1, True, 5.0, anim, 0.0)
 .animation_hud.add_key (sprite, input, -1, True, 105.0, anim, 1.0)
 wait (2)
 raw: float = anim.get_track_value (sprite, input, -1, 0.33)
 ('raw_between_keys_off_grid', is_on_grid (raw, 5.0, 10.0), False)
 .set_track_step (sprite, input, -1, 10.0)
 ('step_stored', anim.get_track_step (sprite, input, -1), 10.0)
 stepped: float = anim.get_track_value (sprite, input, -1, 0.33)
 ('stepped_on_grid', is_on_grid (stepped, 5.0, 10.0), True)
 ('stepped_value', is_equal_approx (stepped, expected_stepped (raw, 5.0, 10.0)), True)
 ('key_start_exact', anim.get_track_value (sprite, input, -1, 0.0), 5.0)
 ('key_end_exact', anim.get_track_value (sprite, input, -1, 1.0), 105.0)
 .update_inputs (0.33, False, True)
 ('input_follows_step', is_equal_approx (input.get_value (), stepped), True)
 .set_track_step (sprite, input, -1, 0.0)
 ('step_0_raw_again', is_equal_approx (anim.get_track_value (sprite, input, -1, 0.33), raw), True)

 test_vector_track (project: SpritesheetEditor, anim: PixelOverAnimation, sprite):
 input: InputData = sprite.input_object_position
 .animation_hud.add_key (sprite, input, -1, True, Vector2 (0, 3), anim, 0.0)
 .animation_hud.add_key (sprite, input, -1, True, Vector2 (100, 203), anim, 1.0)
 wait (2)

 ('vec_default_step', anim.get_track_step (sprite, input, -1), 0.0)
 .set_track_step (sprite, input, -1, 0.0)
 .update_inputs (0.37, False, True)
 raw: Vector2 = input.get_value ()
 .set_track_step (sprite, input, -1, 8.0)
 .update_inputs (0.37, False, True)
 stepped: Vector2 = input.get_value ()
 ('vec_x_on_grid', is_on_grid (stepped.x, 0.0, 8.0), True)
 ('vec_y_on_grid', is_on_grid (stepped.y, 3.0, 8.0), True)
 ('vec_value', stepped.is_equal_approx (Vector2 (expected_stepped (raw.x, 0.0, 8.0), expected_stepped (raw.y, 3.0, 8.0))), True)

 _ready ():
 project: = await new_project ()
 sprite = project.create_po_object ('sprite', False)
 wait (2)
 anim: = await setup_anim (project)
 test_float_track (project, anim, sprite)
 test_vector_track (project, anim, sprite)
 .queue_free ()
 wait (2)
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)