extends Node




 failures: = 0

 check (label: String, got, expected):
 str (got) == str (expected):
  ('TESTPASS: ' + label)
 :
  += 1
  ('TESTFAIL: ' + label + " -> got '" + str (got) + "' expected '" + str (expected) + "'")

 wait_frames (n: int) -> void:
 i in n:
  get_tree ().process_frame

 _ready ():
 .load_settings ()
 .start_session ()
 project: SpritesheetEditor = load ('res://scene/spritesheet_editor.tscn').instantiate ()
 (project)
 wait_frames (3)
 sprite: = project.create_po_object ('sprite', True, {})
 wait_frames (3)
 layer = sprite.get_layer ()
 shader: PixelOverShaderManager = layer.input_shader_manager.get_value ()
 ('layer_has_shader', shader != None, True)
 layer_node: PixelOverShaderLayer = layer.po_node
 ('effects_enabled_with_shader', layer_node.enable_shaders, True)

 .input_shader_manager.set_value (None)
 wait_frames (2)
 ('effects_disabled_without_shader', layer_node.enable_shaders, False)
 ('result_disabled_without_shader', layer_node.sprite_result.material.get_shader_parameter ('is_disabled'), True)


 .input_shader_brightness.set_value (42.0)
 ('removed_shader_disconnected', is_equal_approx (layer_node.sprite_filter.material.get_shader_parameter ('bright_amount'), 42.0), False)


 .input_shader_enable.set_value (False)
 .input_shader_enable.set_value (True)
 ('enable_without_shader_stays_disabled', layer_node.enable_shaders, False)


 .input_shader_manager.set_value (shader)
 wait_frames (2)
 ('effects_enabled_back', layer_node.enable_shaders, True)
 ('shader_drives_layer_back', is_equal_approx (layer_node.sprite_filter.material.get_shader_parameter ('bright_amount'), 42.0), True)

 .queue_free ()
 wait_frames (2)
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)