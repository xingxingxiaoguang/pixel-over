//pixel art line shader by Deakcor
shader_type canvas_item;

#include "include/indexation.gdshaderinc"

uniform bool enable=true;

//lines
uniform bool lines_only=false;
uniform bool lines_indexed=true;


uniform bool enable_inline=true;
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

uniform vec4 ignore_color:source_color;

uniform bool enable_outline=false;
uniform vec4 outline_color:source_color;
uniform bool outline_screen_border=false;
uniform float outline_width: hint_range(0.0, 10.0,1.0)=1.0;
uniform int outline_fill; //0 color, 1 gradient
uniform sampler2D outline_gradient_texture;
uniform int outline_gradient_type = 2; //0 linear, 1 radial, 2 conic
uniform int outline_gradient_repeat = 0; //0 no, 1 yes, 2 mirror
uniform float outline_gradient_length=0.1;
uniform vec2 outline_gradient_transform_x;
uniform vec2 outline_gradient_transform_y;
uniform vec2 outline_gradient_transform_origin;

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

uniform bool normal_line_enable = true;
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


uniform bool depth_line_enable = true;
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

uniform int tiled_mode:hint_range(0,3);
uniform vec2 tile_size;
uniform float tile_opacity:hint_range(0,1)=0.25;

uniform bool enable_match=false;
uniform sampler2D palette_match: source_color;

uniform bool enable_mask=false;
uniform bool mask_only_outline=false;
uniform bool mask_only_inline=false;
uniform sampler2D palette_mask: source_color;

uniform int remove_edges=0;
uniform int remove_internal_edges=0;

uniform vec2 canvas_size;
uniform vec2 canvas_pos;

uniform sampler2D viewport_buffer;
uniform sampler2D viewport_depth_buffer;

varying vec2 max_uv;
varying vec2 offset;


