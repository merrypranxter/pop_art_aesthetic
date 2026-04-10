/**
 * Pop Art Ben Day Dot Shader
 * 
 * GLSL Fragment Shader implementing the Ben Day halftone dot effect
 * as used in Roy Lichtenstein's Pop Art paintings.
 *
 * USAGE:
 *   WebGL:     Use as fragment shader; bind texture uImage for image input
 *   Three.js:  ShaderMaterial with these uniforms
 *   p5.js:     loadShader() with this GLSL source
 *
 * CONTROLS:
 *   uDotSpacing    - Grid cell size in pixels (4.0=fine print, 30.0=Lichtenstein scale, 80.0=poster scale)
 *   uDotColor      - Color of the dots (vec3 normalized: cyan = vec3(0, 0.75, 1.0))
 *   uBgColor       - Color of background (typically white vec3(1.0))
 *   uToneOffset    - Shift the tone curve (0.0 = no shift, +0.2 = lighter/fewer dots)
 *   uToneContrast  - Increase dot contrast (1.0 = normal, 2.0 = exaggerated)
 *   uAntiAlias     - 0.0 = hard edge circles, 1.0 = anti-aliased edges
 *   uDarkThreshold - Tone below this is flat black (shadow zone). Typically 0.15.
 *   uLightThreshold - Tone above this is flat white/bg (highlight zone). Typically 0.85.
 */

#ifdef GL_ES
precision mediump float;
#endif

/* ============ Uniforms ============ */

uniform sampler2D uImage;      // Input image texture (grayscale or color → will be grayscaled)
uniform vec2      uResolution; // Viewport/canvas dimensions in pixels

// Dot parameters
uniform float uDotSpacing;     // Grid cell size in pixels. Default: 8.0
uniform vec3  uDotColor;       // Dot fill color (RGB, normalized 0-1). Default: cyan
uniform vec3  uBgColor;        // Background color. Default: white vec3(1.0)
uniform vec3  uShadowColor;    // Shadow zone color. Default: black vec3(0.0)
uniform vec3  uHighlightColor; // Highlight zone color. Default: same as uBgColor

// Tone controls
uniform float uToneOffset;     // Shift tone curve. Default: 0.0
uniform float uToneContrast;   // Tone curve contrast. Default: 1.0
uniform float uDarkThreshold;  // Below this tone → flat shadow. Default: 0.15
uniform float uLightThreshold; // Above this tone → flat highlight. Default: 0.85

// Anti-aliasing
uniform float uAntiAlias;      // 0.0 = hard edge, 1.0 = 1px anti-alias. Default: 0.0

// Registration drift (Warhol silkscreen imperfection)
uniform vec2  uDotColorOffset; // Pixel offset applied to dot color layer. Default: vec2(0.0)


/* ============ Utilities ============ */

// Convert RGB to luminance (grayscale)
float luminance(vec3 color) {
    return dot(color, vec3(0.299, 0.587, 0.114));
}

// Apply tone curve: offset + contrast
float adjustTone(float t, float offset, float contrast) {
    float adjusted = (t + offset - 0.5) * contrast + 0.5;
    return clamp(adjusted, 0.0, 1.0);
}

// Calculate dot radius from tone value
// Uses sqrt for perceptually uniform coverage
float dotRadius(float tone, float spacing) {
    return spacing * 0.5 * sqrt(clamp(tone, 0.0, 1.0));
}


/* ============ Main ============ */

void main() {
    vec2 fragCoord = gl_FragCoord.xy;
    vec2 uv = fragCoord / uResolution;

    // Sample tone from input image
    // Apply registration drift to dot color sample (Warhol imperfection)
    vec2 driftUV = (fragCoord + uDotColorOffset) / uResolution;
    vec4 imageColor = texture2D(uImage, uv);
    vec4 driftColor = texture2D(uImage, clamp(driftUV, 0.0, 1.0));

    float tone = luminance(imageColor.rgb);
    tone = adjustTone(tone, uToneOffset, uToneContrast);

    // --- Three-zone tonal model ---
    // Zone 1: Flat shadow  (dark tones below threshold)
    // Zone 2: Dot field    (midtones)
    // Zone 3: Flat highlight (light tones above threshold)

    if (tone < uDarkThreshold) {
        // ZONE 1: Flat shadow
        gl_FragColor = vec4(uShadowColor, 1.0);
        return;
    }

    if (tone > uLightThreshold) {
        // ZONE 3: Flat highlight
        gl_FragColor = vec4(uHighlightColor, 1.0);
        return;
    }

    // ZONE 2: Dot field
    // Remap tone within the midtone zone [darkThreshold, lightThreshold] to [0, 1]
    float midTone = (tone - uDarkThreshold) / (uLightThreshold - uDarkThreshold);

    // Invert: high tone = small dots (light area); low tone = large dots (dark area)
    float dotTone = 1.0 - midTone;

    // Position within the dot grid cell [0, spacing]
    // Offset by registration drift for color layer
    vec2 driftCoord = fragCoord + uDotColorOffset;
    vec2 cellPos = mod(driftCoord, uDotSpacing);
    vec2 cellCenter = vec2(uDotSpacing * 0.5);

    // Distance from cell center (in pixels)
    float dist = length(cellPos - cellCenter);

    // Dot radius at this tone
    float radius = dotRadius(dotTone, uDotSpacing);

    // --- Dot or Background ---
    if (uAntiAlias < 0.5) {
        // Hard edge (classic Ben Day — no anti-aliasing)
        if (dist < radius) {
            gl_FragColor = vec4(uDotColor, 1.0);
        } else {
            gl_FragColor = vec4(uBgColor, 1.0);
        }
    } else {
        // Anti-aliased edge (1px smooth transition)
        float edge = smoothstep(radius + 0.5, radius - 0.5, dist);
        vec3 color = mix(uBgColor, uDotColor, edge);
        gl_FragColor = vec4(color, 1.0);
    }
}


