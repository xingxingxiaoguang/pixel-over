class_name ObjectInputsPanel extends EditorInputsPanel




 _update_panel ():
 ()
 manager = get_inputs_manager ()
 manager:
  (manager)
 :
  ()

 get_inputs_manager ():
 main:
  main.get_po_node_selected_or_group ()
 None


 create_no_object_label () -> Label:
 cont: = get_inputs_cont ()
 cont == None:
  None
 label: = Label.new ()
 .text = 'Nothing selected'
 .horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
 .vertical_alignment = VERTICAL_ALIGNMENT_CENTER
 .size_flags_horizontal = SIZE_EXPAND_FILL
 .size_flags_vertical = SIZE_EXPAND_FILL
 .add_child (label)
 label