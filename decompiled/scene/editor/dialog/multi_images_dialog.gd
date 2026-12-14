extends POWindowDialog

 import (paths, value)

 var item_list: DragTree = $panel_container / v_box_container / panel_container / item_list
 var sort_popup: PopupMenu = $panel_container / v_box_container / h_box_container2 / sort_button.get_popup ()


 IMPORT {
 ,
 ,
 


 paths: Array
 imgframes: ImageFrames

 _ready ():
 ()
 .connect ('drop_tree_item', Callable (self, '_drop_tree_item'))
 .connect ('id_pressed', Callable (self, '_sort_id_pressed'))
 ($'%button_create_animated')
 _sort_id_pressed (id: int):
 id:
  :
   .reverse ()
   ()
  :
   .sort_custom (Callable (self, '_sort_by_name'))
   ()
  :
   .sort_custom (Callable (self, '_sort_by_date'))
   ()


 _sort_by_name (a: String, b: String):
 a < b

 _sort_by_date (a: String, b: String):
 FileAccess.get_modified_time (a) < FileAccess.get_modified_time (b)

 _drop_tree_item (items: Array, on_item: TreeItem, shift: int):
 on_item and ! (on_item in items):
  = shift if shift > 0 else 0
  k in items:
   path_or_img = k.get_metadata (0)
   path_or_img is String:
    .erase (path_or_img)
    idx: = paths.rfind (on_item.get_metadata (0))
    idx != -1:
     .insert (idx + shift, path_or_img)














  ()

 update_list (new_paths: PackedStringArray):
 = new_paths
 ()

 update_list_from_imgframes (new_imgframes: ImageFrames):
 = new_imgframes
 ()

 _update_list ():
 .smart_clear ()
 root: = item_list.create_item ()
 ! paths.is_empty ():
  .default_drop_mode = 2
  = None
  panel_container / v_box_container / h_box_container2.visible = True
  k in paths.size ():
   path: String = paths [k]
   item: = item_list.create_item (root, k)
   .set_text (0, Global.get_pretty_file_name (path, True, 100))
   image: = Image.load_from_file (path)
   texture: = ImageTexture.create_from_image (image)
   .set_icon (0, texture if texture and image else Global.img_icon)

   .set_icon_max_width (0, 48)
   .set_tooltip_text (0, path)
   .set_metadata (0, path)
 imgframes != None:
  = []
  .default_drop_mode = 0
  panel_container / v_box_container / h_box_container2.visible = False
  k in imgframes.get_frame_count ():
   img = imgframes.get_frame_image (k)
   item: = item_list.create_item (root, k)
   .set_text (0, Global.get_pretty_file_name (tr ('Image') + ' ' + str (k + 1), True, 100))
   texture = ImageTexture.create_from_image (img)
   .set_icon (0, texture)
   .set_icon_max_width (0, 48)

   .set_metadata (0, img)
 .finish_init ()


 _on_button_create (res: int):
 ! paths.is_empty ():
  .emit (PackedStringArray (paths), res)
 imgframes != None:
  .emit (imgframes, res)
 ()


 _on_list_menu_id_pressed (id):
 k in item_list.get_selected_items_metadata ():
  k is String:
   .erase (k)
 ()