/* ============================================================================
   VARIANT: Multi-color halftone (CMYK comic book simulation)
   
   Use this variant for simulating actual 4-color comic book printing.
   Each color channel uses a different screen angle.
   
   Replace the main() function body with this version, and add these uniforms:
   
   uniform float uCyanAngle;     // 15.0 degrees
   uniform float uMagentaAngle;  // 75.0 degrees
   uniform float uYellowAngle;   // 90.0 degrees
   uniform float uBlackAngle;    // 45.0 degrees
============================================================================ */

/*
vec2 rotateGrid(vec2 coord, float angleDeg) {
    float angle = angleDeg * 3.14159265 / 180.0;
    float c = cos(angle);
    float s = sin(angle);
    return vec2(c * coord.x - s * coord.y,
                s * coord.x + c * coord.y);
}

float getChannel(float channelTone, vec2 fragCoord, float spacing, float angleDeg) {
    vec2 rotated = rotateGrid(fragCoord, angleDeg);
    vec2 cellPos = mod(rotated, spacing);
    vec2 center = vec2(spacing * 0.5);
    float dist = length(cellPos - center);
    float radius = spacing * 0.5 * sqrt(clamp(channelTone, 0.0, 1.0));
    return step(dist, radius); // 1.0 if inside dot, 0.0 if outside
}

void main() {
    vec2 fragCoord = gl_FragCoord.xy;
    vec2 uv = fragCoord / uResolution;
    vec4 src = texture2D(uImage, uv);
    
    // Convert RGB to CMYK approximation
    float r = src.r, g = src.g, b = src.b;
    float k = 1.0 - max(max(r, g), b);
    float c = (k < 1.0) ? (1.0 - r - k) / (1.0 - k) : 0.0;
    float m = (k < 1.0) ? (1.0 - g - k) / (1.0 - k) : 0.0;
    float y = (k < 1.0) ? (1.0 - b - k) / (1.0 - k) : 0.0;
    
    float spacing = uDotSpacing;
    
    // Get dot presence for each channel at this pixel
    float cDot = getChannel(c, fragCoord, spacing, 15.0);
    float mDot = getChannel(m, fragCoord, spacing, 75.0);
    float yDot = getChannel(y, fragCoord, spacing, 90.0);
    float kDot = getChannel(k, fragCoord, spacing, 45.0);
    
    // Composite: start with white paper, subtract ink
    vec3 paper = vec3(1.0);
    vec3 color = paper;
    color -= cDot * vec3(1.0, 0.0, 0.0); // Cyan ink removes red
    color -= mDot * vec3(0.0, 1.0, 0.0); // Magenta ink removes green
    color -= yDot * vec3(0.0, 0.0, 1.0); // Yellow ink removes blue
    color -= kDot * vec3(1.0, 1.0, 1.0); // Black ink removes all
    
    gl_FragColor = vec4(clamp(color, 0.0, 1.0), 1.0);
}
*/


/* ============================================================================
   DEFAULT UNIFORM VALUES (for reference / initialization)
   
   uDotSpacing      = 8.0       (fine print scale)
   uDotSpacing      = 30.0      (Lichtenstein painting scale)
   uDotSpacing      = 80.0      (poster/wall scale)
   
   uDotColor        = vec3(0.0, 0.749, 1.0)    (cyan #00BFFF)
   uDotColor        = vec3(1.0, 0.2, 0.267)    (red #FF3344)
   uDotColor        = vec3(1.0, 0.0, 0.0)      (pure red)
   uDotColor        = vec3(1.0, 0.922, 0.0)    (yellow #FFEB00)
   
   uBgColor         = vec3(1.0)                (white)
   uShadowColor     = vec3(0.0)                (black)
   uHighlightColor  = vec3(1.0)                (white — same as uBgColor)
   
   uToneOffset      = 0.0
   uToneContrast    = 1.0
   uDarkThreshold   = 0.15
   uLightThreshold  = 0.85
   uAntiAlias       = 0.0       (hard edge)
   uDotColorOffset  = vec2(0.0) (no registration drift)
   
   For Warhol registration drift:
   uDotColorOffset  = vec2(2.0, -1.5)  (approximate ±2-5px range)
============================================================================ */
