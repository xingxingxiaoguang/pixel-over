class_name EditorInputMaterial extends EditorInputResource

 var button_label = $'%button_label'


 update_icon (new_icon = None):
 ! input_data:
  
 button_label:
  .text = _get_value ().get_object_name () if _get_value () != None else 'Empty'
 input_data.value is PixelOverResource:
  mat = input_data.value.material
  ! mat:
   .update_icon (None)
   
  img = await input_data.value.generate_preview ()
  preview_texture = ImageTexture.create_from_image (img)
  .update_icon (preview_texture)
 :
  .update_icon (None)

 _sync_input ():
 ._sync_input ()
 ()

 _set_dropdown_items (clear: = True):
 ! button_dropdown:
  
 popup: PopupMenu = button_dropdown.get_popup ()
 clear:
  ()
 .add_icon_item (Global.add_icon, 'Create', Items.CREATE)
 .add_separator ()
 ._set_dropdown_items (False)

 _on_dropdown_item_pressed (id: int):
 ._on_dropdown_item_pressed (id)
 ! input_data:
  
 id:
  .CREATE:
   .request_set_value (PixelOverResources.add_and_get_resource (PixelOverResourceMaterial.new (), {}, input_data.get_project_node ()))

 _ready ():
 ._ready ()
 .hide ()