shader_type spatial;
render_mode unshaded;
// Shader generated from PixelOver (https://pixelover.io/)
// By Deakcor
//
// Copyright (c) 2020-2023 Deakcor
//
// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software and associated documentation files (the "Software"), to deal
// in the Software without restriction, including without limitation the rights
// to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
// copies of the Software, and to permit persons to whom the Software is
// furnished to do so, subject to the following conditions:
//
// The above copyright notice and this permission notice shall be included in all
// copies or substantial portions of the Software.
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
// SOFTWARE.
//
#include "include/indexation.gdshaderinc"

uniform sampler2D SCREEN_TEXTURE:hint_screen_texture;

uniform vec4 modulate:source_color = vec4(1.0);
uniform float gamma_amount:hint_range(0,1000.0) = 100.0;
uniform float bright_amount:hint_range(0,1000.0) = 100.0;
uniform float contrast_amount:hint_range(0,1000.0) = 100.0;
uniform float saturation_amount:hint_range(0,1000.0) = 100.0;
uniform float hue_amount:hint_range(0.0,100.0)=0.0;

uniform bool enable_match=false;
uniform sampler2D palette_match: source_color;

uniform sampler2D albedo_texture:source_color;
uniform float albedo_alpha=1.0;
uniform float transparency_threshold;
uniform vec3 uv1_scale = vec3(1.0);
uniform vec3 uv1_offset;

//lines
uniform bool lines_only=false;
uniform bool lines_indexed=true;


uniform bool enable_inline=false;
uniform bool inline_blend=true;
uniform bool inline_screen_border=false;
uniform float inline_width: hint_range(0.0, 10.0,1.0)=1.0;
uniform vec4 inline_color:source_color;
uniform int inline_fill; //0 color, 1 gradient
uniform sampler2D inline_gradient_texture;
uniform int inline_gradient_type = 2; //0 linear, 1 radial, 2 conic
uniform int inline_gradient_repeat = 0; //0 no, 1 yes, 2 mirror
uniform float inline_gradient_length=0.1;
uniform vec2 inline_gradient_transform_x;
uniform vec2 inline_gradient_transform_y;
uniform vec2 inline_gradient_transform_origin;

uniform bool normal_line_enable = false;
uniform bool normal_line_invert = true;
uniform vec4 normal_line_color:source_color;
uniform vec4 normal_line_secondary_color:source_color;
uniform float normal_line_threshold:hint_range(0.0,1.0) = 0.2;
uniform int normal_line_fill; //0 color, 1 gradient
uniform sampler2D normal_line_gradient_texture;
uniform int normal_line_gradient_type = 2; //0 linear, 1 radial, 2 conic
uniform int normal_line_gradient_repeat = 0; //0 no, 1 yes, 2 mirror
uniform float normal_line_gradient_length=0.1;
uniform vec2 normal_line_gradient_transform_x;
uniform vec2 normal_line_gradient_transform_y;
uniform vec2 normal_line_gradient_transform_origin;
uniform int normal_line_secondary_fill; //0 color, 1 gradient
uniform sampler2D normal_line_secondary_gradient_texture;
uniform int normal_line_secondary_gradient_type = 2; //0 linear, 1 radial, 2 conic
uniform int normal_line_secondary_gradient_repeat = 0; //0 no, 1 yes, 2 mirror
uniform float normal_line_secondary_gradient_length=0.1;
uniform vec2 normal_line_secondary_gradient_transform_x;
uniform vec2 normal_line_secondary_gradient_transform_y;
uniform vec2 normal_line_secondary_gradient_transform_origin;


uniform bool depth_line_enable = false;
uniform bool depth_line_invert = true;
uniform vec4 depth_line_color:source_color;
uniform float depth_line_threshold:hint_range(0.0,1.0) = 0.2;
uniform int depth_line_fill; //0 color, 1 gradient
uniform sampler2D depth_line_gradient_texture;
uniform int depth_line_gradient_type = 2; //0 linear, 1 radial, 2 conic
uniform int depth_line_gradient_repeat = 0; //0 no, 1 yes, 2 mirror
uniform float depth_line_gradient_length=0.1;
uniform vec2 depth_line_gradient_transform_x;
uniform vec2 depth_line_gradient_transform_y;
uniform vec2 depth_line_gradient_transform_origin;

