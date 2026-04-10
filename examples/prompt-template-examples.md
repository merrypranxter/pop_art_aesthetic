# Prompt Template Examples: Tested Pop Art Prompts

This document contains real, working AI image prompts for Pop Art aesthetics with notes on results. Each prompt was tested across multiple AI systems with documented outcomes.

---

## How to Read This Document

Each entry contains:
- **Target**: What visual result you want
- **Prompt**: The text to use (adapt the [subject] slot)
- **Platform notes**: What works on which system
- **Potential issues**: Common failure modes and fixes

---

## Warhol-Style Prompts

### 1. Celebrity Portrait (Marilyn Formula)

**Target**: Single portrait with vivid non-naturalistic colors on flat single-color background

**Prompt**:
```
Andy Warhol silkscreen portrait style, [subject's face], flat electric hot pink background 
(#FF69B4), golden yellow face (#FFD700), electric yellow hair (#FFFF00), red lips (#FF0000), 
teal eye shadow (#00CED1), black photographic outline, flat color fills only, no gradients, 
no realistic skin tone, photographic transfer texture, silkscreen flatness
```

**Platform notes**:
- Midjourney: Works well with `--style raw` added; omit hex codes for MJ
- DALL-E 3: Include hex codes; works very literally
- Gemini: Natural language description of "Warhol Marilyn series" anchors well

**Common issues**:
- Gradient shadows: add "no shadows, no gradient lighting"
- Natural skin color: add "non-naturalistic, electric, impossible colors"
- Wrong artist style: add "NOT Lichtenstein, NO Ben Day dots"

---

### 2. Warhol 4-Panel Grid

**Target**: 4 repeats of same face with different colors per panel

**Prompt**:
```
Andy Warhol Marilyn Diptych style 2x2 grid, same portrait of [subject] repeated four times, 
each panel has completely different vivid flat colors: 
panel 1 (hot pink background, gold face), 
panel 2 (cobalt blue background, lime face), 
panel 3 (orange background, pink face), 
panel 4 (lime background, yellow face), 
photographic silkscreen transfer, flat fills, no gradients
```

**Platform notes**:
- Describing all 4 color sets explicitly gives best grid color variation
- Midjourney: Add `--ar 1:1`
- DALL-E: Tends to produce 2×2 reliably with explicit "2×2 grid"

**Common issues**:
- Only 1–2 panels rendered: add "all four panels clearly distinct colors"
- Panels merged visually: add "each panel separated, clear grid structure"

---

### 3. Warhol Consumer Product

**Target**: Consumer product at monumental scale with authentic label colors

**Prompt**:
```
Andy Warhol Campbell's Soup Cans style, single [product], silkscreen print on canvas, 
product label colors closely matching original packaging (red and white for soup can), 
slightly intensified saturation, flat fills, no shadows, no gradients, 
consumer product as fine art subject, isolated on flat background
```

**Works for**: Soup cans, soft drink cans, cereal boxes, product bottles

---

### 4. Warhol Day-Glo Portrait

**Target**: Late-period fluorescent Warhol with impossible neon colors

**Prompt**:
```
Andy Warhol late period fluorescent silkscreen, portrait of [subject], 
day-glo fluorescent palette: electric magenta (#FF00FF) face, 
fluorescent cyan (#00FFFF) background, acid lime (#CCFF00) hair, 
flat fills maximum saturation, photographic transfer, silkscreen flatness
```

---

## Lichtenstein-Style Prompts

### 5. Romance Comic Close-Up

**Target**: Woman in comic book romance panel with Ben Day dots and speech bubble

**Prompt**:
```
Roy Lichtenstein romance comic book painting, close-up of a woman's face, 
single tear on cheek, Ben Day cyan halftone dots (#00BFFF) in shaded areas 
arranged in regular circular grid on white background, 
thick uniform black outlines, flat red and yellow fills, 
white oval speech bubble with bold all-caps text reading: "[dramatic dialogue]", 
primary colors only, no gradients, no soft shadows, hand-painted halftone dots
```

**Platform notes**:
- DALL-E: Extremely reliable for Lichtenstein style with artist name anchor
- Midjourney: Add `--ar 3:4` for portrait orientation
- Key: describe dots as "circular, regular grid, evenly spaced" to prevent scatter

---

### 6. War Comic Explosion

**Target**: WHAAM!-style action panel with integrated onomatopoeia

**Prompt**:
```
Roy Lichtenstein WHAAM! painting style, fighter jet firing rocket, 
massive explosion in right frame, large integrated WHAAM! text (bold block letters, 
red fill, black outline), Ben Day red halftone dots in explosion smoke area, 
flat yellow and blue fills, thick black outlines, two-panel horizontal composition,
primary colors only, no gradients, comic book war action
```

**Platform notes**:
- Works best when specifying two-panel composition explicitly
- WHAAM! text integration is tricky — specify "text integrated INTO the image, not a caption"

---

### 7. Lichtenstein Still Life

**Target**: Everyday object rendered in comic-print graphic style

