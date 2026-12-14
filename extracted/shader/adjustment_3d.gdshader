shader_type spatial;
render_mode blend_mix,depth_prepass_alpha,cull_disabled,diffuse_burley,specular_schlick_ggx,unshaded;

#include "include/pixel_scaling.gdshaderinc"

uniform vec4 albedo : source_color = vec4(1.0);
uniform sampler2D texture_albedo : source_color, filter_linear_mipmap, repeat_enable;
uniform vec3 uv1_scale = vec3(1.0);
uniform vec3 uv1_offset;

uniform sampler2D texture_normal : hint_normal, filter_linear_mipmap, repeat_enable;
uniform float normal_scale : hint_range(-16,16) = 1.0;

uniform sampler2D texture_depth : hint_default_black, filter_linear_mipmap, repeat_enable;

uniform vec2 texture_subsize = vec2(0.0);
uniform bool use_spritesheet = false;

uniform int billboard_mode = 0;

uniform int fill; //0 no, 1 color
uniform vec4 fill_color:source_color=vec4(1.0);
uniform float fill_interpolation=1.0;

uniform bool sharp_bilinear = true;
uniform int pixel_scaling=0; //0 none, 1 omniscale, 2 rotsprite

uniform vec2 plan_size=vec2(2.0);
uniform float opacity=1.0;
uniform bool displacement = false;
uniform float displacement_min = 0.0;
uniform bool hide_under_min = true;
uniform float back_displacement_min = 0.0;
uniform float displacement_scale =  1.0;
uniform float displacement_back_scale = 1.0;
uniform int displacement_back_mode = 0; //0 none, 1 same image, 2 different image
uniform int displacement_mode = 2; //0 nothing, 1 min no alpha, 2 max no alpha, 3 mean no alpha, 4 min with alpha
uniform bool displacement_between_pixels=false;
uniform sampler2D texture_back:source_color, filter_linear_mipmap, repeat_enable;
uniform sampler2D texture_depth_back : hint_default_black, filter_linear_mipmap, repeat_enable;
uniform sampler2D texture_normal_back : hint_normal, filter_linear_mipmap, repeat_enable;
uniform float meter_to_pixel=32.0; //when you display your 3D model, define how many pixels is 1m.

uniform bool debug_display_depth_map=false;
uniform bool debug_display_checker=false;

varying vec4 instance_custom;

bool use_back(){
	return displacement && instance_custom.z==1.0 && displacement_back_mode==2;
}

vec4 texturePointSmooth(sampler2D tex, vec2 uv) {
    vec2 size = vec2(textureSize(tex, 0));
    vec2 pixel = vec2(1.0) / size;
    uv -= pixel * vec2(0.5);
    vec2 uv_pixels = uv * size;
    vec2 delta_pixel = fract(uv_pixels) - vec2(0.5);
    vec2 ddxy = fwidth(uv_pixels);
    vec2 mip = log2(ddxy) - 0.5;
    return textureLod(tex, uv + (clamp(delta_pixel / ddxy, 0.0, 1.0) - delta_pixel) * pixel, min(mip.x, mip.y));
}



