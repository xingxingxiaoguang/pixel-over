class_name AnimationHudPanel extends EditorPanel




 hud_packed_path: = 'res://scene/editor/panel/animation_panel.tscn'

 hud: Control

 _panel_ready ():
 .connect (_animation_visibility_changed)

 _update_panel ():
 ()


 init_hud () -> Control:
 main == None:
  hud
 ! hud:
  c in get_children ():
   .queue_free ()
 get_child_count () == 0:
  = load (hud_packed_path).instantiate ()
  (hud)
  .main = main
  .undo_redo = main.undo_redo
  .start_commit_undo_redo.connect (main._start_commit_undo_redo)
  .current_animation_changed.connect (hud._update_current_animation.unbind (1))
 hud




 _animation_visibility_changed ():
 ! is_visible_in_tree () or main == None:
  

 .call_deferred ()

 _panel_shown ():
 ! is_visible_in_tree () or main == None:
  
 ()
 .input_rest_pose_mode_data.request_set_value (1)
 main.get_all_animations ().is_empty ():
  .create_po_object ('animation', True)
 hud:
  .set_animation_position (hud.animation_position)
 .update_po_nodes_selected (False)