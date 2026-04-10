# App Integration Guide

## Overview

This guide covers how to integrate the `pop_art_aesthetic` database into creative tools, generative art systems, AI pipelines, and design applications. The repository is structured for programmatic consumption.

---

## JSON Schema Overview

### `presets/color-palettes.json`

```json
{
  "version": "1.0",
  "palettes": [
    {
      "id": "string",
      "name": "string",
      "substyle": "warhol | lichtenstein | haring | basquiat | digital-pop",
      "description": "string",
      "colors": [
        {
          "role": "string (background | face | hair | lips | outline | accent)",
          "hex": "#RRGGBB",
          "rgb": [R, G, B],
          "name": "string"
        }
      ],
      "combination_rules": ["string"],
      "avoid": ["string"]
    }
  ]
}
```

### `presets/benday-patterns.json`

```json
{
  "patterns": [
    {
      "id": "string",
      "name": "string",
      "dot_diameter_px": number,
      "dot_spacing_px": number,
      "coverage_percent": number,
      "dot_color": "#RRGGBB",
      "background_color": "#RRGGBB",
      "grid_angle_deg": number,
      "use_case": "string"
    }
  ]
}
```

### `presets/substyle-specs.json`

```json
{
  "substyles": [
    {
      "id": "string",
      "name": "string",
      "period": "string",
      "key_artists": ["string"],
      "visual_traits": {
        "outline": "string",
        "fill": "string",
        "texture": "string",
        "color_logic": "string",
        "text_role": "string",
        "repetition": "string"
      },
      "color_palette_ref": "palette_id",
      "material_texture_ref": "texture_id",
      "prompt_ref": "prompts/filename.json"
    }
  ]
}
```

---

## Integration Pattern 1: AI Image Generation Workflow

### Loading Prompt Templates
```javascript
import warhol from './prompts/warhol-style-prompts.json';
import palettes from './presets/color-palettes.json';

function buildPopArtPrompt(substyle, subject, colorVariant) {
    const promptTemplate = getPromptBySubstyle(substyle);
    const palette = palettes.palettes.find(p => 
        p.substyle === substyle && p.id === colorVariant
    );
    
    const colorDesc = palette.colors
        .map(c => `${c.role}: ${c.name}`)
        .join(', ');
    
    return `${promptTemplate.base_prompt} ${subject}, ${colorDesc}, ${promptTemplate.style_keywords.join(', ')}`;
}
```

### Palette Selection for AI
```javascript
// Filter palettes by substyle
function getPalettesBySubstyle(substyle) {
    return palettes.palettes.filter(p => p.substyle === substyle);
}

// Get random variation for Warhol grid
function getWarholGridPalettes(count) {
    const warholPalettes = getPalettesBySubstyle('warhol');
    return Array.from({length: count}, (_, i) => 
        warholPalettes[i % warholPalettes.length]
    );
}
```

---

## Integration Pattern 2: Shader Parameters

### Mapping JSON Data to Shader Uniforms
```javascript
import bendayPatterns from './presets/benday-patterns.json';
import materialTextures from './presets/material-textures.json';

function applyPatternToShader(gl, shader, patternId) {
    const pattern = bendayPatterns.patterns.find(p => p.id === patternId);
    
    gl.uniform1f(shader.uniforms.uDotSpacing, pattern.dot_spacing_px);
    gl.uniform1f(shader.uniforms.uDotRadius, pattern.dot_diameter_px / 2);
    gl.uniform3fv(shader.uniforms.uDotColor, hexToRGB(pattern.dot_color));
    gl.uniform3fv(shader.uniforms.uBgColor, hexToRGB(pattern.background_color));
    gl.uniform1f(shader.uniforms.uGridAngle, pattern.grid_angle_deg * Math.PI / 180);
}

function applyTextureToShader(gl, shader, textureId) {
    const texture = materialTextures.textures.find(t => t.id === textureId);
    
    gl.uniform1f(shader.uniforms.uRegistrationDrift, texture.registration_drift_px);
    gl.uniform1f(shader.uniforms.uInkNoise, texture.ink_noise_percent / 100);
    gl.uniform1f(shader.uniforms.uEdgeBleed, texture.edge_bleed_px);
}
```

---

## Integration Pattern 3: Design System Generation

### Typography Rules Application
```javascript
import typography from './presets/typography-systems.json';

function getSpeechBubbleStyles(substyle) {
    const sys = typography.systems.find(s => s.substyle === substyle);
    return {
        fontFamily: sys.speech_bubble.font_family,
        fontWeight: sys.speech_bubble.font_weight,
        fontSize: sys.speech_bubble.font_size_relative,
        textTransform: sys.speech_bubble.case,
        borderWidth: sys.speech_bubble.outline_width,
        borderColor: sys.speech_bubble.outline_color,
        background: sys.speech_bubble.fill_color
    };
}
```

