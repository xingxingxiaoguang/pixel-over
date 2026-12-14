class_name PixelOverText2DManager extends PixelOverVisual2DManager

 input_image: = InputResImgData.new ('image')
 input_text: = InputTextData.new ('text', 'db_text')
 input_text_font: = InputSelectData.new ('text_font', 'db_text')
 input_text_font_style_bold: = InputBoolData.new ('text_font_style_bold', 'db_text')
 input_text_font_style_italic: = InputBoolData.new ('text_font_style_italic', 'db_text')
 input_text_size: = InputNumberData.new ('text_size', 'db_text')
 input_text_box_size: = InputVec2Data.new ('text_box_size', 'db_text')
 input_text_horizontal_alignment: = InputSelectData.new ('text_horizontal_alignment', 'db_text')
 input_text_vertical_alignment: = InputSelectData.new ('text_vertical_alignment', 'db_text')
 input_text_line_spacing: = InputNumberData.new ('text_line_spacing', 'db_text')
 input_text_displayed_characters: = InputNumberData.new ('text_displayed_characters', 'db_text')

 text_inputs: = [input_text, input_text_font, input_text_font_style_bold, input_text_font_style_italic, input_text_size, input_text_box_size, input_text_horizontal_alignment, input_text_vertical_alignment, input_text_line_spacing, input_text_displayed_characters]

 need_recreate_text_texture: = False

 get_inputs_dictionary_data () -> Dictionary:
 need_recreate_text_texture:
  ()
  = False
 super ()

 get_related_dimension_type (po_node_manager):
 is_same_dimension (po_node_manager):
  type
 'text3d'

 set_mesh2d (value):
 (value)
 input in text_inputs:
  .toggle_alert = value

 get_max_size () -> Vector2:
 input_text_box_size.get_value ()

 get_texture () -> Texture2D:
 need_recreate_text_texture:
  ()
  = False
 input_image.get_texture ():
  input_image.get_texture ()
 super ()



 _create_text_texture ():
 ! sprite is Label:
  
 ()

 vp: = SubViewport.new ()
 .render_target_update_mode = SubViewport.UPDATE_DISABLED
 .transparent_bg = True


 label: = Label.new ()
 .text = input_text.get_value ()
 .label_settings = sprite.label_settings
 .size = input_text_box_size.get_value ()
 .horizontal_alignment = input_text_horizontal_alignment.get_value ()
 .vertical_alignment = input_text_vertical_alignment.get_value ()
 .autowrap_mode = sprite.autowrap_mode
 .clip_text = sprite.clip_text

 .add_child (label)

 ().root.add_child (vp)
 .size = label.size

 .render_target_update_mode = SubViewport.UPDATE_ONCE
 RenderingServer.frame_post_draw

 tex: = vp.get_texture ()
 img: = tex.get_image ()
 .convert (Image.FORMAT_RGBA8)
 po_image = POImage.new ()
 .fix_transparent_viewport (img)

 .queue_free ()

 .request_set_value (img)
 (OK)


 set_text_displayed_characters (value):
 sprite is Label:
  .visible_ratio = value / 100.0
  = True
 ()

 set_text (value):
 sprite is Label:
  .text = value
  = True
 ()

 set_text_font (value):
 sprite is Label:
  f = sprite.label_settings.font
  names: PackedStringArray = f.font_names
  names.is_empty ():
   .push_back (value)
  :
   [0] = value
  .font_names = names
  = True
 ()

 set_text_font_style_bold (value):
 sprite is Label:
  .label_settings.font.font_weight = 700 if value else 400
  .refresh_system_font (sprite.label_settings.font)
  = True
 ()

 set_text_font_style_italic (value):
 sprite is Label:
  .label_settings.font.font_italic = value
  .refresh_system_font (sprite.label_settings.font)
  = True
 ()




 func refresh_system_font (f):
 f is SystemFont:
  .font_names = f.font_names.duplicate ()

 set_text_size (value):
 sprite is Label:
  .label_settings.font_size = value
  = True
 ()

 set_text_box_size (value):
 sprite is Label:
  .size = value
  = True
 ()
 ()

 set_text_horizontal_alignment (value):
 sprite is Label:
  .horizontal_alignment = value
  = True
 ()

 set_text_vertical_alignment (value):
 sprite is Label:
  .vertical_alignment = value
  = True
 ()

 set_text_line_spacing (value):
 sprite is Label:
  .label_settings.line_spacing = value
  = True
 ()

 _init ():
 ()
 

 _before_ready ():
 = tr ('Text')
 = Global.text_icon
 = 'text2d'

 _ready ():
 ()
 ('pixel_over_text2d_manager')
 tmp = input_fill.items.duplicate ()
 .pop_front ()
 .set_items (tmp)
 .set_default_value (1)
 .visible = False
 input in text_inputs:
  .alert_tooltip = 'alert_mesh_mode'

 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_text2d.tscn').instantiate ()
 = po_node.get_node ('text')
 .resync ()
 po_node

 create_transform_tool (main_node: Node, selected: = False) -> TransformTool:
 tmp = super (main_node, selected)
 tmp is TransformToolVisual2D:
  .linked_size_input = input_text_box_size
  .drawing_selection = True
 tmp

 _update_size_and_pivot ():
 ()
 ! po_node:
  
 is_instance_valid (sprite):
  .position = - po_node.offset

 _update_sprite_display ():
 ._update_sprite_display ()
 input_mesh2d.get_value () and is_selected () and polygon_mode == 0 and get_project_node () and get_project_node ().tool_selected == Global.TOOL.deform:
  .modulate.a = 0.5