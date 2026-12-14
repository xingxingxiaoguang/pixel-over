extends PixelOverVisual2D

 _ready ():
 ._ready ()
 = get_node ('shape')
 img: = Image.create_empty (1, 1, False, Image.FORMAT_RGBA8)
 .fill (Color.BLACK)
 text: = ImageTexture.create_from_image (img)
 .texture = text