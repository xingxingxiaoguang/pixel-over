shader_type canvas_item;

#include "include/pixel_scaling.gdshaderinc"
#include "include/blending_modes.gdshaderinc"
#include "include/utils.gdshaderinc"

global uniform int g_render_mode; // 0=Color, 1=Normal, 2=Depth

uniform sampler2D normal_map : hint_normal;
uniform sampler2D depth_map  : hint_default_white;
uniform float depth_scale    : hint_range(0.0, 1.0) = 1.0;

uniform sampler2D dissolve_texture : source_color;
uniform float dissolve_value : hint_range(0,1) = 1.0;

uniform float gamma_amount = 100.0;
uniform float bright_amount = 100.0;
uniform float contrast_amount = 100.0;
uniform float saturation_amount = 100.0;
uniform float hue_amount:hint_range(0.0,100.0)=0.0;


uniform vec2 top_left;
uniform vec2 top_right;
uniform vec2 bottom_left;
uniform vec2 bottom_right;

uniform bool wave = false;
uniform vec2 time = vec2(0.0, 0.0);
uniform vec2 offset_factor = vec2(1.0, 1.0);
uniform vec2 amplitude = vec2(1, 1);
uniform bool wrap = true;

uniform bool shape_square = false;
uniform float corner_radius:hint_range(0.0,100.0);
uniform bool symetric_radius=true;
uniform vec2 shape_size;

uniform int fill; //0 no, 1 color
uniform vec4 fill_color:source_color=vec4(1.0);
uniform float fill_interpolation=1.0;

uniform sampler2D gradient_texture;
uniform int gradient_type = 2; //0 linear, 1 radial, 2 conic
uniform int gradient_repeat = 0; //0 no, 1 yes, 2 mirror
uniform float gradient_length=0.1;
uniform mat3 gradient_transform;
uniform vec2 gradient_transform_x;
uniform vec2 gradient_transform_y;
uniform vec2 gradient_transform_origin;
uniform vec2 texture_size;

uniform bool sharp_bilinear = true;
uniform int pixel_scaling=0; //0 none, 1 omniscale, 2 rotsprite

uniform vec2 object_scale=vec2(1.0);

uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, filter_nearest;

uniform bool use_vertex_pos_for_gradient = false;
varying vec2 vertex_pos;

vec4 square_rounded(vec2 uv, float width, float radius){
	if (symetric_radius){
		if (shape_size.x>shape_size.y){
			if (uv.x<0.5){
				uv.x*=float(shape_size.x)/float(shape_size.y);
				uv.x=min(uv.x,0.5);
			}else if (uv.x>0.5){
				uv.x=(1.0-uv.x)*float(shape_size.x)/float(shape_size.y);
				uv.x=1.0-uv.x;
				uv.x=max(uv.x,0.5);
			}

		}
		if (shape_size.x<shape_size.y){
			if (uv.y<0.5){
				uv.y*=float(shape_size.y)/float(shape_size.x);
				uv.y=min(uv.y,0.5);
			}else if (uv.y>0.5){
				uv.y=(1.0-uv.y)*float(shape_size.y)/float(shape_size.x);
				uv.y=1.0-uv.y;
				uv.y=max(uv.y,0.5);
			}

		}
	}
	uv = uv * 2.0 - 1.0;
	radius=min(radius,0.9999);
//	if (radius >= 0.5){
//		vec2 abs_uv = abs(uv.xy);
//		float square = step(width, max(abs_uv.x, abs_uv.y));
//		return vec4(vec3(square), 1.0);
//	}
	radius *= width; // make radius go from 0-1 instead of 0-width
	vec2 abs_uv = abs(uv.xy) - radius;
	vec2 dist = vec2(max(abs_uv.xy, 0.0));
	float square = step(width - radius, length(dist));
	//square = min(square,square2);
	return vec4(vec3(length(dist)), 1.0-square);
}

float mycross( in vec2 a, in vec2 b ) { return a.x*b.y - a.y*b.x; }

vec2 invBilinear( in vec2 p, in vec2 a, in vec2 b, in vec2 c, in vec2 d )
{
   vec2 res = vec2(-1.0);

    vec2 e = b-a;
    vec2 f = d-a;
    vec2 g = a-b+c-d;
    vec2 h = p-a;

    float k2 = mycross( g, f );
    float k1 = mycross( e, f ) + mycross( h, g );
    float k0 = mycross( h, e );

    // if edges are parallel, this is a linear equation. Do not this test here though, do
    // it in the user code
    if( abs(k2)<0.001 )
    {
        float v = -k0/k1;
        float u  = (h.x*k1+f.x*k0) / (e.x*k1-g.x*k0);
        if( v>0.0 && v<1.0 && u>0.0 && u<1.0 )  res = vec2( u, v );
    }
	else
    {
        // otherwise, it's a quadratic
        float w = k1*k1 - 4.0*k0*k2;
        if( w<0.0 ) return vec2(-1.0);
        w = sqrt( w );

        float ik2 = 0.5/k2;
        float v = (-k1 - w)*ik2; if( v<0.0 || v>1.0 ) v = (-k1 + w)*ik2;
        float u = (h.x - f.x*v)/(e.x + g.x*v);
        if( u<0.0 || u>1.0 || v<0.0 || v>1.0 ) return vec2(-1.0);
        res = vec2( u, v );
    }

    return res;
}

