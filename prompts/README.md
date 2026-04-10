# Pop Art Prompting Guide

## Overview

This guide explains how to prompt AI image generators (Midjourney, DALL-E, Gemini, Stable Diffusion) for accurate Pop Art results. The key challenge: **"pop art" as a generic keyword is unreliable** — it often produces generic bright-color results without the specific visual logic of any particular Pop Art variant.

This guide provides precision language for each substyle.

---

## Why Generic "Pop Art" Fails

The phrase "pop art" in prompts tends to produce:
- Brightly colored generic illustration
- Sometimes halftone dots (usually incorrectly distributed)
- Often bright gradient colors (not flat)
- Mixing of Warhol, Lichtenstein, and street art styles without precision
- Comic-book aesthetics without the structural logic

To get authentic results, **specify the substyle explicitly** with supporting visual descriptor terms.

---

## Substyle-Specific Keyword Sets

### Warhol Style
**Core keywords**: `Andy Warhol silkscreen portrait style, flat color fills, photographic transfer, non-naturalistic colors, serial grid, no gradients, solid flat backgrounds`

**Effective additions**:
- `celebrity portrait with unnatural vivid colors`
- `fluorescent screen printing, registration imperfection`
- `Warhol Marilyn series color treatment`
- `silkscreen flatness, ink deposit texture`
- `bold flat single-color background`

**Avoid in prompts**: Ben Day dots (Lichtenstein), drawn bold outlines (Lichtenstein), speech bubbles (Lichtenstein)

---

### Lichtenstein Style
**Core keywords**: `Roy Lichtenstein comic book style, Ben Day halftone dots, bold black outlines, primary colors, flat color fields, no gradients`

**Effective additions**:
- `Ben Day dots, cyan halftone, regular dot grid`
- `thick black outlines, hard edges`
- `primary color palette: red, yellow, blue, black, white`
- `comic book panel, speech bubble`
- `dramatic angle, frozen action`
- `hand-painted halftone dot simulation`

**Avoid in prompts**: photo-realistic, gradients, soft shadows, Warhol grid format

---

### Haring Style
**Core keywords**: `Keith Haring style, bold black continuous line, flat color fill, energetic figures, simplified iconography, radiant lines`

**Effective additions**:
- `uniform line weight throughout`
- `flat saturated single-color fills inside black outlines`
- `crawling baby, barking dog, simple human figures`
- `radiant energy lines emanating from figures`
- `subway chalk drawing style` (for B&W works)
- `democratic street art aesthetic`

**Avoid in prompts**: realistic figures, gradients, shadows, halftone dots

---

### Basquiat Style
**Core keywords**: `Jean-Michel Basquiat neo-expressionist, raw canvas texture, layered paint, scrawled text, crossed-out words, crown motif`

**Effective additions**:
- `mixed media on raw canvas, oil stick and spray paint`
- `anatomical diagrams with hand-written labels`
- `crossed-out words visible beneath paint`
- `African-inspired figures, heroic Black protagonist`
- `textured layered surface, paint drips`
- `SAMO graffiti aesthetic`

**Avoid in prompts**: clean graphic, flat fills, systematic color, mechanical precision

---

## Structural Keywords by Visual Element

### For Flat Color (anti-gradient)
- `flat color fills, no gradients, solid color areas`
- `screen print color separation, limited palette`
- `posterized flat tones, no smooth transitions`
- `solid ink deposit, silkscreen flatness`

### For Ben Day Dots / Halftone
- `Ben Day halftone dots, regular dot grid, cyan dots on white`
- `comic book halftone pattern, evenly spaced circular dots`
- `Lichtenstein-style dot screen, hand-painted halftone`
- `mechanical halftone pattern, printing dot grid`

### For Bold Outlines
- `thick black ink outlines, bold contour lines`
- `comic book inking style, uniform outline weight`
- `hard edge graphic, black line art`
- `cel-animation outline style` (related approximation)

### For Serial/Grid Layout
- `Warhol grid format, 4x4 repeated portrait panels`
- `serial repetition with color variation, silkscreen series`
- `same image repeated with different color treatments`

### For Unnatural Color Assignment
- `non-naturalistic color, vivid arbitrary color fills`
- `electric green skin, hot pink hair, blue face`
- `unnatural portrait colors, Warhol color distortion`

---

## Platform-Specific Notes

### Midjourney
- Use `--style raw` for less AI interpretation
- Add substyle-specific artist name as reference: `in the style of Roy Lichtenstein`
- Combine style descriptor with subject: `[subject], [style keywords], [technical descriptors]`
- Ben Day dots work well with: `halftone dots, comic book print, Lichtenstein pop art`

### DALL-E 3
- More sensitive to artist name invocation
- Pair artist name with visual descriptors for better results
- Use negative constraints: `no gradients, no realistic shadows`
- DALL-E tends toward more literal interpretation — be specific

### Stable Diffusion / SDXL
- Lora models for specific Pop Art styles exist (search Civitai)
- Generic keywords: `pop_art, lichtenstein_style, warhol_style`
- CLIP interrogator on reference images produces better prompt reconstruction
- CFG scale 7-9 for style adherence

### Gemini Image
- Natural language style descriptions work well
- Reference specific artworks: `in the style of Marilyn Diptych by Andy Warhol`
- Describe the visual outcome rather than just style name

---

## Prompt Template Structure

```
[SUBSTYLE ANCHOR] + [SUBJECT DESCRIPTION] + [VISUAL TECHNIQUE DESCRIPTORS] + [COLOR SPECIFICATION] + [AVOID/NEGATIVE]
```

**Example — Warhol portrait**:
```
Andy Warhol silkscreen portrait style, [subject], flat vivid non-naturalistic colors, 
electric pink background, yellow hair, orange face, bold flat fills, 
no gradients, no realistic shadows, photographic transfer texture
```

**Example — Lichtenstein scene**:
```
Roy Lichtenstein comic book style, [scene description], Ben Day cyan halftone dots on white, 
thick black outlines, red and yellow flat fills, primary color palette only, 
speech bubble with bold all-caps text, no gradients, no soft shadows
```

**Example — Haring figure**:
```
Keith Haring style, [figure description], thick uniform black continuous outline, 
flat [color] fill inside outlines, radiant energy lines, 
simplified cartoonish figure, white chalk on black background,
no gradients, no realistic detail
```

---

## Template Files

- `warhol-style-prompts.json` — 12 ready-to-use Warhol prompts for various subjects
- `lichtenstein-style-prompts.json` — 12 ready-to-use Lichtenstein prompts for various scenes
- `street-art-pop-prompts.json` — Haring and Basquiat prompts
- `digital-pop-prompts.json` — Contemporary and digital-age Pop prompts
- `color-control-prompts.md` — How to specify colors in Pop context
- `benday-effect-prompts.md` — Specific language for halftone/dot effects

---

## Common Errors and Fixes

| Problem | Cause | Fix |
|---|---|---|
| Gradient shadows instead of flat | AI defaults to realistic lighting | Add "flat fills only, no gradients, no soft shadows, solid color areas" |
| Dots are random scatter | AI interprets "dots" loosely | Add "regular grid, evenly spaced, Ben Day dots, same-size circles" |
| Too many colors | AI adds richness | Add "maximum 5 colors total, restricted palette, primary colors only" |
| Blurry or soft outlines | AI blending | Add "hard edges, sharp contours, crisp black outlines" |
| Generic bright style instead of specific substyle | "pop art" too vague | Specify artist name + specific visual descriptors |
| Ben Day dots on Warhol-style result | Mixed substyles | Remove dot keywords; use "silkscreen flat fills" instead |
