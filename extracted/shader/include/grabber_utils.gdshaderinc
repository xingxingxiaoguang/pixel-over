
uniform vec4 color:source_color=vec4(0.26,0.65,0.965,1.0);
uniform vec4 color_accent:source_color=vec4(0.866,0.866,0.866,1.0);
uniform vec4 color_outline:source_color=vec4(0.866,0.866,0.866,1.0);
uniform vec4 color_shadow:source_color=vec4(0.0,0.0,0.0,0.5);

uniform float time:hint_range(0,2);
uniform float scale=1.0;
uniform bool selected = false;
uniform float line_width = 2.0;

varying vec4 v_vertex_color;

uniform vec2 rect_size = vec2(32.0);