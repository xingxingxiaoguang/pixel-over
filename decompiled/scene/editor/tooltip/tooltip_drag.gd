extends PanelContainer

 TooltipDrag

 set_data (text: String, icon: Texture2D = None):
 h_box_container / label.text = text
 h_box_container / texture_rect.texture = icon
 icon and icon.get_size ().y > 0:
  h_box_container / texture_rect.custom_minimum_size.x = 28 * icon.get_size ().x / icon.get_size ().y