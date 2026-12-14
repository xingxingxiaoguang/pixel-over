extends InputResImgData

 InputResDitheringData

 amount: = 2.0: set = set_amount
 center: = True: set = set_center
 invert: = False: set = set_invert

 pattern_image: Image
 pattern_texture: Texture2D

 set_amount (new_value):
 = new_value
 .emit ()

 set_center (new_value):
 = new_value
 .emit ()

 set_invert (new_value):
 = new_value
 .emit ()

 get_image () -> Image:
 value is Array:
  pattern_image
 super ()

 get_texture () -> Texture2D:
 value is Array:
  pattern_texture
 super ()

 get_simple_pattern () -> Image:
 value is Array:
  po_img = POImage.new ()
  new_img: = Image.create_empty (1, 1, False, Image.FORMAT_RGBA8)
  k in value.size ():
   img = value [k].get_image ()
   img is Image:
    = img.duplicate ()
    .convert (Image.FORMAT_RGBA8)
    new_img.get_width () < img.get_width ():
     .crop (img.get_width (), new_img.get_height ())
    new_img.get_height () < img.get_height ():
     .crop (new_img.get_width (), img.get_height ())
    .replace_color (img, Color (0, 0, 0, 1), Color (0, 0, 0, 0))
    .multiply_rgb (img, (float (k)) / value.size ())
    .merge (new_img, img, Vector2.ZERO, POImage.BLIT, new_img, Color.WHITE, None, True)
  .replace_color (new_img, Color (0, 0, 0, 0), Color (1, 1, 1, 1))
  new_img
 value is PixelOverResourceImage:
  value.get_image ()
 None


 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 load ('res://scene/editor/input_dithering.tscn')



 _generate_texture ():
 new_img: Image
 value is PixelOverResourceImage:
  = value.get_image ()
  = new_img
  = value.get_texture ()
 value is Array:
  = get_simple_pattern ()
  = new_img
  = ImageTexture.create_from_image (new_img)
 new_img is Image:
  new_img.get_width () < 40 or new_img.get_height () < 40:
   = POImage.new ().tile (new_img, Vector2 (40, 40))
  texture: = ImageTexture.create_from_image (new_img)
  (texture)
 :
  (None)

 _fix_new_value (new_value):
 new_value is Array:
  valid: = True
  po_img: = POImage.new ()
  new_img in new_value:
   ! new_img is PixelOverResourceImage:
    = False
   :
    img = new_img.get_image ()
    img is Image:
     .binarize (img, 0.5)
  valid:
   new_value
  :
   None
 super._fix_new_value (new_value)


 _init (new_id: String = '', from_db = None):
 (new_id, from_db)
 = Global.img_ext

 get_dictionary_data (with_metadata: = False) -> Dictionary:
 data: Dictionary = super.get_dictionary_data (with_metadata)
 with_metadata:
  .amount = amount
  .center = center
  .invert = invert
 data

 set_data_from_dictionary (data: Dictionary):
 data.has ('amount'):
  = data.amount
 data.has ('center'):
  = data.center
 data.has ('invert'):
  = data.invert
 .set_data_from_dictionary (data)