float compute_depth(vec2 uv, sampler2D tex, sampler2D tex_depth){
	float depth=-1.0;//texture(texture_depth,UV).r;
	vec2 depth_ps=vec2(textureSize(tex_depth,0));
	vec2 text_ps=vec2(textureSize(tex,0));
	vec2 text_ps_subsize=use_spritesheet?text_ps*texture_subsize:text_ps;

	float default_size=min(text_ps_subsize.x,text_ps_subsize.y)/meter_to_pixel;
	float d_scale=!use_back()?displacement_scale:displacement_back_scale;
	float d_min=!use_back()?displacement_min:back_displacement_min;

	float count=0.0;
	vec2 pos[4]={vec2(0.5,0.5),vec2(0.5,-0.5),vec2(-0.5,0.5),vec2(-0.5,-0.5)};
	//vec2 pos[4]={vec2(0.0),vec2(0.0,-1.0),vec2(-1.0,0.0),vec2(-1.0,-1.0)};
	//vec2(0.0,-0.5),vec2(0.0,0.5),vec2(0.5,0.0),vec2(-0.5,0.0)};
	if (texture(tex,uv).a==0.0){
		//pos[4]=vec2(-1.5,0.5);
//
//		pos={vec2(-1.0,-0.5),vec2(0.5,-0.5),vec2(-1.0,0.5),vec2(0.5,0.5),
//			vec2(-10.0),vec2(-10.0),vec2(-10.0),vec2(-10.0)};
	}
//	if (displacement_between_pixels){
//		pos={vec2(-1.0,0.0),vec2(0.0,1.0),vec2(1.0,0.0),vec2(0.0,-1),
//		//vec2(0.0),vec2(0.0),vec2(0.0),vec2(0.0)};
//		vec2(-1.0,1.0),vec2(1.0,1.0),vec2(1.0,-1.0),vec2(-1.0,-1)};
//	}
	for (int i=0;i<pos.length();i++){
		if (pos[i]!=vec2(-10.0)){

			float next_depth=texture(tex_depth,uv+pos[i]/depth_ps).r;
			float next_opacity=texture(tex,uv+pos[i]/text_ps).a;

			if (displacement_mode==4 && (next_depth<depth  || depth==-1.0)){
				depth=next_depth;

			}
			if (next_opacity>0.0 && displacement_mode!=4){
				if (displacement_mode==3){
					if (depth==-1.0){
						depth=0.0;
					}
					depth+=next_depth;
					count+=1.0;
				}
				else{
					//Takes min or max
					bool cond = displacement_mode==1?next_depth<depth:next_depth>depth;
					if (next_depth>0.0 && (cond || depth==-1.0)){
						depth=next_depth;
					}
				}
			}
		}
	}


	if (depth==-1.0){
		depth=0.0;
	}

	if (count>0.0 && displacement_mode==3){
		depth/=count;
	}
	if (displacement_mode==0){

		depth=texture(tex_depth,uv).r;
	}
	float result = default_size*d_scale*(depth-d_min);
	if (true){
		result = max(0.0,result);
	}
	return result;
}

vec3 get_displaced_normal(vec2 uv, sampler2D tex, sampler2D tex_depth) {
	vec2 depth_ps=1.0/vec2(textureSize(tex_depth,0));

	float d_scale = meter_to_pixel;

	float t = compute_depth(uv + vec2(depth_ps * vec2(0.0, 1.0)), tex, tex_depth)*d_scale;
	float r = compute_depth(uv + vec2(depth_ps * vec2(1.0, 0.0)), tex, tex_depth)*d_scale;
	float l = compute_depth(uv + vec2(depth_ps * vec2(-1.0, 0.0)), tex, tex_depth)*d_scale;
	float b = compute_depth(uv + vec2(depth_ps * vec2(0.0, -1.0)), tex, tex_depth)*d_scale;
	if (instance_custom.z==1.0){
		return -normalize(vec3(2.0 * (l - r), 2.0 * (b - t), -4.0));
	}
	return -normalize(vec3(2.0 * (r - l), 2.0 * (b - t), -4.0));
}

vec2 get_vertex_id_uv(int vertex_id){
	vec2 text_ps=vec2(textureSize(texture_albedo,0))+vec2(1.0);
	return vec2(1.0-float(vertex_id%int(text_ps.x))/text_ps.x,1.0-floor(float(vertex_id)/text_ps.x)/text_ps.y);
}

vec2 get_vertex_uv(vec3 vertex){
	vec2 v_to_uv=(vertex.xy+plan_size/2.0)/plan_size;
	v_to_uv.y=1.0-v_to_uv.y;
	return v_to_uv;
}