uniform bool enable_colors_line=false;
uniform vec4 colors_line_from_color:source_color;
uniform vec4 colors_line_to_color:source_color;
uniform bool colors_line_invert = true;
uniform vec4 colors_line_color:source_color;
uniform int colors_line_fill; //0 color, 1 gradient
uniform sampler2D colors_line_gradient_texture;
uniform int colors_line_gradient_type = 2; //0 linear, 1 radial, 2 conic
uniform int colors_line_gradient_repeat = 0; //0 no, 1 yes, 2 mirror
uniform float colors_line_gradient_length=0.1;
uniform vec2 colors_line_gradient_transform_x;
uniform vec2 colors_line_gradient_transform_y;
uniform vec2 colors_line_gradient_transform_origin;

uniform int billboard_mode = 0;
uniform bool billboard_keep_scale = false;

uniform sampler2D texture_normal : hint_normal;

void vertex() {
	UV=UV*uv1_scale.xy+uv1_offset.xy;
	if (billboard_mode==1){
		MODELVIEW_MATRIX = VIEW_MATRIX * mat4(INV_VIEW_MATRIX[0],INV_VIEW_MATRIX[1],INV_VIEW_MATRIX[2],MODEL_MATRIX[3]);

	}else if (billboard_mode==2){
		MODELVIEW_MATRIX = VIEW_MATRIX * mat4(vec4(normalize(cross(vec3(0.0, 1.0, 0.0), INV_VIEW_MATRIX[2].xyz)),0.0),vec4(0.0, 1.0, 0.0, 0.0),vec4(normalize(cross(INV_VIEW_MATRIX[0].xyz, vec3(0.0, 1.0, 0.0))),0.0),MODEL_MATRIX[3]);
	}
	if (billboard_mode!=0 && billboard_keep_scale){
		//keep scale
		MODELVIEW_MATRIX = MODELVIEW_MATRIX * mat4(vec4(length(MODEL_MATRIX[0].xyz), 0.0, 0.0, 0.0),vec4(0.0, length(MODEL_MATRIX[1].xyz), 0.0, 0.0),vec4(0.0, 0.0, length(MODEL_MATRIX[2].xyz), 0.0),vec4(0.0, 0.0, 0.0, 1.0));
	}
}

vec3 hue_shift (in vec3 color, in float shift)
{
    vec3 h = vec3(0.55735)*dot(vec3(0.55735),color);

    vec3 inv_h = color-h;

    vec3 v = cross(vec3(0.55735),inv_h);

    color = inv_h*cos(shift*6.2832) + v*sin(shift*6.2832) + h;

    return vec3(color);
}

vec3 gamma(vec3 color, float g)
{
	color = clamp(pow(color, vec3(g)),vec3(0.0),vec3(1.0));
    return color;
}

mat4 brightnessMatrix( float brightness )
{
	brightness-=1.0;
    return mat4( vec4(1, 0, 0, 0),
                 vec4(0, 1, 0, 0),
                 vec4(0, 0, 1, 0),
                vec4( brightness, brightness, brightness, 1) );
}

mat4 contrastMatrix( float contrast )
{
	float t = ( 1.0 - contrast ) / 2.0;

    return mat4( vec4(contrast, 0, 0, 0),
                 vec4(0, contrast, 0, 0),
                 vec4(0, 0, contrast, 0),
                 vec4(t, t, t, 1 ));

}

mat4 saturationMatrix( float saturation )
{
    vec3 luminance = vec3( 0.3086, 0.6094, 0.0820 );

    float oneMinusSat = 1.0 - saturation;

    vec3 red = vec3( luminance.x * oneMinusSat );
    red+= vec3( saturation, 0, 0 );

    vec3 green = vec3( luminance.y * oneMinusSat );
    green += vec3( 0, saturation, 0 );

    vec3 blue = vec3( luminance.z * oneMinusSat );
    blue += vec3( 0, 0, saturation );

    return mat4( vec4(red,     0),
                 vec4(green,   0),
                 vec4(blue,    0),
                 vec4(0, 0, 0, 1));
}

