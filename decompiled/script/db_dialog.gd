class_name DbDialog

 inputs: Dictionary = {
 :
  'input_name': 'Smoothness',
  : 'bezier_mesh_smoothness_tooltip',
  : 'Bezier',
  : 50.0,
  : {
   : 1,
   : 100,
   : 1,
   : '%',
  ,
  : ''},
 : {
  : 'Size',
  : 'canvas_max_size_tooltip',
  : Settings.canvas_max_size,
  : 'Canvas',
  : {
   : True,
   : True,
   : False,
   : 'high_canvas_res',
   : 1,
   : 4096,
   : 'px'
  
 ,
 : {
  : 'Auto Resize',
  : 'canvas_fit_childs_tooltip',
  : Settings.canvas_fit_children,
  : {
   : False,
   : False
  
 ,
 : {
  : 'Type',
  : 'layer_select_tooltip',
  : Settings.layer_default_type,
  : 'Layer',
  : {
   : False,
   : [{'text': '2D', 'value': 0}, {'text': '3D', 'value': 1}]
  
 ,
 : {
  : 'Shader',
  : 'shader_select_tooltip',
  : 'Layer',
  : {
   : False,
   : ['shader'],
   : [{'text': 'None', 'value': ''}]
  
 ,
