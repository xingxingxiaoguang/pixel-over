extends EditorInputImage

 EditorInputDithering

 var panel_base_image: = $v_cont / manage_cont / panel_base_image
 var base_image: = $v_cont / manage_cont / panel_base_image / v_box_container / texture_rect
 var button_convert: = $v_cont / manage_cont / button_convert
 var input_orderer_container: = $v_cont / manage_cont / input_orderer_container





 _ready () -> void:
 ()
 icon:
  icon_preview.material = icon.material

 _metadata_updated ():
 ._metadata_updated ()
 input_data and icon:
  .material.set_shader_parameter ('amount', input_data.amount / 100.0)
  .material.set_shader_parameter ('centered', input_data.center)
  .material.set_shader_parameter ('inverted', input_data.invert)
 _sync_input ():
 ._sync_input ()
 input_data:
  _get_value () is PixelOverResourceImage:
   button_convert:
    .text = 'convert_separated'
   base_image:
    img = _get_value ().get_image ()
    img is Image:
     .new ().grayscale (img)
     .texture = ImageTexture.create_from_image (img)
  _get_value () is Array:
   button_convert:
    .text = 'convert_simple'
   input_orderer_container:
    .init (_get_value ())
  panel_base_image:
   .visible = _get_value () is PixelOverResourceImage
  input_orderer_container:
   .visible = ! panel_base_image.visible

 _on_button_convert_pressed ():
 input_data:
  _get_value () is PixelOverResourceImage:
   img: Image = _get_value ().get_image ()
   img:
    po_img = POImage.new ()
    .convert (Image.FORMAT_RGBA8)
    data = po_img.generate_palette (img, 256, True)
    tmp: Image = Image.create_from_data (256, 1, False, Image.FORMAT_RGBA8, data)
    = InputPaletteData.clean_palette (tmp, 256)
    step: = 1.0
    values: = []
    k in tmp.get_width ():
     p = (tmp.get_pixel (k, 0))
     v = (p.r + p.g + p.b) / 3
     .push_back (v)
    k in values:
     i in values:
      d = abs (k - i)
      d < step and k > 0 and k != i:
       = d
    v: = step
    imgs: = []
    v <= 1.0:
     new_value: = img.duplicate ()
     .binarize (new_value, v, True)
     res: PixelOverResourceImage = PixelOverResources.add_and_get_resource (PixelOverResourceImage.new (), {'data': new_value}, input_data.inputs_manager.project_node)
     .push_back (res)
     += step
    .request_set_value (imgs)
  _get_value () is Array:
   .request_set_value (input_data.get_simple_pattern ())

 _on_input_orderer_container_values_updated ():
 .request_set_value (input_orderer_container.get_values ())

 _on_save_dialog_file_selected (path):
 done: bool = super._on_save_dialog_file_selected (path)
 done:
  True
 input_data and _get_value () is Array:
  img = input_data.get_simple_pattern ()
  img is Image:
   .save_png (path)

 _empty_recent_item_text ():
 'Open Default Dithering Patterns'

 _empty_recent_item_path ():
 'dithering'