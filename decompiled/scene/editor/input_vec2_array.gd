extends EditorInputArrayVec2List

 EditorInputVec2Array



 _sub_specs () -> Array:
 [{'key': 'pos', 'id': 'bezier_point'}]

 _element_to_values (element) -> Dictionary:
 {'pos': element}

 _values_to_element (values: Dictionary):
 values ['pos']

 _new_element ():
 Vector2.ZERO