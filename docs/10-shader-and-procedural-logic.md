# Shader and Procedural Logic for Pop Art

## Overview

This document covers how to generate Pop Art aesthetics algorithmically — in GLSL shaders, JavaScript canvas, WebGL, or any procedural graphics system. Each Pop Art element has a corresponding computational pattern.

---

## Core Primitive: The Ben Day Dot Field

Ben Day dots are the most algorithmically rich Pop Art element. The core operation: **map a grayscale value to dot size on a regular grid**.

### Pseudocode (Language-Agnostic)
```
function benday_dot(uv, tone, dot_spacing, dot_color, bg_color):
    # uv: normalized texture coordinate [0,1]
    # tone: grayscale value [0,1] (0=dark/large dots, 1=light/small dots)
    
    # Snap to dot grid
    grid_uv = fract(uv / dot_spacing)  # position within current cell [0,1]
    cell_center = vec2(0.5, 0.5)
    
    # Calculate dot radius based on tone
    # sqrt for perceptually uniform coverage
    dot_radius = dot_spacing * 0.5 * sqrt(1.0 - tone)
    
    # Distance from cell center
    dist = length(grid_uv - cell_center)
    
    # Dot or background
    if dist < dot_radius:
        return dot_color
    else:
        return bg_color
```

### GLSL Fragment Shader (Minimal)
```glsl
uniform sampler2D uImage;
uniform vec2 uResolution;
uniform float uDotSpacing;   // in pixels, e.g. 8.0
uniform vec3 uDotColor;      // e.g. vec3(0.0, 0.75, 1.0) for cyan
uniform vec3 uBgColor;       // e.g. vec3(1.0) for white

void main() {
    vec2 uv = gl_FragCoord.xy / uResolution;
    
    // Sample grayscale tone from image
    float tone = texture2D(uImage, uv).r;
    
    // Grid cell coordinates
    vec2 grid = fract(gl_FragCoord.xy / uDotSpacing);
    
    // Dot radius proportional to darkness (inverted tone)
    float radius = uDotSpacing * 0.5 * sqrt(1.0 - tone);
    
    // Distance from grid cell center
    float dist = length(grid - 0.5) * uDotSpacing;
    
    // Output
    if (dist < radius) {
        gl_FragColor = vec4(uDotColor, 1.0);
    } else {
        gl_FragColor = vec4(uBgColor, 1.0);
    }
}
```

See `examples/shader-benday-example.glsl` for the full implementation with anti-aliasing, multiple dot colors, and image input.

---

## Color Quantization (Flat Field Effect)

Pop Art requires flat, discrete color zones — no gradients. Procedurally, this means **color quantization** or **palette restriction**.

### Approach 1: Palette Mapping
```glsl
// Given a set of N flat colors (Pop Art palette)
// Map each pixel to its nearest palette color

uniform vec3 uPalette[8];
uniform int uPaletteSize;

vec3 nearestPaletteColor(vec3 inputColor) {
    vec3 best = uPalette[0];
    float bestDist = distance(inputColor, uPalette[0]);
    
    for (int i = 1; i < 8; i++) {
        if (i >= uPaletteSize) break;
        float d = distance(inputColor, uPalette[i]);
        if (d < bestDist) {
            bestDist = d;
            best = uPalette[i];
        }
    }
    return best;
}
```

### Approach 2: Posterization (Tone-Level Quantization)
```glsl
// Reduce continuous tone to N discrete levels
uniform float uLevels; // e.g. 4.0

float posterize(float value, float levels) {
    return floor(value * levels) / (levels - 1.0);
}

vec3 posterizeColor(vec3 color, float levels) {
    return vec3(
        posterize(color.r, levels),
        posterize(color.g, levels),
        posterize(color.b, levels)
    );
}
```

### Pop Art Three-Zone Tone System
The canonical Pop tonal structure maps to three zones:
```glsl
vec3 popToneMap(float tone, vec3 lightColor, vec3 dotColor, vec3 darkColor, float dotThreshold) {
    // tone: 0.0=dark, 1.0=light
    if (tone > 0.75) return lightColor;           // Zone 1: flat light
    else if (tone > dotThreshold) return dotColor; // Zone 2: dot field (process in separate pass)
    else return darkColor;                          // Zone 3: flat dark
}
```

---

## Bold Outline Extraction

Pop Art requires strong, uniform outlines. In shader/image processing terms: **edge detection + thickening**.

### Sobel Edge Detection (GLSL)
```glsl
float sobelEdge(sampler2D tex, vec2 uv, vec2 texelSize) {
    float tl = texture2D(tex, uv + vec2(-1,-1)*texelSize).r;
    float tc = texture2D(tex, uv + vec2( 0,-1)*texelSize).r;
    float tr = texture2D(tex, uv + vec2( 1,-1)*texelSize).r;
    float ml = texture2D(tex, uv + vec2(-1, 0)*texelSize).r;
    float mr = texture2D(tex, uv + vec2( 1, 0)*texelSize).r;
    float bl = texture2D(tex, uv + vec2(-1, 1)*texelSize).r;
    float bc = texture2D(tex, uv + vec2( 0, 1)*texelSize).r;
    float br = texture2D(tex, uv + vec2( 1, 1)*texelSize).r;
    
    float gx = -tl - 2.0*ml - bl + tr + 2.0*mr + br;
    float gy = -tl - 2.0*tc - tr + bl + 2.0*bc + br;
    
    return sqrt(gx*gx + gy*gy);
}

// Thicken edges: check if any neighbor has high edge value
float thickEdge(sampler2D edgeTex, vec2 uv, vec2 texelSize, float radius) {
    float maxEdge = 0.0;
    for (float dx = -radius; dx <= radius; dx++) {
        for (float dy = -radius; dy <= radius; dy++) {
            maxEdge = max(maxEdge, texture2D(edgeTex, uv + vec2(dx,dy)*texelSize).r);
        }
    }
    return maxEdge;
}
```

