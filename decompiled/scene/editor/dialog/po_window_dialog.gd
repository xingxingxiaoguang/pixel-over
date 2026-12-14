class_name POWindowDialog extends Window

 var auto_close: = True
 var auto_delete: = True

 main_button: Button: set = set_main_button

 _ready ():
 = Viewport.DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST
 auto_close:
  .connect (hide)
 .connect (_visibility_changed)
 .connect (_about_to_popup)
 Settings.interface_scale.get_value () != 100 and ! Settings.get_viewport ().gui_embed_subwindows:
  .sync_scale_to_window.call_deferred (self, True)

 _visibility_changed ():
 ! visible and auto_delete:
  ()

 set_main_button (new_main_button):
 = new_main_button
 shortcut = Shortcut.new ()
 action = InputEventAction.new ()
 .action = 'ui_accept'
 .events = [action]
 ()

 _about_to_popup ():
 main_button and ! main_button.disabled:
  .call_deferred ('grab_focus')

 _input (event: InputEvent) -> void:
 event.is_action_pressed ('ui_cancel'):
  auto_close:
   ()