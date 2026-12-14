shader_type canvas_item;

uniform vec4 color:source_color=vec4(0.26,0.65,0.965,1.0);
uniform vec4 color2:source_color=vec4(0.866,0.866,0.866,1.0);

uniform float time:hint_range(0,1);

float circle(vec2 position, float radius)
{
	return step(radius, length(position - vec2(0.5)));
}

void fragment(){
	float time1 = min(1.0,time*2.0);
	float time2 = min(1.0,(time-0.5)*2.0);
	vec4 circle2 = color2*(1.0-circle(UV, 0.1875*time2));
	vec4 circle1 = color*(1.0-circle(UV, 0.1875*time1+0.1875*time2));
	COLOR = mix(circle1,circle2,circle2.a);
}