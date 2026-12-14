class_name InputPaletteData extends InputData

 manage_updated (value)
 start_loading ()
 finish_loading (err)
 handle_event (event)
 color_selected_by_color (color)
 request_generation ()

 max_color: = 256

 var external_generation: = False
 var is_manageable: = True

 color_shift: = 0

 manage: bool = False

 pre_load_auto: = False

 imported_colors_number: = InputNumberData.new ('palette_imported_size', DbShader.new ())


 from_img: Image
 last_generated_img: Image

 layer_viewport: SubViewport

 thread: = Thread.new ()



 color_select_by_color (color: Color):
 manage:
  ()
  .emit (color)

 set_color_shift (shift: int):
 = shift
 .emit ()

 create_texture (new_img: Image):
 (_create_texture (new_img))


 generate_from_image (new_img: Image, colors: int = imported_colors_number.value) -> Image:
 new_img == None:
  None
 new_img.is_empty ():
  None
 tmp: Image
 i: = 0
 po_img = POImage.new ()
 (tmp == None or tmp.get_width () < colors) and i < 2:
  diff: = 1
  tmp != None:
   += colors - tmp.get_width ()
  data = po_img.generate_palette (new_img, colors + diff, True)
  size = Vector2 (po_img.get_palette_colors (data).size (), 1)
  = Image.create_from_data (size.x, 1, False, Image.FORMAT_RGBA8, data)
  = clean_palette (tmp, colors)
  .new ().sort_palette_image (tmp, 'cielab')
  += 1
 tmp

 func clean_palette (new_img: Image, nb_colors: int = 0):
 nb_colors == 0:
  = new_img.get_width ()
 last_p: Color
 final_img: = Image.create_empty (nb_colors, 1, False, Image.FORMAT_RGBA8)


 k in new_img.get_width ():
  old_p: Color = new_img.get_pixel (k, 0)
  valid: = True
  is_equal_approx (old_p.a, 0):
   = False
  valid:
   .a = 1
   i in final_img.get_used_rect ().size.x:
    p: Color = final_img.get_pixel (i, 0)
    p.is_equal_approx (old_p):
     = False
  valid:
   next_i: int = final_img.get_used_rect ().size.x
   next_i < nb_colors:
    .set_pixel (next_i, 0, old_p)

 rect: Rect2 = final_img.get_used_rect ()
 width: = int (rect.size.x)
 width == 0:
  None
 .crop (width, 1)
 final_img

 change_image (new_img: Image):
 new_img:
  value == None:
   (new_img)
   True
  value.get_image ().get_data () != new_img.get_data ():
   (new_img)
   True

 False

 get_fixed_value_for_export (for_project = get_project_node (), v: Variant = None):
 ! v is Texture2D:
  None
 v if has_animation_track () or v != value or manage or (from_img != last_generated_img) or ! can_be_generated () else v.get_width ()

 get_palette_size () -> int:
 value is Texture2D:
  img: Image = value.get_image ()
  img and ! img.is_empty ():
   img.get_width ()
 0

 can_be_generated () -> bool:
 ! external_generation:
  layer_viewport != None
 ! get_signal_connection_list ('request_generation').is_empty ()


 interpolate_palettes (p1: Texture2D, p2: Texture2D, weight: float) -> Texture2D:
 img1: Image = p1.get_image ().duplicate ()
 img2: Image = p2.get_image ().duplicate ()
 poimg = POImage.new ()
 img1.get_width () >= img2.get_width ():
  = poimg.tile (img2, img1.get_size ())
 :
  = poimg.tile (img1, img2.get_size ())
 .multiply_alpha (img2, weight)
 .blend_rect (img2, img2.get_used_rect (), Vector2.ZERO)
 _create_texture (img1)



 get_palette_colors () -> Array:
 size: int = get_palette_size ()
 size == 0:
  []
 ! value is Texture2D:
  []
 img: Image = value.get_image ()
 res: = []
 k in size:
  .push_back (img.get_pixel (k, 0))
 res

 get_packed_hud_input (sub_idx: = -1) -> PackedScene:
 load ('res://scene/editor/input_palette.tscn')

 is_values_equal_approx (v1, v2) -> bool:
 res: bool = super.is_values_equal_approx (v1, v2)
 ! res:
  v1 is Texture2D and v2 is Texture2D:
   img: Image = v1.get_image ()
   img2: Image = v2.get_image ()
   img and img2:
    = img.get_data () == img2.get_data ()
 res

 get_dictionary_data (with_metadata: = False) -> Dictionary:
 data: Dictionary = super.get_dictionary_data (with_metadata)
 .external_generation = external_generation
 data

 set_data_from_dictionary (data: Dictionary):
 data.has ('external_generation'):
  = data.external_generation
 = None
 = None
 .set_data_from_dictionary (data)
 ()

 generate_from_file (path: String):
 ! thread.is_alive () and ! thread.is_started ():
  .emit ()
  (path)


 generate_from_img (img: Image):
 ! thread.is_alive () and ! thread.is_started ():
  .emit ()
  (img)


 resize_palette (new_from_img: Image, new_size: int) -> Image:
 new_image: Image = new_from_img.duplicate ()
 .crop (new_size, 1)
 new_image

 set_value_from_imported (new_value, init_default = True, from_project = get_project_node ()):
 .set_value_from_imported (new_value, init_default, from_project)
 new_value is Texture2D:
  ()

 set_default_value (new_value, update_base_default: = True):
 (new_value, update_base_default)
 new_value is Texture2D:
  ()



 _exit_tree ():
 thread.is_alive () or thread.is_started ():
  .wait_to_finish ()

 _init (new_id: String = '', from_db = None):
 (new_id, from_db)
 .connect ('value_changed', Callable (self, '_imported_colors_number_value_changed'))

 _get_a_valid_value ():
 None

 _set_value (new_value) -> bool:
 changed = super._set_value (new_value)
 changed:
  value is Texture2D:
   .set_value_no_signal (value.get_width ())
 changed

 _fix_new_value (new_value):




 new_value is Array or new_value is PackedColorArray:
  new_img: Image = Image.create_empty (new_value.size (), 1, False, Image.FORMAT_RGBA8)
  k in new_value.size ():
   .set_pixel (k, 0, new_value [k])
  = new_img
 new_value is PackedByteArray:
  new_img: Image = Image.create_from_data (new_value.size (), 1, False, Image.FORMAT_RGBA8, new_value)
  = new_img


 new_value is Image:
  _create_texture (new_value)
 new_value is Texture2D and new_value.get_image () != None:
  new_value
 new_value is Color:
  new_img = Image.create_empty (1, 1, False, Image.FORMAT_RGBA8)
  .set_pixel (0, 0, new_value)
  texture = ImageTexture.create_from_image (new_img)
  texture
 new_value is String:
  array: = ColorContainer.fix_clipboard (new_value)
  ! array.is_empty ():
   new_img = Image.create_empty (array.size (), 1, False, Image.FORMAT_RGBA8)
   k in array.size ():
    .set_pixel (k, 0, array [k])
   texture = ImageTexture.create_from_image (new_img)
   texture
 visible and (new_value is int or new_value is bool) and ! pre_load_auto:
  ()
  new_value is int:
   .set_max_value (max_color)
   .set_value_no_signal (new_value)
  = True
  None
 None

 _unmanage ():
 = False
 .emit ()
 .emit (manage)

 _manage ():
 = True
 .emit ()
 .emit (manage)


 _is_already_palette (new_img: Image):
 new_img.get_height () == 1 and new_img.get_width () <= max_color if new_img != None else False



 _generate_from_layer_delay ():
 pre_load_auto:
  ()
  = False

 _generate_from_layer ():
 ! thread.is_alive () and ! thread.is_started () and layer_viewport != None:
  .emit ()
  vp_texture: Texture2D = layer_viewport.get_texture () if layer_viewport else None
  (vp_texture)


 _thread_generate_from_layer (vp_texture: Texture2D):
 err: = ERR_INVALID_DATA
 vp_texture:
  new_img: Image = vp_texture.get_image ()
  new_img:
   = OK
   .convert (Image.FORMAT_RGBA8)
   = new_img
   = new_img
   (from_img)
  value == None:
   = True
 ('_thread_finish', err)



 _thread_generate_from_img (new_img: Image):
 .resize_img_under_max (new_img)
 .convert (Image.FORMAT_RGBA8)
 err = OK
 ! new_img.is_empty ():
  = new_img
  (new_img)
 :
  = ERR_FILE_CORRUPT
 ('_thread_finish', err)

 _thread_generate_from_file (path: String):
 new_img: = Image.new ()
 err = new_img.load (path)
 .resize_img_under_max (new_img)
 .convert (Image.FORMAT_RGBA8)
 err == OK:
  = new_img
  (new_img)
  .add_path_recents ('palettes', path)
 :
  .remove_path_recent ('palettes', path)
 .save_recent_files ()
 ('_thread_finish', err)


 _thread_finish (err):
 thread.is_alive () or thread.is_started ():
  .wait_to_finish ()
 .emit (err)

 _generate_from_image_and_create (new_img: Image):
 color_nb: int = max_color
 new_img != None:
  _is_already_palette (new_img):
   (new_img)
   = new_img.get_width ()
   .set_max_value (color_nb)
   .set_default_value (color_nb)
   ()
  :
   tmp = generate_from_image (new_img, max_color)
   tmp:
    = tmp.get_width ()
    .set_max_value (color_nb)
    .set_default (color_nb)
    tmp.get_width () != imported_colors_number.value:
     = generate_from_image (new_img, imported_colors_number.value)
    (tmp)
    ()


 _imported_colors_number_value_changed (new_size):
 ! imported_colors_number.is_editing:
  value != None and value.get_width () != new_size:
   thread.is_alive () or thread.is_started ():

    
   :
    .emit ()
    ('_thread_regenerate', new_size)



 _thread_regenerate (new_size: int):
 (new_size)
 ('_thread_finish', OK)

 _regenerate (new_size: int):
 .set_disabled (True)
 value != None:
  ! manage and from_img != None:
   _is_already_palette (from_img):
    (resize_palette (from_img, new_size))
   :
    (generate_from_image (from_img))
 .set_disabled (False)

 _create_texture (new_img: Image):
 tex = None
 new_img != None and ! new_img.is_empty ():
  = ImageTexture.create_from_image (new_img)
 tex