extends EditorInput


 var flat: = False
 var no_arrow: = False
 var no_text: = False

 selection_list_dialog: SelectionListDialog

 _ready ():
 ._ready ()
 input is Button:
  .flat = flat

  no_arrow:
   .icon = None

 _metadata_updated ():
 ._metadata_updated ()

 _sync_input ():
 ._sync_input ()
 input is Button:
  input_data:
   selection_list_dialog:
    .init_items (input_data.items, input_data.get_selected_item ())
   k in input_data.items.size ():
    item_v = input_data.items [k].get ('value', None)
    input_data.is_values_equal_approx (_get_value (), item_v):
     .text = input_data.items [k].get ('text', '')
     input_data.fonts:
      system_font: = SystemFont.new ()
      .font_names = [input.text]
      .set ('theme_override_fonts/font', system_font)
     :
      .set ('theme_override_fonts/font', None)
     no_text:
      .text = ''

 _on_button_select_pressed () -> void:
 ! input_data:
  
 ! selection_list_dialog:
  = load ('res://scene/editor/dialog/selection_list_dialog.tscn').instantiate ()
  .item_selected.connect (func (item): _set_value_from_input_log (item.get ('value', None)))
  .fonts = input_data.fonts
  .auto_delete = False
  .hide ()
  .add_dialog (selection_list_dialog)
  .init_items (input_data.items, input_data.get_selected_item ())
 .show ()


 _on_tree_exited () -> void:
 selection_list_dialog:
  .queue_free ()