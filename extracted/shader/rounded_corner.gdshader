shader_type canvas_item;

uniform float corner:hint_range(0,100,1) = 8.0;
uniform vec4 fill_color:source_color = vec4(1.0);
uniform bool invert = false;

uniform vec2 cont_size = vec2(620,551);

float round_corner(vec2 pos,vec2 size){
	float r=corner;
	vec2 mid_size = (size/2.0);
	return step(length(max(abs(pos-mid_size) + vec2(r) - mid_size, 0.0)) - r,0.0);
}

void fragment(){
	vec2 size = cont_size;
	vec2 pos = UV * size;
	float r = round_corner(pos,size);
	if (invert){
		r=1.0-r;
	}
	COLOR=r*fill_color;

}