vec4 apply_gradient(vec2 size,vec2 new_uv, float gradient_length,int gradient_type, int gradient_repeat, sampler2D gradient_texture, vec2 gradient_transform_x,vec2 gradient_transform_y,vec2 gradient_transform_origin){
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

vec4 fix_edge_color(vec4 color, int mode, int view){
	if (mode==1 && view==0){
		color.rgb=enable_palette?_palette(color,0,0).rgb:color.rgb;
	}
	if (view==1){
		color.a = (color.rgb==vec3(0.0))?0.0:color.a;
	}
	return color;
}

bool test_edge_polish(vec4 color, vec4 last_color, int mode){
	if (mode==0){
		return (color.a==0.0);
	}else if (mode == 1){
		return (distance(color,last_color)<0.2 && last_color!=vec4(0.0));
	}
	return false;
}


// mode 0 edge, 1 internal edge // view 0 preview, 1 normal, 2 depth
vec4 apply_edge_polish(vec4 color,sampler2D text,vec2 uv,int mode, int view){
	vec2 text_size = vec2(textureSize(text, 0));
	int edges = remove_edges;
	if (mode == 1){
		edges = remove_internal_edges;
	}
	if (edges>0 && color.a!=0.0){
		mat3 mat = mat3(0.0);
		int sides[]={0,0};
		int i=0;
		bool valid=true;
		vec4 last_side_color=vec4(0.0);
		//i=0 check line x, i=1 check line y
		while (i<2){
			sides[0]=0;
			sides[1]=0;
			valid=true;
			last_side_color=vec4(0.0);
			//move along line
			for(int s = 0; s <= edges; s++)
			{
				if (valid){
					//check each side
					for (int k=-1;k<=1;k++){
						if (k!=0){
							int j=s*k;
							ivec2 side;
							ivec2 other_side;
							if (i==0){
								side=ivec2(1,0);
								other_side=ivec2(0,1);
							}else{
								side=ivec2(0,1);
								other_side=ivec2(1,0);
							}

							vec2 side_uv = uv+(1.0/text_size)*vec2(j*side);
							vec4 side_color = texture(text,side_uv);
							//side_color=fix_edge_color(side_color,mode,view);
							vec2 other_side_uv = uv+(1.0/text_size)*vec2(j*side+other_side);
							vec4 other_side_color = texture(text,other_side_uv);
							//other_side_color=fix_edge_color(other_side_color,mode,view);
							vec2 other_side_uv2 = uv+(1.0/text_size)*vec2(j*side-other_side);
							vec4 other_side_color2 = texture(text,other_side_uv2);
							//other_side_color2=fix_edge_color(other_side_color2,mode,view);

							vec4 side_colors[] = {side_color,other_side_color,other_side_color2};
							int n=0;

							while (n<3 && last_side_color==vec4(0.0)){
								if (distance(color,side_colors[n])>0.3 && side_colors[n]!=vec4(0.0)){
									last_side_color=side_colors[n];
								}
								n+=1;
							}


							int a=0;
							if (k>0){
								a=1;
							}
							if (test_edge_polish(side_color,last_side_color,mode)){
								if (j!=0){

									if (sides[a]==0){
										sides[a]=s;
									}else{
										sides[a]=min(sides[a],s);
									}
									int cmax=edges+1;
									if (sides[0]+sides[1]<=cmax && sides[0]>=1 && sides[1]>=1){
										if (mode==0){
											return vec4(0.0);
										}else if (mode==1){
											vec2 side_uv1 = uv+(1.0/text_size)*vec2(sides[1]*side+side);
											vec4 side_color1 = texture(text,side_uv);
											//side_color1=fix_edge_color(side_color1,mode,view);
											vec2 side_uv2 = uv+(1.0/text_size)*vec2(-sides[0]*side-side);
											vec4 side_color2 = texture(text,side_uv2);
											//side_color2=fix_edge_color(side_color2,mode,view);
											if (distance(color,side_color1)>0.3 && distance(color,side_color2)>0.3){
												return last_side_color;
											}else{
												valid=false;
											}
											return last_side_color;

										}

									}

								}
							//check that other side is transparent if curr side color isn't transparent
							}else if (sides[a]==0 && !test_edge_polish(other_side_color,last_side_color,mode) && !test_edge_polish(other_side_color2,last_side_color,mode)){
								valid=false;
							}/*else if (distance(color,side_color)>0.3){
								valid=false;
							}*/

						}


					}
				}
			}
			i+=1;
		}

	}
	return color;
}

bool is_inward(vec4 col,vec4 side_col, int x, int y){
	bool invert_y=true;
	if (invert_y){
		y=-y;
	}
	return col.r>side_col.r && x==1 || col.r<side_col.r && x==-1 || col.g<side_col.g && y==-1 || col.g>side_col.g && y==1;
}

bool internal_line_from_depth_buffer(inout vec4 color,sampler2D depth_text, vec2 uv){
	float a = color.a;
	vec4 col = texture(depth_text,uv);
	vec2 size = vec2(textureSize(depth_text, 0));
	vec2 ps = 1.0/size;
	float max_inline = 0.0;
	if (col.a==1.0){
	for(int x = -1; x <= 1; x++)
{
    for(int y = -1; y <= 1; y++)
    {
		if (x==0 || y==0){
			vec2 side_uv = uv+ps*vec2(ivec2(x,y));
			vec4 side_col = texture(depth_text,side_uv);
			side_col.a = (distance(side_col.rgb,vec3(0.0))<0.1)?0.0:side_col.a;
			float inline=(side_col.r-col.r);
			if (depth_line_invert){
				inline*=-1.0;
			}

			if (side_col.a==1.0){
				if (inline>max_inline){
					max_inline = inline;
				}
			}
		}

		}
		}
		}
		float f_max_inline = (step(depth_line_threshold/10.0,max_inline));

	if (f_max_inline>0.0){
				vec4 _color=depth_line_color;
				if (depth_line_fill==1){
					_color=apply_gradient(size,uv,depth_line_gradient_length,depth_line_gradient_type,depth_line_gradient_repeat,depth_line_gradient_texture,depth_line_gradient_transform_x,depth_line_gradient_transform_y,depth_line_gradient_transform_origin);

				}
				color=mix(color,_color,_color.a);
				color.a=a;
				return true;
			}
	return false;
}

bool internal_line_from_buffer(inout vec4 color, sampler2D normal_text, sampler2D depth_text, vec2 uv){
	float a = color.a;
	vec4 col = texture(normal_text,uv);
	vec2 size = vec2(textureSize(normal_text, 0));
	vec2 ps = 1.0/size;
	float max_inline = 0.0;
	float max_outline = 0.0;
	float saved_inline =0.0;
	bool valid=true;
	bool is_inverted=false;
	bool is_inverted_saved=false;
	if (col.a==1.0){
	for(int x = -1; x <= 1; x++)
{
    for(int y = -1; y <= 1; y++)
    {
		if (x==0 || y==0){
			vec2 side_uv = uv+ps*vec2(ivec2(x,y));
			vec4 side_col = texture(normal_text,side_uv);
			//float angle = dot(col,side_col)/(length(col)*length(side_col));
			float inline=distance(col,side_col)*(length(col)>length(side_col)?-1.0: 1.0);
			if (normal_line_invert){
				inline*=-1.0;
			}
			if (depth_line_enable && internal_line_from_depth_buffer(side_col,depth_text,side_uv)){
				//valid=false;
				inline=0.0;
			}
			//float outline=distance(col,side_col)*(length(col)<length(side_col)?1.0: -1.0);
			if (side_col.a==1.0){
				if (inline>max_inline){
					vec4 abs_side_col = abs(side_col-0.5);
					if ( ((abs_side_col.g>abs_side_col.r && x==0) || (abs_side_col.g<=abs_side_col.r && y==0))){
						max_inline = inline;
						is_inverted=is_inward(col,side_col,x,y);
					}



			}
			if (inline>saved_inline){
						saved_inline = inline;
						is_inverted_saved=is_inward(col,side_col,x,y);
					}

//			if (outline>max_outline){
//				max_outline = outline;
//			}
			}

			//COLOR.rgb=side_col.rgb;
		}

		}
		}
		}
		if (max_inline<normal_line_threshold){
			max_inline=saved_inline;
			is_inverted=is_inverted_saved;
		}
		float f_max_inline = (step(normal_line_threshold,max_inline));
		float f_max_outline = (step(normal_line_threshold,max_outline));
		if (f_max_outline>0.0){
			f_max_inline=0.0;
		}
		f_max_inline *= is_inverted?-1.0:1.0;
		float internal = valid? f_max_inline : 0.0;
		if (internal>0.0){
				vec4 _color=normal_line_color;
				if (normal_line_fill==1){
					_color=apply_gradient(size,uv,normal_line_gradient_length,normal_line_gradient_type,normal_line_gradient_repeat,normal_line_gradient_texture,normal_line_gradient_transform_x,normal_line_gradient_transform_y,normal_line_gradient_transform_origin);

				}
				color=mix(color,_color,_color.a);
				color.a=a;
				return true;
			}else if (internal<0.0){
				vec4 _color=normal_line_secondary_color;
				if (normal_line_secondary_fill==1){
					_color=apply_gradient(size,uv,normal_line_secondary_gradient_length,normal_line_secondary_gradient_type,normal_line_secondary_gradient_repeat,normal_line_secondary_gradient_texture,normal_line_secondary_gradient_transform_x,normal_line_secondary_gradient_transform_y,normal_line_secondary_gradient_transform_origin);

				}
				color=mix(color,_color,_color.a);
				color.a=a;
				return true;
			}
	return false;
}



vec3 rgb2hsl( vec3 c ){
  float h = 0.0;
	float s = 0.0;
	float l = 0.0;
	float r = c.r;
	float g = c.g;
	float b = c.b;
	float cMin = min( r, min( g, b ) );
	float cMax = max( r, max( g, b ) );

	l = ( cMax + cMin ) / 2.0;
	if ( cMax > cMin ) {
		float cDelta = cMax - cMin;

        //s = l < .05 ? cDelta / ( cMax + cMin ) : cDelta / ( 2.0 - ( cMax + cMin ) ); Original
		s = l < .0 ? cDelta / ( cMax + cMin ) : cDelta / ( 2.0 - ( cMax + cMin ) );

		if ( r == cMax ) {
			h = ( g - b ) / cDelta;
		} else if ( g == cMax ) {
			h = 2.0 + ( b - r ) / cDelta;
		} else {
			h = 4.0 + ( r - g ) / cDelta;
		}

		if ( h < 0.0) {
			h += 6.0;
		}
		h = h / 6.0;
	}
	return vec3( h, s, l );
}


float hue_distance(float h0,float h1){
	return min(abs(h1-h0), 360.0-abs(h1-h0));
}


float _mask(vec4 color){
	if (color.a>0.0){
		vec3 colornoa=(color.rgb);
		if (enable_match){
			colornoa=_match_palettes(color,palette,palette_match).rgb;
		}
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


int colors_line(vec4 color,vec2 ps,sampler2D text,vec2 uv){
	float a;
	int res = 0;
//	if (enable_mask && (mask_only_outline || !mask_only_inline)){
//		color.a=_mask(color);
//	}
	bool modified =false;
	vec2 text_size = vec2(textureSize(text, 0));
	vec4 from_color = colors_line_invert?colors_line_to_color:colors_line_from_color;
	vec4 to_color = colors_line_invert?colors_line_from_color:colors_line_to_color;
	//if (tiled_mode>0){
			//if (tiled_mode==1 || tiled_mode==3){
				//uv.x= fposmod(uv.x-offset.x,max_uv.x-offset.x)+offset.x;
			//}
			//if (tiled_mode>=2){
				//uv.y= fposmod(uv.y-offset.y,max_uv.y-offset.y)+offset.y;
			//}
		//}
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
			side_color = apply_edge_polish(side_color,text,new_uv,1,0);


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

int outline(vec4 color,vec2 ps,sampler2D text,vec2 uv){
	float a;
	int res = 0;
//	if (enable_mask && (mask_only_outline || !mask_only_inline)){
//		color.a=_mask(color);
//	}
	bool modified =false;
	vec2 text_size = vec2(textureSize(text, 0));
	//if (tiled_mode>0){
			//if (tiled_mode==1 || tiled_mode==3){
				//uv.x= fposmod(uv.x-offset.x,max_uv.x-offset.x)+offset.x;
			//}
			//if (tiled_mode>=2){
				//uv.y= fposmod(uv.y-offset.y,max_uv.y-offset.y)+offset.y;
			//}
		//}
	if (color.a==0.0){
	for (float o=1.0;o<=outline_width;o+=1.0)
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
			side_color = apply_edge_polish(side_color,text,new_uv,0,0);
			a = side_color.a;

//			if (enable_mask && (mask_only_outline || !mask_only_inline)){
//				a=_mask(side_color);
//			}
			bool allowed = new_uv.x<=max_uv.x && new_uv.x>=offset.x && new_uv.y<=max_uv.y && new_uv.y>=offset.y;
			if (allowed || outline_screen_border){
			if (a!=0.0){
				ok = true;
			}
			}
		}

		//apply
		bool allowed = uv.x<=max_uv.x && uv.x>=offset.x && uv.y<=max_uv.y && uv.y>=offset.y;
			if (allowed || outline_screen_border){
		if (ok){
			res = 1;
			modified = true;
		}
		}
	}
	}
	if (!modified){
		res = 0;
	}
	return res;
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
	int res = 0;
//	if (enable_mask && (!mask_only_outline || mask_only_inline)){
//		color.a=_mask(color);
//	}
	//if (tiled_mode>0){
			//if (tiled_mode==1 || tiled_mode==3){
				//uv.x= fposmod(uv.x-offset.x,max_uv.x-offset.x)+offset.x;
			//}
			//if (tiled_mode>=2){
				//uv.y= fposmod(uv.y-offset.y,max_uv.y-offset.y)+offset.y;
			//}
		//}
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
			side_color = apply_edge_polish(side_color,text,new_uv,0,0);
//			if (enable_mask && (mask_only_inline || !mask_only_outline)){
//				side_color.a=_mask(side_color);
//			}
			bool allowed = new_uv.x<=max_uv.x && new_uv.x>=offset.x && new_uv.y<=max_uv.y && new_uv.y>=offset.y;
			if (allowed || inline_screen_border){
			if (side_color.a<=falphatozero){
				ok = true;
			}
			}
		}

		//apply
		bool allowed = uv.x<=max_uv.x && uv.x>=offset.x && uv.y<=max_uv.y && uv.y>=offset.y;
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
				_color=apply_gradient(text_size,uv,inline_gradient_length,inline_gradient_type,inline_gradient_repeat,inline_gradient_texture,inline_gradient_transform_x,inline_gradient_transform_y,inline_gradient_transform_origin);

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

//vec4 internal_line(vec4 color,vec2 size,sampler2D text,vec2 uv){
//	if (color.a!=0.0){
//		float distance_min = normal_line_distance_min/100.0;
//		vec3 color_hsv = rgb2hsl(color.rgb);
//		vec4 next_col = texture(text, uv + vec2(size.x, 0.0));
//		vec3 next_color_hsv = rgb2hsl(next_col.rgb);
//		if (next_col.a!=0.0 && max(hue_distance(next_color_hsv.x,color_hsv.x),abs(next_color_hsv.y-color_hsv.y))>distance_min && length(next_col.rgb)>length(color.rgb)){
//			color = normal_line_color;
//		}
//		next_col = texture(text, uv - vec2(size.x, 0.0));
//		next_color_hsv = rgb2hsl(next_col.rgb);
//		if (next_col.a!=0.0 && max(hue_distance(next_color_hsv.x,color_hsv.x),abs(next_color_hsv.y-color_hsv.y))>distance_min && length(next_col.rgb)>length(color.rgb)){
//			color = normal_line_color;
//		}
//	}
//	return color;
//}


void fragment(){
	vec2 text_size = vec2(textureSize(TEXTURE, 0));
	if (tiled_mode>0){
		max_uv = tile_size/text_size;
		offset = (canvas_pos-tile_size/2.0)/text_size;
	} else {
		max_uv = vec2(1.0);
		offset = vec2(0.0);
	}
    vec4 color=texture(TEXTURE,UV);
	color = apply_edge_polish(color,TEXTURE,UV,0,0);
	color = apply_edge_polish(color,TEXTURE,UV,1,0);

	if (color.a>0.0){
		color.rgb/=color.a; //fix darker transparent
	}
	bool line_applied=false;
	if (enable){
		vec2 ps = TEXTURE_PIXEL_SIZE;
//		if (normal_line_enable){
//			color=internal_line(color,ps,TEXTURE,UV);
//		}
		if (normal_line_enable){
			//internal from buffer
			line_applied = internal_line_from_buffer(color,viewport_buffer,viewport_depth_buffer,UV) || line_applied;



		}
		if (depth_line_enable){
			//internal from buffer
			line_applied = internal_line_from_depth_buffer(color,viewport_depth_buffer,UV) || line_applied;


		}
			//line between colors
		if (enable_colors_line){

			int res=colors_line(color,ps,TEXTURE,UV);
			if (res==1){
				vec4 _color=colors_line_color;
				if (colors_line_fill==1){
					_color=apply_gradient(text_size,UV,colors_line_gradient_length,colors_line_gradient_type,colors_line_gradient_repeat,colors_line_gradient_texture,colors_line_gradient_transform_x,colors_line_gradient_transform_y,colors_line_gradient_transform_origin);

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
		if (enable_inline){
			line_applied = inline(color,ps,TEXTURE,UV,0.0) || line_applied;

		}
			//contour externe
		if (enable_outline){

			int res=outline(color,ps,TEXTURE,UV);
			if (res==1){
				vec4 _color=outline_color;
				if (outline_fill==1){
					_color=apply_gradient(text_size,UV,outline_gradient_length,outline_gradient_type,outline_gradient_repeat,outline_gradient_texture,outline_gradient_transform_x,outline_gradient_transform_y,outline_gradient_transform_origin);

				}
				color=_color;
				line_applied=true;
			}
		}



	}
	if (!line_applied && lines_only){
		color=vec4(0.0);
	}

	if (lines_indexed && line_applied){
		color.rgb=enable_palette?_palette(color,0,0).rgb:color.rgb;
		if (enable_match){
			color.rgb=_match_palettes(color,palette,palette_match).rgb;
		}
	}


	if (tiled_mode>0){
		vec2 tile_uv = (UV-offset)/max_uv;
		//color=vec4(tile_uv.x,tile_uv.y,tile_uv.y,1.0);
		tile_uv.x = round(abs(tile_uv.x-0.5));
		tile_uv.y=round(abs(tile_uv.y-0.5));
		color.a=max(0,color.a-max(0,max(tile_uv.x,tile_uv.y)-1.0)*tile_opacity);
	}

	COLOR=color;
}
