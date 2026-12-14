extends HPanelContainer

 main_mode_updated

 var main_deform_tool_button = $tools_cont / main_deform_tool_button

 var subtools_edit_cont = $subtools_edit_cont
 var edit_generate_button = $subtools_edit_cont / h_box_container / generate_button
 var add_button = $subtools_edit_cont / h_box_container / add_button
 var delete_button = $subtools_edit_cont / h_box_container / delete_button

 var subtools_deform_cont = $subtools_deform_cont
 var deform_reset_button = $subtools_deform_cont / h_box_container / reset_button
 var deform_key_button = $subtools_deform_cont / h_box_container / key_button

 var subtools_bones_cont = $subtools_bones_cont
 var bones_list_button = $subtools_bones_cont / h_box_container / list_button
 var auto_weight_button = % auto_weight_button
 EditMode {
 ,
 


 edit_mode: int = EditMode.ADD

 project_node

 create_generation_dialog ():
 k in project_node.selected_po_node_managers:
  k.is_in_group ('pixel_over_bezier_shape_manager'):

   dialog = preload ('res://scene/editor/dialog/bezier_to_mesh_dialog.tscn').instantiate ()
   .add_dialog (dialog)
   .connect ('convert', Callable (k, 'convert_to_mesh'))
   .connect ('ok', Callable (self, 'set_main_mode').bind (1))
   
  dialog = preload ('res://scene/editor/dialog/polygon_generation_dialog.tscn').instantiate ()
  .linked_po_node = k
  .add_dialog (dialog)

  .connect ('ok', Callable (self, 'set_main_mode').bind (1))
  .connect ('start_loading', Callable (project_node, 'po_node_start_loading'))
  .connect ('finish_loading', Callable (project_node, 'po_node_finish_loading').bind (OK))

 _ready ():
 ._ready ()


 .connect ('pressed', Callable (self, '_delete_button_pressed'))
 .connect ('pressed', Callable (self, '_deform_reset_button_pressed'))
 .connect ('pressed', Callable (self, '_deform_key_button_pressed'))
 .connect ('item_selected', Callable (self, '_main_tool_item_selected'))
 .connect ('pressed', Callable (self, 'create_generation_dialog'))

 .connect ('pressed', Callable (self, '_auto_weight_button_pressed'))
 .connect ('pressed', Callable (self, '_bones_list_button_pressed'))

 .add_icon_item (Global.edit_icon, 'Edit', 0)
 .add_icon_item (Global.deform_icon, 'Deform', 1)
 .add_icon_item (Global.bone_icon, 'Bones', 2)

 (0)


 get_main_mode ():
 main_deform_tool_button.get_selected_id ()

 set_main_mode (value):
 .select (value)
 (value)

 _bones_list_button_pressed ():
 project_node:
  dialog = preload ('res://scene/editor/dialog/mesh2d_bones_dialog.tscn').instantiate ()

  .add_dialog (dialog)
  .init (project_node.main_canvas, project_node.selected_po_node_managers.front ())

 _auto_weight_button_pressed ():
 project_node:
  k in project_node.selected_po_node_managers:
   k is PixelOverVisual2DManager:



    .auto_weight_points ()

 _delete_button_pressed ():
 project_node:
  k in project_node.selected_po_node_managers:
   k is PixelOverVisual2DManager:
    .input_mesh2d.request_set_value (! k.input_mesh2d.get_value ())
    .input_mesh2d_default_points.request_set_value ([])
    .input_mesh2d_clusters.request_set_value ([])
 _deform_reset_button_pressed ():
 project_node:
  k in project_node.selected_po_node_managers:
   k is PixelOverVisual2DManager:
    .input_mesh2d_points.request_set_value (k.input_mesh2d_default_points.get_duplicated_value ())

 _deform_key_button_pressed ():
 project_node:
  k in project_node.selected_po_node_managers:
   k is PixelOverVisual2DManager:
    ._add_key (k.input_mesh2d_points, -1, True)

 _main_tool_item_selected (idx: int):
 main_deform_tool_button.get_item_count () > idx:
  id = main_deform_tool_button.get_item_id (idx)
  .visible = id == 0
  .visible = id == 1
  .visible = id == 2
 :
  .visible = True
  .visible = False
  .visible = False
 .emit ()

 _add_button_toggled (value):
 ! value:
  .set_pressed_no_signal (True)
 :
  = EditMode.ADD
  .set_pressed_no_signal (False)

 _delete_button_toggled (value):
 ! value:
  .set_pressed_no_signal (True)
 :
  = EditMode.DELETE
  .set_pressed_no_signal (False)