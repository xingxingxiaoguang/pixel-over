extends PixelOverNodeManager

 PixelOverCanvasManager

 canvas_area_rect_changed ()
 canvas_max_size_changed ()
 canvas_position_changed (position)
 canvas_rect_updated (new_rect)

 input_canvas_max_size: = InputVec2Data.new ('canvas_max_size', 'db_canvas')
 input_canvas_pivot_preset: = InputSelectData.new ('object_pivot_preset', 'db_canvas')
 input_canvas_pivot: = InputVec2Data.new ('object_pivot', 'db_canvas')

 input_canvas_fit_childs: = InputBoolData.new ('canvas_fit_childs', 'db_canvas')
 input_area_position: = InputVec2Data.new ('object_position', 'db_canvas')
 input_area_size: = InputVec2Data.new ('object_size', 'db_canvas')

 pivot_percent: Vector2
 realigned: bool = False

 transform_tool_crop: Control


 AreaMenu {
 ,
 


 is_canvas_refreshed ():
 get_viewport_refreshing () == 0

 get_layer ():
 None

 _init ():
 ()
 

 get_po_node_child_cont () -> Node:
 po_node and po_node.cont:
  po_node.cont
 po_node

 _before_ready ():
 = tr ('Canvas')
 = Global.canvas_icon
 = 'canvas'

 _ready ():
 ._ready ()
 ('pixel_over_canvas_manager')
 .connect ('request_to_set_value', Callable (self, '_input_canvas_fit_childs_request_set_value'))
 .connect ('request_to_set_value', Callable (self, '_input_canvas_pivot_request_set_value'))
 ()
 .connect ('request_external_edit', Callable (self, '_canvas_size_request_external_edit'))

 get_viewport_data () -> Image:
 ! po_node:
  None
 texture: Texture2D = po_node.get_texture ()
 ! texture:
  None
 img: Image = po_node.get_texture ().get_image ()
 ! img:
  None
 img.detect_alpha () == Image.ALPHA_BLEND:
  .po_image.fix_transparent_viewport (img)
 img

 can_be_brother (po_node_brother: PixelOverNodeManager) -> bool:
 False

 can_be_parent (new_parent: PixelOverNodeManager) -> bool:
 False

 activate_vp ():
 po_node:
  .render_target_update_mode = SubViewport.UPDATE_ALWAYS

 get_max_size () -> Vector2:
 input_canvas_max_size.get_value ()

 init ():
 new_size = Settings.canvas_max_size.value
 .set_default_value (new_size)
 .set_max_value (input_canvas_max_size.get_value ())
 (input_canvas_max_size.get_value ())

 (input_area_size.get_value ())
 .resync ()
 .set_default_value (input_canvas_pivot.get_value ())

 create_transform_tool (main_node: Node, selected: = False) -> TransformTool:
 selected:
  None
 tmp = None
 ! tmp:
  = super.create_transform_tool (main_node, selected)
  .selectionable = False
  .linked_size_input = None
  .linked_pos_input = input_canvas_pivot
  .linked_pivot_input = input_canvas_pivot
  .linked_pivot_preset_input = input_canvas_pivot_preset
  .default_modulate = 1
  = preload ('res://scene/editor/tool/transform_tool_crop.tscn').instantiate ()
  .main_node = main_node
  .linked_po_node = self
  .vp_node_container = main_node.img_cont
  .input_offset = input_area_position
  .input_size = input_area_size
  .visible = ! input_canvas_fit_childs.get_value ()
  .anchor_right = 1
  .anchor_bottom = 1
  .hide_outside_canvas = True
  .connect ('draw', Callable (transform_tool_crop, '_redraw'))
  .add_child (transform_tool_crop)
  .move_child (transform_tool_crop, 0)


 tmp

 set_global_position (new_pos: Vector2):
 .request_set_value (new_pos)


 set_object_pivot_percent_keep_rect_pos (value: Vector2 = Vector2 (0.5, 0.5)):
 po_node:
  old_left_edge = po_node.get_edges () [0]
  input_canvas_pivot_preset.get_value () is Vector2 and input_canvas_pivot_preset.get_value () == value:
   .resync ()
  :
   .request_set_value (value)


 set_global_size (new_size: Vector3):
 .request_set_value (new_size)

 set_object_pivot (new_value: Vector2):
 (new_value / input_canvas_max_size.get_value ())

 _input_canvas_pivot_request_set_value (_input, _value):
 .request_set_value (0)

 _input_canvas_fit_childs_request_set_value (input, value):
 ! value and input_area_size.get_value () == Vector2.ONE:
  (AreaMenu.AUTO)

 set_object_pivot_preset (new_value):
 valid: = new_value is Vector2
 valid:
  .set_value_no_signal (new_value * input_canvas_max_size.get_value ())
  (new_value)
 .prevent_save = valid
 .visible = ! valid

 _set_pivot_percent (new_value: Vector2):
 = new_value
 input_canvas_fit_childs.get_value () and input_area_size.get_value () == Vector2.ONE:
  .set_default_value (input_canvas_pivot.get_value ())
 ! po_node:
  
 .set_position (input_canvas_pivot.get_value ())
 ()

 transform_tooltip:
  .prepare_redraw ()
 .emit (get_global_position ())

 set_object_position (new_value: Vector2):
 po_node:
  .set_area_position (new_value)
  is_instance_valid (transform_tooltip):
   .prepare_redraw ()
  is_instance_valid (transform_tool_crop):
   .prepare_redraw ()
  ()

  .emit ()

 set_object_size (new_size: Vector2):
 = new_size.ceil ()
 po_node and new_size != po_node.area_size:
  .area_size = new_size
  .emit ()
  is_instance_valid (transform_tooltip):
   .prepare_redraw ()
  is_instance_valid (transform_tool_crop):
   .prepare_redraw ()

 set_canvas_max_size (new_size: Vector2i):


 ! po_node:
  
 new_size == po_node.size:
  
 .toggle_alert = new_size.x > 2048 or new_size.y > 2048
 (new_size)

 _continue_set_canvas_max_size (new_size):


 .resync ()
 .size = new_size
 .set_default (new_size)
 ()
 .emit ()

 _canvas_set_max_size ():
 max_size: Vector2 = input_canvas_max_size.get_value ()
 tmp: = max_size

 pivot_percent.x > 0:
  .x = (1 / pivot_percent.x) * (get_global_position ().x)
 get_global_position ().x < 0:
  .x = 0
 pivot_percent.x < 1:
  .x = min (tmp.x, 1 / (1 - pivot_percent.x) * (max_size.x - get_global_position ().x))
 get_global_position ().x > max_size.x:
  .x = 0

 pivot_percent.y > 0:
  .y = (1 / pivot_percent.y) * (get_global_position ().y)
 get_global_position ().y < 0:
  .y = 0
 pivot_percent.y < 1:
  .y = min (tmp.y, 1 / (1 - pivot_percent.y) * (max_size.y - get_global_position ().y))
 get_global_position ().y > max_size.y:
  .y = 0
 .x = clamp (tmp.x, 1, max_size.x)
 .y = clamp (tmp.y, 1, max_size.y)
 .set_max_value (tmp)
 get_global_position () -> Vector2:
 input_canvas_pivot.get_value ()
 set_canvas_fit_childs (value: bool):
 .visible = ! value
 .visible = ! value
 get_project_node ():
  ().get_node ('%canvas_area_buttons').visible = ! value
 ()
 .emit ()



 update_selection ():
 .update_selection ()
 ()

 _update_transform_tool_crop ():
 is_instance_valid (transform_tool_crop):
  .visible = ! input_canvas_fit_childs.get_value () or transform_tool_crop.input_size != input_area_size
  .display (is_selected (), is_multi_selected ())
  .prepare_redraw ()

 get_export_area_rect () -> Rect2:
 rect: Rect2 = Rect2 (input_area_position.get_value (), input_area_size.get_value ())
 old_pos: = rect.position
 .position.x = clamp (rect.position.x, 0, get_max_size ().x - 1)
 .position.y = clamp (rect.position.y, 0, get_max_size ().y - 1)
 .size += old_pos - rect.position
 .size.x = clamp (rect.size.x, 1, get_max_size ().x - rect.position.x)
 .size.y = clamp (rect.size.y, 1, get_max_size ().y - rect.position.y)
 rect

 get_global_rect () -> Rect2:
 Rect2 (0, 0, 0, 0)

 _create_po_node () -> Node:
 preload ('res://scene/custom_nodes/pixel_over_canvas.tscn').instantiate ()

 _po_node_update_viewport ():
 ._update_viewport ()


 is_deletable () -> bool:
 False

 is_loading ():
 node in get_po_children ():
  child_po_node = node.po_node
  child_po_node is PixelOverShaderLayer:
   child_po_node.loading:
    True
 False

 _set_cont_inputs ():
 ! get_project_node ():
  
 cont = get_project_node ().get_node ('%canvas_area_inputs_cont')
 ! cont:
  
 c in cont.get_children ():
  .queue_free ()
 alignment_button = MenuButton.new ()
 .icon = preload ('res://asset/icons/align_h_left_pa.png')

 .set_tooltip_text ('Alignment')
 popup = alignment_button.get_popup ()
 .add_item ('Align Horizontally')
 .set_item_disabled (0, True)
 .add_icon_item (Global.align_h_left_icon, 'Left', 0)
 .add_icon_item (Global.align_h_center_icon, 'Center', 1)
 .add_icon_item (Global.align_h_right_icon, 'Right', 2)
 .add_separator ()
 .add_item ('Align Vertically')
 .set_item_disabled (5, True)
 .add_icon_item (Global.align_v_top_icon, 'Top', 3)
 .add_icon_item (Global.align_v_center_icon, 'Center', 4)
 .add_icon_item (Global.align_v_bottom_icon, 'Bottom', 5)
 get_project_node ():
  .connect ('id_pressed', Callable (get_project_node (), '_align_pressed'))

 option_button = MenuButton.new ()
 .icon = preload ('res://asset/icons/option_pa.png')
 = option_button.get_popup ()
 .add_item ('All canvas', AreaMenu.MAXIMIZE)
 .add_item ('Visible area', AreaMenu.AUTO)
 .connect ('id_pressed', Callable (self, '_area_option_pressed'))

 b in [alignment_button, option_button]:
  ().get_node ('%canvas_area_buttons').add_child (b)

 i in [input_canvas_fit_childs, input_area_position, input_area_size]:
  ! is_instance_valid (i):
   
  ! i is InputData:
   
  input_hud_packed = i.get_packed_hud_input ()
  input_hud_packed:
   input_hud = input_hud_packed.instantiate ()
   input_hud is EditorInputDoubleSliderEdit:
    .linearize = True
   :
    .size_flags_horizontal = Control.SIZE_FILL
   .minimize_label = True
   .input_data = i
   .focusable = False
   .show_label = True
   .show_reset = False
   .add_child (input_hud)

 _area_option_pressed (id: int):
 id:
  .MAXIMIZE:
   .request_set_value (Vector2.ZERO)
   .request_set_value (get_max_size ())
  .AUTO:
   img: Image = get_viewport_data ()
   img:
    rect: Rect2 = img.get_used_rect ()
    .request_set_value (rect.position)
    .request_set_value (rect.size)

 set_global_position_from_edge (edge_idx: int, target_edge_pos: Vector2):
 po_node and po_node.has_method ('get_edges'):
  edge_pos = po_node.get_edges () [edge_idx]
  global_pos = input_area_position.get_value ()
  .request_set_value (global_pos + (target_edge_pos - edge_pos))

 _canvas_size_request_external_edit ():
 dialog = preload ('res://scene/editor/dialog/canvas_resize_dialog.tscn').instantiate ()
 .add_dialog (dialog)
 .input_offset = dialog.input_canvas_new_position
 .input_size = dialog.input_canvas_new_size
 .input_canvas_new_size.set_default_value (input_canvas_max_size.get_value ())
 .input_canvas_new_offset.set_default_value (input_canvas_pivot.get_value ())
 .input_canvas_new_offset_preset.set_default_value (input_canvas_pivot_preset.get_value ())
 ._init_inputs ()
 ()
 .tree_exited.connect (_canvas_resize_dialog_hid)
 .button_ok.connect ('pressed', Callable (self, '_canvas_resize_dialog_ok').bind (dialog))

 _canvas_resize_dialog_ok (dialog):
 .request_set_value (dialog.input_canvas_new_size.get_value ())
 .request_set_value (dialog.input_canvas_new_offset.get_value ())
 .request_set_value (dialog.input_canvas_new_offset_preset.get_value ())
 .emit (dialog.new_rect)

 _canvas_resize_dialog_hid ():
 .input_offset = input_area_position
 .input_size = input_area_size
 ._init_inputs ()
 ()

 _can_add_shader () -> bool:
 False