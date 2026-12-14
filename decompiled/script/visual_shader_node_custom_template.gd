@@tool
 VisualShaderNodeCustom

 VisualShaderNodeCustomTemplate

 var name: = 'test'
 var category: = ''
 var subcategory: = ''
 var description: = ''
 var icon_type: int = VisualShaderNode.PORT_TYPE_VECTOR_2D
 var inputs: Dictionary = {'input_name': 0}
 var outputs: Dictionary = {'output_name': Vector2.ZERO}

 var shader: Shader
 var function_name: = ''

 _init () -> void:
 k in inputs.keys ():
  (k, _get_params_default (inputs, k))

 _get_name ():
 name

 _get_category ():
 category

 _get_subcategory ():
 subcategory

 _get_description ():
 description

 _get_return_icon_type ():
 icon_type

 _get_input_port_count ():
 inputs.size ()

 _get_input_port_name (port):
 _get_params_name (inputs, port)

 _get_input_port_type (port):
 _get_params_type (inputs, port)

 _get_output_port_count ():
 outputs.size ()

 _get_output_port_name (port):
 _get_params_name (outputs, port)

 _get_output_port_type (port):
 _get_params_type (outputs, port)

 _get_global_code (mode):
 code: String = shader.code
 = code.replace ('shader_type spatial;', '')
 = code.replace ('shader_type canvas_item;', '')
 code

 _get_code (input_vars, output_vars, mode, type):
 params: = []
 k in inputs.keys ():
  input_vars.size () > k:
   .push_back (input_vars [k])
  :
   .push_back (_get_params_default (inputs, k))
 k in outputs.keys ():
  _is_params_valid (outputs, k):
   .push_back (output_vars [k])

 res: = function_name + '('
 k in params:
  += k
  k < params.size () - 1:
   += ', '
  :
   += ');'
 res



 _get_params_name (params: Dictionary, port: int) -> String:
 _is_params_valid (params, port):
  params.keys () [port]
 ''

 _get_params_default (params: Dictionary, port: int):
 _is_params_valid (params, port):
  params.values () [port]
 None

 _get_params_type (params: Dictionary, port: int) -> int:
 _is_params_valid (params, port):
  _gd_to_port_type (params.values () [port])
 VisualShaderNode.PORT_TYPE_SCALAR

 _is_params_valid (params: Dictionary, port: int) -> bool:
 params.keys ().size () > port

 _gd_to_port_type (value) -> int:
 typeof (value):
  , TYPE_FLOAT:
   VisualShaderNode.PORT_TYPE_SCALAR
  :
   VisualShaderNode.PORT_TYPE_VECTOR_2D
  :
   VisualShaderNode.PORT_TYPE_VECTOR_3D
  :
   VisualShaderNode.PORT_TYPE_BOOLEAN
  :
   VisualShaderNode.PORT_TYPE_VECTOR_4D
  :
   value is Image:
    VisualShaderNode.PORT_TYPE_SAMPLER

 VisualShaderNode.PORT_TYPE_SCALAR

 _gd_to_default (value) -> String:
 typeof (value):
  , TYPE_FLOAT:
   str (value)
  :
   'vec2' + str (value)
  :
   'vec3' + str (value)
  :
   str (value)
  :
   'vec4(' + str (value) + ')'
  :
   value is Image:
    ''
 '0'