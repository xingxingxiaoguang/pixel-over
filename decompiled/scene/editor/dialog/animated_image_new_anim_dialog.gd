extends POWindowDialog

 NewAnimDialog

 confirm (po_node, add, new, name, length, fps)

 var cont: = $panel_container / v_box_container / panel / v_box_container
 var label: = $panel_container / v_box_container / h_box_container2 / label

 var input_animation = cont.get_node ('input_animation').input_data
 var input_new_anim = cont.get_node ('input_new_anim').input_data
 var input_anim_name = cont.get_node ('input_anim_name').input_data
 var input_length = cont.get_node ('input_length').input_data
 var input_fps = cont.get_node ('input_fps').input_data
 po_node
 done: = False

 _ready ():
 ._ready ()
 .connect (_cancel)
 ($'%button_ok')

 _on_button_ok_pressed ():
 = True
 .emit (po_node, cont.get_node ('input_animation').input_data.value, input_new_anim.value, input_anim_name.value, input_length.value, input_fps.value)




 ()

 _cancel ():
 ! done:
  .emit (po_node, False, False, '', False, False)

 init (new_po_node):
 = new_po_node
 .set_default_value (po_node.get_object_name ())

 _on_input_animation_value_changed (value):
 .visible = value
 .visible = value
 .visible = value
 .visible = value


 _on_input_dontask_value_changed (value):
 .aimage_add_anim_ask.set_value (value)