vec2 deformation_new_uv(vec2 uv){
	vec2 top_leftUV = top_left/100.0;
	vec2 top_rightUV = (vec2(1.0,0.0)-top_right/100.0*vec2(1.0,-1.0));
	vec2 bottom_rightUV = (vec2(1.0,1.0)-bottom_right/100.0);
	vec2 bottom_leftUV = (vec2(0.0,1.0)+ bottom_left/100.0*vec2(1.0,-1.0));
	vec2 newUV = invBilinear(uv,top_leftUV,top_rightUV,bottom_rightUV,bottom_leftUV);
	return newUV;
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

varying vec4 v_vertex_color;

void vertex() {
	v_vertex_color = COLOR;
	vertex_pos = VERTEX;
//	vec2 newUV = calc_new_uv(UV);
//	VERTEX *= 3.0;
//	VERTEX-=0.5/TEXTURE_PIXEL_SIZE;
}

void fragment() {
	vec2 uv = UV;//*3.0-0.5;
	vec4 c = texture(TEXTURE, uv);
    vec3  normal = texture(normal_map, UV).rgb;
    float depth  = texture(depth_map,  UV).r * depth_scale;

	vec2 newUV = uv;
	if (top_left!=vec2(0.0) || top_right!=vec2(0.0) || bottom_left!=vec2(0.0) || bottom_right != vec2(0.0)){
		newUV = deformation_new_uv(uv);
	}

	if (newUV == vec2(-1.0,-1.0)){
		c = vec4(0.0);
	}else{
		vec2 new_uv = newUV;
//		if (wave){
//			vec2 tiled_uvs = newUV;
//
//		vec2 wave_uv_offset;
//		float PI = 3.141593;
//		wave_uv_offset.x += sin(time.x/100.0*PI*2.0 + (tiled_uvs.x + tiled_uvs.y)*PI*2.0 * offset_factor.x);
//		wave_uv_offset.y += cos(time.y/100.0*PI*2.0 + (tiled_uvs.x + tiled_uvs.y)*PI*2.0 * offset_factor.y);
//
//		new_uv = tiled_uvs + wave_uv_offset * amplitude/1000.0;
//		if (wrap){
//
//			new_uv.x= fposmod(new_uv.x,1.0);
//			new_uv.y= fposmod(new_uv.y,1.0);
//
//		}
//		}

		c = sharp_bilinear?texturePointSmooth(TEXTURE, new_uv):texture(TEXTURE, new_uv);

		c = pixel_scale(pixel_scaling, c, TEXTURE, new_uv);

		if (shape_square){
			vec4 color =square_rounded(new_uv,1.0,1.0-corner_radius/100.0);
			c = color;
			if (fill==0){
				c = vec4(0.0);
			}
		}


		if (fill==1){
			c.rgb = mix(c.rgb,fill_color.rgb,fill_interpolation);
			c.a = min(fill_color.a,c.a);
		}else if (fill == 2){
			vec2 size = texture_size;
			vec2 start = vec2(0.0);
			vec2 end = vec2(gradient_length,0);
			//new_uv.y*=size.y/size.x;
			//new_uv*=texture_size;//put uv in realsize
			vec2 t_origin=gradient_transform_origin;
			//t_origin.y*=size.y/size.x;
			mat3 trans = mat3(vec3(gradient_transform_x,0.0),vec3(gradient_transform_y,0.0),vec3(t_origin,1.0));
			//need put uv (1,1) to true axe ratio
			vec2 curr_pos=vertex_pos;
			if (!use_vertex_pos_for_gradient){
				curr_pos = new_uv*texture_size;
			}
			curr_pos=(inverse(trans)*vec3(curr_pos,1.0)).xy;
			vec2 dt = end - start;
		    vec2 pt = curr_pos - start;
		    float t = 0.0;
			if (gradient_type == 0){
				t = dot(pt, dt)/ dot(dt, dt);
			}else if (gradient_type == 1){
				t= (length(pt))/length(dt);
			}else if (gradient_type == 2){
				float a = (atan(start.x-end.x,start.y-end.y)+PI)/(PI*2.);
				float a2 = fract((atan(start.x-curr_pos.x,start.y-curr_pos.y)+PI)/(PI*2.)-a);
				t = a2+mix(0.0005/length(pt),0.,a2);
			}
			if (gradient_repeat==0){
				t = clamp(t,0.0,1.0);
			}else if (gradient_repeat==1){
				t = fposmod(t,1.0);
			}else if (gradient_repeat==2){
				t = abs(t);
				t = fmod(t, 2.0);
				if (t > 1.0) {
					t = 2.0 - t;
				}
			}

			vec4 gradient_col = texture(gradient_texture,vec2(t,0));
			c.rgb = mix(c.rgb,gradient_col.rgb,fill_interpolation);
			c.a = min(gradient_col.a,c.a);
			//c.rgb=vec3(new_uv,0.0);
		}
//		vec4 noise_texture = texture(dissolve_texture, new_uv);
//    	c.a *= floor(dissolve_value + min(1, noise_texture.x));
		//COLOR = new_uv.x >= 0.0 && new_uv.x <= 1.0 ? vec4(new_uv, 0.0, 1.0) : vec4(vec3(0.0), 1.0);



	}
	
	
	vec4 screenColor = texture(SCREEN_TEXTURE, SCREEN_UV);
	vec4 final_color = apply_blending(v_vertex_color * clamp(c,vec4(0.0),vec4(1.0)), screenColor);
	
	float balpha = 1.0;
	if (final_color.a == 0.0){
		balpha = 0.0;
	}
	if (g_render_mode == 1) {
        COLOR = vec4(normal, balpha);
    } else if (g_render_mode == 2) {
        COLOR = vec4(vec3(depth), balpha);
    } else {
        COLOR = final_color;
    }
}
