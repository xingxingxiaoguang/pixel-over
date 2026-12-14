class_name MultiPanelContainer

 cont: Control
 mode: int
 children_stylebox_list: = {}
 theme = preload ('res://editor-theme/main_theme.tres')

 MODE {
 ,
 


 init_children ():
 new_child in cont.get_children ():
  (new_child)
 ()

 init_child (new_child: Node):
 (new_child)
 ()



 _init (new_cont, new_mode = MODE.h):
 = new_cont
 = new_mode
 .connect ('po_theme_changed', Callable (self, '_po_theme_changed'))

 _po_theme_changed ():
 node in children_stylebox_list:
  is_instance_valid (node):
   styleboxes: Dictionary = children_stylebox_list [node]
   n in styleboxes:
    override_styleboxes: Dictionary = _get_node_styleboxes (node, True)
    override_styleboxes.has (n):
     [n].bg_color = styleboxes [n].bg_color
     [n].border_color = styleboxes [n].border_color

 _init_child (new_child: Node):
 ! new_child is Control:
  
 children_stylebox_list.has (new_child):
  
 styleboxes: Dictionary = _get_node_styleboxes (new_child)
 [new_child] = styleboxes
 n in styleboxes:
  panel = styleboxes [n]
  .add_theme_stylebox_override (n, panel.duplicate ())
  ! new_child.is_connected ('visibility_changed', Callable (self, '_update_panels')):
   .connect ('visibility_changed', Callable (self, '_update_panels'))

 _update_panels ():
 new_child in cont.get_children ():
  new_child is Control and new_child.visible:
   styleboxes: Dictionary = _get_node_styleboxes (new_child, True)
   n in styleboxes:
    panel = styleboxes [n]
    .corner_radius_bottom_left = cont.normal_borders
    .corner_radius_bottom_right = cont.normal_borders
    .corner_radius_top_left = cont.normal_borders
    .corner_radius_top_right = cont.normal_borders
    new_child.get_index () > _get_first_index_visible ():
     mode == MODE.h:
      .corner_radius_bottom_left = cont.inside_borders
     :
      .corner_radius_top_right = cont.inside_borders
     .corner_radius_top_left = cont.inside_borders
    new_child.get_index () < _get_last_index_visible ():
     .corner_radius_bottom_right = cont.inside_borders
     mode == MODE.h:
      .corner_radius_top_right = cont.inside_borders
     :
      .corner_radius_bottom_left = cont.inside_borders

 _get_node_styleboxes (node: Control, only_override: = False) -> Dictionary:
 styleboxes: = {}
 theme_type = node.theme_type_variation
 theme_type == '':
  = node.get_class ()
 styleboxes_name = theme.get_stylebox_list (theme_type)
 n in styleboxes_name:
  only_override and ! node.has_theme_stylebox_override (n):

   
  stylebox = node.get_theme_stylebox (n, node.theme_type_variation)
  stylebox is StyleBoxFlat:
   [n] = stylebox
 styleboxes


 _get_first_index_visible () -> int:
 new_child in cont.get_children ():
  new_child is Control and new_child.visible:
   new_child.get_index ()
 -1



 _get_last_index_visible () -> int:
 i = -1
 new_child in cont.get_children ():
  new_child is Control and new_child.visible:
   = new_child.get_index ()
 i