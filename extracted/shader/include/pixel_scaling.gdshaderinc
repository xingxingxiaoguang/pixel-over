
#include "clean_edge.gdshaderinc"

float dist(vec4 c1, vec4 c2) {
	return (c1 == c2) ? 0.0 : abs(c1.r - c2.r) + abs(c1.g - c2.g) + abs(c1.b - c2.b) + abs(c1.a - c2.a);
}

bool similar(vec4 c1, vec4 c2, vec4 input) {
	return (c1 == c2 || (dist(c1, c2) <= dist(input, c2) && dist(c1, c2) <= dist(input, c1)));
}

bool different(vec4 c1, vec4 c2, vec4 input) {
	return !similar(c1, c2, input);
}

vec4 scale3x(sampler2D tex, vec2 uv, vec2 pixel_size) {
	vec4 cE = texture(tex, uv);
	vec4 background = vec4(0.0);
	cE = cE.a == 0.0 ? background : cE;

	vec4 cD = texture(tex, uv + pixel_size * vec2(-1., .0));
	cD = cD.a == 0.0 ? background : cD;
	vec4 cF = texture(tex, uv + pixel_size * vec2(1., .0));
	cF = cF.a == 0.0 ? background : cF;
	vec4 cH = texture(tex, uv + pixel_size * vec2(.0, 1.));
	cH = cH.a == 0.0 ? background : cH;
	vec4 cB = texture(tex, uv + pixel_size * vec2(.0, -1.));
	cB = cB.a == 0.0 ? background : cB;
	vec4 cA = texture(tex, uv + pixel_size * vec2(-1., -1.));
	cA = cA.a == 0.0 ? background : cA;
	vec4 cI = texture(tex, uv + pixel_size * vec2(1., 1.));
	cI = cI.a == 0.0 ? background : cI;
	vec4 cG = texture(tex, uv + pixel_size * vec2(-1., 1.));
	cG = cG.a == 0.0 ? background : cG;
	vec4 cC = texture(tex, uv + pixel_size * vec2(1., -1.));
	cC = cC.a == 0.0 ? background : cC;

	if (different(cD,cF, cE)
     && different(cH,cB, cE)
     && ((similar(cE, cD, cE) || similar(cE, cH, cE) || similar(cE, cF, cE) || similar(cE, cB, cE) ||
         ((different(cA, cI, cE) || similar(cE, cG, cE) || similar(cE, cC, cE)) &&
          (different(cG, cC, cE) || similar(cE, cA, cE) || similar(cE, cI, cE))))))
    {
		vec2 unit = uv - (floor(uv / pixel_size) * pixel_size);
		vec2 pixel_3_size = pixel_size / 3.0;

		// E0
		if (unit.x < pixel_3_size.x && unit.y < pixel_3_size.y) {
			return similar(cB, cD, cE) ? cB : cE;
		}


		// E1
		if (unit.x < pixel_3_size.x * 2.0 && unit.y < pixel_3_size.y) {
			return (similar(cB, cD, cE) && different(cE, cC, cE))
				|| (similar(cB, cF, cE) && different(cE, cA, cE)) ? cB : cE;
		}

		// E2
		if (unit.y < pixel_3_size.y) {
			return similar(cB, cF, cE) ? cB : cE;
		}

		// E3
		if (unit.x < pixel_3_size.x && unit.y < pixel_3_size.y * 2.0) {
			return (similar(cB, cD, cE) && different(cE, cG, cE)
				|| (similar(cH, cD, cE) && different(cE, cA, cE))) ? cD : cE;
		}

		// E5
		if (unit.x >= pixel_3_size.x * 2.0 && unit.x < pixel_3_size.x * 3.0 && unit.y < pixel_3_size.y * 2.0) {
			return (similar(cB, cF, cE) && different(cE, cI, cE))
				|| (similar(cH, cF, cE) && different(cE, cC, cE)) ? cF : cE;
		}

		// E6
		if (unit.x < pixel_3_size.x && unit.y >= pixel_3_size.y * 2.0) {
			return similar(cH, cD, cE) ? cH : cE;
		}

		// E7
		if (unit.x < pixel_3_size.x * 2.0 && unit.y >= pixel_3_size.y * 2.0) {
			return (similar(cH, cD, cE) && different(cE, cI, cE))
				|| (similar(cH, cF, cE) && different(cE, cG, cE)) ? cH : cE;
		}

		// E8
		if (unit.y >= pixel_3_size.y * 2.0) {
			return similar(cH, cF, cE) ? cH : cE;
		}
    }

	return cE;
}

