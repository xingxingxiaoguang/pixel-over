uniform int blending_mode;

vec4 multiply(vec4 base, vec4 blend){
	return base * blend;
}

vec4 screen(vec4 base, vec4 blend){
	return 1.0 - (1.0 - base) * (1.0 - blend);
}

vec4 darken(vec4 base, vec4 blend){
	return min(base, blend);
}

vec4 lighten(vec4 base, vec4 blend){
	return max(base, blend);
}

vec4 difference(vec4 base, vec4 blend){
	return abs(base - blend);
}

vec4 exclusion(vec4 base, vec4 blend){
	return base + blend - 2.0 * base * blend;
}

vec4 overlay(vec4 base, vec4 blend){
	vec4 limit = step(0.5, base);
	return mix(2.0 * base * blend, 1.0 - 2.0 * (1.0 - base) * (1.0 - blend), limit);
}

vec4 hard_light(vec4 base, vec4 blend){
	vec4 limit = step(0.5, blend);
	return mix(2.0 * base * blend, 1.0 - 2.0 * (1.0 - base) * (1.0 - blend), limit);
}

vec4 soft_light(vec4 base, vec4 blend){
	vec4 limit = step(0.5, blend);
	return mix(2.0 * base * blend + base * base * (1.0 - 2.0 * blend), sqrt(base) * (2.0 * blend - 1.0) + (2.0 * base) * (1.0 - blend), limit);
}

vec4 color_dodge(vec4 base, vec4 blend){
	return base / (1.0 - blend);
}

vec4 linear_dodge(vec4 base, vec4 blend){
	return base + blend;
}

vec4 color_burn(vec4 base, vec4 blend) {
	return 1.0 - (1.0 - base) / blend;
}

vec4 linear_burn (vec4 base, vec4 blend){
	return base + blend - 1.0;
}

vec4 apply_blending(vec4 base, vec4 blend) {
	if (base.a == 0.0){
		return base;
	}
	if (blend.r == 0.0 && blend.g == 0.0 && blend.b == 0.0){
		return base;
		//blend = vec4(1.0,1.0,1.0,0.0);
	}
	vec4 res = base;
	switch (blending_mode) {
		case 1:
			res = multiply(base, blend);
			break;
		case 2:
			res = screen(base, blend);
			break;
		case 3:
			res = darken(base, blend);
			break;
		case 4:
			res = lighten(base, blend);
			break;
		case 5:
			res = difference(base, blend);
			break;
		case 6:
			res = exclusion(base, blend);
			break;
		case 7:
			res = overlay(base, blend);
			break;
		case 8:
			res = hard_light(base, blend);
			break;
		case 9:
			res = soft_light(base, blend);
			break;
		case 10:
			res = color_dodge(base, blend);
			break;
		case 11:
			res = linear_dodge(base, blend);
			break;
		case 12:
			res = color_burn(base, blend);
			break;
		case 13:
			res = linear_burn(base, blend);
			break;
	}
	res.a = base.a;
	return res;
}