shader_type spatial;
render_mode unshaded, cull_disabled,depth_prepass_alpha;
uniform vec4 albedo : source_color;
uniform sampler2D texture_albedo : source_color;
uniform float specular;
uniform float metallic;
uniform float roughness : hint_range(0,1);
uniform float point_size : hint_range(0,128);
uniform sampler2D texture_normal : hint_normal;
uniform float normal_scale : hint_range(-16,16);
uniform vec3 uv1_scale;
uniform vec3 uv1_offset;
uniform vec3 uv2_scale;
uniform vec3 uv2_offset;

uniform int billboard_mode = 0;
uniform bool billboard_keep_scale = false;

uniform vec2 plan_size=vec2(2.0);
uniform sampler2D texture_depth ;
uniform bool use_spritesheet = false;
uniform vec2 texture_subsize = vec2(0.0);
uniform bool displacement = false;
uniform float displacement_min = 0.0;
uniform float back_displacement_min = 0.0;
uniform float displacement_scale =  1.0;
uniform float displacement_back_scale =  1.0;
uniform int displacement_back_mode = 0; //0 none, 1 same image, 2 different image
uniform int displacement_mode = 2; //0 nothing, 1 min no alpha, 2 max no alpha, 3 mean no alpha, 4 min with alpha
uniform bool displacement_between_pixels=false;
uniform float meter_to_pixel=32.0; //when you display your 3D model, define how many pixels is 1m.

uniform bool hide_under_min = true;

uniform sampler2D texture_back:source_color;
uniform sampler2D texture_depth_back;
uniform sampler2D texture_normal_back:hint_normal;

varying vec4 instance_custom;

bool use_back(){
	return displacement && instance_custom.z==1.0 && displacement_back_mode==2;
}

float compute_depth(vec2 uv, sampler2D tex, sampler2D tex_depth){
	float depth=-1.0;//texture(texture_depth,UV).r;
	vec2 depth_ps=vec2(textureSize(tex_depth,0));
	vec2 text_ps=vec2(textureSize(tex,0));
	vec2 text_ps_subsize=use_spritesheet?text_ps*texture_subsize:text_ps;

	float default_size=min(text_ps_subsize.x,text_ps_subsize.y)/meter_to_pixel;
	float scale=!use_back()?displacement_scale:displacement_back_scale;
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
	float result = default_size*scale*(depth-d_min);
	if (true){
		result = max(0.0,result);
	}
	return result;
}

vec3 get_displaced_normal(vec2 uv, sampler2D tex, sampler2D tex_depth) {
	vec2 depth_ps=1.0/vec2(textureSize(tex_depth,0));

	float scale = meter_to_pixel;

	float t = compute_depth(uv + vec2(depth_ps * vec2(0.0, 1.0)), tex, tex_depth)*scale;
	float r = compute_depth(uv + vec2(depth_ps * vec2(1.0, 0.0)), tex, tex_depth)*scale;
	float l = compute_depth(uv + vec2(depth_ps * vec2(-1.0, 0.0)), tex, tex_depth)*scale;
	float b = compute_depth(uv + vec2(depth_ps * vec2(0.0, -1.0)), tex, tex_depth)*scale;
	if (instance_custom.z==1.0){
		return -normalize(vec3(2.0 * (l - r), 2.0 * (b - t), -4.0));
	}
	return -normalize(vec3(2.0 * (r - l), 2.0 * (b - t), -4.0));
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
	if (billboard_mode!=0 && billboard_keep_scale){
		//keep scale
		MODELVIEW_MATRIX = MODELVIEW_MATRIX * mat4(vec4(length(MODEL_MATRIX[0].xyz), 0.0, 0.0, 0.0),vec4(0.0, length(MODEL_MATRIX[1].xyz), 0.0, 0.0),vec4(0.0, 0.0, length(MODEL_MATRIX[2].xyz), 0.0),vec4(0.0, 0.0, 0.0, 1.0));
	}
	if (use_spritesheet){
		UV = UV*texture_subsize+INSTANCE_CUSTOM.xy;
	}
	if (displacement){
		vec2 vertex_uv=get_vertex_uv(VERTEX);
		vertex_uv=vertex_uv*uv1_s+uv1_o;
		VERTEX.z = use_back()?compute_depth(vertex_uv,texture_back,texture_depth_back):compute_depth(vertex_uv,texture_albedo,texture_depth);
		if (use_back()){
			NORMAL = get_displaced_normal(uv,texture_back,texture_depth_back);
		}else{
			NORMAL = get_displaced_normal(uv,texture_albedo,texture_depth);
		}
//		 TANGENT = cross( NORMAL, vec3(0,0,1) );
//		 if( pow(TANGENT.x,2)+pow(TANGENT.y,2)+pow(TANGENT.z,2)==0.0) {
//		   TANGENT = cross( NORMAL, vec3(0,1,0) );
//		 }

	}
}
//-1,1 to 0,1
vec3 rerange(vec3 a){
	return (a+vec3(1.0))*vec3(0.5);
}
//0,1 to -1,1
vec3 unrange(vec3 a){
	return (a*vec3(2.0))-vec3(1.0);
}

vec3 get_normal(sampler2D tex, vec2 uv, mat3 TBN){
	vec3 normal_map = texture(tex,uv).rgb;
	if (instance_custom.z==1.0){
		//normal_map.x=normal_map.x*-2.0;
		normal_map.x=0.5*(normal_map.x*-2.0+1.0)+0.5;
	}
	normal_map = unrange(normal_map);
	vec3 world_normal = normalize(TBN * normal_map);
	return rerange(world_normal);
}

void fragment() {
    mat3 TBN = mat3(TANGENT, BINORMAL, NORMAL);
	vec4 albedo_tex = texture(texture_albedo,UV);
	vec4 depth_tex = texture(texture_depth,UV);
	if (use_back()){
		albedo_tex = texture(texture_back,UV);
		depth_tex = texture(texture_depth_back,UV);
	}
	float a=albedo_tex.a;
	if (use_back()){
		ALBEDO = get_normal(texture_normal_back,UV,TBN);
	}else{
		ALBEDO = get_normal(texture_normal,UV,TBN);
	}

	ALPHA = a<=0.0?0.0:1.0;

	ALBEDO = mix(pow((ALBEDO + vec3(0.055)) * (1.0 / (1.0 + 0.055)), vec3(2.4)), ALBEDO * (1.0 / 12.92), lessThan(ALBEDO, vec3(0.04045)));

	float d_min=!use_back()?displacement_min:back_displacement_min;
	if (displacement && hide_under_min && depth_tex.r<d_min-0.004){
		ALPHA=0.0;
	}
}
