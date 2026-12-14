extends Control

 _ready ():


 .load_settings ()
 texture_rect.texture = await _create_text_texture ()
 ($texture_rect.texture)
 ()

 _init_tree ():
 item: TreeItem = $tree.create_item ()
 .set_text (0, 'test')




 _on_button_pressed ():
 scroll_view_container.scroll_to_percent (Vector2.ONE / 2)



 _on_button_zoom_pressed ():
 scroll_view_container.set_zoom ($scroll_view_container.zoom + 0.5, False)


 _input (event):
 event is InputEventMouseMotion:
  



 _create_text_texture () -> Texture2D:
 ! $label is Label:
  None

 vp: = SubViewport.new ()
 .render_target_update_mode = SubViewport.UPDATE_DISABLED



 label: = Label.new ()
 .text = $label.text
 .label_settings = $label.label_settings
 .horizontal_alignment = $label.horizontal_alignment
 .vertical_alignment = $label.vertical_alignment
 .autowrap_mode = $label.autowrap_mode
 .clip_text = $label.clip_text

 .add_child (label)
 .size = $label.size

 (vp)
 .size = label.size


 .render_target_update_mode = SubViewport.UPDATE_ONCE
 RenderingServer.frame_post_draw

 tex: = vp.get_texture ()
 img: = tex.get_image ()
 .convert (Image.FORMAT_RGBA8)
 po_image = POImage.new ()
 .fix_transparent_viewport (img)



 ImageTexture.create_from_image (img)