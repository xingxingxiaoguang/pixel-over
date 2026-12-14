class_name PixelOverImages extends POImage

 generated (image)

 func create_empty_image_texture (size: Vector2 = Vector2.ONE) -> ImageTexture:
 img: = Image.create_empty (size.x, size.y, False, Image.FORMAT_RGBA8)
 .fill (Color (0, 0, 0, 0))
 tex: = ImageTexture.create_from_image (img)
 tex

 func resize_img_under_max (img: Image, max_img_size: int = Settings.image_max_size.get_value ()):
 ! img:
  
 ratio: float = float (img.get_width ()) / img.get_height ()
 img.get_height () > img.get_width () and img.get_height () > max_img_size:
  .resize (int (max_img_size * ratio), max_img_size)
 img.get_width () > max_img_size:
  .resize (max_img_size, int (max_img_size / ratio))

 Filters:
 canvas_texture_filter: CanvasItem.TextureFilter
 material_texture_filter: BaseMaterial3D.TextureFilter
 filter_shader: = 'filter_linear_mipmap'
 repeat_shader: = 'repeat_enable'
 repeat: bool = False

 compute_filter (input_filter: InputBoolData, input_mipmaps: InputBoolData, input_repeat: InputBoolData = None) -> Filters:
 filters: = Filters.new ()
 input_mipmaps.get_value ():
  input_filter.get_value ():
   .canvas_texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
   .material_texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC
   .filter_shader = 'filter_linear_mipmap_anisotropic'
  :
   .canvas_texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS
   .material_texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC
   .filter_shader = 'filter_nearest_mipmap_anisotropic'
 :
  input_filter.get_value ():
   .canvas_texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
   .material_texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR
   .filter_shader = 'filter_linear'
  :
   .canvas_texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
   .material_texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
   .filter_shader = 'filter_nearest'
 input_repeat:
  input_repeat.get_value ():
   .repeat_shader = 'repeat_enable'
   .repeat = True
  :
   .repeat_shader = 'repeat_disable'
   .repeat = False
 filters

 GPUDrawer:
 canvas_item_rid: RID
 vp_rid: RID
 canvas_rid: RID
 texture_rid: RID

 delete ():
  .free_rid (vp_rid)
  .free_rid (canvas_rid)
  .free_rid (canvas_item_rid)
  texture_rid:
   .free_rid (texture_rid)

 generate_gpu_drawer (size: Vector2) -> GPUDrawer:
 gpu_drawer: = GPUDrawer.new ()
 .vp_rid = RenderingServer.viewport_create ()
 .canvas_rid = RenderingServer.canvas_create ()
 .viewport_attach_canvas (gpu_drawer.vp_rid, gpu_drawer.canvas_rid)
 .canvas_item_rid = RenderingServer.canvas_item_create ()
 .canvas_item_set_parent (gpu_drawer.canvas_item_rid, gpu_drawer.canvas_rid)

 .viewport_set_size (gpu_drawer.vp_rid, size.x, size.y)
 .viewport_set_active (gpu_drawer.vp_rid, True)
 .viewport_set_transparent_background (gpu_drawer.vp_rid, True)
 .viewport_set_default_canvas_item_texture_filter (gpu_drawer.vp_rid, RenderingServer.CANVAS_ITEM_TEXTURE_FILTER_NEAREST)
 .viewport_set_update_mode (gpu_drawer.vp_rid, RenderingServer.VIEWPORT_UPDATE_DISABLED)


 gpu_drawer

 get_gpu_drawer_result (gpu_drawer: GPUDrawer) -> Image:
 .viewport_set_update_mode (gpu_drawer.vp_rid, RenderingServer.VIEWPORT_UPDATE_ONCE)
 RenderingServer.frame_post_draw
 new_image: = RenderingServer.texture_2d_get (RenderingServer.viewport_get_texture (gpu_drawer.vp_rid))
 .convert (Image.FORMAT_RGBA8)
 (new_image)
 new_image

 get_gpu_drawer_result_synchrone (gpu_drawer: GPUDrawer) -> Image:
 .viewport_set_update_mode (gpu_drawer.vp_rid, RenderingServer.VIEWPORT_UPDATE_ONCE)
 .force_draw (False)
 new_image: = RenderingServer.texture_2d_get (RenderingServer.viewport_get_texture (gpu_drawer.vp_rid))
 .convert (Image.FORMAT_RGBA8)
 (new_image)
 new_image

 generate_image_with_shader (image: Image, material: Material, max_image_size: = -1) -> Image:
 max_image_size != -1:
  = image.duplicate ()
  (image, max_image_size)
 gpu_drawer: = generate_gpu_drawer (image.get_size ())
 texture_rid: = RenderingServer.texture_2d_create (image)
 .canvas_item_add_texture_rect (gpu_drawer.canvas_item_rid, Rect2 (Vector2.ZERO, image.get_size ()), texture_rid)
 .canvas_item_set_material (gpu_drawer.canvas_item_rid, material.get_rid ())

 new_image: = await get_gpu_drawer_result (gpu_drawer)
 .delete ()
 new_image

 generate_image_with_shader_synchrone (image: Image, material: Material, max_image_size: = -1) -> Image:
 max_image_size != -1:
  = image.duplicate ()
  (image, max_image_size)
 gpu_drawer: = generate_gpu_drawer (image.get_size ())
 texture_rid: = RenderingServer.texture_2d_create (image)
 .canvas_item_add_texture_rect (gpu_drawer.canvas_item_rid, Rect2 (Vector2.ZERO, image.get_size ()), texture_rid)
 .canvas_item_set_material (gpu_drawer.canvas_item_rid, material.get_rid ())

 new_image: = get_gpu_drawer_result_synchrone (gpu_drawer)
 .delete ()
 new_image

 draw_brush_pixel_perfect_line (image: Image, brush_image: Image, points, merge_mode: int = BLEND, mask_image: Image = None, modulate: = Color.WHITE, pattern: Image = None, pixel_perfect: bool = False, reset: bool = False):
 ! pixel_perfect or points.size () == 1:
  (image, brush_image, points, merge_mode, mask_image, modulate, pattern)
 rect_brush = Rect2 (Vector2.ZERO, brush_image.get_size ())
 min_dist = min (rect_brush.size.x, rect_brush.size.y) / 16
 last_pos = Vector2.ZERO
 idx in range (0, points.size () - 1):
  pixels = get_pixel_line (points [idx], points [idx + 1]);
  i in pixels.size ():
   ! reset and idx == 0 and i == 0:
    
   p = pixels [i]
   position = p - (rect_brush.size / 2).floor ()
   last_pos == position:
    
   is_point_neighbors (points, idx):
    
   (image, brush_image, position, merge_mode, mask_image, modulate, pattern)
   = position

 is_point_neighbors (points: Array, idx: int) -> bool:
 points.size () < 3:
  False
 points.size () < idx:
  False
 points.size () < idx + 1:
  False
 idx - 1 < 0:
  False

 pos: Vector2 = points [idx]
 next_pos: Vector2 = points [idx + 1]
 last_pos: Vector2 = points [idx - 1]

 NEIGHBOURS: Array = [Vector2.DOWN, Vector2.RIGHT, Vector2.LEFT, Vector2.UP]
 CORNERS: Array = [Vector2.ONE, - Vector2.ONE, Vector2 (-1, 1), Vector2 (1, -1)]

 neighbor = pos - last_pos in NEIGHBOURS and next_pos - last_pos in CORNERS

 neighbor:
  [idx] = next_pos
  True
 False