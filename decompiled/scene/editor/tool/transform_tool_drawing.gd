extends TransformTool

 TransformToolDrawing

 var selection = $'%selection'

 var brush = $'%brush'

 var selection_tool = $selection_tool

 var viewport_selected_image = $'%viewport_selected_image'
 var viewport_selected_mask = $'%viewport_selected_mask'

 brush_outline_zoom = True

 node_to_draw: Sprite2D

 update_selected_image ():

 .render_target_update_mode = SubViewport.UPDATE_ONCE
 .render_target_update_mode = SubViewport.UPDATE_ONCE
 RenderingServer.frame_post_draw

 get_selected_image ():
 img: Image = viewport_selected_image.get_texture ().get_image ()
 .convert (Image.FORMAT_RGBA8)
 .po_image.fix_transparent_viewport (img)
 img

 get_mask_image ():
 img: Image = viewport_selected_mask.get_texture ().get_image ()
 .convert (Image.FORMAT_RGBA8)
 .po_image.fix_transparent_viewport (img)
 img

 _ready ():
 ._ready ()
 texture_selection.texture = $viewport_selection.get_texture ()
 texture_brush.texture = $viewport_brush.get_texture ()
 ()
 main_node:
  .canvas_max_size_updated.connect (_canvas_max_size_updated)
  ()
 main_node.drawer:
  .drawer.input_selection_mask.resync ()
 set_selected_background_image (new_bg_image):
 new_bg_texture = ImageTexture.create_from_image (new_bg_image)
 '%background_image'.texture = new_bg_texture
 new_bg_texture:
  .size = new_bg_texture.get_size ()
  .size = new_bg_texture.get_size ()


 set_selection_image (sprite: Sprite2D, image: Image):
 ! sprite.texture:
  ()
  
 texture = ImageTexture.create_from_image (image)
 .texture = texture
 .global_transform = get_node_to_draw_transform (sprite)
 .offset = sprite.offset
 .material = sprite.material


 set_brush_image (sprite: Sprite2D, image: Image, brush_selection = False):
 ! sprite.texture:
  ()
  
 texture = ImageTexture.create_from_image (image)
 .texture = texture
 .global_transform = get_node_to_draw_transform (sprite)
 .offset = sprite.offset
 .material = sprite.material

 get_node_to_draw_transform (sprite: Sprite2D) -> Transform2D:

 view = linked_po_node.get_camera_view () if is_instance_valid (linked_po_node) else None
 view != None:
  view * sprite.global_transform
 t = sprite.global_transform

 .origin += main_node.get_canvas_offset ()
 t


 remove_selection ():
 .texture = None

 remove_brush ():
 .texture = None

 _draw ():
 ._draw ()
 ! main_node:
  
 = main_node.get_global_pos_from_canvas (Vector2.ZERO)
 ! main_node:
  
 vp_node_container:
  texture_selection.size = vp_node_container.size
  texture_brush.size = vp_node_container.size
 texture_selection.material.set_shader_parameter ('width', 1.0 / main_node.get_real_zoom ())
 brush_outline_zoom:
  texture_brush.material.set_shader_parameter ('width', 1.0 / main_node.get_real_zoom ())
 :
  texture_brush.material.set_shader_parameter ('width', 1)
 texture_selection.material.set_shader_parameter ('frequency', 125 * main_node.get_real_zoom ())
 main_node.drawer:
  .drawer._update_cursor ()

 is_instance_valid (linked_po_node):
  n = main_node.drawer._get_node_to_draw (linked_po_node)
  n and n.get_texture ():
   t = get_node_to_draw_transform (n)
   .origin *= main_node.get_real_zoom ()
   (t)
   (Rect2 ((n.offset) * main_node.get_real_zoom (), n.get_texture ().get_size () * main_node.get_real_zoom ()), unselected_color, False)

 _exit_tree ():
 linked_po_node.is_in_group ('pixel_over_visual2d_manager'):
  ._update_sprite_display ()

 _update_grabbers_color ():
 ._update_grabbers_color ()
 texture_brush.material.set_shader_parameter ('line_color', selected_color)

 _canvas_max_size_updated ():
 viewport_selection.size = main_node.get_canvas_max_size ()
 viewport_brush.size = main_node.get_canvas_max_size ()