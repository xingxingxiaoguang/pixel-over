extends POWindowDialog

 ReplaceTrackDialog

 reply (value)

 text: = ''
 responded: = False

 REPLY {
 ,
 ,
 ,
 ,
 


 _ready ():
 ()
 label.text = text
 (% button_yes)
 button_yes.pressed.connect (_reply.bind (REPLY.yes))
 button_no.pressed.connect (_reply.bind (REPLY.no))
 button_cancel.pressed.connect (_reply.bind (REPLY.cancel))


 hide ():
 ! responded:
  (REPLY.cancel)
  
 ()

 _reply (value: int):
 ! responded:
  % input_next_tracks.get_value ():

   value == REPLY.yes:
    = REPLY.yes_all
   value == REPLY.no:
    = REPLY.no_all
  .emit (value)
  = True
  ()