vec4 apply_gradient(sampler2D tex,vec2 new_uv, float gradient_length,int gradient_type, int gradient_repeat, sampler2D gradient_texture, vec2 gradient_transform_x,vec2 gradient_transform_y,vec2 gradient_transform_origin){
	vec2 size = vec2(textureSize(tex,0));
	vec2 start = vec2(0.0);
	vec2 end = vec2(gradient_length,0);
	new_uv.y*=size.y/size.x;
	vec2 t_origin=gradient_transform_origin;
	t_origin.y*=size.y/size.x;
	mat3 trans = mat3(vec3(gradient_transform_x,0.0),vec3(gradient_transform_y,0.0),vec3(t_origin,1.0));
	new_uv=(inverse(trans)*vec3(new_uv,1.0)).xy;
	vec2 dt = end - start;
    vec2 pt = new_uv - start;
    float t = 0.0;
	if (gradient_type == 0){
		t = dot(pt, dt)/ dot(dt, dt);
	}else if (gradient_type == 1){
		t= (length(pt))/length(dt);
	}else if (gradient_type == 2){
		float a = (atan(start.x-end.x,start.y-end.y)+PI)/(PI*2.);
		float a2 = fract((atan(start.x-new_uv.x,start.y-new_uv.y)+PI)/(PI*2.)-a);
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
	return gradient_col;
}

bool inline(inout vec4 color,vec2 size,sampler2D text,vec2 uv,float falphatozero){
//	int xoffset=0;
//	if (texture(text,uv).a<0.5){
//		xoffset=-1;
//	}else if (texture(text,uv).a<0.75){
//		xoffset=-1;
//	}
	vec2 text_size = vec2(textureSize(text, 0));
	bool modified =false;
	vec2 offset = vec2(0.0);//canvas_pos/text_size;
	vec2 max_uv = vec2(1.0);//(canvas_size/text_size)+offset;
	int res = 0;
//	if (enable_mask && (!mask_only_outline || mask_only_inline)){
//		color.a=_mask(color);
//	}
	if (color.a!=0.0){
		for (float o=1.0;o<=inline_width;o+=1.0)
		{
		bool ok = false;
		for (int i=0;i<16;i++){
			float angle=PI/8.0*float(i);
			float outline = o;
			if (i%4!=0 && o==1.0){
				outline = max(0,o-1.0);
			}
			vec2 new_uv = uv + vec2(cos(angle),sin(angle)) * outline * size;
			vec4 side_color = texture(text,new_uv);
			//side_color = apply_edge_polish(side_color,text,new_uv,0,0);
//			if (enable_mask && (mask_only_inline || !mask_only_outline)){
//				side_color.a=_mask(side_color);
//			}
			bool allowed = true;//new_uv.x<=max_uv.x && new_uv.x>=offset.x && new_uv.y<=max_uv.y && new_uv.y>=offset.y;
			if (allowed || inline_screen_border){
			if (side_color.a<=falphatozero){
				ok = true;
			}
			}
		}

		//apply
		bool allowed = true;//uv.x<=max_uv.x && uv.x>=offset.x && uv.y<=max_uv.y && uv.y>=offset.y;
			if (allowed || inline_screen_border){
		if (ok){
			res = 1;
			modified = true;
		}
		}
		}
	}
	if (res==1){
			vec4 _color=inline_color;
			if (inline_fill==1){
				_color=apply_gradient(text,uv,inline_gradient_length,inline_gradient_type,inline_gradient_repeat,inline_gradient_texture,inline_gradient_transform_x,inline_gradient_transform_y,inline_gradient_transform_origin);

			}
			if (inline_blend){
				float a = color.a;
				color=mix(color,_color,_color.a);
				color.a=a;
			}else{
				color=_color;
			}
		}
	return modified;
}

int colors_line(vec4 color,vec2 ps,sampler2D text,vec2 uv){
	float a;
	int res = 0;
//	if (enable_mask && (mask_only_outline || !mask_only_inline)){
//		color.a=_mask(color);
//	}
	bool modified =false;
	vec2 text_size = vec2(textureSize(text, 0));
	vec2 offset = vec2(0.0);//canvas_pos/text_size;
	vec2 max_uv = vec2(1.0);//(canvas_size/text_size)+offset;
	vec4 from_color = colors_line_invert?colors_line_to_color:colors_line_from_color;
	vec4 to_color = colors_line_invert?colors_line_from_color:colors_line_to_color;

	if (distance(color.rgb,from_color.rgb)<0.1 && color.a>0.0){
	for (float o=1.0;o<=1.0;o+=1.0)
	{

		bool ok = false;
		for (int i=0;i<16;i++){
			float angle=PI/8.0*float(i);
			float outline = o;
			if (i%4!=0 && o==1.0){
				outline = max(0,o-1.0);
			}
			vec2 new_uv = uv + vec2(cos(angle),sin(angle)) * -outline * ps;
			vec4 side_color = texture(text,new_uv);
			//side_color = apply_edge_polish(side_color,text,new_uv,1,0);
			side_color = apply_palette(side_color,text,new_uv,new_uv);
			if (enable_match){
				side_color.rgb=_match_palettes(side_color,palette,palette_match).rgb;
			}


			if (distance(side_color.rgb,to_color.rgb)<0.1 && side_color.a>0.0){
				ok = true;
			}

		}

		//apply

		if (ok){
			res = 1;
			modified = true;
		}

	}
	}
	if (!modified){
		res = 0;
	}
	return res;
}

bool apply_lines(inout vec4 color, sampler2D tex, vec2 uv){
	bool line_applied=false;
	vec2 ps = 1.0/vec2(textureSize(tex,0));
	if (enable_inline){
		line_applied = inline(color,ps,tex,uv,0.0) || line_applied;
	}
	if (enable_colors_line){

		int res=colors_line(color,ps,tex,uv);
		if (res==1){
			vec4 _color=colors_line_color;
			if (colors_line_fill==1){
				_color=apply_gradient(tex,uv,colors_line_gradient_length,colors_line_gradient_type,colors_line_gradient_repeat,colors_line_gradient_texture,colors_line_gradient_transform_x,colors_line_gradient_transform_y,colors_line_gradient_transform_origin);

			}
			if (true){
				float a = color.a;
				color=mix(color,_color,_color.a);
				color.a=a;
			}else{
				color=_color;
			}
			line_applied=true;
		}
	}
	return false;
}

void fragment(){
	vec4 color = texture(SCREEN_TEXTURE,SCREEN_UV);
	color = color * modulate;
    color = brightnessMatrix( bright_amount/100.0 ) *
        		contrastMatrix( contrast_amount/100.0 ) *
        		saturationMatrix( saturation_amount/100.0 ) *
        		color;
	color.rgb=gamma(color.rgb,gamma_amount/100.0);
	color.rgb=hue_shift(color.rgb,hue_amount/100.0);
	color = clamp(color,vec4(0.0),vec4(1.0));

	vec4 color_adjusted = color;

	bool line_applied = false;

	if (lines_indexed){
		line_applied=apply_lines(color,SCREEN_TEXTURE,SCREEN_UV);
	}

	color=apply_palette(color,SCREEN_TEXTURE,SCREEN_UV,SCREEN_UV);
	if (enable_match){
		color.rgb=_match_palettes(color,palette,palette_match).rgb;
	}

	if (!lines_indexed){
		line_applied=apply_lines(color,SCREEN_TEXTURE,SCREEN_UV);
	}

	if (!line_applied && lines_only){
		color=vec4(0.0);
	}

	ALBEDO=color.rgb;
	ALPHA=albedo_alpha*texture(albedo_texture,UV).a>transparency_threshold?1.0:0.0;
	//ALPHA_SCISSOR=transparency_threshold;
}