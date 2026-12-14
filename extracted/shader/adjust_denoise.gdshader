//Palette recolor and dithering shader by Deakcor
shader_type canvas_item;

#include "include/indexation.gdshaderinc"
#include "include/colors.gdshaderinc"
#include "include/pixel_scaling.gdshaderinc"
#include "include/textures_depth_ordered.gdshaderinc"

uniform bool denoise = false;
uniform float denoise_sigma = 5.0;
uniform float denoise_ksigma = 2.0;
uniform float denoise_threshold = 0.1;

uniform bool omniscale = false;

uniform bool wave = false;
uniform float wave_time:hint_range(0,100);
uniform float wave_frequency = 2.0;
uniform float wave_amplitude = 0.05;
uniform bool wave_wrap = true;
uniform float wave_angle:hint_range(0,360);

uniform int tiled_mode:hint_range(0,3);
uniform vec2 tile_size;
uniform float tile_opacity:hint_range(0,1)=0.25;

uniform bool shockwave;
uniform vec2 shockwave_pos;
uniform float shockwave_time:hint_range(0,100);
uniform float shockwave_size:hint_range(0,100)=10;
uniform float shockwave_amplitude:hint_range(0,100)=10.0;

uniform int alphatozero:hint_range(0,100)=25;
uniform bool semi_opacity=false;

uniform vec2 canvas_size;
uniform vec2 canvas_pos;

uniform bool has_clipping_mask;
uniform bool clipping_mask_invert;
uniform sampler2D clipping_mask_vp;

uniform int remove_edges=0;
uniform int remove_internal_edges=0;

uniform bool enable_mask=false;
uniform bool mask_only_outline=false;
uniform bool mask_only_inline=false;
uniform sampler2D palette_mask: source_color;

uniform bool enable_match=false;
uniform sampler2D palette_match: source_color;


float _mask(vec4 color){
	if (color.a>0.0){
		vec3 colornoa=(color.rgb);
		vec2 palette_size=vec2(textureSize(palette_mask, 0));
		if (palette_size.x>=1.0){
			vec2 pixel_size = 1.0 / palette_size;
			for (float pos=0.0;pos<palette_size.x;pos+=pixel_size.x/2.0){
				vec4 acolorpalette=texture(palette_mask,vec2(pos,0.0));
				if (acolorpalette.a>0.0){
					vec3 colorpalette=(acolorpalette.rgb);

					if (distance(colorpalette,colornoa)<0.01){
						return 0.0;
					}
				}
			}
		}

	}
	return color.a;
}


vec2 polar_coordinates(vec2 uv, vec2 center, float zoom, float repeat)
{
	vec2 dir = uv - center;
	float radius = length(dir) * 2.0;
	float angle = atan(dir.y, dir.x) * 1.0/(3.1416 * 2.0);
	return mod(vec2(radius * zoom, angle * repeat), 1.0);
}

vec2 apply_shockwave(vec2 uv, vec2 max_uv, vec2 offset){
	vec2 uv_d = uv;

		if (tiled_mode>0){
			if (tiled_mode==1 || tiled_mode==3){
				uv_d.x= fposmod(uv_d.x-offset.x,max_uv.x)+offset.x;
			}
			if (tiled_mode>=2){
				uv_d.y= fposmod(uv_d.y-offset.y,max_uv.y)+offset.y;
			}




		}
		uv_d/=max_uv;
		vec2 pos = shockwave_pos/100.0+offset/max_uv;
		vec2 offsets[] = {vec2(0.0),vec2(0,1.0),vec2(0,-1.0),vec2(1.0,0.0),vec2(-1.0,0.0),vec2(-1.0,-1.0),vec2(1.0,1.0),vec2(1.0,-1.0),vec2(-1.0,1.0)};
		float s = shockwave_size/100.0;
		float t = shockwave_time/100.0;
		float a = shockwave_amplitude/100.0;
		for (int i=0; i<(tiled_mode==0?1:offsets.length());i++){
			//vec2 polar_uv = polar_coordinates(uv_d, offsets[i], 0.5, 1.0);
			if ((tiled_mode==1 && offsets[i].y==0.0)||(tiled_mode==2 && offsets[i].x==0.0) || tiled_mode==0 || tiled_mode==3){
				vec2 p = offsets[i]+pos;
				float d = distance(uv_d, p);
				if ( (d <= (t + s)) && (d >= (t - s)) )
				  {
				    float diff = (d - t);
				    float powDiff = 1.0 - pow(abs(diff*1.0/s), a);
				    float diffTime = diff  * powDiff;
				    vec2 diffUV = normalize(uv - p);
					vec2 dis = (diffUV * diffTime);
				    uv += dis;

				  }
			}

		}
	return uv;
}

vec2 apply_water(vec2 uv, vec2 max_uv){
	vec2 tiled_uvs = uv/max_uv;
	//(text_size/canvas_size*UV).x
	vec2 wave_uv_offset=vec2(0.0);
	float a = fposmod(wave_angle,360)*PI/180.0;
	float dir;
	if (a<=PI/4.0 || (a>=3.0*PI/4.0 && a<=5.0*PI/4.0) || (a>=7.0*PI/4.0)){
		dir = (tan(a))*tiled_uvs.y + tiled_uvs.x;
	}else{
		dir = tiled_uvs.y + (1.0/tan(a))*tiled_uvs.x;
	}
	wave_uv_offset.x = sin(wave_time/100.0*PI*2.0 + (dir)*PI*2.0 * wave_frequency);
	wave_uv_offset.y = cos(wave_time/100.0*PI*2.0 + (dir)*PI*2.0 * wave_frequency);
	return uv + wave_uv_offset * wave_amplitude/5000.0;
}

