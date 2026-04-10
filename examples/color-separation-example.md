# Color Separation Example

## Overview

This guide walks through creating Warhol-style color separation effects — converting a source image into the flat, discrete, multi-layer color structure of silkscreen printing. The output looks like a photograph has been run through a silkscreen press with vivid, non-naturalistic ink colors.

---

## Concept: What Color Separation Means

In silkscreen printing, an image is broken into separate **color passes**:
1. Each pass prints one flat color through one screen
2. Colors are printed sequentially, slightly misregistered
3. Result: flat color zones that don't mix (unlike paint)

In Warhol's portraits:
- Pass 1: Black key layer (photo silhouette, shadows)
- Pass 2: Face color (one flat vivid hue)
- Pass 3: Hair color (different flat vivid hue)
- Pass 4: Background (single flat vivid hue)
- Pass 5: Lip/accent color

Our goal: simulate this structure digitally.

---

## Method 1: CSS / SVG Color Separation

### Step 1: Prepare the Black Key Layer
Convert source photo to high-contrast black silhouette using CSS filters:

```css
.warhol-key-layer {
    /* Convert to high-contrast B&W key */
    filter: 
        grayscale(100%)      /* Remove color */
        contrast(300%)       /* Extreme contrast */
        brightness(130%);    /* Push highlights to white */
    mix-blend-mode: multiply; /* Multiplies over color layers below */
}
```

### Step 2: Create Color Fill Layers
Place flat color fills under the key layer using absolutely positioned divs:

```html
<div class="warhol-frame">
    <!-- Background color layer (bottom) -->
    <div class="layer background" style="background-color: #FF69B4;"></div>
    
    <!-- Face color layer (masked to face region) -->
    <div class="layer face-color" style="background-color: #FFD700;"></div>
    
    <!-- Hair color layer (masked to hair region) -->
    <div class="layer hair-color" style="background-color: #FFFF00;"></div>
    
    <!-- Key layer on top -->
    <img class="layer warhol-key-layer" src="photo.jpg">
</div>
```

### Step 3: Approximate Registration Drift
Apply CSS transform to individual color layers:

```css
.face-color {
    transform: translate(2px, -1px); /* Registration drift simulation */
}

.hair-color {
    transform: translate(-1px, 2px);
}
```

**Limitation**: CSS approach cannot mask color fills to specific image regions without additional masking. Best for solid background + key overlay effect.

---

## Method 2: Canvas API Color Separation

This approach gives full control over color zone mapping.

```javascript
/**
 * Warhol Color Separation
 * Converts a source image to Warhol-style flat color separation
 * 
 * @param {HTMLCanvasElement} sourceCanvas - Input image
 * @param {Object} colorMap - Maps tone ranges to flat colors
 * @param {Object} options - Registration drift, etc.
 */
function warholColorSeparation(sourceCanvas, colorMap, options = {}) {
    const { registrationDrift = 3, inkNoise = 0.05 } = options;
    
    const outputCanvas = document.createElement('canvas');
    outputCanvas.width = sourceCanvas.width;
    outputCanvas.height = sourceCanvas.height;
    const ctx = outputCanvas.getContext('2d');
    
    const src = sourceCanvas.getContext('2d');
    const imageData = src.getImageData(0, 0, sourceCanvas.width, sourceCanvas.height);
    const output = ctx.createImageData(sourceCanvas.width, sourceCanvas.height);
    
    // colorMap example:
    // { background: '#FF69B4', shadow: '#000000', highlight: '#FFD700' }
    // For full control, use a segmentation mask
    
    for (let y = 0; y < sourceCanvas.height; y++) {
        for (let x = 0; x < sourceCanvas.width; x++) {
            const idx = (y * sourceCanvas.width + x) * 4;
            
            const r = imageData.data[idx];
            const g = imageData.data[idx + 1];
            const b = imageData.data[idx + 2];
            
            // Convert to grayscale
            const tone = (0.299 * r + 0.587 * g + 0.114 * b) / 255;
            
            // Map tone to flat color
            let color;
            if (tone < 0.2) {
                color = hexToRGB(colorMap.shadow || '#000000');
            } else if (tone > 0.85) {
                color = hexToRGB(colorMap.highlight || '#FFFFFF');
            } else {
                // Midtone — use background color (for simple two-pass look)
                color = hexToRGB(colorMap.background || '#FF69B4');
            }
            
            // Apply ink noise (simulates silkscreen density variation)
            const noise = (Math.random() - 0.5) * inkNoise;
            
            output.data[idx]     = Math.max(0, Math.min(255, color[0] + noise * 255));
            output.data[idx + 1] = Math.max(0, Math.min(255, color[1] + noise * 255));
            output.data[idx + 2] = Math.max(0, Math.min(255, color[2] + noise * 255));
            output.data[idx + 3] = 255;
        }
    }
    
    ctx.putImageData(output, 0, 0);
    return outputCanvas;
}

// Utility: hex to RGB array
function hexToRGB(hex) {
    const result = /^#?([a-f\d]{2})([a-f\d]{2})([a-f\d]{2})$/i.exec(hex);
    return result ? [
        parseInt(result[1], 16),
        parseInt(result[2], 16),
        parseInt(result[3], 16)
    ] : [0, 0, 0];
}
```

