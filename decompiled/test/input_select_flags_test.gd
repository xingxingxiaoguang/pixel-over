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

 make_widget (no_arrow: bool, no_icon: bool) -> EditorInputSelect:
 w: EditorInputSelect = load ('res://scene/editor/input_select.tscn').instantiate ()
 .no_arrow = no_arrow
 .no_icon = no_icon
 .force_visible = True
 (w)
 d: = InputSelectData.new ()
 .items = [{'text': 'a', 'value': 0, 'icon': Global.add_icon}, {'text': 'b', 'value': 1, 'icon': Global.remove_icon}]
 .value = 1
 .set_input_data (d)
 wait (3)
 w

 icons (w: EditorInputSelect) -> Array:
 res: = []
 i in w.input.item_count:
  .push_back (w.input.get_item_icon (i) != None)
 res

 test_default ():
 w: = await make_widget (False, False)
 ('default_items', w.input.item_count, 2)
 ('default_item_icons', icons (w), [True, True])
 ('default_button_icon', w.input.icon == Global.remove_icon, True)
 ('default_arrow', w.input.has_theme_icon_override ('arrow'), False)
 .queue_free ()

 test_no_arrow ():
 w: = await make_widget (True, False)
 ('no_arrow_arrow_hidden', w.input.has_theme_icon_override ('arrow'), True)
 ('no_arrow_icons_kept', icons (w), [True, True])
 ('no_arrow_button_icon', w.input.icon == Global.remove_icon, True)
 .queue_free ()

 test_no_icon ():
 w: = await make_widget (False, True)
 ('no_icon_item_icons', icons (w), [False, False])
 ('no_icon_button_icon', w.input.icon == None, True)
 ('no_icon_arrow_kept', w.input.has_theme_icon_override ('arrow'), False)
 ('no_icon_text', w.input.text, 'b')

 .input_data.items = [{'text': 'c', 'value': 0, 'icon': Global.add_icon}]
 wait (3)
 ('no_icon_rebuilt', icons (w), [False])
 .queue_free ()

 _ready ():
 .load_settings ()
 test_default ()
 test_no_arrow ()
 test_no_icon ()
 ('TESTDONE failures=' + str (failures))
 ().quit (failures)