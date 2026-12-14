
vec3 linearToneMapping(vec3 color, float gamma_amount)
{
	float exposure = 1.;
	color = clamp(exposure * color, 0., 1.);
	color = pow(color, vec3(1. / gamma_amount));
	return color;
}

vec3 simpleReinhardToneMapping(vec3 color, float gamma_amount)
{
	float exposure = 1.5;
	color *= exposure/(1. + color / exposure);
	color = pow(color, vec3(1. / gamma_amount));
	return color;
}

vec3 lumaBasedReinhardToneMapping(vec3 color, float gamma_amount)
{
	float luma = dot(color, vec3(0.2126, 0.7152, 0.0722));
	float toneMappedLuma = luma / (1. + luma);
	color *= toneMappedLuma / luma;
	color = pow(color, vec3(1. / gamma_amount));
	return color;
}

vec3 whitePreservingLumaBasedReinhardToneMapping(vec3 color, float gamma_amount)
{
	float white = 2.;
	float luma = dot(color, vec3(0.2126, 0.7152, 0.0722));
	float toneMappedLuma = luma * (1. + luma / (white*white)) / (1. + luma);
	color *= toneMappedLuma / luma;
	color = pow(color, vec3(1. / gamma_amount));
	return color;
}

vec3 RomBinDaHouseToneMapping(vec3 color, float gamma_amount)
{
    color = exp( -1.0 / ( 2.72*color + 0.15 ) );
	color = pow(color, vec3(1. / gamma_amount));
	return color;
}

vec3 filmicToneMapping(vec3 color)
{
	color = max(vec3(0.), color - vec3(0.004));
	color = (color * (6.2 * color + .5)) / (color * (6.2 * color + 1.7) + 0.06);
	return color;
}

vec3 Uncharted2ToneMapping(vec3 color, float gamma_amount)
{
	float A = 0.15;
	float B = 0.50;
	float C = 0.10;
	float D = 0.20;
	float G = 0.02;
	float F = 0.30;
	float W = 11.2;
	float exposure = 2.;
	color *= exposure;
	color = ((color * (A * color + C * B) + D * G) / (color * (A * color + B) + D * F)) - G / F;
	float white = ((W * (A * W + C * B) + D * G) / (W * (A * W + B) + D * F)) - G / F;
	color /= white;
	color = pow(color, vec3(1. / gamma_amount));
	return color;
}


vec3 rgb_to_hsv(vec3 c)
{
    vec4 K = vec4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
    vec4 p = mix(vec4(c.bg, K.wz), vec4(c.gb, K.xy), step(c.b, c.g));
    vec4 q = mix(vec4(p.xyw, c.r), vec4(c.r, p.yzx), step(p.x, c.r));

    float d = q.x - min(q.w, q.y);
    float e = 1.0e-10;
    return vec3(abs(q.z + (q.w - q.y) / (6.0 * d + e)), d / (q.x + e), q.x);
}

vec3 hsv_to_rgb(vec3 c)
{
    vec4 K = vec4(1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0);
    vec3 p = abs(fract(c.xxx + K.xyz) * 6.0 - K.www);
    return c.z * mix(K.xxx, clamp(p - K.xxx, 0.0, 1.0), c.y);
}

vec3 rgb_to_lab(vec3 rgb) {
  const mat3 RGB2XYZ = mat3(vec3(0.4124564, 0.3575761, 0.1804375),
                            vec3(0.2126729, 0.7151522, 0.0721750),
                            vec3(0.0193339, 0.1191920, 0.9503041));
  const mat3 XYZ2LAB = mat3(vec3(0.3811, 0.5783, 0.0402),
                            vec3(0.1967, 0.7244, 0.0782),
                            vec3(0.0241, 0.1288, 0.8444));

  vec3 XYZ = RGB2XYZ * rgb;
  XYZ = (XYZ / vec3(0.95047, 1.0, 1.08883)) * 100.0;

  float fx = XYZ.x / 100.0;
  float fy = XYZ.y / 100.0;
  float fz = XYZ.z / 100.0;

  fx = (fx > 0.008856) ? pow(fx, 1.0 / 3.0) : (7.787 * fx) + 16.0 / 116.0;
  fy = (fy > 0.008856) ? pow(fy, 1.0 / 3.0) : (7.787 * fy) + 16.0 / 116.0;
  fz = (fz > 0.008856) ? pow(fz, 1.0 / 3.0) : (7.787 * fz) + 16.0 / 116.0;

  return XYZ2LAB * vec3(fx, fy, fz);
}

float get_hue(vec3 rgb) {
	// Normalize the RGB values
	vec3 normalized = normalize(rgb);

	// Calculate the hue
	float hue = atan(normalized.b, normalized.g);

	float pi = 3.14159265;
	// Convert hue from radians to a value between 0 and 1
	hue = (hue + pi) / (2.0 * pi);

	// Return the hue
	return hue;
}

float get_chroma(vec3 rgb) {
	// Normalize the RGB values
	vec3 normalized = normalize(rgb);

	// Calculate the chroma
	float chroma = max(normalized.r, max(normalized.g, normalized.b)) - min(normalized.r, min(normalized.g, normalized.b));

	// Return the chroma
	return chroma;
}