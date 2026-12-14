extends Control


 _has_point (point: Vector2):
 mask_image: Image = get_parent ().mask_image
 ! mask_image:
  get_rect ().has_point (point)
 po_size: Vector2 = get_parent ().get_po_rect ().size
 ratio: Vector2 = Vector2 (mask_image.get_size ()) / po_size if po_size != Vector2.ZERO else Vector2.ONE
 = (point * ratio / get_parent ()._get_tool_zoom ()).floor ()
 ! Global.po_image.has_pixelv (mask_image, point):
  False
 has_point = mask_image.get_pixelv (point).a > 0
 has_point