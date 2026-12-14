uniform vec4 modulate:source_color = vec4(1.0);
uniform float gamma_amount:hint_range(0,1000.0) = 100.0;
uniform float bright_amount:hint_range(0,1000.0) = 100.0;
uniform float contrast_amount:hint_range(0,1000.0) = 100.0;
uniform float saturation_amount:hint_range(0,1000.0) = 100.0;
uniform float hue_amount:hint_range(0.0,100.0)=0.0;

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

vec4 apply_color_adjustment(vec4 color) {
	color = color * modulate;
    color = brightnessMatrix( bright_amount/100.0 ) *
        		contrastMatrix( contrast_amount/100.0 ) *
        		saturationMatrix( saturation_amount/100.0 ) *
        		color;
	color.rgb=gamma(color.rgb,gamma_amount/100.0);
	color.rgb=hue_shift(color.rgb,hue_amount/100.0);
	return clamp(color,vec4(0.0),vec4(1.0));
}