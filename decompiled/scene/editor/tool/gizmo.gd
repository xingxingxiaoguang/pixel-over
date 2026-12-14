extends Node3D

 var x_axis: = $x_axis
 var y_axis: = $y_axis
 var z_axis: = $z_axis

 var axes: = [x_axis, y_axis, z_axis]
 var arrows: = []
 var circles: = []
 var mats: = []

 _ready ():
 k in axes.size ():
  .push_back (axes [k].get_node ('bottom_arrow'))
  .push_back (axes [k].get_node ('circle'))
 k in arrows.size ():
  .push_back (arrows [k].mesh.material)
 k in circles.size ():
  [k].material = mats [k].duplicate ()

 set_arrow_selected (idx: int, value: bool):
 ! value:
  [idx].mesh.material = mats [idx]