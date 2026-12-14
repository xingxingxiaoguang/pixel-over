shader_type canvas_item;

#include "include/utils.gdshaderinc"

uniform int remove_edges=0;
uniform int remove_internal_edges=0;

uniform int view_mode = 0; // 0:depth, 1:normal

vec4 fix_edge_color(vec4 color, int mode, int view){

	switch (view) {
		case 0:
			color.a = is_color_equal(color.rgb,vec3(0.0))?0.0:color.a;
			break;
		case 1:
			color.a = is_color_equal(color.rgb,vec3(0.212))?0.0:color.a;
			break;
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
							side_color=fix_edge_color(side_color,mode,view);
							vec2 other_side_uv = uv+(1.0/text_size)*vec2(j*side+other_side);
							vec4 other_side_color = texture(text,other_side_uv);
							other_side_color=fix_edge_color(other_side_color,mode,view);
							vec2 other_side_uv2 = uv+(1.0/text_size)*vec2(j*side-other_side);
							vec4 other_side_color2 = texture(text,other_side_uv2);
							other_side_color2=fix_edge_color(other_side_color2,mode,view);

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
											return last_side_color;
										}

									}

								}
							//check that other side is transparent if curr side color isn't transparent
							}else if (sides[a]==0 && !test_edge_polish(other_side_color,last_side_color,mode) && !test_edge_polish(other_side_color2,last_side_color,mode)){
								valid=false;
							}else if (distance(color,side_color)>0.3){
								valid=false;
							}

						}


					}
				}
			}
			i+=1;
		}

	}
	return color;
}

void fragment(){
	vec4 color=texture(TEXTURE,UV);
	color = fix_edge_color(color,0,view_mode);
	color = apply_edge_polish(color,TEXTURE,UV,0,view_mode);
	COLOR = apply_edge_polish(color,TEXTURE,UV,1,view_mode);
}