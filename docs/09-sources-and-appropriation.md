# Sources and Appropriation in Pop Art

## The Appropriation Principle

Pop Art did not invent new imagery — it **took existing imagery and changed its context**. This is the core conceptual operation:

1. Find a source image from mass culture (advertisement, comic panel, photograph, product label)
2. Apply a graphic transformation (outline, dot screen, color shift, scale change)
3. Place the result in a fine art context (gallery wall, painted canvas, silkscreen print)

The content remains recognizable; the transformation is surface-level. The *meaning* changes through context, not through reinvention.

---

## Category 1: Consumer Product Packaging

### Warhol's Product Works
**Source material**: Standard grocery store packaging — exactly as sold in supermarkets

**Transformation process**:
1. Photograph the product from a neutral angle
2. Transfer to silkscreen (or trace as clean vector outline)
3. Reproduce at canvas scale
4. Apply ink in exact or slightly intensified product colors

**What changes**: Size (monumental), context (gallery), material (canvas/silkscreen vs. printed cardboard)
**What doesn't change**: Logo, typography, color scheme, composition

**Examples**:
- *Campbell's Soup Cans* (1962): 32 canvases, each depicting a different Campbell's flavor; colors match actual cans
- *Brillo Boxes* (1964): Plywood boxes painted to resemble actual Brillo pad shipping cartons
- *Heinz Tomato Ketchup* (1964): Silkscreen on canvas of bottle

**Conversion technique for digital simulation**:
- Use product photography as reference
- Convert to flat graphic: remove photographic shadows, replace with flat color zones
- Trace outlines with heavy vector line
- Replace gradients with flat color matches
- Optional: add slight ink saturation variation for silkscreen feel

---

## Category 2: Celebrity Photographs

### Warhol's Portrait Works
**Source material**: Press photographs, promotional headshots, news agency photos

**Transformation process**:
1. Source a high-contrast portrait photograph (black-and-white)
2. Create high-contrast photographic positive (maximizing shadows, eliminating midtones)
3. Transfer to silkscreen
4. Print in flat unnatural color over the photo structure

**Photo conversion rules**:
- Reduce to 2-tone (black/white) with slight midtone threshold
- Skin texture, fine hair detail: eliminated in reduction
- Eye, lip, hair outline: preserved as black
- Interior shading: becomes flat black or near-black zones
- Highlights: becomes flat white or applied color

**Examples**:
- *Marilyn Diptych* (1962): Liz Taylor press photo, 50 repetitions
- *Mao* (1972): Based on the official Chinese Communist portrait photo
- *Mick Jagger* (1975): Rock photography → silkscreen series

**Color Transformation**:
- Black and white photo provides the structural drawing
- Flat color fills applied to: background, face, hair, lips (each independent)
- Colors deliberately non-naturalistic (green face, pink hair)
- Color choices evoke artificial reproduction, not natural appearance

---

## Category 3: Comic Book Panels

### Lichtenstein's Comic Sources
**Source material**: DC and Marvel Comics from the late 1950s and early 1960s — primarily war comics, romance comics

**Original sources identified**:
- *Whaam!* (1963) based on *All-American Men of War* #89, DC Comics, 1962
- *Drowning Girl* (1963) from *Secret Hearts* #83, DC Comics, 1962
- *Look Mickey* (1961) from a Little Golden Book illustration

**Transformation process**:
1. Select a single panel or portion of a panel
2. Redraw at large scale (typically 5–8 feet)
3. Replace photomechanical halftone with hand-painted dot simulation
4. Intensify color relationships (more saturated, more primary)
5. Simplify background and figure outlines (removing visual noise)
6. Enlarge and clarify speech bubble text

**What gets changed**:
- Scale: panel image enlarged 30–50x
- Dots: photomechanical halftone → hand-painted Ben Day simulation
- Color: limited, more saturated, more primary
- Composition: often cropped, sometimes combined from multiple panels

**What gets preserved**:
- Narrative moment (the scene content)
- Speech bubble text (sometimes verbatim, sometimes modified)
- Dramatic framing and foreshortening
- Genre conventions (war drama, romantic melodrama)

---

## Category 4: Advertising and Commercial Illustration

### Visual Source Treatment
**Source material**: Magazine advertisements, billboard illustrations, product catalogs, newspaper display ads

**Common sources**:
- Aviation advertisements (jets, speed, modernity)
- Domestic appliance ads (washing machines, refrigerators, TVs)
- Food and beverage advertising
- Pharmaceutical advertising

**Transformation approach**:
- Often used more directly than comic panels — less redrawing
- Advertising illustration already uses flat, graphic, high-contrast style
- Scale increase and context change sufficient as transformation
- Juxtaposition of multiple ad fragments in same composition (Rosenquist's approach)

---

## Category 5: News and Press Photography

### Warhol's Death and Disaster Series
**Source material**: News wire photographs of accidents, suicides, executions, race riots

**Transformation process**:
- High-contrast photographic conversion (same as portrait work)
- Serial repetition (same image 4–15 times per work)
- Minimal color — often monochromatic or very limited palette
- Large scale (confrontational)

**Conceptual effect of transformation**:
- Repetition distances: the more you see it, the less you feel
- Mass media processes death images the same way it processes advertising
- The viewer's numbing response to repeated horror is the subject

---

## Graphic Conversion Techniques Reference

### Photo → Silkscreen Look
```
1. Convert to grayscale
2. Apply threshold: adjust to retain ~30-40% of pixels as black
3. Add slight poster edge / find edges effect
4. Quantize to 2 values (black, white/transparent)
5. Place as "key" layer over flat color fills
6. Apply slight Gaussian blur (0.5-1px) to key layer for slight softness
7. Flatten with color layer below key
```

### Comic Panel → Lichtenstein Look
```
1. Increase contrast: +50-70%
2. Reduce to primary palette: posterize to 4-6 levels
3. Map posterize levels to: white, yellow/red flat, cyan dots, black
4. Replace gradient areas with simulated dot grid at appropriate density
5. Strengthen outlines: apply edge detection, merge with original
6. Increase outline width to 2-4px
7. Optional: add slight color saturation boost to flat areas
```

### Product Photo → Flat Graphic
```
1. Remove background (isolate product)
2. Identify major color zones (label, can body, lid, text)
3. Replace each zone with flat pure color (no gradient, no shadow)
4. Keep text/logo in original typeface
5. Add unified black outline around entire product
6. Optional: slight registration drift on color layer
```

---

## Appropriation Ethics and Context

Note on creative use of these techniques:
- Transformative use (changing scale, medium, context, purpose) is the legal and conceptual principle
- Direct reproduction of copyrighted material without transformation is different from Pop Art appropriation
- For AI generation: describe Pop Art transformation logic, not specific copyrighted source images
- For shader/code: implement the transformation process, not specific imagery

---

## See Also
- `docs/07-variants-and-substyles.md` — How different artists approach sources differently
- `docs/08-material-production.md` — Technical production context
- `prompts/README.md` — How to describe Pop Art transformation for AI systems