float luma(vec4 col){
   return dot(col, vec4(0.2126, 0.7152, 0.0722,1.0));
}

bool same(vec4 B, vec4 A0){
   return all(equal(B, A0));
}

bool notsame(vec4 B, vec4 A0){
   return any(notEqual(B, A0));
}

bool all_eq2(vec4 B, vec4 A0, vec4 A1) {
    return (same(B,A0) && same(B,A1));
}

bool all_eq3(vec4 B, vec4 A0, vec4 A1, vec4 A2) {
    return (same(B,A0) && same(B,A1) && same(B,A2));
}

bool all_eq4(vec4 B, vec4 A0, vec4 A1, vec4 A2, vec4 A3) {
    return (same(B,A0) && same(B,A1) && same(B,A2) && same(B,A3));
}

bool any_eq3(vec4 B, vec4 A0, vec4 A1, vec4 A2) {
   return (same(B,A0) || same(B,A1) || same(B,A2));
}

bool none_eq2(vec4 B, vec4 A0, vec4 A1) {
   return (notsame(B,A0) && notsame(B,A1));
}

bool none_eq4(vec4 B, vec4 A0, vec4 A1, vec4 A2, vec4 A3) {
   return (notsame(B,A0) && notsame(B,A1) && notsame(B,A2) && notsame(B,A3));
}

vec4 src(float c, float d, sampler2D txt, vec2 uv, vec4 SourceSize){
	vec4 color = texture(txt, uv + vec2(c,d) * SourceSize.zw);
	return color;
}

