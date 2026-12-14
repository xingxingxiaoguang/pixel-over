extends POWindowDialog

 targeted_version (version)

 var input_version = $panel_container / v_box_container / panel_container / input_version

 ok = False

 _ready ():
 ._ready ()
 ($'%button_ok')

 _on_button_ok_pressed ():
 .emit (input_version.get_value ())
 ()