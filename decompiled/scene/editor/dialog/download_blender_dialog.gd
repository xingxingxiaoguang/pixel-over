extends TemplateInputsDialog

 var input_blender_location = $'%input_blender_location'

 _ready ():
 ._ready ()
 .set_input_data (Settings.scene3d_blender_location)
 .input_data.connect ('metadata_updated', Callable (self, '_update_button_ok'))
 ()

 _update_button_ok ():
 '%button_ok'.disabled = input_blender_location.input_data.toggle_alert