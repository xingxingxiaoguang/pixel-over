class_name PixelOverText3DManager extends PixelOverVisual3DManager

 input_mesh: = InputResMeshData.new ('mesh')
 input_text: = InputTextData.new ('text', 'db_text')
 input_text_font: = InputSelectData.new ('text_font', 'db_text')
 input_text_font_style_bold: = InputBoolData.new ('text_font_style_bold', 'db_text')
 input_text_font_style_italic: = InputBoolData.new ('text_font_style_italic', 'db_text')
 input_text_size: = InputNumberData.new ('text_size', 'db_text')
 input_text_depth: = InputNumberData.new ('text_depth', 'db_text')
 input_text_limit_width: = InputBoolData.new ('text_limit_width', 'db_text')
 input_text_max_width: = InputNumberData.new ('text_max_width', 'db_text')
 input_text_horizontal_alignment: = InputSelectData.new ('text_horizontal_alignment', 'db_text')
 input_text_vertical_alignment: = InputSelectData.new ('text_vertical_alignment', 'db_text')
 input_text_line_spacing: = InputNumberData.new ('text_line_spacing', 'db_text')
 input_text_displayed_characters: = InputNumberData.new ('text_displayed_characters', 'db_text')

 input_fill_color: = InputColorData.new ('fill_color')

 input_mtls: = InputResMaterialsData.new ('mtls')

 pixel_size: = 1 / 32.0

 get_related_dimension_type (po_node_manager):
 is_same_dimension (po_node_manager):
  type
 'text2d'

 _set_text_with_displayed_characters ():
 k in get_meshes ():
  ! k is TextMesh:
   
  full_text: String = input_text.get_value ()
  visible_ratio: float = input_text_displayed_characters.get_value () / 100.0
  visible_characters: int = full_text.length () * visible_ratio
  .text = full_text.left (visible_characters)
 ()

 set_text_displayed_characters (value):
 ()

 set_text (value):
 ()

 set_text_font (value):
 k in get_meshes ():
  ! k is TextMesh:
   
  names: PackedStringArray = k.font.font_names
  names.is_empty ():
   .push_back (value)
  :
   [0] = value
  .font.font_names = names
 ()

 set_text_font_style_bold (value):
 k in get_meshes ():
  ! k is TextMesh:
   
  .font.font_weight = 700 if value else 400
  .refresh_system_font (k.font)
 ()

 set_text_font_style_italic (value):
 k in get_meshes ():
  ! k is TextMesh:
   
  .font.font_italic = value
  .refresh_system_font (k.font)
 ()

 set_text_size (value):
 k in get_meshes ():
  ! k is TextMesh:
   
  .font_size = value
 ()

 set_text_depth (value):
 k in get_meshes ():
  ! k is TextMesh:
   
  .depth = value
 ()

 set_text_limit_width (value):
 .visible = value
 value:
  .resync ()
  
 k in get_meshes ():
  ! k is TextMesh:
   
  .width = -1
 ()

 set_text_max_width (value):
 ! input_text_limit_width.get_value ():
  
 k in get_meshes ():
  ! k is TextMesh:
   
  .width = value
 ()

 set_text_horizontal_alignment (value):
 k in get_meshes ():
  ! k is TextMesh:
   
  .horizontal_alignment = value
 ()

 set_text_vertical_alignment (value):
 k in get_meshes ():
  ! k is TextMesh:
   
  .vertical_alignment = value
 ()

 set_text_line_spacing (value):
 k in get_meshes ():
  ! k is TextMesh:
   
  .line_spacing = value
 ()

 set_fill_color (new_value: Color):
 input_mtls.get_value ():
  
 get_mesh () and get_mesh ().material is StandardMaterial3D:
  ().material.albedo_color = new_value
  ()

 set_mtls (v):
 .visible = v == None
 v != None:
  .set_materials (input_mtls.get_materials ())
 :
  new_mat = StandardMaterial3D.new ()
  .transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_DEPTH_PRE_PASS
  .depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_ALWAYS
  .set_materials ([new_mat])
  .resync ()
 ()



 _init ():
 ()
 

 _before_ready ():
 = tr ('Text')
 = Global.text_icon
 = 'text3d'

 _ready ():
 ._ready ()
 ('pixel_over_text3d_manager')
 .visible = False
 ().po_project_settings_manager.input_3d_meter_scale.value_changed.connect (_meter_scale_value_changed)
 ()

 _meter_scale_value_changed (_v = None):
 = 1.0 / get_project_node ().po_project_settings_manager.input_3d_meter_scale.get_value ()

 k in get_meshes ():
  ! k is TextMesh:
   
  .pixel_size = pixel_size
 ()
 ()

 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_text3d.tscn').instantiate ()
 .visible = True
 .call_deferred ()
 .call_deferred ()
 po_node

 _set_mesh ():
 k in get_meshes ():
  ! k is TextMesh:
   
  .request_set_value (k)