### Grid System Application
```javascript
import grids from './presets/grid-systems.json';

function createWarholGrid(imageURL, gridId) {
    const grid = grids.grids.find(g => g.id === gridId);
    const palettes = getWarholGridPalettes(grid.columns * grid.rows);
    
    return {
        layout: {
            columns: grid.columns,
            rows: grid.rows,
            cell_size: grid.cell_size_px,
            gutter: grid.gutter_px
        },
        cells: palettes.map((palette, i) => ({
            index: i,
            image: imageURL,
            colorScheme: palette,
            registrationDrift: {
                x: (Math.random() - 0.5) * grid.registration_drift_px * 2,
                y: (Math.random() - 0.5) * grid.registration_drift_px * 2
            }
        }))
    };
}
```

---

## Integration Pattern 4: Retrieval and Filtering

### Query by Visual Property
```javascript
// Find all high-contrast palettes
function findHighContrastPalettes() {
    return palettes.palettes.filter(p => 
        p.combination_rules.some(rule => rule.includes('high-contrast'))
    );
}

// Find dot patterns for a specific visual density
function findDotPatternsByDensity(minCoverage, maxCoverage) {
    return bendayPatterns.patterns.filter(p =>
        p.coverage_percent >= minCoverage && 
        p.coverage_percent <= maxCoverage
    );
}

// Find substyle spec by artist name
function findSubstyleByArtist(artistName) {
    return substyles.substyles.find(s =>
        s.key_artists.some(a => 
            a.toLowerCase().includes(artistName.toLowerCase())
        )
    );
}
```

### Full Pipeline Query
```javascript
// Get everything needed to render a specific substyle
function getSubstylePackage(substyleId) {
    const substyle = substyles.substyles.find(s => s.id === substyleId);
    const palette = palettes.palettes.find(p => p.id === substyle.color_palette_ref);
    const texture = materialTextures.textures.find(t => t.id === substyle.material_texture_ref);
    const dots = bendayPatterns.patterns.filter(p => p.substyle === substyleId);
    const typo = typography.systems.find(s => s.substyle === substyleId);
    const grid = grids.grids.find(g => g.substyle === substyleId);
    
    return { substyle, palette, texture, dots, typo, grid };
}
```

---

## Control Knobs Reference

These are the primary parameters for dialing in Pop Art aesthetics:

| Parameter | Source File | Range | Effect |
|---|---|---|---|
| `dot_spacing` | `benday-patterns.json` | 4–80px | Small=print; large=Lichtenstein |
| `dot_coverage` | `benday-patterns.json` | 10–90% | Tone density |
| `color_saturation_boost` | `color-palettes.json` | 1.0–1.5 | How vivid |
| `registration_drift` | `material-textures.json` | 0–8px | Print imperfection |
| `ink_noise` | `material-textures.json` | 0–10% | Silkscreen texture |
| `outline_width` | `typography-systems.json` | 1–8px | Graphic boldness |
| `grid_cols × rows` | `grid-systems.json` | 1–10 | Serial repetition |
| `color_levels` | `color-palettes.json` | 2–8 | Palette flatness |

---

## Recommended Toolchain

| Context | Tools | Notes |
|---|---|---|
| GLSL shaders | WebGL, Three.js, p5.js | See `examples/shader-benday-example.glsl` |
| AI image generation | Midjourney, DALL-E, Gemini | See `prompts/README.md` |
| CSS/web design | CSS variables from palette JSON | Use `hex` values directly |
| Generative JS | p5.js, Canvas API | See `examples/README.md` |
| Python image processing | Pillow, OpenCV | Apply dot grid with numpy arrays |
| Design tools | Figma plugins | Import palette JSON via community plugins |

---

## File Loading Pattern (Node.js / ES Modules)

```javascript
// ESM
import colorPalettes from './presets/color-palettes.json' assert { type: 'json' };
import bendayPatterns from './presets/benday-patterns.json' assert { type: 'json' };
import substyleSpecs from './presets/substyle-specs.json' assert { type: 'json' };
import typographySystems from './presets/typography-systems.json' assert { type: 'json' };
import materialTextures from './presets/material-textures.json' assert { type: 'json' };
import gridSystems from './presets/grid-systems.json' assert { type: 'json' };
```

```python
# Python
import json
from pathlib import Path

presets_dir = Path(__file__).parent / "presets"
color_palettes = json.loads((presets_dir / "color-palettes.json").read_text())
benday_patterns = json.loads((presets_dir / "benday-patterns.json").read_text())
substyle_specs = json.loads((presets_dir / "substyle-specs.json").read_text())
```

---

## Version and Schema

All JSON files follow semantic versioning in their `version` field. Breaking schema changes increment the major version.

Current version: `1.0`

See individual JSON files for field-level documentation.
