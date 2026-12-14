class_name InputOrderer extends Control

 start_drag ()
 drop (input)
 delete ()

 var input_cont: = $h_box_container / input_container

 OVER {
 ,
 ,
 


 over: int = OVER.none
 dragged: = False

 DragData:
 parent
 input

 _init (new_parent, new_input):
  = new_parent
  = new_input

 set_input (input: EditorInput):
 input_cont:
  k in input_cont.get_children ():
   .queue_free ()
  .focusable = False
  .show_label = False
  .show_reset = False
  .add_child (input)

 get_input ():
 input_cont == None or input_cont.get_child_count () == 0:
  None
 input_cont.get_child (0)

 set_removable (value: bool):
 




 _input (event):
 event is InputEventMouseButton:
  ! event.pressed and dragged:
   .a = 1
   = False
   .emit (self)


 _on_over_cont_gui_input (event):
 event is InputEventMouseMotion:
  ()


 _on_over_cont_mouse_exited ():
 ()


 start_over ():
 ! dragged:
  get_global_mouse_position ().y < size.y / 2 + global_position.y:
   = OVER.up
   over_cont / over_up.show ()
   over_cont / over_down.hide ()
  :
   = OVER.down
   over_cont / over_up.hide ()
   over_cont / over_down.show ()

 stop_over ():
 = OVER.none
 over_cont / over_up.hide ()
 over_cont / over_down.hide ()

 dragging (value = True):
 over_cont / over_up.hide ()
 over_cont / over_down.hide ()


 _on_button_close_pressed ():
 .emit ()
 ()

 _on_button_drag_pressed () -> void:

 .a = 0.25
 = True
 preview = preload ('res://scene/editor/tooltip/tooltip_multi_drag.tscn').instantiate ()
 .add_data (get_input ().label.text, None)
 (DragData.new (get_parent (), get_input ()), preview)


 .emit ()