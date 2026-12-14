extends POWindowDialog

 ExportProgressDialog

 var progress_bar: ProgressBar = $'%progress_bar'
 var cancel_button: Button = $'%button_cancel'
 var label: Label = $'%label'

 tween: Tween

 canceled: = False
 deleting: = False

 _ready () -> void:
 ()
 .connect (_on_button_cancel_pressed)

 _on_button_cancel_pressed ():
 = True
 ! cancel_button:
  
 .disabled = True

 update_progress (value, text: = ''):
 ! progress_bar:
  
 label and text != '':
  .text = text
 tween and tween.is_running ():
  .kill ()
 = create_tween ()
 .tween_property (progress_bar, 'value', value, 0.2)

 delete ():
 deleting:
  
 = True
 cancel_button:
  .disabled = True
 canceled:
  ()
  
 (100)
 get_tree ().create_timer (0.3).timeout
 ()