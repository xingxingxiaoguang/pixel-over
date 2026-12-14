shader_type canvas_item;

uniform vec2 transform_x = vec2(1,0);
uniform vec2 transform_y = vec2(0,1);
uniform vec2 transform_origin = vec2(0);

//void vertex(){
//	mat3 trans = mat3(vec3(transform_x,0.0),vec3(transform_y,0.0),vec3(transform_origin,1.0));
//	vec2 new_vertex=(inverse(trans)*vec3(VERTEX,1.0)).xy;
//	VERTEX=new_vertex;
//}

void fragment(){

	mat3 trans = mat3(vec3(transform_x,0.0),vec3(transform_y,0.0),vec3(transform_origin,1.0));
	vec2 new_uv=(inverse(trans)*vec3(UV,1.0)).xy;
	COLOR=texture(TEXTURE,new_uv);
//	COLOR.rgb=vec3(new_uv,0.0);
}