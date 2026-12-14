class_name ShaderPanel extends EditorPanel








 selected_shader: PixelOverShaderManager

 _requested_manager = None

 _update_panel ():
 main == None:
  
 _requested_manager:
  po_manager = _requested_manager
  = None
  old_managers: Array = main.selected_managers_shader.duplicate ()
  .selected_managers_shader = [po_manager]
  ()
  m in old_managers + main.selected_managers_shader:
   is_instance_valid (m):
    ._update_tree_buttons ()
 :
  ()


 update_shader_selected ():
 main == None:
  
 ! main.selected_managers_shader.is_empty ():
  po_manager = main.selected_managers_shader.front ()
  (po_manager.input_shader_manager.get_value (), po_manager)
 :
  (None)


 request_selection_from_manager (po_manager: PixelOverNodeManager):
 = po_manager
 ()

 shader_selected (pixel_over_shader_manager: PixelOverShaderManager, po_manager: PixelOverNodeManager = None):
 main == None:
  
 hud: Control
 ()
 k in main.shader_manager_cont.get_children ():
  k is PixelOverShaderManager:
   k == pixel_over_shader_manager:
    = k.get_hud_inputs ()
    .select ()
    = k
   :
    .deselect ()
 ! po_manager and ! main.selected_managers_shader.is_empty ():
  = main.selected_managers_shader.front ()
  po_manager.is_deleted ():
   = None
 hud and po_manager:
  h = po_manager.get_hud_inputs ('shader')
  .size_flags_vertical = Control.SIZE_FILL
  .add_child (h)
  .move_child (h, 0)
 ! hud and po_manager:
  = VBoxContainer.new ()
  .size_flags_horizontal = Control.SIZE_EXPAND_FILL
  .size_flags_vertical = Control.SIZE_EXPAND_FILL
 (hud, po_manager)
 ! selected_shader and po_manager:
  label: = Label.new ()
  .horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
  .vertical_alignment = VERTICAL_ALIGNMENT_CENTER
  .text = 'no_shader_attached'
  .autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
  .size_flags_horizontal = Control.SIZE_EXPAND_FILL
  .size_flags_vertical = Control.SIZE_EXPAND_FILL
  .add_child (label)
 hud:
  (hud)
 pixel_over_shader_manager:
  ._palette_manage (pixel_over_shader_manager.is_palette_managed ())
 main.animation_hud:
  .animation_hud.need_update_tree = True


 create_label_no_layer ():
 ()
 tmp = load ('res://scene/editor/panel/no_shader_layer.tscn').instantiate ()
 .connect ('add_layer', Callable (main, '_on_button_add_object_pressed'))
 (tmp)

 clear_panel ():
 = None
 i in get_children ():
  i is VBoxContainer:
   .queue_free ()


 set_icon (icon):
 dock: = get_dock ()
 dock == None or dock.tabs == None:
  
 idx: = get_index ()
 idx >= 0 and idx < dock.tabs.get_tab_count ():
  .tabs.set_tab_icon (idx, icon)



 _add_shader_input (hud: Control, po_manager: PixelOverNodeManager):
 po_manager == None or hud == None:
  ()
  
 input = po_manager.input_shader_manager
 ! is_instance_valid (input):
  
 ! input is InputData:
  
 input_hud_packed = input.get_packed_hud_input ()
 input_hud_packed:
  input_hud = input_hud_packed.instantiate ()
  .input_data = input
  .force_visible = True
  .add_child (input_hud)
  .move_child (input_hud, 0)