vec4 mmpx(sampler2D text, vec2 uv){
	// MMPX
	// by Morgan McGuire and Mara Gagiu
	// https://casual-effects.com/research/McGuire2021PixelArt/
	// License: MIT
	// adapted for glsl by hunterk
	// adapted and improved for transparency by Deakcor
	ivec2 textsize = textureSize(text,0);
	vec4 SourceSize = vec4(vec2(textsize),1.0/vec2(textsize));
	float srcX = 0.;
	float srcY = 0.;

	// Our current pixel
   vec4 current_pixel = src(srcX+0.,srcY+0.,text,uv,SourceSize);

// Input: A-I central 3x3 grid
   vec4 A = src(srcX-1.,srcY-1.,text,uv,SourceSize);
   vec4 B = src(srcX+0.,srcY-1.,text,uv,SourceSize);
   vec4 C = src(srcX+1.,srcY-1.,text,uv,SourceSize);

   vec4 D = src(srcX-1.,srcY+0.,text,uv,SourceSize);
   vec4 F = src(srcX+1.,srcY+0.,text,uv,SourceSize);

   vec4 G = src(srcX-1.,srcY+1.,text,uv,SourceSize);
   vec4 H = src(srcX+0.,srcY+1.,text,uv,SourceSize);
   vec4 I = src(srcX+1.,srcY+1.,text,uv,SourceSize);

// Default to Nearest magnification
   vec4 J = current_pixel;
   vec4 K = current_pixel;
   vec4 L = current_pixel;
   vec4 M = current_pixel;

	vec4 P  = src(srcX+0.,srcY-2.,text,uv,SourceSize);
   vec4 Q  = src(srcX-2.,srcY+0.,text,uv,SourceSize);
   vec4 R  = src(srcX+2.,srcY+0.,text,uv,SourceSize);
   vec4 S  = src(srcX+0.,srcY+2.,text,uv,SourceSize);

float Bl = luma(B);
   float Dl = luma(D);
   float El = luma(current_pixel);
   float Fl = luma(F);
   float Hl = luma(H);

	if (((same(D,B) && notsame(D,H) && notsame(D,F))) && ((El>=Dl) || same(current_pixel,A)) && any_eq3(current_pixel,A,C,G) && ((El<Dl) || notsame(A,D) || notsame(current_pixel,P) || notsame(current_pixel,Q))) J=D;
   if (((same(B,F) && notsame(B,D) && notsame(B,H))) && ((El>=Bl) || same(current_pixel,C)) && any_eq3(current_pixel,A,C,I) && ((El<Bl) || notsame(C,B) || notsame(current_pixel,P) || notsame(current_pixel,R))) K=B;
   if (((same(H,D) && notsame(H,F) && notsame(H,B))) && ((El>=Hl) || same(current_pixel,G)) && any_eq3(current_pixel,A,G,I) && ((El<Hl) || notsame(G,H) || notsame(current_pixel,S) || notsame(current_pixel,Q))) L=H;
   if (((same(F,H) && notsame(F,B) && notsame(F,D))) && ((El>=Fl) || same(current_pixel,I)) && any_eq3(current_pixel,C,G,I) && ((El<Fl) || notsame(I,H) || notsame(current_pixel,R) || notsame(current_pixel,S))) M=F;

	if ((notsame(current_pixel,F) && all_eq4(current_pixel,C,I,D,Q) && all_eq2(F,B,H)) && notsame(F,src(srcX+3.,srcY,text,uv,SourceSize))) K=M=F;
   if ((notsame(current_pixel,D) && all_eq4(current_pixel,A,G,F,R) && all_eq2(D,B,H)) && notsame(D,src(srcX-3.,srcY,text,uv,SourceSize))) J=L=D;
   if ((notsame(current_pixel,H) && all_eq4(current_pixel,G,I,B,P) && all_eq2(H,D,F)) && notsame(H,src(srcX,srcY+3.,text,uv,SourceSize))) L=M=H;
   if ((notsame(current_pixel,B) && all_eq4(current_pixel,A,C,H,S) && all_eq2(B,D,F)) && notsame(B,src(srcX,srcY-3.,text,uv,SourceSize))) J=K=B;

	 if ((Bl<El) && all_eq4(current_pixel,G,H,I,S) && none_eq4(current_pixel,A,D,C,F)) J=K=B;
   if ((Hl<El) && all_eq4(current_pixel,A,B,C,P) && none_eq4(current_pixel,D,G,I,F)) L=M=H;
   if ((Fl<El) && all_eq4(current_pixel,A,D,G,Q) && none_eq4(current_pixel,B,C,I,H)) K=M=F;
   if ((Dl<El) && all_eq4(current_pixel,C,F,I,R) && none_eq4(current_pixel,B,A,G,H)) J=L=D;

	if (notsame(H,B)) { // Common subexpression
                       // Above a 2:1 slope or -2:1 slope   ◢ ◣
                       // First:
      if (notsame(H,A) && notsame(H,current_pixel) && notsame(H,C)) {
                       // Second:
                       //     P
                       //   Ⓐ B C .
                       // Q D 🄴 🅵 🆁
                       //   🅶 🅷 I
                       //     S
         if (all_eq3(H,G,F,R) && none_eq2(H,D,src(srcX+2.,srcY-1.,text,uv,SourceSize))) L=M;
                       // Third:
                       //     P
                       // . A B Ⓒ
                       // 🆀 🅳 🄴 F R
                       //   G 🅷 🅸
                       //     S
         if (all_eq3(H,I,D,Q) && none_eq2(H,F,src(srcX-2.,srcY-1.,text,uv,SourceSize))) M=L;
      }

                       // Below a 2:1 (◤) or -2:1 (◥) slope (reflect the above 2:1 patterns vertically)
      if (notsame(B,I) && notsame(B,G) && notsame(B,current_pixel)) {
                       //     P
                       //   🅰 🅱 C
                       // Q D 🄴 🅵 🆁
                       //   Ⓖ H I .
                       //     S
         if (all_eq3(B,A,F,R) && none_eq2(B,D,src(srcX+2.,srcY+1.,text,uv,SourceSize))) J=K;
                       //     P
                       //   A 🅱 🅲
                       // 🆀 🅳 🄴 F R
                       // . G H Ⓘ
                       //     S
         if (all_eq3(B,C,D,Q) && none_eq2(B,F,src(srcX-2.,srcY+1.,text,uv,SourceSize))) K=J;
      }
   }

   if (notsame(F,D)) { // Common subexpression

                       // Right of a -1:2 (\) or -1:2 (/) slope (reflect the left 1:2 patterns horizontally)
      if (notsame(D,I) && notsame(D,current_pixel) && notsame(D,C)) {
                       //     P
                       //   🅰 B Ⓒ
                       // Q 🅳 🄴 F R
                       //   G 🅷 I
                       //     🆂 .
         if (all_eq3(D,A,H,S) && none_eq2(D,B,src(srcX+1.,srcY+2.,text,uv,SourceSize))) J=L;
                       //     🅿 .
                       //   A 🅱 C
                       // Q 🅳 🄴 F R
                       //   🅶 H Ⓘ
                       //     S
         if (all_eq3(D,G,B,P) && none_eq2(D,H,src(srcX+1.,srcY-2.,text,uv,SourceSize))) L=J;
      }

                       // Left of a 1:2 (/) slope or -1:2 (\) slope (transpose the above 2:1 patterns)
                       // Pull common none_eq subexpressions out

      if (notsame(F,current_pixel) && notsame(F,A) && notsame(F,G)) {
                       //     P
                       //   Ⓐ B 🅲
                       // Q D 🄴 🅵 R
                       //   G 🅷 I
                       //   . 🆂
         if (all_eq3(F,C,H,S) && none_eq2(F,B,src(srcX-1.,srcY+2.,text,uv,SourceSize))) K=M;
                       //   . 🅿
                       //   A 🅱 C
                       // Q D 🄴 🅵 R
                       //   Ⓖ H 🅸
                       //     S
         if (all_eq3(F,I,B,P) && none_eq2(F,H,src(srcX-1.,srcY-2.,text,uv,SourceSize))) M=K;
      }
   }

// Determine which of our 4 output pixels we need to use
   vec2 a = fract(uv * SourceSize.xy);
	return (a.x < 0.5) ? (a.y < 0.5 ? J : L) : (a.y < 0.5 ? K : M);

}


