# Color Control in Pop Art Prompts

## Why Color Needs Special Attention

Pop Art color is counterintuitive for AI systems: the goal is NOT naturalistic, harmonious, or beautiful color — it is **deliberately unnatural, deliberately flat, and deliberately limited**. Most AI systems default toward:

- Naturalistic color (skin looks like skin)
- Smooth transitions (gradient shadows and highlights)
- Rich varied palettes (many subtle tones)
- Harmonious combinations (analogous or complementary schemes)

Pop Art demands the opposite.

---

## Strategy 1: Explicit Hex Color Specification

For maximum control, specify colors by hex value:

```
flat electric pink background (#FF69B4), golden yellow face (#FFD700), 
vivid red lips (#FF0000), cyan eye shadow (#00CED1)
```

Most AI systems can interpret hex codes to varying degrees. Midjourney does poorly with hex; DALL-E and Gemini handle them better.

---

## Strategy 2: Vivid Color Name Anchors

Name colors at their most vivid, unambiguous version:

**Instead of**: "pink background"
**Use**: "electric hot pink background, vivid magenta-pink, fully saturated"

**Instead of**: "blue eyes"
**Use**: "teal eye shadow, deep turquoise, vivid cyan blue"

**Instead of**: "yellow hair"
**Use**: "electric yellow hair, chrome yellow, vivid cadmium yellow"

**Vivid name modifiers that help**:
- electric, neon, vivid, fluorescent, saturated, pure, bright
- chrome (yellow), cobalt (blue), cadmium (red/yellow), hot (pink), acid (green)

---

## Strategy 3: Anti-Gradient Language

To prevent gradient/gradual shading:
```
flat color fills only, no gradients, no smooth transitions,
solid unmodulated color areas, flat ink deposit quality,
no tonal variation within color zones, no airbrush,
silkscreen flat color separation
```

---

## Strategy 4: Unnatural Color Assignment

For Warhol-style portrait recoloring, instruct:
```
non-naturalistic color assignment: electric green skin, 
vivid yellow hair (not natural hair color), 
hot pink face (not realistic flesh tone), 
blue lips, teal eye shadow
```

Or describe the desired mapping explicitly:
```
background: hot pink; face: golden yellow; hair: electric yellow; 
lips: red; eye shadow: cyan; outline: black
```

---

## Strategy 5: Color Count Control

Limiting the palette:
```
maximum 5 distinct colors total (including black and white),
restricted palette, primary colors only,
limited color range as in silkscreen printing
```

Or explicitly name all colors allowed:
```
using only: red #E8001A, yellow #FFEB00, blue #0033CC, black #000000, white #FFFFFF
```

---

## Substyle Color Language Cheatsheet

### Warhol Portrait Colors
```
Vivid non-naturalistic portrait colors:
- Background: flat electric [pink/blue/orange/lime] — single solid color
- Skin/face: [golden yellow / hot pink / lime green / cobalt blue] — never natural
- Hair: [electric yellow / vivid orange / acid green] — never natural brown/black/blonde
- Lips: deep red or hot pink
- Eye area: teal, violet, or complementary to face color
- Outline: photographic derived (not drawn)
```

### Lichtenstein Colors
```
Primary comic book palette only:
- Process red: vivid pure red (#E8001A)
- Process yellow: vivid pure yellow (#FFEB00)
- Process blue: vivid pure blue (#0033CC)
- Halftone dots: cyan (#00BFFF) or red (#FF3344) — on white ground
- Background: white (#FFFFFF)
- Outline: pure black (#000000)
NO: green, purple, orange, pink, brown, earth tones, pastels
```

### Haring Colors
```
Full primary/secondary fills:
- Red, yellow, blue, green, orange (each pure, at full saturation)
- Black outlines always
- One flat color per figure
- Background: single flat color contrasting with figures
OR two-color system (black + white only for subway work)
```

### Basquiat Colors
```
Raw expressive palette:
- Raw canvas base: #F5F0E8 (not painted white)
- Black: #1A1A1A
- Yellow ochre: #CC9900
- Cobalt blue: #0047AB (accent)
- Cadmium red: #CC0022 (accent)
AVOID: clean, bright, flat fills — expressionist application
```

### Digital Pop Neon
```
Beyond-print electric palette on dark ground:
- Background: black #000000 or deep purple
- Primary: neon pink #FF007F or electric magenta #FF00FF
- Secondary: cyan #00FFFF
- Accent: lime #00FF41 or electric orange #FF6600
RGB maximum channel values — colors impossible in print
```

---

## Controlling Color Temperature

Pop Art generally avoids warm ambient light or color temperature shifts. To specify:
```
no warm light cast, no golden hour color temperature,
no orange atmospheric tint, colors at neutral color temperature,
pure chroma without temperature bias
```

---

## Common Color Mistakes and Fixes

| Mistake | What Happened | Fix |
|---|---|---|
| Warm gradient shadow | AI added realistic lighting | Add "no warm shadows, flat fills only, cold blue shadows are flat shapes" |
| Natural skin tone | AI defaulted to realistic | Add "non-naturalistic skin, vivid arbitrary face color" |
| Muted/desaturated | AI softened colors | Add "maximum saturation, vivid fully-saturated colors" |
| Too many subtle tones | AI added richness | Add "maximum 5 distinct colors, restricted palette" |
| Analogous harmony | AI picked harmonious scheme | Add "high contrast, complementary colors, avoid analogous harmony" |
| Pink when yellow specified | Color drift | Be more specific: "chrome yellow #FFD700, not pink, not orange" |

---

## Color Palette Specifications (Reference Strings)

Paste these directly into AI image prompts:

**Warhol Marilyn Pink Variant**:
`flat hot pink background #FF69B4, golden yellow face #FFD700, electric yellow hair #FFFF00, red lips #FF0000, teal eye shadow #00CED1, black outline`

**Lichtenstein Primary**:
`white background #FFFFFF, process red #E8001A, process yellow #FFEB00, process blue #0033CC, cyan halftone dots #00BFFF, black outlines #000000, maximum 5 colors only`

**Haring Two-Color**:
`black ground #1A1A1A, white chalk lines #FFFFFF, two colors only, no fills`

**Digital Pop Neon**:
`black background #000000, neon pink #FF007F, cyan #00FFFF, lime accent #CCFF00, maximum saturation, beyond-print electric colors`