void vertex() {

	instance_custom=INSTANCE_CUSTOM;
	vec2 uv1_s = uv1_scale.xy;
	vec2 uv1_o = uv1_offset.xy;
	if (INSTANCE_CUSTOM.z==1.0){
		uv1_s.x=uv1_s.x==1.0?-1.0:1.0;
		uv1_o.x=uv1_o.x==1.0?0.0:1.0;
	}
	UV=UV*uv1_s+uv1_o;
	vec2 uv=UV;

	if (billboard_mode==1){
		MODELVIEW_MATRIX = VIEW_MATRIX * mat4(INV_VIEW_MATRIX[0],INV_VIEW_MATRIX[1],INV_VIEW_MATRIX[2],MODEL_MATRIX[3]);

	}else if (billboard_mode==2){
		MODELVIEW_MATRIX = VIEW_MATRIX * mat4(vec4(normalize(cross(vec3(0.0, 1.0, 0.0), INV_VIEW_MATRIX[2].xyz)),0.0),vec4(0.0, 1.0, 0.0, 0.0),vec4(normalize(cross(INV_VIEW_MATRIX[0].xyz, vec3(0.0, 1.0, 0.0))),0.0),MODEL_MATRIX[3]);
	}
	if (billboard_mode!=0){
		//keep scale
		MODELVIEW_MATRIX = MODELVIEW_MATRIX * mat4(vec4(length(MODEL_MATRIX[0].xyz), 0.0, 0.0, 0.0),vec4(0.0, length(MODEL_MATRIX[1].xyz), 0.0, 0.0),vec4(0.0, 0.0, length(MODEL_MATRIX[2].xyz), 0.0),vec4(0.0, 0.0, 0.0, 1.0));
	}
	if (use_spritesheet){
		UV = UV*texture_subsize+INSTANCE_CUSTOM.xy;
	}
	if (displacement){
		vec2 vertex_uv;//=get_vertex_id_uv(VERTEX_ID);
		vertex_uv=get_vertex_uv(VERTEX);
		vertex_uv=vertex_uv*uv1_s+uv1_o;
		VERTEX.z = use_back()?compute_depth(vertex_uv,texture_back,texture_depth_back):compute_depth(vertex_uv,texture_albedo,texture_depth);
		//vec2 text_ps=vec2(textureSize(texture_albedo,0));
		//VERTEX.z = float(VERTEX_ID)/((text_ps.x+1.0)*(text_ps.y+1.0));
		//VERTEX.z = vertex_uv.x;
		if (use_back()){
			NORMAL = get_displaced_normal(uv,texture_back,texture_depth_back);
		}else{
			NORMAL = get_displaced_normal(uv,texture_albedo,texture_depth);
		}


	}

}

bool check_depth_under_min(sampler2D tex_depth, vec2 uv){
	float d_min=!use_back()?displacement_min:back_displacement_min;
	vec2 pos[5]={vec2(0.0),vec2(1.0,0.0),vec2(0.0,-1.0),vec2(-1.0,0.0),vec2(0.0,1.0)};
	vec2 depth_ps=1.0/vec2(textureSize(tex_depth,0));
	bool valid=true;
	for (int i=0;i<pos.length();i++){
		float next_depth=texture(tex_depth,uv+pos[i]/depth_ps).r;
		if (next_depth>=d_min-0.004){
			valid=false;
		}
	}
	return valid;
}