vec4 smart_denoise(sampler2D tex, vec2 uv, float sigma, float kSigma, float threshold){
	//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
	//  Copyright (c) 2018-2019 Michele Morrone
	//  All rights reserved.
	//
	//  https://michelemorrone.eu - https://BrutPitt.com
	//
	//  me@michelemorrone.eu - brutpitt@gmail.com
	//  twitter: @BrutPitt - github: BrutPitt
	//
	//  https://github.com/BrutPitt/glslSmartDeNoise/
	//
	//  This software is distributed under the terms of the BSD 2-Clause license
	//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
	float radius = round(kSigma*sigma);
    float radQ = radius * radius;

    float invSigmaQx2 = .5 / (sigma * sigma);      // 1.0 / (sigma^2 * 2.0)
    float invSigmaQx2PI = 0.31830988618379067153776752674503 * invSigmaQx2;    // 1.0 / (sqrt(PI) * sigma)

    float invThresholdSqx2 = .5 / (threshold * threshold);     // 1.0 / (sigma^2 * 2.0)
    float invThresholdSqrt2PI = 0.39894228040143267793994605993439 / threshold;   // 1.0 / (sqrt(2*PI) * sigma)

    vec4 centrPx = sub_layer_count>0 ? get_depth_ordered_color(tex, uv, 1) : texture(tex,uv); // own texture no dark viewport fix
    float zBuff = 0.0;
    vec4 aBuff = vec4(0.0);
	vec2 size = vec2(textureSize(tex, 0));
	for(float x=-radius; x <= radius; x++) {
        float pt = sqrt(radQ-x*x);  // pt = yRadius: have circular trend
        for(float y=-pt; y <= pt; y++) {
            vec2 d = vec2(x,y);

            float blurFactor = exp( -dot(d , d) * invSigmaQx2 ) * invSigmaQx2PI;

            vec4 walkPx =  sub_layer_count>0 ? get_depth_ordered_color(tex,uv+d/size, 1) : texture(tex,uv+d/size); // own texture no dark viewport fix
            vec4 dC = walkPx-centrPx;
            float deltaFactor = exp( -dot(dC, dC) * invThresholdSqx2) * invThresholdSqrt2PI * blurFactor;

            zBuff += deltaFactor;
            aBuff += deltaFactor*walkPx;
        }
    }
    return aBuff/zBuff;
}

void fragment(){
	vec4 color=texture(TEXTURE,UV);

	vec2 new_uv = UV;
	vec2 text_size = vec2(textureSize(TEXTURE, 0));
	//not use canvas pos and size anymore
	vec2 max_uv = vec2(1.0);//(canvas_size/text_size);
	vec2 offset = vec2(0.0);//canvas_pos/text_size;
	if (tiled_mode>0){
		max_uv = tile_size/text_size;
		offset = (canvas_pos-tile_size/2.0)/text_size;
	}
	if (shockwave){
		new_uv=apply_shockwave(new_uv,max_uv,offset);
	}
	if (wave){
		new_uv=apply_water(new_uv,max_uv);
	}

	if (tiled_mode>0){
			if (tiled_mode==1 || tiled_mode==3){
				new_uv.x= fposmod(new_uv.x-offset.x,max_uv.x)+offset.x;
			}
			if (tiled_mode>=2){
				new_uv.y= fposmod(new_uv.y-offset.y,max_uv.y)+offset.y;
			}

		}

	if (new_uv.x>0.0 && new_uv.x<1.0 && new_uv.y>0.0 && new_uv.y<1.0){
		//color = texture(TEXTURE, new_uv);
		color = get_depth_ordered_color(TEXTURE, new_uv, 1);
		if (wave && omniscale && sub_layer_count==0){
			color = omni_scale(TEXTURE, new_uv, TEXTURE_PIXEL_SIZE);
			if (color.a>0.0){
				color.rgb/=color.a; //fix darker transparent
			}
		}
		if (denoise){
			color=smart_denoise(TEXTURE,new_uv,denoise_sigma,denoise_ksigma,denoise_threshold);
			if (color.a>0.0){
				color.rgb/=color.a; //fix darker transparent
			}
		}
		color = apply_color_adjustment(color);
	}else{
		color = vec4(0.0);
	}


	// index
	float falphatozero = clamp(float(alphatozero)/100.0,0.01,0.99);

	if (color.a<falphatozero){
		color.a=0.0;
	}else{
		if (!semi_opacity){
			color.a=1.0;
		}
	}
	color=apply_palette(color,TEXTURE,new_uv,UV);

	if (has_clipping_mask){
		vec4 cm_color = texture(clipping_mask_vp,new_uv);
		color.a = mix(0,color.a,cm_color.a);
	}

	if (enable_match){
		color.rgb=_match_palettes(color,palette,palette_match).rgb;
	}
	if (enable_mask && !mask_only_outline && !mask_only_inline){
		color.a=_mask(color);
	}
//	new_uv=(new_uv-offset)/max_uv;
//	color = vec4(new_uv.x,new_uv.y,0.0,1.0);

//	if (tiled_mode>0){
//		vec2 tile_uv = (UV-offset)/max_uv;
//		//color=vec4(tile_uv.x,tile_uv.y,tile_uv.y,1.0);
//		tile_uv.x = round(abs(tile_uv.x-0.5));
//		tile_uv.y=round(abs(tile_uv.y-0.5));
//		color.a=max(0,color.a-max(0,max(tile_uv.x,tile_uv.y)-1.0)*tile_opacity);
//
//	}
	COLOR = color;
}