---

## Registration Imperfection

Simulating Warhol's silkscreen registration drift:

```glsl
// Apply per-color-layer position offset
uniform vec2 uRedOffset;    // e.g. vec2(2.0, -1.0) pixels
uniform vec2 uGreenOffset;  // e.g. vec2(-1.0, 3.0) pixels
uniform vec2 uBlueOffset;   // e.g. vec2(0.0, -2.0) pixels

vec3 registrationDrift(sampler2D tex, vec2 uv, vec2 texelSize) {
    float r = texture2D(tex, uv + uRedOffset * texelSize).r;
    float g = texture2D(tex, uv + uGreenOffset * texelSize).g;
    float b = texture2D(tex, uv + uBlueOffset * texelSize).b;
    return vec3(r, g, b);
}
```

For a Warhol portrait, apply different offsets to each color-mapped layer independently.

---

## Full Pop Art Pipeline (Warhol Style)

```
Input: Photograph of person or product

Step 1: TONE COMPRESSION
  - Convert to grayscale
  - Apply strong contrast boost (curves: compress midtones to shadows)
  - Threshold to hard black/white with ~40% black

Step 2: COLOR FLAT FILL
  - Create color mask for each region (background, face, hair, etc.)
  - Fill each mask with flat, vivid color (non-naturalistic)
  - No gradients, no texturing

Step 3: COMPOSITE
  - Place color fills below the black structure layer
  - Merge: black structure on top, flat colors below

Step 4: REGISTRATION DRIFT
  - Separate each color fill layer
  - Apply small random translation to each (±2-5px)
  - Recombine: color bleeds slightly past/within black outline

Step 5: INK TEXTURE (optional)
  - Add very subtle noise to flat color areas (±3-5% value variation)
  - Simulates ink density variation from silkscreen

Step 6: GRID REPEAT (for serial works)
  - Tile the result in N×M grid
  - Vary color fills per tile
  - Apply independent registration drift per tile
```

---

## Full Pop Art Pipeline (Lichtenstein Style)

```
Input: Comic panel or graphic scene

Step 1: OUTLINE EXTRACTION
  - Extract bold outlines via Sobel + dilation
  - Threshold to clean binary (black/white)
  - Outline becomes the "key" layer

Step 2: TONE ANALYSIS
  - For each region bounded by outlines
  - Classify as: highlight (light), midtone (dot), shadow (dark)

Step 3: FLAT FILL
  - Highlight zones → flat white
  - Shadow zones → flat black
  - Primary-color zones → flat red or yellow or blue

Step 4: DOT FIELD
  - Midtone zones → generate Ben Day dots
  - Use tone value to set dot density
  - Dot color: cyan or red (one color per work)
  - Dot grid: horizontal/vertical alignment

Step 5: COMPOSITE
  - Stack: dots (bottom) → flat fills → key outlines (top)

Step 6: SPEECH BUBBLE (if applicable)
  - Add white-fill oval with black outline
  - Bold sans-serif text inside
```

---

## JavaScript Canvas Implementation Notes

### Ben Day dots without GLSL:
```javascript
function drawBenDayDots(ctx, x, y, w, h, dotSpacing, dotColor, tone) {
    ctx.fillStyle = dotColor;
    const radius = (dotSpacing / 2) * Math.sqrt(1 - tone);
    
    for (let dx = 0; dx < w; dx += dotSpacing) {
        for (let dy = 0; dy < h; dy += dotSpacing) {
            ctx.beginPath();
            ctx.arc(x + dx + dotSpacing/2, y + dy + dotSpacing/2, radius, 0, Math.PI * 2);
            ctx.fill();
        }
    }
}
```

### Color Quantization (Canvas):
```javascript
function quantizeColor(r, g, b, palette) {
    let best = palette[0];
    let bestDist = Infinity;
    
    for (const color of palette) {
        const dist = Math.hypot(r - color[0], g - color[1], b - color[2]);
        if (dist < bestDist) {
            bestDist = dist;
            best = color;
        }
    }
    return best;
}
```

---

## Parameter Control Reference

| Parameter | Low Value | High Value | Effect |
|---|---|---|---|
| `dot_spacing` | 4px | 80px | Small=comic book print; Large=Lichtenstein scale |
| `dot_density` | 10% | 90% | Light→dark tonal range |
| `outline_width` | 1px | 8px | Subtle outline→comic bold |
| `color_levels` | 2 | 8 | Binary=stark; 8=rich but still flat |
| `registration_drift` | 0px | 8px | None=digital clean; 8px=heavy silkscreen |
| `ink_noise` | 0% | 10% | None=digital; 10%=heavy silkscreen texture |
| `grid_cols` × `grid_rows` | 1×1 | 10×10 | Single→Warhol grid |

---

## See Also
- `examples/shader-benday-example.glsl` — Complete GLSL shader implementation
- `docs/04-benday-dots-and-halftone.md` — Dot system parameters reference
- `docs/11-app-integration.md` — Integration with creative tool pipelines
