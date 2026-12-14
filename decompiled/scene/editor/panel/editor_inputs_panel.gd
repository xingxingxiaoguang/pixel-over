class_name EditorInputsPanel extends EditorPanel





 var inputs_tab: String = ''

 var inputs_cont_path: NodePath
 var inputs_cont: Control = get_node_or_null (inputs_cont_path)

 var clear_labels: bool = True

 var inputs_manager_path: NodePath

 var clear_when_hidden: bool = False

 _panel_ready ():
 .connect (_inputs_visibility_changed)

 _update_panel ():
 ()
 (get_inputs_manager ())


 clear_inputs ():
 cont: = get_inputs_cont ()
 cont == None:
  
 i in cont.get_children ():
  (i is VBoxContainer and i.has_meta ('hud_inputs_cont')) or (clear_labels and i is Label):
   .queue_free ()


 fill_inputs (manager, tab = None, any_tab: = False, uncollapse_all: = False) -> Control:
 cont: = get_inputs_cont ()
 cont == None or manager == None:
  None
 hud: Control = manager.get_hud_inputs (inputs_tab if tab == None else tab, any_tab, uncollapse_all)
 hud:
  .add_child (hud)
 hud


 get_inputs_cont () -> Control:
 inputs_cont if inputs_cont else self


 has_inputs () -> bool:
 cont: = get_inputs_cont ()
 cont == None:
  False
 i in cont.get_children ():
  i is VBoxContainer and i.has_meta ('hud_inputs_cont') and ! i.is_queued_for_deletion ():
   True
 False


 get_inputs_manager ():
 main and ! inputs_manager_path.is_empty ():
  main.get_node_or_null (inputs_manager_path)
 None



 _inputs_visibility_changed ():
 clear_when_hidden and ! is_visible_in_tree ():
  ()

  ()