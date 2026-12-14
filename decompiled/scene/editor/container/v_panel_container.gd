extends VBoxContainer

 VPanelContainer

 var normal_borders: = 8.0
 var inside_borders: = 0.0

 multi_panel_container: = MultiPanelContainer.new (self, MultiPanelContainer.MODE.v)

 _ready ():
 .init_children ()
 .connect (multi_panel_container.init_child)