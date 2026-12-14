extends EditorInputArrayVec2List

 EditorInputBezierPoints



 _sub_specs () -> Array:
 [
  'key': 'pos', 'id': 'bezier_point'},
  'key': 'in', 'id': 'bezier_handle_in'},
  'key': 'out', 'id': 'bezier_handle_out'},
 

 _element_to_values (element) -> Dictionary:
 {'pos': element ['pos'], 'in': element ['in'], 'out': element ['out']}

 _values_to_element (values: Dictionary):
 {'pos': values ['pos'], 'in': values ['in'], 'out': values ['out']}

 _new_element ():
 InputBezierPointsData.make_point (Vector2.ZERO)