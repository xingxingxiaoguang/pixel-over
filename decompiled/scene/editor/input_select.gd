extends EditorInput

 EditorInputSelect


 var flat: = False
 var no_arrow: = False

 var no_icon: = False
 var no_text: = False

 _ready ():
 ._ready ()
 ()
 input is OptionButton:
  .flat = flat
 no_arrow:
  .set ('theme_override_icons/arrow', ImageTexture.new ())
  .set ('theme_override_constants/h_separation', 0)

 _metadata_updated ():
 ._metadata_updated ()
 ()

 _sync_input ():
 ._sync_input ()
 ()


 _get_items () -> Array:
 input_data.items if input_data else []


 _select_value_item ():
 input is OptionButton:
  input_data:
   tmp_items = _get_items ()
   k in tmp_items.size ():
    item_v = tmp_items [k].get ('value', None)
    input_data.is_values_equal_approx (_get_value (), item_v):
     .selected = k
     no_text:
      .text = ''


 _init_items ():
 input is OptionButton and input_data:
  .clear ()
  tmp_items = _get_items ()
  item in tmp_items:
   text: String = item.get ('text', '')
   text == 'separator':
    .add_separator ()
   :
    .add_icon_item (None if no_icon else item.get ('icon', None), text)

    ! item.get ('translate', True):
     .set_item_auto_translate_mode (input.get_item_count () - 1, AUTO_TRANSLATE_MODE_DISABLED)
   .set_item_disabled (input.get_item_count () - 1, item.get ('disabled', False))

 ()



 _on_option_button_item_selected (index):
 input_data:
  tmp_items = _get_items ()
  tmp_items.size () > index and tmp_items [index].has ('value'):
   (tmp_items [index].get ('value', None))