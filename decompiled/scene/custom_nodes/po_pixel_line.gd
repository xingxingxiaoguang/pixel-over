extends Node2D

 POPixelLine





 points: PackedVector2Array
 color: = Color.WHITE
 gradient: Gradient = None

 set_line (new_points: PackedVector2Array, new_color: Color, new_gradient: Gradient = None):
 = new_points
 = new_color
 = new_gradient
 ()

 _draw ():
 points.size () < 2:
  
 gradient == None:
  i in points.size () - 1:
   cell in Geometry2D.bresenham_line (points [i].round (), points [i + 1].round ()):
    (Rect2 (cell.x, cell.y, 1, 1), color)
  

 total: = 0.0
 lengths: = PackedFloat32Array ()
 .push_back (0.0)
 i in points.size () - 1:
  += points [i].distance_to (points [i + 1])
  .push_back (total)
 total <= 0.0:
  = 1.0
 i in points.size () - 1:
  t0: = lengths [i] / total
  t1: = lengths [i + 1] / total
  cells: = Geometry2D.bresenham_line (points [i].round (), points [i + 1].round ())
  n: int = cells.size ()
  j in n:
   t: float = t0 if n <= 1 else lerp (t0, t1, float (j) / (n - 1))
   (Rect2 (cells [j].x, cells [j].y, 1, 1), gradient.sample (t))