void fragment() {
	vec2 new_uv = UV;
	vec4 albedo_tex = texture(texture_albedo,new_uv);
	vec4 depth_tex = texture(texture_depth,new_uv);
	if (use_back()){
		albedo_tex = texture(texture_back,new_uv);
		depth_tex = texture(texture_depth_back,new_uv);
	}

	vec4 c = albedo_tex;//mix(albedo_tex,depth_tex,0.5);
	if (debug_display_depth_map){
		c=depth_tex;
	}
	if (debug_display_checker){
		vec2 text_ps=vec2(textureSize(texture_albedo,0));
		ivec2 text_pos=ivec2(new_uv*text_ps);
		c=vec4(1.0);
		if ((text_pos.x%2==0 && text_pos.y%2==0)|| (text_pos.x%2==1 && text_pos.y%2==1)){
			c=vec4(vec3(0.0),1.0);
		}
	}

	if (sharp_bilinear){
		if (use_back()){
			c=texturePointSmooth(texture_back, new_uv);
		} else {
			c=texturePointSmooth(texture_albedo, new_uv);
		}
	}
	if (use_back()){
		c = pixel_scale(pixel_scaling, c, texture_back, new_uv);
	} else {
		c = pixel_scale(pixel_scaling, c, texture_albedo, new_uv);
	}
	c*=albedo;
	if (fill==1){
		c.rgb = mix(c.rgb,fill_color.rgb,fill_interpolation);
		c.a = min(fill_color.a,c.a);
	}else if (fill == 2){
//		vec2 size = texture_size;
//		vec2 start = vec2(0.0);
//		vec2 end = vec2(gradient_length,0);
//		//new_uv.y*=size.y/size.x;
//		new_uv*=texture_size;//put uv in realsize
//		vec2 t_origin=gradient_transform_origin;
//		//t_origin.y*=size.y/size.x;
//		mat3 trans = mat3(vec3(gradient_transform_x,0.0),vec3(gradient_transform_y,0.0),vec3(t_origin,1.0));
//		//need put uv (1,1) to true axe ratio
//
//		new_uv=(inverse(trans)*vec3(new_uv,1.0)).xy;
//		vec2 dt = end - start;
//	    vec2 pt = new_uv - start;
//	    float t = 0.0;
//		if (gradient_type == 0){
//			t = dot(pt, dt)/ dot(dt, dt);
//		}else if (gradient_type == 1){
//			t= (length(pt))/length(dt);
//		}else if (gradient_type == 2){
//			float PI = 3.141592;
//			float a = (atan(start.x-end.x,start.y-end.y)+PI)/(PI*2.);
//			float a2 = fract((atan(start.x-new_uv.x,start.y-new_uv.y)+PI)/(PI*2.)-a);
//			t = a2+mix(0.0005/length(pt),0.,a2);
//		}
//		if (gradient_repeat==0){
//			t = clamp(t,0.0,1.0);
//		}else if (gradient_repeat==1){
//			t = fposmod(t,1.0);
//		}else if (gradient_repeat==2){
//			t = abs(t);
//			t = fmod(t, 2.0);
//			if (t > 1.0) {
//				t = 2.0 - t;
//			}
//		}
//
//		vec4 gradient_col = texture(gradient_texture,vec2(t,0));
//		c.rgb = mix(c.rgb,gradient_col.rgb,fill_interpolation);
//		c.a = min(gradient_col.a,c.a);
//		//c.rgb=vec3(new_uv,0.0);
	}
	ALBEDO = c.rgb;
	METALLIC = 0.0;
	ROUGHNESS = 1.0;
	SPECULAR = 0.0;
	ALPHA = c.a*opacity;
	//bool check_min=!use_back()?check_depth_under_min(texture_depth,new_uv):check_depth_under_min(texture_depth_back,new_uv);

	float d_min=!use_back()?displacement_min:back_displacement_min;
	//depth_tex.r<d_min-0.004
	if (displacement && hide_under_min && depth_tex.r<d_min-0.004){

		ALPHA=0.0;
		//ALBEDO=mix(ALBEDO,vec3(0.0,1.0,0.0),0.5);
	}
	if (use_back()){
		NORMAL_MAP = texture(texture_normal_back,new_uv).rgb;
	}else{
		NORMAL_MAP = texture(texture_normal,new_uv).rgb;
	}
	if (instance_custom.z==1.0){
		//NORMALMAP.x = NORMALMAP.x *-2.0;
		NORMAL_MAP.x=0.5*(NORMAL_MAP.x*-2.0+1.0)+0.5;
	}
	NORMAL_MAP_DEPTH = normal_scale;
}
