extends PanelContainer

 max_size: int = 176

 init (new_img: Image, new_max_size: int = max_size):
 = new_max_size
 (new_img.get_size ())
 texture_rect.texture = ImageTexture.create_from_image (new_img)

 _resize_panel (new_size: Vector2):
 texture_rect.custom_minimum_size = new_size
 ratio: float = float (new_size.x) / new_size.y if new_size.y > 0 else 1.0
 new_size.y > new_size.x and new_size.y > max_size:
  texture_rect.custom_minimum_size = Vector2 (int (max_size * ratio), max_size)
 new_size.x > max_size and new_size.x > max_size:
  texture_rect.custom_minimum_size = Vector2 (max_size, int (max_size / ratio))
 texture_rect.size = $texture_rect.custom_minimum_size
 = Vector2.ZERO