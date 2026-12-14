shader_type canvas_item;


vec4 borders(sampler2D texture, vec2 texCoord){
	if(texCoord.x > 1.0 || texCoord.y > 1.0 || texCoord.x < 0.0 || texCoord.y < 0.0)
		return vec4(0.0);
	return vec4(vec3(float(texture(texture, texCoord).a != 0.0)),1.0);
}

float compute_distance(sampler2D text, vec2 uv){
	if (borders(text,uv).r==0.0){
		return 0.0;
	}
	vec2 texCoord = uv;
	vec2 tex_size = vec2(textureSize(text, 0));
	int cbump = int(max(tex_size.x,tex_size.y)/2.0);
	vec2 offset = 1.0/tex_size;
	float dist = sqrt(2.0)*float(cbump);
	bool d1 = false, d2 = false, d3 = false, d4 = false;
	for (int i = 0; i <= cbump; i++){
		for (int j = -i; j<=i; j++){
			d1 = (borders(text, texCoord+vec2(float(i)*offset.x,float(j)*offset.y)).r == 0.0);
			d2 = (borders(text, texCoord+vec2(-float(i)*offset.x,float(j)*offset.y)).r == 0.0);
			d3 = (borders(text, texCoord+vec2(float(j)*offset.x,float(i)*offset.y)).r == 0.0);
			d4 = (borders(text, texCoord+vec2(float(j)*offset.x,-float(i)*offset.y)).r == 0.0);
			if (d1 || d2 || d3 || d4){
				dist = min(dist,sqrt(pow(float(i),2.0)+pow(float(j),2.0)));
			}
		}
	}
	dist /= sqrt(2.0)*float(cbump);
	return dist;
}

void fragment(){
	COLOR = vec4(vec3(compute_distance(TEXTURE,UV)),1.0);
}