**Prompt**:
```
Roy Lichtenstein still life painting, [household object: ball of twine / golf ball / telephone], 
flat graphic rendering of mundane object, Ben Day cyan halftone dots for shading,
thick bold black outlines, flat primary colors, white background, 
compressed graphic space, no shadows — shadows as flat shapes only,
everyday object treated as comic-book graphic
```

---

## Haring-Style Prompts

### 8. Haring Subway Chalk Style

**Target**: White bold figure on black ground — subway chalk aesthetic

**Prompt**:
```
Keith Haring subway chalk drawing style, white continuous bold line figures on black background, 
thick uniform line weight throughout, 
[specific figure: crawling baby / barking dog / dancing human], 
short radiant energy lines emanating from figure, 
simplified geometric cartoon body, chalk-on-dark aesthetic, 
no realistic detail, no color fills — white lines only on black, 
two colors only
```

**Platform notes**:
- Specify "white lines on black" — without this AI defaults to black on white
- "continuous line" is important for Haring's uniform weight quality
- "simplified geometric cartoon body" prevents realistic figure rendering

---

### 9. Haring Mural Full Color

**Target**: Multiple colorful figures filling frame

**Prompt**:
```
Keith Haring mural style, many dancing human figures filling entire frame, 
thick uniform black outlines on each figure, each figure filled with different flat primary color 
(red, yellow, blue, green, orange), energetic radiant action lines, 
all figures overlapping and interacting, joyful dynamic movement, 
no gradients, no realistic detail, completely flat fills, 
cartoonish simplified body forms, all-over pattern filling all space
```

---

## Basquiat-Style Prompts

### 10. Basquiat Skull Painting

**Target**: Raw expressionist skull with text and crown motif

**Prompt**:
```
Jean-Michel Basquiat neo-expressionist painting style, skull or head with crude outline, 
raw canvas texture visible as ground (#F5F0E8), layered acrylic paint surface with history visible, 
anatomical labels scrawled in handwriting, crown symbol (♛) above head, 
black and yellow ochre dominant palette with cobalt blue accent, 
paint drips, rough gestural marks, graffiti-influenced, 
crossed-out words visible, NOT clean or graphic — raw and layered surface
```

**Platform notes**:
- DALL-E handles "layered paint texture" better than Midjourney
- Specifying "NOT clean or graphic" prevents AI defaulting to Lichtenstein/Warhol flatness
- "raw canvas visible" is a strong signal for appropriate surface quality

---

## Digital-Age Pop Prompts

### 11. Neon Pop Portrait

**Target**: Contemporary neon flatness on dark background

**Prompt**:
```
contemporary neon pop art portrait, [subject], 
flat digital illustration, electric hot pink (#FF007F) and cyan (#00FFFF) fills on black background,
bold black outlines, flat saturated color zones, maximum chroma saturation, 
no gradients, no photorealistic shadows, neon sign color logic applied to portrait, 
completely flat fills
```

---

### 12. Vaporwave Pop Consumer Object

**Target**: Product in retrowave 80s digital palette

**Prompt**:
```
vaporwave aesthetic pop art, [product or object], 
lavender (#B967FF) and pink (#FF71CE) and cyan (#01CDFE) color palette, 
80s computer graphic quality, retrowave aesthetic, 
flat digital graphic, optional grid floor perspective, 
nostalgia commodity aesthetic, retro Japanese aesthetic,
no gradients — flat color zones
```

---

## Combination / Hybrid Prompts

### 13. Pop + Surrealism

**Target**: Lichtenstein visual language with surrealist imagery

**Prompt**:
```
Roy Lichtenstein painting style meets Salvador Dali surrealism, 
[surrealist subject: melting clock / floating eyeballs / impossible architecture],
rendered in comic-book pop art: Ben Day cyan dots, thick black outlines,
primary color fills, but depicting surrealist subject matter,
speech bubble with dreamlike text, flat graphic treatment of impossible imagery
```

---

### 14. Pop + Geometric / Minimalist

**Target**: Mondrian-like grid composition with Pop color intensity

**Prompt**:
```
Pop Art meets Mondrian geometric abstraction,
grid composition of colored rectangles,
colors at maximum Pop saturation (electric red, vivid yellow, cobalt blue),
thick black grid lines (not subtle),
flat fills, no gradients, no tonal variation,
Lichtenstein-style flat fills in Mondrian grid structure
```

---

## Negative Prompt Templates

Use these to prevent common failures:

**For Warhol**:
```
no Ben Day dots, no drawn bold outlines, no comic book style, no realistic skin, 
no gradients, no environmental backgrounds, no soft shadows
```

**For Lichtenstein**:
```
no realistic rendering, no soft shadows, no Warhol silkscreen style, 
no random dot scatter, no gradient fills, no pastel colors
```

**For Haring**:
```
no realistic figures, no halftone dots, no speech bubbles, 
no photo source, no multiple outline weights, no gradients
```

**For Basquiat**:
```
no clean flat fills, no systematic color, no hard graphic outlines, 
no silkscreen effect, no halftone dots
```
