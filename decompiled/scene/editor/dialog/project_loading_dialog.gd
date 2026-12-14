extends POWindowDialog

 frame_check: int = 0

 for_closing: = False

 _ready ():
 for_closing:
  label.text = 'project_closing'

 _process (delta: float) -> void:
 ! for_closing:
  frame_check == 0:
   = get_tree ().get_frame ()
  get_tree ().get_frame () > frame_check:
   ()