bool is_different(vec4 a, vec4 b)
{
    return distance(a,b)>0.1;
}

// This define could've made code a ton more readable if godot shaders supported it, but it doesn't.
// 55 occurances of this in code;  use regexp to turn it back once supported?
// #define P(m, r) ((pattern & (m)) == (r))


vec4 omni_scale(sampler2D image, vec2 coord, vec2 pxSize) {


// OmniScale
// by Lior Halphon
// original GLSL code from hunterk by way of RetroArch
// ported to Godot3 shader language by Nobuyuki
// adapted (remove AA, handle transparent) by Deakcor
//
// MIT License
//
// Copyright (c) 2015-2016 Lior Halphon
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
	vec2 OutputSize = vec2(2.0);
	vec2 textureDimensions = vec2(1.0,1.0);

    // o = offset, the width of a pixel
    vec2 o = pxSize;
    vec2 texCoord = coord;

    // We always calculate the top left quarter.  If we need a different quarter, we flip our co-ordinates */

    // p = the position within a pixel [0...1]
    vec2 p = fract(texCoord / pxSize);

    if (p.x > 0.5) {
        o.x = -o.x;
        p.x = 1.0 - p.x;
    }
    if (p.y > 0.5) {
        o.y = -o.y;
        p.y = 1.0 - p.y;
    }



    vec4 w0 = texture(image, texCoord + vec2( -o.x, -o.y));
    vec4 w1 = texture(image, texCoord + vec2(    0, -o.y));
    vec4 w2 = texture(image, texCoord + vec2(  o.x, -o.y));
    vec4 w3 = texture(image, texCoord + vec2( -o.x,    0));
    vec4 w4 = texture(image, texCoord + vec2(    0,    0));
    vec4 w5 = texture(image, texCoord + vec2(  o.x,    0));
    vec4 w6 = texture(image, texCoord + vec2( -o.x,  o.y));
    vec4 w7 = texture(image, texCoord + vec2(    0,  o.y));
    vec4 w8 = texture(image, texCoord + vec2(  o.x,  o.y));

    int pattern = 0;
    if (is_different(w0, w4)) pattern |= 1 << 0;
    if (is_different(w1, w4)) pattern |= 1 << 1;
    if (is_different(w2, w4)) pattern |= 1 << 2;
    if (is_different(w3, w4)) pattern |= 1 << 3;
    if (is_different(w5, w4)) pattern |= 1 << 4;
    if (is_different(w6, w4)) pattern |= 1 << 5;
    if (is_different(w7, w4)) pattern |= 1 << 6;
    if (is_different(w8, w4)) pattern |= 1 << 7;

    if ((((pattern & (191)) == (55)) || ((pattern & (219)) == (19))) && is_different(w1, w5))
        return mix(w4, w3, 0.5 - p.x>0.5?1.0:0.0);
    if ((((pattern & (219)) == (73)) || ((pattern & (239)) == (109))) && is_different(w7, w3))
        return mix(w4, w1, 0.5 - p.y>0.5?1.0:0.0);
    if ((((pattern & (11)) == (11)) || ((pattern & (254)) == (74)) || ((pattern & (254)) == (26))) && is_different(w3, w1))
        return w4;
    if ((((pattern & (111)) == (42)) || ((pattern & (91)) == (10)) || ((pattern & (191)) == (58)) || ((pattern & (223)) == (90)) ||
         ((pattern & (159)) == (138)) || ((pattern & (207)) == (138)) || ((pattern & (239)) == (78)) || ((pattern & (63)) == (14)) ||
         ((pattern & (251)) == (90)) || ((pattern & (187)) == (138)) || ((pattern & (127)) == (90)) || ((pattern & (175)) == (138)) ||
         ((pattern & (235)) == (138))) && is_different(w3, w1))
        return mix(w4, mix(w4, w0, 0.5 - p.x>0.5?1.0:0.0), 0.5 - p.y>0.5?1.0:0.0);
    if (((pattern & (11)) == (8)))
        return mix(mix(w0 * 0.375 + w1 * 0.25 + w4 * 0.375, w4 * 0.5 + w1 * 0.5, p.x * 2.0>0.5?1.0:0.0), w4, p.y * 2.0>0.5?1.0:0.0);
    if (((pattern & (11)) == (2)))
        return mix(mix(w0 * 0.375 + w3 * 0.25 + w4 * 0.375, w4 * 0.5 + w3 * 0.5, p.y * 2.0>0.5?1.0:0.0), w4, p.x * 2.0>0.5?1.0:0.0);
    if (((pattern & (47)) == (47))) {
        float dist = length(p - vec2(0.5));
        float pixel_size = length(1.0 / (OutputSize / textureDimensions));
        if (dist < 0.5 - pixel_size / 2.0) {
            return w4;
        }
        vec4 r;
        if (is_different(w0, w1) || is_different(w0, w3)) {
            r = mix(w1, w3, p.y - p.x + 0.5>0.5?1.0:0.0);
        }
        else {
            r = mix(mix(w1 * 0.375 + w0 * 0.25 + w3 * 0.375, w3, p.y * 2.0>0.5?1.0:0.0), w1, p.x * 2.0>0.5?1.0:0.0);
        }

        if (dist > 0.5 + pixel_size / 2.0) {
            return r;
        }
        return mix(w4, r, (dist - 0.5 + pixel_size / 2.0) / pixel_size>0.5?1.0:0.0);
    }
    if (((pattern & (191)) == (55)) || ((pattern & (219)) == (19))) {
        float dist = p.x - 2.0 * p.y;
        float pixel_size = length(1.0 / (OutputSize / textureDimensions)) * sqrt(5.0);
        if (dist > pixel_size / 2.0) {
            return w1;
        }
        vec4 r = mix(w3, w4, p.x + 0.5>0.5?1.0:0.0);
        if (dist < -pixel_size / 2.0) {
            return r;
        }
        return mix(r, w1, (dist + pixel_size / 2.0) / pixel_size>0.5?1.0:0.0);
    }
    if (((pattern & (219)) == (73)) || ((pattern & (239)) == (109))) {
        float dist = p.y - 2.0 * p.x;
        float pixel_size = length(1.0 / (OutputSize / textureDimensions)) * sqrt(5.0);
        if (p.y - 2.0 * p.x > pixel_size / 2.0) {
            return w3;
        }
        vec4 r = mix(w1, w4, p.x + 0.5>0.5?1.0:0.0);
        if (dist < -pixel_size / 2.0) {
            return r;
        }
        return mix(r, w3, (dist + pixel_size / 2.0) / pixel_size>0.5?1.0:0.0);
    }
    if (((pattern & (191)) == (143)) || ((pattern & (126)) == (14))) {
        float dist = p.x + 2.0 * p.y;
        float pixel_size = length(1.0 / (OutputSize / textureDimensions)) * sqrt(5.0);

        if (dist > 1.0 + pixel_size / 2.0) {
            return w4;
        }

        vec4 r;
        if (is_different(w0, w1) || is_different(w0, w3)) {
            r = mix(w1, w3, p.y - p.x + 0.5>0.5?1.0:0.0);
        }
        else {
            r = mix(mix(w1 * 0.375 + w0 * 0.25 + w3 * 0.375, w3, p.y * 2.0>0.5?1.0:0.0), w1, p.x * 2.0>0.5?1.0:0.0);
        }

        if (dist < 1.0 - pixel_size / 2.0) {
            return r;
        }

        return mix(r, w4, (dist + pixel_size / 2.0 - 1.0) / pixel_size>0.5?1.0:0.0);

    }

    if (((pattern & (126)) == (42)) || ((pattern & (239)) == (171))) {
        float dist = p.y + 2.0 * p.x;
        float pixel_size = length(1.0 / (OutputSize / textureDimensions)) * sqrt(5.0);

        if (p.y + 2.0 * p.x > 1.0 + pixel_size / 2.0) {
            return w4;
        }

        vec4 r;

        if (is_different(w0, w1) || is_different(w0, w3)) {
            r = mix(w1, w3, p.y - p.x + 0.5>0.5?1.0:0.0);
        }
        else {
            r = mix(mix(w1 * 0.375 + w0 * 0.25 + w3 * 0.375, w3, p.y * 2.0>0.5?1.0:0.0), w1, p.x * 2.0>0.5?1.0:0.0);
        }

        if (dist < 1.0 - pixel_size / 2.0) {
            return r;
        }

        return mix(r, w4, (dist + pixel_size / 2.0 - 1.0) / pixel_size>0.5?1.0:0.0);
    }

    if (((pattern & (27)) == (3)) || ((pattern & (79)) == (67)) || ((pattern & (139)) == (131)) || ((pattern & (107)) == (67)))
        return mix(w4, w3, 0.5 - p.x>0.5?1.0:0.0);

    if (((pattern & (75)) == (9)) || ((pattern & (139)) == (137)) || ((pattern & (31)) == (25)) || ((pattern & (59)) == (25)))
        return mix(w4, w1, 0.5 - p.y>0.5?1.0:0.0);

    if (((pattern & (251)) == (106)) || ((pattern & (111)) == (110)) || ((pattern & (63)) == (62)) || ((pattern & (251)) == (250)) ||
        ((pattern & (223)) == (222)) || ((pattern & (223)) == (30)))
        return mix(w4, w0, (1.0 - p.x - p.y) / 2.0>0.5?1.0:0.0);

    if (((pattern & (79)) == (75)) || ((pattern & (159)) == (27)) || ((pattern & (47)) == (11)) ||
        ((pattern & (190)) == (10)) || ((pattern & (238)) == (10)) || ((pattern & (126)) == (10)) || ((pattern & (235)) == (75)) ||
        ((pattern & (59)) == (27))) {
        float dist = p.x + p.y;
        float pixel_size = length(1.0 / (OutputSize / textureDimensions));

        if (dist > 0.5 + pixel_size / 2.0) {
            return w4;
        }

        vec4 r;
        if (is_different(w0, w1) || is_different(w0, w3)) {
            r = mix(w1, w3, p.y - p.x + 0.5>0.5?1.0:0.0);
        }
        else {
            r = mix(mix(w1 * 0.375 + w0 * 0.25 + w3 * 0.375, w3, p.y * 2.0>0.5?1.0:0.0), w1, p.x * 2.0>0.5?1.0:0.0);
        }

        if (dist < 0.5 - pixel_size / 2.0) {
            return r;
        }

        return mix(r, w4, (dist + pixel_size / 2.0 - 0.5) / pixel_size>0.5?1.0:0.0);
    }

    if (((pattern & (11)) == (1)))
        return mix(mix(w4, w3, 0.5 - p.x>0.5?1.0:0.0), mix(w1, (w1 + w3) / 2.0, 0.5 - p.x>0.5?1.0:0.0), 0.5 - p.y>0.5?1.0:0.0);

    if (((pattern & (11)) == (0)))
        return mix(mix(w4, w3, 0.5 - p.x>0.5?1.0:0.0), mix(w1, w0, 0.5 - p.x>0.5?1.0:0.0), 0.5 - p.y>0.5?1.0:0.0);

    float dist = p.x + p.y;
    float pixel_size = length(1.0 / (OutputSize / textureDimensions));

    if (dist > 0.5 + pixel_size / 2.0)
        return w4;

    /* We need more samples to "solve" this diagonal */
    vec4 x0 = texture(image, texCoord + vec2( -o.x * 2.0, -o.y * 2.0));
    vec4 x1 = texture(image, texCoord + vec2( -o.x      , -o.y * 2.0));
    vec4 x2 = texture(image, texCoord + vec2(  0.0      , -o.y * 2.0));
    vec4 x3 = texture(image, texCoord + vec2(  o.x      , -o.y * 2.0));
    vec4 x4 = texture(image, texCoord + vec2( -o.x * 2.0, -o.y      ));
    vec4 x5 = texture(image, texCoord + vec2( -o.x * 2.0,  0.0      ));
    vec4 x6 = texture(image, texCoord + vec2( -o.x * 2.0,  o.y      ));

    if (is_different(x0, w4)) pattern |= 1 << 8;
    if (is_different(x1, w4)) pattern |= 1 << 9;
    if (is_different(x2, w4)) pattern |= 1 << 10;
    if (is_different(x3, w4)) pattern |= 1 << 11;
    if (is_different(x4, w4)) pattern |= 1 << 12;
    if (is_different(x5, w4)) pattern |= 1 << 13;
    if (is_different(x6, w4)) pattern |= 1 << 14;

    int diagonal_bias = -7;
    while (pattern != 0) {
        diagonal_bias += pattern & 1;
        pattern >>= 1;
    }

    if (diagonal_bias <=  0) {
        vec4 r = mix(w1, w3, p.y - p.x + 0.5>0.5?1.0:0.0);
        if (dist < 0.5 - pixel_size / 2.0) {
            return r;
        }
        return mix(r, w4, (dist + pixel_size / 2.0 - 0.5) / pixel_size>0.5?1.0:0.0);
    }

    return w4;
}

vec4 pixel_scale(int pixel_scaling, vec4 color, sampler2D tex, vec2 uv) {
	if (textureSize(tex, 0).x > 2 && textureSize(tex, 0).y > 2) {
		vec2 ps_size = vec2(1.0) / vec2(textureSize(tex, 0));
		
		if (ps_size.x <= 0.0 || ps_size.y <= 0.0) {
		    return color;
		}
		switch (pixel_scaling) {
			case 1:
				color = omni_scale(tex, uv, ps_size);
				break;
			case 2:
				color = scale3x(tex, uv, ps_size);
				break;
			case 3:
				color = cleanEdge(tex, uv, ps_size);
				break;
			case 4:
				color = mmpx(tex, uv);
				break;
		}
	}
	return color;
}