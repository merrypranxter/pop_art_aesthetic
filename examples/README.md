# Examples and Implementation Templates

This directory contains concrete implementation examples for Pop Art aesthetics in code, shaders, and AI prompts. Each example is production-ready or close to it.

---

## Files

### `shader-benday-example.glsl`
A complete GLSL fragment shader implementing the Ben Day dot effect with:
- Configurable dot size, spacing, and color
- Anti-aliasing support
- Tone-mapped dot radius calculation
- Three-zone tonal model (highlight/dot/shadow)
- Registration drift parameter for silkscreen simulation

**Usage**: Drop into any WebGL, Three.js, or p5.js shader pipeline. Accepts a texture input (or use with solid colors) and outputs a Pop Art halftone treatment.

---

### `color-separation-example.md`
Step-by-step guide for creating Warhol-style color separation effects:
- Photo → high-contrast silkscreen key
- Color zone masking
- Multi-pass color layer stacking
- Registration drift application

Includes Canvas API and CSS approach in addition to GLSL.

---

### `prompt-template-examples.md`
20+ real working prompts with before/after notes showing which language produced accurate Pop Art results and which failed. Covers:
- Warhol portrait (multiple subjects)
- Lichtenstein comic scene
- Haring figure composition
- Digital-age Pop

---

## Quick Start: Ben Day Shader

```glsl
// Minimal Ben Day shader — copy-paste into WebGL fragment shader

uniform vec2 uResolution;
uniform float uDotSpacing;   // try: 8.0 for fine, 30.0 for Lichtenstein scale
uniform vec3 uDotColor;      // try: vec3(0.0, 0.75, 1.0) for cyan
uniform vec3 uBgColor;       // try: vec3(1.0) for white

void main() {
    vec2 uv = gl_FragCoord.xy / uResolution;
    vec2 grid = fract(gl_FragCoord.xy / uDotSpacing);
    float tone = 0.5; // replace with texture sample for image input
    float radius = uDotSpacing * 0.5 * sqrt(1.0 - tone);
    float dist = length(grid - 0.5) * uDotSpacing;
    gl_FragColor = vec4(dist < radius ? uDotColor : uBgColor, 1.0);
}
```

---

## Quick Start: Color Palette Import (JavaScript)

```javascript
import palettes from '../presets/color-palettes.json' assert { type: 'json' };

// Get Warhol hot pink palette
const warholPink = palettes.palettes.find(p => p.id === 'warhol-marilyn-pink');

// Extract colors as CSS variables
const cssVars = warholPink.colors.reduce((acc, c) => {
    acc[`--${c.role}`] = c.hex;
    return acc;
}, {});
// { '--background': '#FF69B4', '--face': '#FFD700', ... }
```

---

## Quick Start: Pop Art Filter (Canvas API)

```javascript
function applyPopArtFilter(canvas, dotSpacing = 8, dotColor = [0, 191, 255]) {
    const ctx = canvas.getContext('2d');
    const imageData = ctx.getImageData(0, 0, canvas.width, canvas.height);
    const output = ctx.createImageData(canvas.width, canvas.height);
    
    for (let y = 0; y < canvas.height; y++) {
        for (let x = 0; x < canvas.width; x++) {
            const idx = (y * canvas.width + x) * 4;
            
            // Get grayscale tone
            const r = imageData.data[idx];
            const g = imageData.data[idx + 1];
            const b = imageData.data[idx + 2];
            const tone = (r + g + b) / (3 * 255);
            
            // Calculate dot at this grid position
            const gx = ((x % dotSpacing) / dotSpacing) - 0.5;
            const gy = ((y % dotSpacing) / dotSpacing) - 0.5;
            const dist = Math.sqrt(gx*gx + gy*gy) * dotSpacing;
            const radius = dotSpacing * 0.5 * Math.sqrt(1 - tone);
            
            const inDot = dist < radius;
            
            output.data[idx]     = inDot ? dotColor[0] : 255;
            output.data[idx + 1] = inDot ? dotColor[1] : 255;
            output.data[idx + 2] = inDot ? dotColor[2] : 255;
            output.data[idx + 3] = 255;
        }
    }
    
    ctx.putImageData(output, 0, 0);
}
```

---

## Integration Patterns

See `../docs/11-app-integration.md` for complete integration patterns including:
- JSON schema documentation
- Shader parameter binding
- Palette selection utilities
- Grid generation
