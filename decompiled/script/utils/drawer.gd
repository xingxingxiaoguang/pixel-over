extends PixelOverInputsManager
 Drawer

 input_selection_mask: = InputResImgData.new ('selection_mask', 'db_draw')
 input_pencil_position: = InputVec2Data.new ('pencil_position', 'db_draw')
 input_selection_mask_cropped: = InputResImgData.new ('selection_mask_cropped', 'db_draw')
 input_selection_mask_background: = InputResImgData.new ('selection_mask_background', 'db_draw')

 input_crop_offset: = InputVec2Data.new ('crop_offset', 'db_draw')
 input_crop_size: = InputVec2Data.new ('crop_size', 'db_draw')


 po_selected_image: PixelOverImageManager
 po_node_selected_image: PixelOverImage

 brush_image: Image
 brush_image_secondary: Image
 brush_texture: Texture2D

 brush_pencil_image: Image
 brush_pencil_texture: Texture2D

 brush_eraser_image: Image
 brush_eraser_texture: Texture2D

 lasso_button: Button
 magic_wand_button: Button
 pencil_button: Button
 eraser_button: Button
 color_picker_button: Button
 bucket_button: Button
 selection_button: Button
 crop_button: Button

 last_tool_button: Button
 current_tool_button: Button
 tools_inputs: Dictionary

 original_images: = {}
 tmp_images: = {}
 tmp_brush_images: = {}
 draw_resources: = {}

 po_managers_with_cursor: = []

 buttons_group: ButtonGroup

 hide_cursor: bool = False

 tmp_selection_image: Image
 tmp_selection_pos: Vector2
 lasso_points: Array

 settings: Node

 resync_selected_image: = True
 update_selected_image: = True
 force_update_selected_image: = False
 resync_draw_image: = True

 po_manager_drawn = None

 is_holding_tool: = False

 selection_buttons: = []

 selection_menu = MenuButton.new ()

 starting_pos: = Vector2.ZERO
 cursor_pos: = Vector2.ZERO

 CropMenu {
 ,
 


 SelectionMenu {
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 ,
 



 set_crop_offset (_v):
 k in get_selected_tools ():
  .get_node ('transform_tool_crop').prepare_redraw ()

 set_crop_size (_v):
 k in get_selected_tools ():
  .get_node ('transform_tool_crop').prepare_redraw ()

 set_selection_mask_background (value):
 value and value.get_image ():
  k in get_selected_tools ():
   .set_selected_background_image (value.get_image ())

 set_selection_mask_cropped (value):
 value and value.get_image () and po_selected_image:
  is_instance_valid (po_selected_image.transform_tooltip):
   .transform_tooltip.mask_image = value.get_image ()
  k in get_selected_tools ():
   mask_text = ImageTexture.create_from_image (value.get_image ())
   .get_node ('%mask_sprite').texture = mask_text

 _need_resync_selection_mask (value: bool = True):
 ! get_project_node ():
  
 undo_redo = get_project_node ().undo_redo
 .create_action ('force_update_selected_image', POUndoRedo.MERGE_ENDS)
 Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  .merge_wait_ms = 4000
 :
  .merge_wait_ms = 400
 .add_do_property (self, 'force_update_selected_image', value)
 .add_undo_property (self, 'force_update_selected_image', value)
 ()._start_commit_undo_redo ()

 get_current_tool_button (is_right_click = Input.is_mouse_button_pressed (MOUSE_BUTTON_RIGHT)):
 ! is_right_click:
  current_tool_button
 ! settings:
  current_tool_button
 settings.draw_secondary_tool.get_value () == -1:
  current_tool_button
 pencil_button.get_parent ().get_child (settings.draw_secondary_tool.get_value ())

 is_any_current_tool (button: Button) -> bool:
 get_current_tool_button (False) == button or get_current_tool_button (True) == button

 set_selection_mask (value):
 value and value.get_image ():
  po_m in get_project_node ().selected_po_node_managers:
   n = _get_node_to_draw (po_m)
   ! n:
    
   force_update_selected_image:
    ()
    = False
   po_selected_image:
    .input_object_visible.set_value (_is_selection_tool (False))
   k in get_selected_tools ():
    .set_selection_image (n, value.get_image ())
 :
  ()
  k in get_selected_tools ():
   .remove_selection ()

 get_selected_tools ():
 res: = []
 k in get_project_node ().selected_tool_cont.get_children ():
  is_instance_valid (k) and k is TransformToolDrawing:
   .push_back (k)
 res

 get_project_settings_node () -> Node:
 project_node:
  project_node.po_project_settings_manager
 None

 get_cursor_pos ():
 ! get_project_node ():
  Vector2.ZERO

 view = po_manager_drawn.get_camera_view () if is_instance_valid (po_manager_drawn) else None
 view != None:
  (view.affine_inverse () * get_project_node ().get_canvas_pos (cursor_pos)).floor ()
 get_project_node ().get_canvas_pos (cursor_pos).floor () - get_canvas_offset ()

 get_canvas_offset ():
 ! get_project_node ():
  Vector2.ZERO
 get_project_node ().get_canvas_offset ().floor ()

 get_canvas_size ():
 ! get_project_node ():
  Vector2.ZERO
 get_project_node ().get_canvas_max_size ()

 is_activated () -> bool:
 ! get_project_node ():
  False
 get_project_node ().selected_po_node_managers.size () != 1:
  False
 get_project_node ().tool_selected == Global.TOOL.draw

 is_manager_drawn_activated () -> bool:
 po_manager_drawn and ! po_manager_drawn.is_deleted () and po_manager_drawn.is_visible ()

 handle_gui_input (event):
 ! is_activated () or ! is_manager_drawn_activated ():
  
 ('_update_cursor')
 event is InputEventMouseButton:
  event.pressed:
   event.button_index == MOUSE_BUTTON_LEFT or event.button_index == MOUSE_BUTTON_RIGHT:
    = event.global_position
    = get_cursor_pos ()
    (True, event.button_index == MOUSE_BUTTON_RIGHT)
    ()
  :
   event.button_index == MOUSE_BUTTON_LEFT or event.button_index == MOUSE_BUTTON_RIGHT:
    = event.global_position
    (False, event.button_index == MOUSE_BUTTON_RIGHT)
    (event.button_index == MOUSE_BUTTON_RIGHT)
 event is InputEventMouseMotion:
  = event.global_position
  Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT) or Input.is_mouse_button_pressed (MOUSE_BUTTON_RIGHT):
   (False, Input.is_mouse_button_pressed (MOUSE_BUTTON_RIGHT))
   ()

 handle_event (event, in_focus: = True):
 in_focus:
  Settings.keybinding_editor_deselect_all.is_match (event):
   event.is_pressed ():
    .request_set_value (None)
    True
  Settings.keybinding_object_copy.is_match (event):
   event.is_pressed ():
    (PixelOverClipBoard.TYPE.copy)
    True
  Settings.keybinding_object_cut.is_match (event):
   event.is_pressed ():
    (PixelOverClipBoard.TYPE.cut)
    True
  Settings.keybinding_object_paste.is_match (event):
   event.is_pressed ():
    ()
    True
  Settings.keybinding_object_delete.is_match (event):
   event.is_pressed ():
    ()
    True
  Settings.keybinding_draw_select_all.is_match (event) or Settings.keybinding_draw_deselect.is_match (event) or Settings.keybinding_draw_select_used.is_match (event) or Settings.keybinding_draw_inverse.is_match (event):
   ()
   True
  incr = 0
  Settings.keybinding_draw_brush_increment_size.is_match (event):
   event.is_pressed ():
    = 1
  Settings.keybinding_draw_brush_decrement_size.is_match (event):
   event.is_pressed ():
    = -1
  Settings.keybinding_draw_brush_mouse_wheel_change_size.is_shortcut_pressed ():
   event.is_action_pressed ('scroll_down'):
    = -1
   event.is_action_pressed ('scroll_up'):
    = 1
  incr != 0:
   get_current_tool_button (False):
    :
     .draw_pencil_size.request_set_value (settings.draw_pencil_size.get_value () + incr)
    :
     .draw_eraser_size.request_set_value (settings.draw_eraser_size.get_value () + incr)
   ('_update_cursor')
   True
 buttons_group:
  b in buttons_group.get_buttons ():
   b.has_meta ('input_shortcut_hold') and b.get_meta ('input_shortcut_hold').is_match (event):
    event.is_pressed ():
     .button_pressed = True
     = True
    :
     = False
     get_current_tool_button (False) == b:
      .button_pressed = True
 Settings.keybinding_draw_selection_add.is_match (event) or Settings.keybinding_draw_selection_substract.is_match (event) or Settings.keybinding_draw_selection_intersect.is_match (event):
  event.is_pressed () and is_holding_tool:
   ! get_current_tool_button (False) in selection_buttons:
    last_tool_button in selection_buttons:
     .button_pressed = True

 event is InputEventKey and event.keycode == KEY_SHIFT:
  ! event.is_echo ():
   ('_update_cursor')
 False



 _is_only_cursor_tool ():
 _is_selection_tool ():
  True
 get_current_tool_button ():
  :
   True
 False

 _is_drawing_tool (is_right_click: = Input.is_mouse_button_pressed (MOUSE_BUTTON_RIGHT)):
 get_current_tool_button (is_right_click):
  , pencil_button:
   True
 False

 _is_pixel_perfect (is_right_click: = Input.is_mouse_button_pressed (MOUSE_BUTTON_RIGHT)):
 pixel_perfect = settings.draw_pencil_pixel_perfect.get_value ()
 get_current_tool_button (is_right_click) == eraser_button:
  = settings.draw_eraser_pixel_perfect.get_value ()
 pixel_perfect

 _is_bucket_tool ():
 get_current_tool_button ():
  :
   True
 False

 _is_lasso_tool (is_right_click: = Input.is_mouse_button_pressed (MOUSE_BUTTON_RIGHT)):
 get_current_tool_button (is_right_click):
  :
   True
 False

 _is_selection_tool (is_right_click: = Input.is_mouse_button_pressed (MOUSE_BUTTON_RIGHT)):
 get_current_tool_button (is_right_click):
  , lasso_button, selection_button:
   True
 False

 _is_color_picker_tool ():
 get_current_tool_button () == color_picker_button

 _get_node_to_draw (po_m: PixelOverNodeManager):

 po_m is PixelOverShaderLayerManager:
  po_m.po_node:
   po_m.po_node.get_node ('%draw')
 po_m is PixelOverImageManager:
  po_m.po_node:


   po_m.sprite
 None

 _get_draw_res_input (po_m: PixelOverNodeManager):
 po_m is PixelOverShaderLayerManager:
  po_m.input_layer_draw
 po_m is PixelOverAnimatedSpriteManager:
  po_m.input_image_frames
 po_m is PixelOverImageManager:
  po_m.input_image
 None

 _draw_key_button_pressed ():
 po_m in get_project_node ().selected_po_node_managers:
  input = _get_draw_res_input (po_m)
  ! input:
   None
  .add_key ()

 _get_draw_image (po_m, reset: = False) -> Image:
 input = _get_draw_res_input (po_m)
 ! input:
  None
 draw_image: Image
 ! reset:
  = tmp_images.get (po_m, None)
 draw_image:
  draw_image
 input is InputResImgData or input is InputResImgFramesData:
  input.get_image ():
   ! draw_image or draw_image == input.get_image ():
    = input.get_image ().duplicate ()
    [po_m] = input.get_image ()

    draw_image.is_compressed () or draw_image.get_format () != Image.FORMAT_RGBA8:
     draw_image.is_compressed ():
      .decompress ()
     .convert (Image.FORMAT_RGBA8)
     [po_m] = draw_image.duplicate ()
  :
   = None
   original_images.has (po_m):
    .erase (po_m)
 :
  None
 ! draw_image or draw_image.is_empty ():
  size = get_canvas_size ()
  size == Vector2.ZERO:
   None
  = Image.create_empty (size.x, size.y, False, Image.FORMAT_RGBA8)
  (input, draw_image)
 ! draw_image or draw_image.is_empty ():
  None
 [po_m] = draw_image
 draw_image

 _set_draw_image (input, new_image: Image):
 = False
 .generate_mipmaps ()
 input is InputResImgData:
  .request_set_value (_get_draw_resource (input, new_image))
 input is InputResImgFramesData:
  res = input.get_value ()
  res is Array:
   = res.duplicate ()
   [input.current_frame] = _get_draw_resource (input, new_image)
   .request_set_value (res)
  res is PixelOverResourceImageFrames:
   arr = res.get_array_images ()
   [input.current_frame] = _get_draw_resource (input, new_image)
   .request_set_value (arr)
 = True



 _get_draw_resource (input, new_image: Image) -> PixelOverResourceImage:
 res = draw_resources.get (input, None)
 is_instance_valid (res) and res.image == new_image:
  .update_image ()
  res
 = PixelOverResources.add_and_get_resource (PixelOverResourceImage.new (), {'data': new_image}, get_project_node ())
 [input] = res
 res

 _get_node_draw_offset (po_m: PixelOverNodeManager, pos: Vector2, with_mirror: = True):
 ! po_m.po_node:
  pos
 node = po_m.po_node
 draw_node = _get_node_to_draw (po_m)
 draw_node is CanvasItem:
  = draw_node.get_global_transform ().affine_inverse () * (pos)
 draw_node is Sprite2D:
  -= draw_node.offset.round ()
 ! with_mirror:
  pos.floor ()
 po_m is PixelOverImageManager and node is PixelOverNode2D:
  po_m.input_image_flip_h.get_value ():
   .x = node.get_local_rect ().size.x - pos.x
  po_m.input_image_flip_v.get_value ():
   .y = node.get_local_rect ().size.y - pos.y


 pos.floor ()

 _get_draw_areas (po_m: PixelOverNodeManager, pos: Vector2) -> Array [Rect2]:
 ! brush_texture:
  [Rect2 (), Rect2 (), Rect2 ()]
 = _get_node_draw_offset (po_m, pos, False)

 half_texture_size: = (brush_texture.get_size () / 2).floor ()
 draw_rect: = Rect2 (pos - half_texture_size, brush_texture.get_size ())

 draw_area: = Rect2 (Vector2.ZERO, Vector2.ZERO)
 node = po_m.po_node
 node is PixelOverVisual2D:
  = node.get_local_rect ()
 node is PixelOverShaderLayer and node.viewport:
  = Rect2 (Vector2.ZERO, node.viewport.size)


 clipped_draw_area: = draw_area.intersection (draw_rect)


 texture_offset: = clipped_draw_area.position - draw_rect.position
 clipped_texture_region: = Rect2 (texture_offset, clipped_draw_area.size)

 [draw_area, clipped_draw_area, clipped_texture_region]

 _update_cursor (hide: = False):
 Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT) or Input.is_mouse_button_pressed (MOUSE_BUTTON_RIGHT):
  = ! _is_selection_tool ()
 hide_cursor:
  = True
 (hide)
 
 ! hide and ! is_activated ():
  
 ! get_project_node ():
  
 po_m in po_managers_with_cursor:
  n = _get_node_to_draw (po_m)
  ! n:
   
  .queue_redraw ()
  _is_only_cursor_tool ():
   .update_transform ()
   
  ! hide and brush_texture:
   n.draw
   offset = - get_canvas_offset ()
   pos = get_cursor_pos ()
   region = Rect2 (Vector2.ZERO, brush_texture.get_size ())
   _is_drawing_tool ():
    modulate = settings.draw_main_color.get_value ()
    _is_shift_pressed () and ! points.is_empty ():
     last_pos = points.back ()
     p in Global.po_image.get_pixel_line (last_pos, pos):
      areas = _get_draw_areas (po_m, p)
      .draw_texture_rect_region (brush_texture, areas [1], areas [2], modulate)
    :
     areas = _get_draw_areas (po_m, pos)
     .draw_texture_rect_region (brush_texture, areas [1], areas [2], modulate)
   _is_bucket_tool ():
    areas = _get_draw_areas (po_m, pos)
    = _get_node_draw_offset (po_m, pos, False)
    areas [0].has_point (pos):
     .draw_rect (Rect2 (pos, Vector2.ONE), settings.draw_main_color.get_value ())
  .update_transform ()

 _update_tool_cursor (hide: = False):
 k in get_selected_tools ():
  .remove_brush ()
 ! is_activated () or ! is_manager_drawn_activated ():
  
 ! get_project_node ():
  
 hide or ! brush_texture:
  
 ! _is_drawing_tool () and ! _is_selection_tool ():
  
 _is_selection_tool () and ! tmp_selection_image:
  
 get_current_tool_button () == selection_button:
  ! Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT) and ! Input.is_mouse_button_pressed (MOUSE_BUTTON_RIGHT):
   
 po_m in get_project_node ().selected_po_node_managers:
  n = _get_node_to_draw (po_m)
  ! n:
   
  pos = get_cursor_pos ()
  = _get_node_draw_offset (po_m, pos, False)
  draw_image: Image = _get_draw_image (po_m)
  ! draw_image:
   
  ! tmp_brush_images.has (po_m):
   img: Image = Image.create_empty (draw_image.get_width (), draw_image.get_height (), False, Image.FORMAT_RGBA8)
   [po_m] = img
  :
   [po_m].fill (Color (0, 0, 0, 0))
  _is_drawing_tool ():
   _is_shift_pressed () and ! points.is_empty ():
    last_pos = input_pencil_position.get_value ()
    = _get_node_draw_offset (po_m, last_pos, False)
    .po_image.draw_brush_line (tmp_brush_images [po_m], brush_image, [last_pos, pos], POImage.BLEND)
   :
    .po_image.draw_brush_line (tmp_brush_images [po_m], brush_image, [pos], POImage.BLEND)
  _is_selection_tool ():
   tmp_selection_image and tmp_selection_image.get_width () > 0 and tmp_selection_image.get_height () > 0:
    [po_m].blend_rect (tmp_selection_image, Rect2 (Vector2.ZERO, tmp_selection_image.get_size ()), tmp_selection_pos)
  k in get_selected_tools ():
   .brush_outline_zoom = _is_drawing_tool ()
   .set_brush_image (n, tmp_brush_images [po_m], _is_selection_tool ())
   .queue_redraw ()

 _update_po_managers_selected ():
 ! is_activated ():
  po_m in po_managers_with_cursor:
   .input_object_zlayer.resync ()
  
 old_po_manager_drawn = po_manager_drawn
 get_project_node ().selected_po_node_managers.size () == 1:
  = get_project_node ().selected_po_node_managers [0]
 :
  = None
 old_po_manager_drawn == po_manager_drawn:
  ()
  .resync ()
  ()
  (settings.draw_force_visibility)
  
 .request_set_value (None)
 = {}
 = {}
 po_m in po_managers_with_cursor:
  input = _get_draw_res_input (po_m)
  input:
   .disconnect ('request_to_set_value', Callable (self, '_draw_input_value_changed'))
  .disconnect ('transform_changed', Callable (self, '_po_m_transform_changed'))
  .input_object_zlayer.value_changed.disconnect (_settings_input_value_changed)
  .input_object_zlayer.resync ()
  po_m in get_project_node ().selected_po_node_managers:
   .erase (po_m)
 (True)
 = get_project_node ().selected_po_node_managers.duplicate ()
 po_m in po_managers_with_cursor:
  input = _get_draw_res_input (po_m)
  input:
   .connect ('request_to_set_value', Callable (self, '_draw_input_value_changed').bind (po_m))
  .connect ('transform_changed', Callable (self, '_po_m_transform_changed'))
  .input_object_zlayer.value_changed.connect (_settings_input_value_changed.bind (settings.draw_force_visibility).unbind (1))
  (settings.draw_force_visibility)
  ()
  ()

 _init_transform_tool_crop ():
 po_m in get_project_node ().selected_po_node_managers:
  k in get_selected_tools ():
   .get_node ('transform_tool_crop').main_node = get_project_node ()
   .get_node ('transform_tool_crop').vp_node_container = get_project_node ().img_cont
   .get_node ('transform_tool_crop').linked_po_node = po_m
   .get_node ('transform_tool_crop').input_offset = input_crop_offset
   .get_node ('transform_tool_crop').input_size = input_crop_size
   .get_node ('transform_tool_crop').visible = is_any_current_tool (crop_button)
   .get_node ('transform_tool_crop').display (True, False)
   .get_node ('transform_tool_crop').prepare_redraw ()

 _init_crop_inputs (use_mask: = True):
 po_m in po_managers_with_cursor:
  draw_image: Image = _get_draw_image (po_m, True)
  ! draw_image:
   .set_max_value (Vector2.ZERO)
   .request_set_value (Vector2.ZERO)
  pos: = Vector2.ZERO
  size: = draw_image.get_size ()
  use_mask and input_selection_mask.get_value () and input_selection_mask.get_value ().get_image ():
   mask_rect: Rect2 = input_selection_mask.get_value ().get_image ().get_used_rect ()
   = mask_rect.position
   = mask_rect.size
  .request_set_value (pos)
  .request_set_value (size)
  .set_max_value (input_crop_size.get_value ())


 _po_m_transform_changed ():
 k in get_selected_tools ():
  .queue_redraw ()
  .get_node ('transform_tool_crop').prepare_redraw ()
 _draw_input_value_changed (_i, _v, po_m):
 ! resync_draw_image:
  
 ! update_selected_image:
  
 input_selection_mask.get_image ():
  img = _get_draw_image (po_m, True)
  img.get_size () != input_selection_mask.get_image ().get_size ():
   new_mask: Image = input_selection_mask.get_image ().duplicate ()
   .resize (img.get_width (), img.get_height (), Image.INTERPOLATE_NEAREST)
   ()
   .request_set_value (new_mask)

 _draw_subtool_group_pressed (button):
 button and button != current_tool_button:
  current_tool_button:
   = current_tool_button
  :
   = button
  = button
  .draw_secondary_tool.items [0].icon = current_tool_button.icon
  .draw_secondary_tool.metadata_updated.emit ()
  ()

 _update_current_tool ():
 ()
 ()
 ()
 ! _is_selection_tool (False) or ! (last_tool_button in selection_buttons):
  ()
 po_selected_image:
  .input_object_visible.set_value (input_selection_mask.get_value () != None)
 ()
 k in get_selected_tools ():
  .get_node ('transform_tool_crop').visible = is_any_current_tool (crop_button)
  .get_node ('transform_tool_crop').prepare_redraw ()

 refresh ():
 ()

 _update_current_brush ():
 get_current_tool_button (False):
  :
   = brush_pencil_image
   = brush_pencil_texture
  :
   = brush_eraser_image
   = brush_eraser_texture
 get_current_tool_button (True):
  :
   = brush_pencil_image
  :
   = brush_eraser_image

 _set_tool_inputs ():
 ! project_node:
  
 ! settings:
  
 panel = project_node.draw_subtool_panel
 ! panel:
  
 c in panel.get_children ():
  cc in c.get_children ():
   cc is EditorInput:
    .queue_free ()
   :
    .remove_child (cc)
  .queue_free ()
 cont = HBoxContainer.new ()
 .add_child (cont)
 tool_inputs: Array = tools_inputs.get (current_tool_button, [])
 i in tool_inputs:
  ! is_instance_valid (i):
   
  i is Control:
   .add_child (i)
   
  ! i is InputData:
   
  input_hud_packed = i.get_packed_hud_input ()
  input_hud_packed:
   input_hud = input_hud_packed.instantiate ()
   ! input_hud:
    
   .input_data = i
   .focusable = False
   .show_label = True
   .show_reset = False


   .add_child (input_hud)

 _init ():
 ()
 

 _ready ():
 ._ready ()
 ! project_node:
  
 = project_node.po_project_settings_manager
 ! settings:
  
 .scroll_container.center_container.gui_input.connect (handle_gui_input)
 .scroll_container.center_container.mouse_entered.connect (_mouse_entered)
 .scroll_container.center_container.mouse_exited.connect (_mouse_exited)
 .updated_po_nodes_selected.connect (_update_po_managers_selected)
 ()
 (pencil_button)
 ()

 .get_node ('%draw_key_button').pressed.connect (_draw_key_button_pressed)
 .draw_subtool_group.pressed.connect (_draw_subtool_group_pressed)
 .changed.connect (_init_tools)

 input in settings.inputs:
  'draw' in input.id:
   .value_changed.connect (_settings_input_value_changed.bind (input).unbind (1))
 (None)

 .get_node ('%swap_color').pressed.connect (_swap_color_pressed)



 _swap_color_pressed ():
 ! settings:
  
 main_color = settings.draw_main_color.get_value ()
 secondary_color = settings.draw_secondary_color.get_value ()
 .draw_main_color.request_set_value (secondary_color)
 .draw_secondary_color.request_set_value (main_color)

 init_inputs ():
 .init_inputs ()
 = False

 _settings_input_value_changed (input: InputData):
 ! is_activated ():
  
 input and input.is_editing:
  
 ! settings:
  
 input == settings.draw_force_visibility:
  po_m in po_managers_with_cursor:
   po_m.po_node:
    .po_node.z_index = RenderingServer.CANVAS_ITEM_Z_MAX if settings.draw_force_visibility.get_value () else po_m.input_object_zlayer.get_value ()
    .update_transform ()

 input == settings.draw_secondary_tool:
  ()
 input == settings.draw_selection_rotation_mode:
  po_selected_image:
   .input_pixel_scale.request_set_value (settings.draw_selection_rotation_mode)
 main_color = settings.draw_main_color.get_value ()
 .a = 1.0
 secondary_color = settings.draw_secondary_color.get_value ()
 .a = 1.0
 sec
 ! input or input in tools_inputs.get (pencil_button, []):
  = await _get_brush (settings.draw_pencil_shape.get_value (), Vector2.ONE * settings.draw_pencil_size.get_value ())
  brush_pencil_image:
   = ImageTexture.create_from_image (brush_pencil_image)
 ! input or input in tools_inputs.get (eraser_button, []):
  = await _get_brush (settings.draw_eraser_shape.get_value (), Vector2.ONE * settings.draw_eraser_size.get_value ())
  brush_eraser_image:
   = ImageTexture.create_from_image (brush_eraser_image)
 ()

 _get_brush (type: int, size: Vector2, color: Color = Color.WHITE):
 size.x == 0 or size.y == 0:
  None
 image: Image
 (size.x == 1 and size.y == 1) or type == 0:
  = Image.create_empty (size.x, size.y, False, Image.FORMAT_RGBA8)
  .fill (color)
 type == 1:
  gpu_drawer = Global.po_image.generate_gpu_drawer (size)
  .canvas_item_add_set_transform (gpu_drawer.canvas_item_rid, Transform2D (0, Vector2 (1, size.y / size.x), 0, Vector2.ZERO))
  .canvas_item_add_circle (gpu_drawer.canvas_item_rid, Vector2.ONE * size.x / 2, size.x / 2, color)
  = await Global.po_image.get_gpu_drawer_result (gpu_drawer)
  .delete ()
 image

 _mouse_entered ():
 = False
 ()

 _mouse_exited ():
 = ! _is_selection_tool ()
 ()

 _init_tools ():
 ! project_node:
  
 ! settings:
  
 = project_node.draw_subtool_group
 ! buttons_group.is_connected ('pressed', Callable (project_node, '_update_cursor')):
  .connect ('pressed', Callable (project_node, '_update_cursor'))

 = _init_button ('%pencil_button', Settings.keybinding_draw_pencil, Settings.keybinding_draw_pencil_hold)
 [pencil_button] = [settings.draw_pencil_shape, settings.draw_pencil_size, settings.draw_pencil_pixel_perfect]

 = _init_button ('%eraser_button', Settings.keybinding_draw_eraser, Settings.keybinding_draw_eraser_hold)
 [eraser_button] = [settings.draw_eraser_shape, settings.draw_eraser_size, settings.draw_eraser_opacity, settings.draw_eraser_pixel_perfect]

 = _init_button ('%bucket_button', Settings.keybinding_draw_bucket, Settings.keybinding_draw_bucket_hold)
 [bucket_button] = [settings.draw_bucket_tolerancy]

 .icon = preload ('res://asset/icons/option_pa.png')
 selection_popup: PopupMenu = selection_menu.get_popup ()
 .clear ()
 .add_item ('Select All', SelectionMenu.ALL)
 .set_item_shortcut (selection_popup.get_item_count () - 1, Settings.keybinding_draw_select_all.get_value ())
 .add_item ('Select used area', SelectionMenu.USED)
 .set_item_shortcut (selection_popup.get_item_count () - 1, Settings.keybinding_draw_select_used.get_value ())
 .add_item ('Deselect', SelectionMenu.DESELECT)
 .set_item_shortcut (selection_popup.get_item_count () - 1, Settings.keybinding_draw_deselect.get_value ())
 .add_item ('Inverse', SelectionMenu.INVERSE)
 .set_item_shortcut (selection_popup.get_item_count () - 1, Settings.keybinding_draw_inverse.get_value ())
 .add_separator ()
 .add_item ('Modify', SelectionMenu.MODIFY)
 .add_separator ()
 sub_selection_popup: = selection_popup.get_node_or_null ('sub_selection_popup')
 sub_selection_popup == None:
  = PopupMenu.new ()
  .name = 'sub_selection_popup'
  .add_child (sub_selection_popup)
 .clear ()
 .add_separator ('Rotation')
 .add_icon_item (Global.reset_icon, '180°', SelectionMenu.ROTATE_180)
 .add_icon_item (Global.redo_icon, '90°', SelectionMenu.ROTATE_90_RIGHT)
 .add_icon_item (Global.undo_icon, '90°', SelectionMenu.ROTATE_90_LEFT)
 .add_separator ('Flip')
 .add_icon_item (Global.flip_h_icon, 'Horizontally', SelectionMenu.FLIP_H)
 .add_icon_item (Global.flip_v_icon, 'Vertically', SelectionMenu.FLIP_V)
 ! sub_selection_popup.id_pressed.is_connected (_selection_menu_id_pressed):
  .id_pressed.connect (_selection_menu_id_pressed)
 .add_submenu_node_item ('Transform', sub_selection_popup)
 ! selection_popup.id_pressed.is_connected (_selection_menu_id_pressed):
  .id_pressed.connect (_selection_menu_id_pressed)
  .about_to_popup.connect (_selection_menu_about_to_show)

 = _init_button ('%magic_wand_button', Settings.keybinding_draw_magic_wand, Settings.keybinding_draw_magic_wand_hold)
 [magic_wand_button] = [settings.draw_selection_mode, settings.draw_magic_wand_tolerancy, settings.draw_selection_rotation_mode, selection_menu]

 = _init_button ('%lasso_button', Settings.keybinding_draw_lasso, Settings.keybinding_draw_lasso_hold)
 [lasso_button] = [settings.draw_selection_mode, settings.draw_selection_rotation_mode, selection_menu]

 = _init_button ('%selection_button', Settings.keybinding_draw_selection, Settings.keybinding_draw_selection_hold)
 [selection_button] = [settings.draw_selection_mode, settings.draw_selection_shape, settings.draw_selection_rotation_mode, selection_menu]

 = _init_button ('%color_picker_button', Settings.keybinding_draw_color_picker, Settings.keybinding_draw_color_picker_hold)
 [color_picker_button] = [settings.draw_color_picker_pick, settings.draw_color_picker_on]

 = _init_button ('%crop_button', Settings.keybinding_draw_crop, Settings.keybinding_draw_crop_hold)
 button_apply = Button.new ()
 .custom_minimum_size.x = 48
 .text = 'Apply'
 .connect ('pressed', Callable (self, '_crop_button_pressed'))

 crop_menu = MenuButton.new ()
 .icon = preload ('res://asset/icons/option_pa.png')
 crop_popup: PopupMenu = crop_menu.get_popup ()
 .clear ()
 .add_item ('Reset crop', CropMenu.RESET)
 .set_item_shortcut (crop_popup.get_item_count () - 1, Settings.keybinding_draw_crop_reset.get_value ())
 .add_separator ()
 .add_item ('Auto crop', CropMenu.AUTO_CROP)
 .set_item_shortcut (crop_popup.get_item_count () - 1, Settings.keybinding_draw_crop_auto.get_value ())
 ! crop_popup.is_connected ('id_pressed', Callable (self, '_crop_menu_id_pressed')):
  .connect ('id_pressed', Callable (self, '_crop_menu_id_pressed'))

 sep = Control.new ()
 .custom_minimum_size.x = 16

 [crop_button] = [input_crop_offset, input_crop_size, sep, button_apply, crop_menu]

 = [selection_button, lasso_button, magic_wand_button]

 _init_button (node_path: String, input_shortcut: InputKeybindingData, input_shortcut_hold: InputKeybindingData = None) -> Button:
 ! project_node:
  None
 button = project_node.get_node_or_null (node_path)
 ! button:
  None
 hold: String = ''
 input_shortcut_hold and input_shortcut_hold.is_valid ():
  = '\n' + tr ('key_to_hold_tool') % input_shortcut_hold.get_as_text ()
  .set_meta ('input_shortcut_hold', input_shortcut_hold)
 tooltip = tr (input_shortcut.tooltip)
 tooltip == input_shortcut.tooltip:
  = ''
 .set_tooltip_text (input_shortcut.get_pretty_name () + '\n' + tooltip + hold)
 .set_shortcut (input_shortcut.get_value ())
 button

 _selection_menu_about_to_show ():
 selection_popup: PopupMenu = selection_menu.get_popup ()
 idx in selection_popup.get_item_count ():
  id = selection_popup.get_item_id (idx)
  id:
   .DESELECT, SelectionMenu.INVERSE, SelectionMenu.MODIFY:
    .set_item_disabled (idx, ! input_selection_mask.get_value ())

 _selection_menu_id_pressed (id: int):
 id:
  .ALL:
   po_m in po_managers_with_cursor:
    draw_image: Image = _get_draw_image (po_m, True)
    ! draw_image:
     
    selected_mask: = Image.create_empty (draw_image.get_width (), draw_image.get_height (), False, Image.FORMAT_RGBA8)
    .fill (Color.WHITE)
    ()
    .request_set_value (selected_mask)
  .DESELECT:
   .request_set_value (None)
  .USED:
   po_m in po_managers_with_cursor:
    draw_image: Image = _get_draw_image (po_m, True)
    ! draw_image:
     
    selected_mask: = Image.create_empty (draw_image.get_width (), draw_image.get_height (), False, Image.FORMAT_RGBA8)
    rect = draw_image.get_used_rect ()
    .fill_rect (rect, Color.WHITE)
    ()
    .request_set_value (selected_mask)
  .INVERSE:
   input_selection_mask.get_value () and input_selection_mask.get_value ().get_image ():
    mask: Image = input_selection_mask.get_value ().get_image ().duplicate ()
    x in mask.get_width ():
     y in mask.get_height ():
      mask.get_pixel (x, y).a == 0.0:
       .set_pixel (x, y, Color.WHITE)
      :
       .set_pixel (x, y, Color (0, 0, 0, 0))
    ()
    .request_set_value (mask)
  .MODIFY:
   dialog = load ('res://scene/editor/dialog/modify_draw_selection_dialog.tscn').instantiate ()
   .add_dialog (dialog)
   dialog.main_button:
    .main_button.connect ('pressed', Callable (self, '_apply_modify_draw_selection').bind (dialog.input_modify))
  .FLIP_H:
   po_selected_image.input_image.get_value ():
    mask: Image = po_selected_image.input_image.get_value ().get_image ().duplicate ()
    .flip_x ()
    .input_image.request_set_value (mask)
    ()
  .FLIP_V:
   po_selected_image.input_image.get_value ():
    mask: Image = po_selected_image.input_image.get_value ().get_image ().duplicate ()
    .flip_v ()
    .input_image.request_set_value (mask)
    ()
  .ROTATE_180:
   .input_object_rotation.request_set_value (po_selected_image.input_object_rotation.get_value () + 180)
  .ROTATE_90_RIGHT:
   .input_object_rotation.request_set_value (po_selected_image.input_object_rotation.get_value () + 90)
  .ROTATE_90_LEFT:
   .input_object_rotation.request_set_value (po_selected_image.input_object_rotation.get_value () - 90)

 _apply_modify_draw_selection (input_modify):
 ! input_modify:
  
 value = input_modify.get_value ()
 value == 0:
  
 ! input_selection_mask.get_value () or ! input_selection_mask.get_value ().get_image ():
  
 mask: Image = input_selection_mask.get_value ().get_image ().duplicate ()
 mat = ShaderMaterial.new ()
 .gdshader = preload ('res://shader/lines.gdshader')
 .set_shader_parameter ('inline_blend', False)
 .set_shader_parameter ('inline_color', Color (0, 0, 0, 0))
 .set_shader_parameter ('inline_screen_border', True)
 .set_shader_parameter ('outline_screen_border', True)
 .set_shader_parameter ('outline_color', Color.WHITE)
 .set_shader_parameter ('enable_inline', value < 0)
 .set_shader_parameter ('inline_width', 1)
 .set_shader_parameter ('enable_outline', value > 0)
 .set_shader_parameter ('outline_width', 1)

 i in abs (value):
  = await Global.po_image.generate_image_with_shader (mask, mat)

 ()
 .request_set_value (mask)

 _crop_menu_id_pressed (id: int):
 id:
  .RESET:
   (False)
  .AUTO_CROP:
   po_m in po_managers_with_cursor:
    draw_image: Image = _get_draw_image (po_m, True)
    ! draw_image:
     
    rect = draw_image.get_used_rect ()
    .request_set_value (rect.position)
    .request_set_value (rect.size)

 _crop_button_pressed ():
 = {}
 = {}
 po_m in get_project_node ().selected_po_node_managers:
  input = _get_draw_res_input (po_m)
  ! input:
   
  draw_image: Image = _get_draw_image (po_m, True)
  ! draw_image:
   
  = draw_image.get_region (Rect2 (input_crop_offset.get_value (), input_crop_size.get_value ()))
  po_m.is_in_group ('pixel_over_layer_manager'):
   canvas_max_size = get_project_node ().get_canvas_max_size ()
   new_img: = Image.create_empty (canvas_max_size.x, canvas_max_size.y, draw_image.has_mipmaps (), draw_image.get_format ())
   .blit_rect (draw_image, Rect2 (Vector2.ZERO, draw_image.get_size ()), input_crop_offset.get_value ())
   (input, new_img)
   
  pivot: Vector2
  po_m.is_in_group ('pixel_over_visual2d_manager'):

   = po_m.input_object_pivot.get_value () / po_m.get_global_scale ()
  (input, draw_image)
  po_m.is_in_group ('pixel_over_visual2d_manager'):
   -= input_crop_offset.get_value ()
   .input_object_pivot.request_set_value (pivot * po_m.get_global_scale ())
  ()

 _apply_click (is_right_click: = Input.is_mouse_button_pressed (MOUSE_BUTTON_RIGHT)):
 ! _is_bucket_tool () and ! _is_selection_tool () and ! _is_color_picker_tool ():
  
 pos = get_cursor_pos ()
 po_m in get_project_node ().selected_po_node_managers:
  n = _get_node_to_draw (po_m)
  = _get_node_draw_offset (po_m, pos)
  input = _get_draw_res_input (po_m)
  ! input:
   
  draw_image: Image = _get_draw_image (po_m, True)
  ! draw_image:
   
  get_current_tool_button ():
   :
    color = settings.draw_main_color.get_value ()
    is_right_click:
     = settings.draw_secondary_color.get_value ()
    mode: = POImage.BLEND
    color.a == 0.0:
     .a = 1.0
     = POImage.ERASE
    tmp_image = Global.po_image.bucket_fill (draw_image, pos, color, settings.draw_bucket_tolerancy.get_value () / 255.0)
    .po_image.merge (draw_image, tmp_image, Vector2.ZERO, mode, input_selection_mask.get_image ())
    (input, draw_image)
   :
    img: Image = draw_image
    ! img.is_empty ():
     color_input = settings.draw_secondary_color if is_right_click else settings.draw_main_color
     old_c: Color = color_input.get_value ()
     c: Color = old_c
     settings.draw_color_picker_on.get_value () == 0:
      canvas = get_project_node ().main_canvas
      canvas:
       global_img: Image = canvas.get_viewport_data ()
       = get_project_node ().get_canvas_pos ().floor ()
       Global.po_image.has_pixelv (global_img, pos):
        = global_img.get_pixelv (pos)
       :
        = Color (0, 0, 0, 0)
     :
      Global.po_image.has_pixelv (img, pos):
       = img.get_pixelv (pos)
      :
       = Color (0, 0, 0, 0)
     settings.draw_color_picker_pick.get_value ():
      :
       .a = old_c.a
      :
       .r = old_c.r
       .g = old_c.g
       .b = old_c.b
     .request_set_value (c)
   :
    = Global.po_image.bucket_fill (draw_image, pos, Color.WHITE, settings.draw_magic_wand_tolerancy.get_value () / 255.0)
    = Vector2.ZERO
   , lasso_button:
    = None
    = Vector2.ZERO
    = []

 _apply_unclick (is_right_click: = False):
 ! _is_selection_tool (is_right_click):
  = None
  
 pos = get_cursor_pos ()
 po_m in get_project_node ().selected_po_node_managers:
  n = _get_node_to_draw (po_m)
  = _get_node_draw_offset (po_m, pos)
  input = _get_draw_res_input (po_m)
  ! input:
   
  draw_image: Image = _get_draw_image (po_m)
  ! draw_image:
   
  get_current_tool_button (is_right_click):

   , lasso_button, magic_wand_button:
    tmp_selection_image and tmp_selection_image.get_width () > 0 and tmp_selection_image.get_height () > 0:

     get_current_tool_button (is_right_click) == lasso_button:
      .po_image.fill_polygon (tmp_selection_image, lasso_points, Color.WHITE)
     selected_mask = input_selection_mask.get_image ()
     mode = settings.draw_selection_mode.get_value ()
     merge_mode = Global.po_image.BLEND
     old_selected_mask = None
     Settings.keybinding_draw_selection_add.is_shortcut_pressed ():
      = 1
     Settings.keybinding_draw_selection_substract.is_shortcut_pressed ():
      = 2
     Settings.keybinding_draw_selection_intersect.is_shortcut_pressed ():
      = 3
     is_right_click and get_current_tool_button (False) == get_current_tool_button (True):
      = 2
     mode:
      :
       = Global.po_image.ERASE
      :
       = selected_mask
     selected_mask == None or (mode == 0 or mode == 3):
      = Image.create_empty (draw_image.get_width (), draw_image.get_height (), False, Image.FORMAT_RGBA8)
     :
      = selected_mask.duplicate ()
     .po_image.merge (selected_mask, tmp_selection_image, tmp_selection_pos, merge_mode, old_selected_mask, Color.WHITE, old_selected_mask)
     ()
     .request_set_value (selected_mask)
    = None
    = []


 _apply_drag ():
 get_current_tool_button () != selection_button:
  

 pos = get_cursor_pos ()
 po_m in get_project_node ().selected_po_node_managers:
  n = _get_node_to_draw (po_m)
  local_pos = _get_node_draw_offset (po_m, pos)
  local_starting_pos = _get_node_draw_offset (po_m, starting_pos)
  input = _get_draw_res_input (po_m)
  ! input:
   
  draw_image: Image = _get_draw_image (po_m)
  ! draw_image:
   
  local_rect = Rect2 (local_starting_pos, (local_pos - local_starting_pos).abs ())
  local_pos.x < local_starting_pos.x:
   .position.x = local_pos.x
  local_pos.y < local_starting_pos.y:
   .position.y = local_pos.y
  get_current_tool_button ():
   :
    local_rect.size.x > 0 and local_rect.size.y > 0:
     = await _get_brush (settings.draw_selection_shape.get_value (), local_rect.size, Color.WHITE)
     = local_rect.position
    :
     = None

 last_already_draw: = False
 points: = []
 backup_images: = {}
 _apply_draw (reset: = False, is_right_click: = False):
 ! _is_drawing_tool (is_right_click) and ! _is_lasso_tool (is_right_click):
  
 pos = get_cursor_pos ()
 last_pos = input_pencil_position.get_value () if ! points.is_empty () else pos
 ! Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT) and ! Input.is_mouse_button_pressed (MOUSE_BUTTON_RIGHT):
  ([])
 pos == last_pos and ! reset:
  
 reset:
  = {}
  = {}
  = None
  = True
  ! _is_shift_pressed ():
   = pos
  = [last_pos]
 .push_back (pos)
 points.size () > 4:
  .pop_front ()

 pixel_perfect = _is_pixel_perfect (is_right_click)
 res_size = 3
 last_resolution = PixelOverGeometry.get_spline_resolution (points, points.size () - 1, res_size)
 ! last_already_draw:

  pixel_perfect and ! reset:
   Global.po_image.is_point_neighbors (points, points.size () - 3):
    po_m in get_project_node ().selected_po_node_managers:
     backup_images.get (po_m, None) != None:
      [po_m] = backup_images [po_m].duplicate ()
     :
      [po_m] = None
   :
    po_m in get_project_node ().selected_po_node_managers:
     tmp_images.get (po_m, None) != None:
      [po_m] = tmp_images [po_m].duplicate ()
     :
      [po_m] = None
  (PixelOverGeometry.generate_spline_points (points, res_size), is_right_click, reset)

 reset or last_resolution <= 2 or _is_lasso_tool (is_right_click):
  pixel_perfect and ! reset:
   Global.po_image.is_point_neighbors (points, points.size () - 2):
    po_m in get_project_node ().selected_po_node_managers:
     backup_images.get (po_m, None) != None:
      [po_m] = backup_images [po_m].duplicate ()
     :
      [po_m] = None
   :
    po_m in get_project_node ().selected_po_node_managers:
     tmp_images.get (po_m, None) != None:
      [po_m] = tmp_images [po_m].duplicate ()
     :
      [po_m] = None
  ([last_pos, pos], is_right_click, reset)
  = True
 :
  = False
 .request_set_value (pos)

 _draw_lines (ppoints: Array, is_right_click: = False, reset: = False):
 brush: Image = brush_image
 is_right_click:
  = brush_image_secondary
 ! brush:
  
 mode = POImage.BLEND
 get_current_tool_button (is_right_click):
  :
   = POImage.ERASE
 ! get_project_node ():
  
 po_m in get_project_node ().selected_po_node_managers:

  input = _get_draw_res_input (po_m)
  ! input:
   
  draw_image: Image = _get_draw_image (po_m, reset)
  ! draw_image:
   
  i in ppoints.size ():
   [i] = _get_node_draw_offset (po_m, ppoints [i])
   _is_lasso_tool (is_right_click):
    [i].x = clamp (ppoints [i].x, 0, draw_image.get_width ())
    [i].y = clamp (ppoints [i].y, 0, draw_image.get_height ())
    .push_back (ppoints [i])

  _is_drawing_tool (is_right_click):
   color = settings.draw_main_color.get_value () if ! is_right_click else settings.draw_secondary_color.get_value ()
   pixel_perfect = _is_pixel_perfect (is_right_click)
   get_current_tool_button (is_right_click) == eraser_button:
    = Color.WHITE
    .a = settings.draw_eraser_opacity.get_value () / 100.0
   (reset or backup_images.get (po_m, None) == None) and pixel_perfect:
    [po_m] = draw_image.duplicate ()
   original_image: Image = None
   color.a != 1:
    = original_images.get (po_m, None)
   .po_image.draw_brush_pixel_perfect_line (draw_image, brush, ppoints, mode, input_selection_mask.get_image (), color, original_image, pixel_perfect, reset)
   pixel_perfect:
    .pop_back ()
    .po_image.draw_brush_pixel_perfect_line (backup_images.get (po_m, None), brush, ppoints, mode, input_selection_mask.get_image (), color, original_image, pixel_perfect, reset)
   .is_editing = Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT) or Input.is_mouse_button_pressed (MOUSE_BUTTON_RIGHT)
   (input, draw_image)
  _is_lasso_tool (is_right_click):
   (draw_image)
   .po_image.draw_line (tmp_selection_image, ppoints, Color.WHITE)


 _create_tmp_selection_image (draw_image):
 ! tmp_selection_image:
  = Image.create_empty (draw_image.get_width (), draw_image.get_height (), False, Image.FORMAT_RGBA8)

 _is_shift_pressed ():
 Input.is_key_pressed (KEY_SHIFT)


 _copy_selection (clip_type: int):
 ! po_selected_image:
  
 ! po_selected_image.input_object_visible.get_value ():
  
 res: = []
 po_clipboard = PixelOverClipBoard.new ()
 .set_po_manager (clip_type, None, po_selected_image)
 is_instance_valid (po_selected_image.transform_tooltip):
  .set_meta ('mask', po_selected_image.transform_tooltip.mask_image)
 po_m in get_project_node ().selected_po_node_managers:
  data = po_m.get_inputs_dictionary_data ()
  id in data:
   input = po_m.get_input (id)
   input and input.collapse == 'ReSampling':
    .data [id] = data [id]
 .push_back (po_clipboard)
 .clipboard_set ('')
 .po_node_managers_copied = res
 clip_type == PixelOverClipBoard.TYPE.cut:
  ()

 _delete_selection ():
 _is_selection_tool (False) and po_selected_image:
  .input_object_visible.set_value (False)
  _input_trasnform_selection_request_set_value ()
  .request_set_value (None)
  
 po_m in get_project_node ().selected_po_node_managers:
  input = _get_draw_res_input (po_m)
  ! input:
   
  draw_image: Image = _get_draw_image (po_m, True)
  ! draw_image:
   
  input_selection_mask.get_image ():
   .po_image.merge (draw_image, input_selection_mask.get_image (), Vector2.ZERO, POImage.ERASE)
  :
   .fill (Color (0, 0, 0, 0))
  (input, draw_image)

 _paste ():
 po_selected_image:
  .input_object_visible.set_value (False)
 ! _is_selection_tool (False):
  .button_pressed = True
  .request_set_value (None)
 ! is_activated ():
  
 po_m in get_project_node ().selected_po_node_managers:

  draw_image: Image = _get_draw_image (po_m, True)
  ! draw_image:
   
  selected_image: Image
  selected_mask: Image


  DisplayServer.clipboard_has_image ():
   = Image.create_empty (draw_image.get_width (), draw_image.get_height (), False, draw_image.get_format ())
   = Image.create_empty (draw_image.get_width (), draw_image.get_height (), False, draw_image.get_format ())

   clipboard = DisplayServer.clipboard_get_image ()
   clipboard.get_format () != draw_image.get_format ():
    .convert (draw_image.get_format ())
   .po_image.merge (selected_image, clipboard, Vector2.ZERO, POImage.BLIT)
   .po_image.merge (selected_mask, clipboard, Vector2.ZERO, POImage.BLIT)
   (po_m, selected_mask.get_used_rect (), selected_image, selected_mask, False)
   po_selected_image:
    .input_object_position.request_set_value (Vector2.ZERO)
   ()
  :
   Global.po_node_managers_copied.size () >= 1:
    po_clipboard: PixelOverClipBoard = Global.po_node_managers_copied [0]
    input = _get_draw_res_input (po_clipboard.po_manager)
    ! input:
     
    res_img = po_clipboard.data.get (input.id, {}).get ('value', None)
    res_img is PixelOverResourceImage:
     = res_img.get_image ()
     clip_gt = PixelOverNode2DManager.get_global_transfrom_from_dictionary (po_clipboard.data)
     gt = Transform2D ()
     draw_node = _get_node_to_draw (po_m)
     draw_node:
      = draw_node.global_transform
     = po_clipboard.get_meta ('mask', Image.new ())
     selected_mask.is_empty ():
      = Image.create_empty (selected_image.get_width (), selected_image.get_height (), False, selected_image.get_format ())
      .fill (Color.WHITE)
     (po_m, selected_mask.get_used_rect (), selected_image, selected_mask, False)
     po_selected_image:
      t = gt.affine_inverse () * clip_gt
      .set_transform (t)
     ()






















 _update_selected_image ():
 ! update_selected_image:
  
 po_selected_image:
  .input_object_visible.set_value (False)
 ! is_activated ():
  
 ! input_selection_mask.get_value () or ! input_selection_mask.get_value ().get_image () or ! _is_selection_tool ():
  
 po_m in get_project_node ().selected_po_node_managers:
  selected_mask = input_selection_mask.get_value ().get_image ()
  rect: Rect2 = selected_mask.get_used_rect ()
  rect.size == Vector2.ZERO:
   .request_set_value (None)
   
  draw_image: Image = _get_draw_image (po_m, True)
  ! draw_image:
   
  selected_image: = Image.create_empty (draw_image.get_width (), draw_image.get_height (), False, draw_image.get_format ())
  .po_image.merge (selected_image, draw_image, Vector2.ZERO, POImage.BLIT, selected_mask)

  (po_m, rect, selected_image, selected_mask)


 _ini_po_selected_image (po_m, rect, selected_image, selected_mask, bg_without_selection: = True):
 Vector2 (rect.size) == Vector2.ZERO:
  .request_set_value (None)
  
 ! _is_selection_tool (False):
  
 draw_image: Image = _get_draw_image (po_m, True)
 ! draw_image:
  

 selected_image_cropped = selected_image.get_region (rect)
 selected_mask_cropped = selected_mask.get_region (rect)

 background_image = draw_image.duplicate ()
 bg_without_selection:
  .po_image.merge (background_image, selected_mask, Vector2.ZERO, POImage.ERASE)
 .request_set_value (background_image)

 = False

 ! po_selected_image:
  = load ('res://scene/custom_nodes/pixel_over_sprite_manager.gd').new ()
  .auto_add_po_node = False
  .add_child (po_selected_image)
  .input_object_visible.set_value (False)
  .input_object_name.set_value ('Selection')
  input in po_selected_image.inputs:
   input.can_undo_redo and 'transform' in input.collapse.to_lower () or input.id == 'pixel_scale':
    .request_to_set_value.connect (_input_trasnform_selection_request_set_value.unbind (2), CONNECT_DEFERRED)
   input.can_undo_redo:
    .request_to_set_value.connect (get_project_node ()._input_request_set_value)
 :
  po_selected_image.get_parent () != po_m:
   .get_parent ().remove_child (po_selected_image)
   .add_child (po_selected_image)
  is_instance_valid (po_selected_image.transform_tooltip):
   .transform_tooltip.queue_free ()
   .transform_tooltip = None
  is_instance_valid (po_node_selected_image):
   .queue_free ()
   = None
 .create_transform_tool (get_project_node (), False)
 .transform_tooltip.drawing_selection = True
 = po_selected_image.create_po_node ()

 .request_set_value (selected_mask_cropped)

 .input_object_visible.set_value (True)


 .input_pixel_scale.request_set_value (settings.draw_selection_rotation_mode)
 .input_filter.request_set_value (False)
 .input_mipmaps.request_set_value (False)
 .input_sharp_bilinear.request_set_value (False)

 .input_image.request_set_value (selected_image_cropped)

 k in get_selected_tools ():
  .selection_tool.add_child (po_selected_image.transform_tooltip)
  .transform_tooltip.prepare_redraw ()
  .select ()
  offset = Vector2.ZERO
  draw_node = _get_node_to_draw (po_m)
  draw_node is Sprite2D:
   = - draw_node.offset
  .get_node ('%offset').transform = Transform2D (0, offset)
  .get_node ('%mask_offset').transform = k.get_node ('%offset').transform
  .get_node ('%offset').transform *= po_m.get_global_transform_2d ().affine_inverse ()
  .get_node ('%sub_offset').transform = po_m.get_global_transform_2d ()
  .get_node ('%sub_offset').add_child (po_node_selected_image)
  .set_transform (Transform2D.IDENTITY)
  .set_position_from_edge (0, (Vector2 (rect.position) - offset))
 .loading = False
 = True

 _input_trasnform_selection_request_set_value ():
 ! resync_selected_image:
  
 ! is_activated ():
  
 ! _is_selection_tool (False):
  
 ! po_selected_image:
  
 po_m in get_project_node ().selected_po_node_managers:
  k in get_selected_tools ():
   is_instance_valid (k.get_node_or_null ('%mask_sprite')):
    .get_node ('%mask_sprite').offset = - po_selected_image.po_node.offset
    .get_node ('%mask_sprite').transform = po_selected_image.po_node.transform
   input = _get_draw_res_input (po_m)
   ! input:
    
   k.update_selected_image ()
   ! resync_selected_image:
    
   = False
   (False)
   .request_set_value (k.get_mask_image ())
   (input, k.get_selected_image ())
   = True