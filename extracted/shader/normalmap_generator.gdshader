shader_type canvas_item;

uniform bool with_emboss = true;
uniform float emboss_height : hint_range(0,100) = 0.1;

uniform bool with_bump = true;
uniform int bump_distance : hint_range(0,100) = 50;
uniform float bump_height : hint_range(0,100) = 0.3;

uniform int blur : hint_range(0,10) = 2;

uniform bool invertX = false;
uniform bool invertY = false;
uniform bool invert = false;

uniform bool transparency = true;
uniform bool mode_depth = false;

const float STD = 1.5;

uniform sampler2D distance_texture;

float gauss(int x, int y){
	return exp(-float(x * x + y * y) / (2. * STD * STD)) / (2. * PI * STD * STD);
}

vec4 gray_scale(sampler2D texture, vec2 texCoord){
	vec4  FragColor = texture(texture, texCoord);
    float average = 0.2126 * FragColor.r + 0.7152 * FragColor.g + 0.0722 * FragColor.b;
    return vec4(average, average, average, 1.0);
}


vec3 compute_normal(sampler2D text, vec2 uv){
	vec2 offset = 1.0/vec2(textureSize(text, 0));
	float x0 = 0.0;
	float x1 = 0.0;
	float y0 = 0.0;
	float y1 = 0.0;
	float distx0 = 0.0;
	float distx1 = 0.0;
	float disty0 = 0.0;
	float disty1 = 0.0;
	float blur_den = 0.0;
	for(int i=-blur; i <= blur ; i++){
		for (int j = -blur; j<= blur; j++){
			float coef = gauss(i,j);
			blur_den += coef;
			if(with_emboss && emboss_height>0.0){
				x0 += gray_scale(text,uv-vec2(offset.x,0.0)+vec2(float(i)*offset.x,float(j)*offset.y)).r*coef;//(8.0*float(blur)+1.0);
				x1 += gray_scale(text,uv+vec2(offset.x,0.0)+vec2(float(i)*offset.x,float(j)*offset.y)).r*coef;//(8.0*float(blur)+1.0);
				y0 += gray_scale(text,uv-vec2(0.0,offset.y)+vec2(float(i)*offset.x,float(j)*offset.y)).r*coef;//(8.0*float(blur)+1.0);
				y1 += gray_scale(text,uv+vec2(0.0,offset.y)+vec2(float(i)*offset.x,float(j)*offset.y)).r*coef;//(8.0*float(blur)+1.0);
			}
			if(with_bump && bump_height>0.0 && bump_distance>0){
				distx0 += texture(distance_texture,uv+vec2(-offset.x,0.0)+vec2(float(i)*offset.x,float(j)*offset.y)).r*coef;//(8.0*float(blur)+1.0);
				distx1 += texture(distance_texture,uv+vec2(offset.x,0.0)+vec2(float(i)*offset.x,float(j)*offset.y)).r*coef;//(8.0*float(blur)+1.0);
				disty0 += texture(distance_texture,uv+vec2(0.0,-offset.y)+vec2(float(i)*offset.x,float(j)*offset.y)).r*coef;//(8.0*float(blur)+1.0);
				disty1 += texture(distance_texture,uv+vec2(0.0,offset.y)+vec2(float(i)*offset.x,float(j)*offset.y)).r*coef;//(8.0*float(blur)+1.0);
			}
		}
	}
	x0 /= blur_den;	x1 /= blur_den;	y0 /= blur_den;	y1 /= blur_den;
	distx0 /= blur_den;	distx1 /= blur_den;	disty0 /= blur_den;	disty1 /= blur_den;

	distx0 = min(distx0 * 255.0 / float(bump_distance),1.0);
	distx1 = min(distx1 * 255.0 / float(bump_distance),1.0);
	disty0 = min(disty0 * 255.0 / float(bump_distance),1.0);
	disty1 = min(disty1 * 255.0 / float(bump_distance),1.0);

	distx0 = sqrt(1.0-pow((distx0-1.0),2));
	distx1 = sqrt(1.0-pow((distx1-1.0),2));
	disty0 = sqrt(1.0-pow((disty0-1.0),2));
	disty1 = sqrt(1.0-pow((disty1-1.0),2));

	float dx = (-2.0*float(!invertX)+1.0)*(-x0+x1)*0.5/offset.x;

	float dy = (-2.0*float(invertY)+1.0)*(-y0+y1)*0.5/offset.y;
	vec3 normal = (normalize(vec3(dx*emboss_height,dy*emboss_height,1.0)));


	float offx = 0.0;
	float offy = 0.0;

	float bx = (-2.0*float(!invertX)+1.0)*(-distx0+distx1)*0.5/offset.x;
	float by = (-2.0*float(invertY)+1.0)*(-disty0+disty1)*0.5/offset.y;
	vec3 normal_b = (normalize(vec3(bx*bump_height,by*bump_height,1.0)));

	return 0.5*normalize(normal+normal_b)+0.5;
}

vec3 compute_depth(sampler2D text, vec2 uv){
	vec2 offset = 1.0/vec2(textureSize(text, 0));
	float dist = 0.0;
	float blur_den = 0.0;
	float emboss = 0.0;
	for(int i=-blur; i <= blur ; i++){
		for (int j = -blur; j<= blur; j++){
			float coef = gauss(i,j);
			blur_den += coef;
			if(with_emboss && emboss_height>0.0){
				emboss += gray_scale(text,uv+vec2(float(i)*offset.x,float(j)*offset.y)).r*coef;
			}
			if(with_bump && bump_height>0.0 && bump_distance>0){
				dist += texture(distance_texture,uv+vec2(float(i)*offset.x,float(j)*offset.y)).r*coef;
			}
	}
	}
	dist/=blur_den;
	emboss/=blur_den;
	dist = min(dist * 255.0 / float(bump_distance),1.0);
	dist = sqrt(1.0-pow((dist-1.0),2));
	float depth=emboss*emboss_height+dist*bump_height;
	if (invert){
		depth=1.0-depth;
	}
	return vec3(depth);
}

void fragment() {

	vec4 tex = texture(TEXTURE,UV);
	float a =transparency?tex.a:1.0;
	if (mode_depth){
		COLOR = mix(vec4(vec3(0.0),1.0),vec4(compute_depth(TEXTURE,UV),a),transparency?1.0:tex.a);
	}else{
		COLOR = mix(vec4(0.5,0.5,1.0,1.0),vec4(compute_normal(TEXTURE,UV),a),transparency?1.0:tex.a);
	}

}