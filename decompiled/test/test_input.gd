extends Control

 var scroll_container: ScrollContainer = get_node_or_null ('%scroll_container')

 undo_redo: = POUndoRedo.new ()

 inputs: Array = []
 collapses: Array = []

 _ready ():
 .push_back (InputTextData.new ('object_name'))
 .push_back (InputNumberData.new ('object_rotation'))
 .push_back (InputResImgData.new ('image'))
 .push_back (InputColorData.new ('fill_color'))
 .push_back (InputBoolData.new ('image_flip_h'))
 .push_back (InputKeybindingData.new ('keybinding_new', 'db_settings'))
 .push_back (InputPathData.new ('files_open_folder', 'db_settings'))
 .push_back (InputSelectData.new ('object_basis'))
 .push_back (InputPaletteData.new (''))
 ! inputs.is_empty () and scroll_container:
  = PixelOverInputGenerator.generate_collapses_from_inputs (inputs)
  cont = PixelOverInputGenerator.create_hud_inputs (self, '', True, True)
  .add_child (cont)

 _test_input ():
 input = InputNumberData.new ('object_rotation')
 .connect ('request_to_set_value', Callable (self, '_input_request_set_value'))
 (input.id)
 (input.value)
 .request_set_value (5.1)
 (input.value)


 _input_request_set_value (input: InputData, new_value):
 .create_action (input.get_pretty_name (), POUndoRedo.MERGE_ENDS)
 .add_do_method (input.set_value.bind (new_value))
 .add_undo_method (input.set_value.bind (input.get_duplicated_value ()))
 .commit_action ()