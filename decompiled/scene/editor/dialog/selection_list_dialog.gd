extends POWindowDialog

 SelectionListDialog

 item_selected (item)

 var tree_objects: DragTree = % item_list
 var search = % search

 items: Array
 selected_item: Dictionary
 send_signal: = True
 fonts: = False

 init_items (new_items: Array, new_selected_item: Dictionary):
 = new_items
 = new_selected_item
 ()

 _init_items ():
 ! tree_objects:
  
 .smart_clear ()
 root: = tree_objects.create_item ()
 item in items:
  text: String = item.get ('text', '')
  text == 'separator':
   
  :
   tree_item: TreeItem = tree_objects.create_item (root)
   .set_icon (0, item.get ('icon', None))
   .set_text (0, text)
   .set_metadata (0, item)
   fonts:
    system_font: = SystemFont.new ()
    .font_names = [text]
    .set_custom_font (0, system_font)
   item == selected_item:
    = False
    .select (0)
    .scroll_to_item (tree_item, True)
    = True
 .finish_init (search.text)

 _on_search_text_changed (_new_text: String) -> void:
 ()


 _on_button_cancel_pressed () -> void:
 ()


 _on_item_list_item_activated () -> void:
 item: = tree_objects.get_selected ()
 item is TreeItem and send_signal:
  .emit (item.get_metadata (0))
  ()