---

## Method 3: Multi-Layer Compositing (for grid)

For a full Warhol 4×4 grid, composite multiple color-separated versions:

```javascript
/**
 * Generate a Warhol grid
 * @param {HTMLCanvasElement} sourceCanvas - Source image
 * @param {Array} palettes - Array of color maps, one per grid cell
 * @param {Object} grid - { columns, rows, cellSize }
 */
function warholGrid(sourceCanvas, palettes, grid) {
    const { columns, rows, cellSize } = grid;
    
    const outputCanvas = document.createElement('canvas');
    outputCanvas.width = columns * cellSize;
    outputCanvas.height = rows * cellSize;
    const ctx = outputCanvas.getContext('2d');
    
    palettes.forEach((palette, i) => {
        const col = i % columns;
        const row = Math.floor(i / columns);
        
        // Create color-separated version
        const separated = warholColorSeparation(sourceCanvas, palette, {
            registrationDrift: 3,
            inkNoise: 0.04
        });
        
        // Scale to cell size
        ctx.drawImage(
            separated,
            col * cellSize,
            row * cellSize,
            cellSize,
            cellSize
        );
    });
    
    return outputCanvas;
}

// Usage:
const palettes = [
    { background: '#FF69B4', shadow: '#000000', highlight: '#FFD700' },
    { background: '#0047AB', shadow: '#000000', highlight: '#90EE90' },
    { background: '#FF6600', shadow: '#000000', highlight: '#FF69B4' },
    { background: '#90EE90', shadow: '#000000', highlight: '#FF69B4' }
];

const grid = warholGrid(sourceCanvas, palettes, { columns: 2, rows: 2, cellSize: 400 });
```

---

## Method 4: Python / Pillow Color Separation

```python
from PIL import Image, ImageFilter, ImageOps
import numpy as np

def warhol_color_separation(source_path: str, color_map: dict, registration_drift: int = 3) -> Image.Image:
    """
    Create Warhol-style color separation from a source image.
    
    color_map: {
        'shadow': (0, 0, 0),
        'midtone': (255, 105, 180),   # hot pink
        'highlight': (255, 215, 0),    # gold
        'background': (0, 71, 171)     # cobalt blue
    }
    """
    img = Image.open(source_path).convert('RGB')
    gray = ImageOps.grayscale(img)
    
    # Increase contrast for key layer effect
    from PIL import ImageEnhance
    gray = ImageEnhance.Contrast(gray).enhance(2.5)
    
    data = np.array(gray, dtype=np.float32) / 255.0
    output = np.zeros((*data.shape, 3), dtype=np.uint8)
    
    # Three-zone tone mapping
    shadow_mask   = data < 0.20
    highlight_mask = data > 0.85
    midtone_mask  = ~shadow_mask & ~highlight_mask
    
    shadow_color    = color_map.get('shadow',    (0, 0, 0))
    midtone_color   = color_map.get('midtone',   (255, 105, 180))
    highlight_color = color_map.get('highlight', (255, 215, 0))
    
    output[shadow_mask]    = shadow_color
    output[midtone_mask]   = midtone_color
    output[highlight_mask] = highlight_color
    
    result = Image.fromarray(output)
    
    # Registration drift: shift the color layer slightly
    if registration_drift > 0:
        import random
        dx = random.randint(-registration_drift, registration_drift)
        dy = random.randint(-registration_drift, registration_drift)
        result = result.transform(
            result.size,
            Image.AFFINE,
            (1, 0, dx, 0, 1, dy)
        )
    
    return result


# Create a 2x2 Warhol grid
def warhol_grid_2x2(source_path: str, palettes: list) -> Image.Image:
    cells = [warhol_color_separation(source_path, p) for p in palettes]
    w, h = cells[0].size
    
    grid = Image.new('RGB', (w * 2, h * 2))
    positions = [(0, 0), (w, 0), (0, h), (w, h)]
    
    for cell, pos in zip(cells, positions):
        grid.paste(cell, pos)
    
    return grid
```

---

## Output Expectations

A successful color separation should look like:
- **3–4 flat color zones** with hard boundaries (no gradients)
- **High contrast** between zones
- **Black structural key** (strongest shadows as black)
- **No continuous tonal gradation** in any area
- **Slight color bleed** at zone boundaries (registration drift)
- **Vivid, non-naturalistic** color throughout

If the output has soft gradients, increase contrast in the preprocessing step.
If colors are naturalistic, choose more extreme palette values.
