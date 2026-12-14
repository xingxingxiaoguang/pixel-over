extends POWindowDialog

 ok
 start_loading
 finish_loading

 var input_type: Node
 var input_modify: Node
 var input_simplify: Node
 var input_merge: Node
 var input_subdivision: Node
 var input_shape_corner_radius: Node
 var input_shape_center_radius: Node
 var input_shape_corner_details: Node

 thread: = Thread.new ()

 need_update: = False
 loading: = False
 linked_po_node
 po_node_texture: Texture2D
 need_update_after_po_node_loaded: = False

 PolyPoints:
 points: = []
 clusters: = []

 _exit_tree ():
 thread.is_alive () or thread.is_started ():
  .wait_to_finish ()

 _ready ():
 = False
 ._ready ()
 ()
 .connect (_on_button_ok_pressed)
 ($'%button_ok')
 .connect ('value_changed', Callable (self, '_input_type_value_changed'))
 k in [input_type, input_modify, input_simplify, input_subdivision, input_merge, input_shape_corner_radius, input_shape_center_radius, input_shape_corner_details]:
  .connect ('value_changed', Callable (self, '_update').bind (k))
 .call_deferred ('resync')
 is_shape = linked_po_node is PixelOverShapeManager
 .input_data.visible = ! is_shape
 .input_data.visible = ! is_shape
 .input_data.visible = ! is_shape
 .input_data.visible = ! is_shape
 .input_data.visible = ! is_shape
 .input_data.visible = is_shape
 .input_data.visible = is_shape
 .input_data.visible = is_shape
 is_shape:
  .input_data.set_default_value (0.25)

  .input_data.set_default_value (linked_po_node.input_shape_corner_radius.get_value ())
  .input_data.can_undo_redo = False

  .input_data.set_default_value (linked_po_node.input_shape_center_radius.get_value ())
  .input_data.can_undo_redo = False
 _on_button_ok_pressed ():
 loading:
  
 .emit ()
 ()

 _input_type_value_changed (value):
 ! linked_po_node is PixelOverShapeManager:
  .input_data.visible = value == 0
  .input_data.visible = value == 0
  .input_data.visible = value == 0
  .input_data.visible = value == 1

 _update (_v = None, input = None):
 input and input.is_editing ():
  
 ! linked_po_node:
  
 thread.is_alive () or thread.is_started ():
  = True
  
 = linked_po_node.get_texture ()
 linked_po_node.loading:
  = True
  = True
  button_ok.disabled = True
  ! linked_po_node.finish_loading.is_connected (_po_node_loaded):
   .finish_loading.connect (_po_node_loaded)
  
 .emit ()
 .start (Callable (self, '_thread_generate_polygon'))


 _thread_generate_polygon ():
 res: PolyPoints
 linked_po_node is PixelOverShapeManager:
  = create_shape_polygon ()
 :
  input_type.get_value ():
   :
    = generate_polygon_from_texture ()
   :
    = create_rectangular_polygon ()
 ('_finish_loading', res)

 _finish_loading (polypoints: PolyPoints):
 thread.is_alive () or thread.is_started ():
  .wait_to_finish ()
 polypoints:
  .input_mesh2d.request_set_value (False)
  .input_mesh2d.request_set_value (True)
  .input_mesh2d_default_points.request_set_value (polypoints.points)
  .input_mesh2d_clusters.request_set_value (polypoints.clusters)
 .emit ()
 = False
 button_ok.disabled = False
 need_update:
  = False
  ()


 _po_node_loaded (err):
 need_update_after_po_node_loaded:
  = False
  ()

 create_rectangular_polygon ():
 subdivide = input_subdivision.get_value ()
 ! linked_po_node:
  None
 ! po_node_texture:
  None
 internals = []
 edges = []
 sub = subdivide.round () + Vector2.ONE
 x: = 0.0
 x < po_node_texture.get_width () or is_equal_approx (x, po_node_texture.get_width ()):
  y: = 0.0
  y < po_node_texture.get_height () or is_equal_approx (y, po_node_texture.get_height ()):

   x == 0 or y == 0 or is_equal_approx (y, po_node_texture.get_height ()) or is_equal_approx (x, po_node_texture.get_width ()):
    .push_back (Vector2 (x, y))
   :
    .push_back (Vector2 (x, y))
   += float (po_node_texture.get_height ()) / sub.y
  += float (po_node_texture.get_width ()) / sub.x
 .sort_custom (Callable (self, 'sort_edges'))
 res = PolyPoints.new ()
 .points = edges + internals
 .clusters = [edges.size ()]
 res
 sort_edges (a, b):
 ! po_node_texture:
  False
 a.y == 0 or b.y == 0:
  a.y == b.y:
   a.x < b.x
  :
   a.y == 0
 is_equal_approx (a.x, po_node_texture.get_width ()) or is_equal_approx (b.x, po_node_texture.get_width ()):
  a.x == b.x:
   a.y < b.y
  :
   is_equal_approx (a.x, po_node_texture.get_width ())
 is_equal_approx (a.y, po_node_texture.get_height ()) or is_equal_approx (b.y, po_node_texture.get_height ()):
  a.y == b.y:
   a.x > b.x
  :
   is_equal_approx (a.y, po_node_texture.get_height ())
 :
  a.y > b.y

 generate_polygon_from_texture ():
 modify = input_modify.get_value ()
 simplify = input_simplify.get_value ()
 merge = input_merge.get_value ()
 ! linked_po_node:
  None
 ! po_node_texture:
  None
 image: Image = po_node_texture.get_image ()
 ! image:
  None
 linked_po_node is PixelOverImageManager:
  linked_po_node.input_image_flip_h.get_value ():
   .flip_x ()
  linked_po_node.input_image_flip_v.get_value ():
   .flip_y ()
 po_geometry = POGeometry.new ()
 .resize (linked_po_node.input_object_size.get_value ().x, linked_po_node.input_object_size.get_value ().y)
 tmp: Array = po_geometry.generate_polygon_from_image (image, modify, simplify)

 tmp.is_empty ():
  None

 res: = PolyPoints.new ()

 k in tmp.size ():
  cluster: Array = tmp [k]
  idx_to_remove: = []
  i in cluster.size ():
   cluster [i].distance_to (cluster [(i + 1) % cluster.size ()]) <= merge:
    [i] = (cluster [i] + cluster [(i + 1) % cluster.size ()]) / 2
    .push_back ((i + 1) % cluster.size ())
   [i] *= Vector2.ONE * 100.0 / linked_po_node.input_object_global_scale.get_value ()
  .sort ()
  .reverse ()
  i in idx_to_remove:
   .remove_at (i)
  cluster.size () > 2:
   .points += Array (cluster)
   .clusters.push_back (cluster.size ())

 res

 create_shape_polygon ():
 res: = PolyPoints.new ()
 size = linked_po_node.input_shape_size.get_value ()
 dsize = size / 2
 poly = []
 corner_radius = input_shape_corner_radius.get_value () / 100
 scale = linked_po_node.input_object_scale.get_value () / 100 if ! input_shape_center_radius.get_value () else Vector2 (max (size.y, size.x) / size.x, max (size.y, size.x) / size.y)
 dsize_ratio = dsize * scale
 pog = POGeometry.new ()
 corner_radius == 0:
  = pog.create_rectangle (Rect2 (Vector2.ZERO, size))
 :
  = pog.create_rectangle (Rect2 (Vector2.ZERO, size * scale), min (dsize_ratio.x, dsize_ratio.y) * corner_radius, input_shape_corner_details.get_value ())
  r = []
  i in poly.size ():
   i % 2 == 0:
    [i] /= scale
    ! poly [i].is_equal_approx (poly [posmod (i - 1, poly.size ())]):
     .push_back (poly [i])
  = r

 = Array (poly)
 .points = poly
 .clusters = [poly.size ()]
 res