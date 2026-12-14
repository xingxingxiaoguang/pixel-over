extends POWindowDialog

 close_import (obj)
 open_file_dialog (meta)

 po_sp_img: PixelOverResourceSpriteSheetImageFrames

 var split_cont: = $margin_container / h_split_container

 var spritesheet: = $'%spritesheet'

 import: PixelOverResourceSpriteSheetImageFrames

 meta: = {}

 clear ():
 = None
 .get_node ('drag_n_drop').show ()
 .get_node ('cont').hide ()
 .get_node ('v_box_container').hide ()

 set_spritesheet (path: String):
 meta.get ('type', 'sprite'):
  :
   .type = 'animatedsprite'
  :
   .type = 'animatedimage3d'
 popup = $'%button_import_menu'.get_popup ()
 k in popup.get_item_count ():
  popup.get_item_metadata (k) == meta.type:

   '%button_import'.text = tr ('Import as') + ' ' + tr (popup.get_item_text (k))
 .get_node ('drag_n_drop').disabled = True
 .input_from_spritesheet.set_value_from_imported (path)

 _input_from_spritesheet_value_changed (value):
 ! value:
  .get_node ('drag_n_drop').disabled = False
  
 value.is_resource_ready ():
  .get_node ('drag_n_drop').disabled = False
 texture = po_sp_img.input_from_spritesheet.get_texture ()
 texture is Texture2D:
  .texture = texture
  .update_texture ()
  .get_node ('drag_n_drop').hide ()
  .get_node ('cont').show ()
  .get_node ('v_box_container').show ()
  ()



 _ready ():
 ()
 ! po_sp_img:
  
 .input_from_spritesheet.flags = 0
 .input_from_spritesheet.visible = False
 .no_generation = True
 k in po_sp_img.collapses:
  .collapsed = False
 hud = po_sp_img.get_hud_inputs ('', True, True)
 '%scroll_container'.add_child (hud)
 .connect ('render_changed', Callable (self, '_update_grid'))
 .input_from_spritesheet.value_changed.connect (_input_from_spritesheet_value_changed)
 ()
 .connect ('po_theme_changed', Callable (self, '_po_theme_changed'))
 ()
 ()

 _init_button_import_menu ():
 popup: PopupMenu = $'%button_import_menu'.get_popup ()
 .add_item ('2D animated image', 0)
 .set_item_metadata (popup.get_item_count () - 1, 'animatedsprite')
 .add_item ('Separated 2D images', 1)
 .set_item_metadata (popup.get_item_count () - 1, 'sprite')
 .add_separator ('')
 .add_item ('3D animated image', 2)
 .set_item_metadata (popup.get_item_count () - 1, 'animatedimage3d')
 .add_item ('Separated 3D images', 3)
 .set_item_metadata (popup.get_item_count () - 1, 'image3d')
 .connect ('id_pressed', Callable (self, '_button_import_menu_id_pressed'))

 _po_theme_changed ():
 v = Settings.theme_color_text.get_value ()
 .a = 0.5
 .material.set_shader_parameter ('grid_color', v)

 _update_grid (_v = None):
 ! spritesheet:
  
 .material.set_shader_parameter ('grid_cell_size', po_sp_img.input_size.get_value ())

 .material.set_shader_parameter ('margin', po_sp_img.input_margin.get_value ())
 .material.set_shader_parameter ('cells', po_sp_img.get_cells ())
 .material.set_shader_parameter ('cell_number', po_sp_img.input_number.get_value ())
 .material.set_shader_parameter ('grid_cell_padding', po_sp_img.input_padding.get_value ())

 _on_spritesheet_item_rect_changed ():
 spritesheet:
  .material.set_shader_parameter ('display_size', spritesheet.size)


 _on_button_import_pressed ():
 spritesheet.texture:
  = po_sp_img
 ()

 _visibility_changed ():
 ! visible:
  .emit (import)
 ()


 _on_drag_n_drop_open_file_dialog ():
 type = meta.get ('type', '')
 type:
  :
   .type = 'image3d'
  :
   .type = 'sprite'
  :
   .type = 'sprite' if Settings.layer_default_type.get_value () == 0 else 'image3d'
 .spritesheet = False
 .emit (meta)

 _button_import_menu_id_pressed (id: int):
 popup = $'%button_import_menu'.get_popup ()
 k in popup.get_item_count ():
  popup.get_item_id (k) == id:
   .type = popup.get_item_metadata (k)
 ()

 _on_center_view_button_pressed ():
 .set_zoom (1, False)
 get_tree ().process_frame
 .scroll_to_percent (Vector2.ONE / 2)