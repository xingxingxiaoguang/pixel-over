class_name DbText

 inputs: Dictionary = {
 : {
  : 'Text',
  : 'Text',
  : 'text_tooltip',
  : '',
  : {
   : True,
   : True,
   : 1
  
 ,
 : {
  : 'Size',
  : 'Text',
  : 'text_size_tooltip',
  : 16,
  : {
   : True,
   : 1,
   : 100,
   : True,
   : 1,
   : 'px',
   : 1
  
 ,
 : {
  : 'Font',
  : 'Text',
  : 'text_font_tooltip',
  : OS.get_system_fonts () [0],
  : {
   : True,
   : True,
   : True,
   : Global.get_system_fonts_sorted (),
   : 1
  
 ,
 : {
  : 'Font Style',
  : 'Text',
  : 'text_font_style_tooltip',
  : False,
  : {
   : True,
   : 'Bold',
   : 'text_font_style_bold_tooltip',
   : True,
   : 1
  
 ,
 : {
  : 'Font Style',
  : 'Text',
  : 'text_font_style_tooltip',
  : False,
  : {
   : True,
   : 'Italic',
   : 'text_font_style_italic_tooltip',
   : False,
   : 1
  
 ,
 : {
  : 'Box Size',
  : 'Text',
  : 'text_box_size_tooltip',
  : 100,
  : {
   : True,
   : 1,
   : 100,
   : True,
   : 1,
   : 'px',
   : 1
  
 ,
 : {
  : 'Limit Width',
  : 'Text',
  : 'text_limit_width_tooltip',
  : False,
  : {
   : True,
   : 1
  
 ,
 : {
  : 'Max Width',
  : 'Text',
  : 'text_max_width_tooltip',
  : 100,
  : {
   : True,
   : 1,
   : 100,
   : True,
   : 1,
   : 'px',
   : 1,
   : False
  
 ,
 : {
  : 'Depth',
  : 'Text',
  : 'text_depth_tooltip',
  : 0.05,
  : {
   : True,
   : 0,
   : 1,
   : True,
   : 0,
   : 'm',
   : 1
  
 ,
 : {
  : 'Horizontal Alignment',
  : 'Text',
  : 'text_horizontal_alignment_tooltip',
  : HORIZONTAL_ALIGNMENT_CENTER,
  : {
   : True,
   : [{'text': 'Left', 'icon': Global.align_h_left_icon, 'value': HORIZONTAL_ALIGNMENT_LEFT},
   'text': 'Center', 'icon': Global.align_h_center_icon, 'value': HORIZONTAL_ALIGNMENT_CENTER},
   'text': 'Right', 'icon': Global.align_h_right_icon, 'value': HORIZONTAL_ALIGNMENT_RIGHT},
   'text': 'alignment_fill', 'icon': Global.align_h_fill_icon, 'value': HORIZONTAL_ALIGNMENT_FILL}],
   : 1
  
 ,
 : {
  : 'Vertical Alignment',
  : 'Text',
  : 'text_vertical_alignment_tooltip',
  : VERTICAL_ALIGNMENT_CENTER,
  : {
   : True,
   : [{'text': 'Top', 'icon': Global.align_v_top_icon, 'value': VERTICAL_ALIGNMENT_TOP},
   'text': 'Center', 'icon': Global.align_v_center_icon, 'value': VERTICAL_ALIGNMENT_CENTER},
   'text': 'Bottom', 'icon': Global.align_v_bottom_icon, 'value': VERTICAL_ALIGNMENT_BOTTOM},
   'text': 'vertical_alignment_fill', 'icon': Global.align_v_fill_icon, 'value': VERTICAL_ALIGNMENT_FILL}],
   : 1
  
 ,
 : {
  : 'Line Spacing',
  : 'Text',
  : 'text_line_spacing_tooltip',
  : 0,
  : {
   : True,
   : 0,
   : 10,
   : True,
   : 0,
   : 'px',
   : 1
  
 ,
 : {
  : 'Displayed Characters',
  : 'Text',
  : 'text_displayed_characters_tooltip',
  : 100,
  : {
   : True,
   : 0,
   : 100,
   : 0,
   : '%',
   : 1
  
 
