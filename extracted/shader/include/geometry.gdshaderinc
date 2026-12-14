float circle(vec2 position, float radius, bool shadow)
{
	if (!shadow){

		return step(radius,length(position - vec2(0.5)));
	}
	return (length(position - vec2(0.5))<radius)?(length(position - vec2(0.5))/radius):1.0;
}

float square_rounded(vec2 uv, float width, float radius, bool shadow){
	uv = uv * 2.0 - 1.0;

	radius *= width; // make radius go from 0-1 instead of 0-width
	vec2 abs_uv = abs(uv.xy) - radius;
	vec2 dist = vec2(max(abs_uv.xy, 0.0));
	float square = step(width - radius, length(dist));
	if (shadow){
		square = length(dist)<(width-radius) ? length(dist)/(width-radius) :1.0;
		square = clamp(square,0.0,1.0);
	}
	return square;
}

vec2 rotate(vec2 uv, vec2 pivot, float angle)
{
	mat2 rotation = mat2(vec2(sin(angle), -cos(angle)),
						vec2(cos(angle), sin(angle)));
	uv -= pivot;
	uv = uv * rotation;
	uv += pivot;
	return uv;
}

float line(vec2 p1, vec2 p2, float width, vec2 uv,vec2 pa)
{
	float dist = distance(p1, p2); // Distance between points
	float dist_uv = distance(p1, uv); // Distance from p1 to current pixel

	// If point is on line, according to dist, it should match current UV
	// Ideally the '0.001' should be SCREEN_PIXEL_SIZE.x, but we can't use that outside of the fragment function.
	return 1.0 - floor(1.0 - (pa.x/2.0 * width) + distance (mix(p1, p2, clamp(dist_uv / dist, 0.0, 1.0)),  uv));
}

float square(vec2 uv, float width,vec2 ratio, bool shadow)
{
	uv = uv * 2.0 - 1.0;
	uv*=ratio;
	vec2 abs_uv = abs(uv.xy);
	float square = step(width, max(abs_uv.x, abs_uv.y));
	if (shadow){
		square = max(abs_uv.x, abs_uv.y)<(width) ? max(abs_uv.x, abs_uv.y)/(width) :1.0;
	}
	return 1.0-square;
}