class_name ExportDialog extends POWindowDialog

 var export_cont: = get_node ('v_box_container/panel_container/scroll_container/v_box_container')

 var export_label: = get_node ('v_box_container/margin_container/panel_container3/label')

 po_export_manager: PixeloverExportManager

 _ready ():
 ._ready ()
 ($'%button_export')
 po_export_manager:
  .select ()
  .start_loading.connect (hide)
  .connect (po_export_manager.deselect)
  .updated_text.connect (export_label.set_text)
  .input_path.value_changed.connect (_input_path_value_changed)
  ()
  .update_inputs ()
  k in export_cont.get_children ():
   .queue_free ()
  .add_child (po_export_manager.get_hud_inputs ())
 .text = po_export_manager.export_text


 _input_path_value_changed (_v = None):

 '%button_export'.tooltip_text = po_export_manager.input_path.alert_tooltip if po_export_manager.input_path.toggle_alert else ''

 _on_button_export_pressed ():
 po_export_manager:
  err: = po_export_manager.export_project ()
  (err)