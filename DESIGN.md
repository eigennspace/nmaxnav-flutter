---
name: NMax Navigator
colors:
  surface: '#0f141b'
  surface-dim: '#0f141b'
  surface-bright: '#343941'
  surface-container-lowest: '#090f15'
  surface-container-low: '#171c23'
  surface-container: '#1b2027'
  surface-container-high: '#252a32'
  surface-container-highest: '#30353d'
  on-surface: '#dee2ec'
  on-surface-variant: '#c3c6d7'
  inverse-surface: '#dee2ec'
  inverse-on-surface: '#2c3138'
  outline: '#8d90a0'
  outline-variant: '#434655'
  surface-tint: '#b4c5ff'
  primary: '#b4c5ff'
  on-primary: '#002a78'
  primary-container: '#2563eb'
  on-primary-container: '#eeefff'
  inverse-primary: '#0053db'
  secondary: '#4cd7f6'
  on-secondary: '#003640'
  secondary-container: '#03b5d3'
  on-secondary-container: '#00424e'
  tertiary: '#4ae176'
  on-tertiary: '#003915'
  tertiary-container: '#007e37'
  on-tertiary-container: '#c1ffc5'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#dbe1ff'
  primary-fixed-dim: '#b4c5ff'
  on-primary-fixed: '#00174b'
  on-primary-fixed-variant: '#003ea8'
  secondary-fixed: '#acedff'
  secondary-fixed-dim: '#4cd7f6'
  on-secondary-fixed: '#001f26'
  on-secondary-fixed-variant: '#004e5c'
  tertiary-fixed: '#6bff8f'
  tertiary-fixed-dim: '#4ae176'
  on-tertiary-fixed: '#002109'
  on-tertiary-fixed-variant: '#005321'
  background: '#0f141b'
  on-background: '#dee2ec'
  surface-variant: '#30353d'
typography:
  display-lg:
    fontFamily: Hanken Grotesk
    fontSize: 48px
    fontWeight: '800'
    lineHeight: 56px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Hanken Grotesk
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
  headline-lg-mobile:
    fontFamily: Hanken Grotesk
    fontSize: 28px
    fontWeight: '700'
    lineHeight: 36px
  title-lg:
    fontFamily: Hanken Grotesk
    fontSize: 22px
    fontWeight: '600'
    lineHeight: 28px
  body-lg:
    fontFamily: Hanken Grotesk
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 26px
  label-lg:
    fontFamily: JetBrains Mono
    fontSize: 16px
    fontWeight: '500'
    lineHeight: 20px
    letterSpacing: 0.05em
  label-md:
    fontFamily: JetBrains Mono
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
    letterSpacing: 0.08em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  touch-target-min: 56px
  gutter: 16px
  margin-edge: 20px
  stack-gap: 12px
  container-padding: 24px
---

## Brand & Style
The design system is engineered for the high-velocity, high-stakes environment of motorcycle navigation. It adopts a **Premium Automotive / Glassmorphic** style, blending the utility of a performance dashboard with the aesthetics of modern luxury software. 

The brand personality is precise, reliable, and adventurous. It prioritizes "glanceability"—the ability for a rider to extract critical information in milliseconds under varying light conditions. The UI utilizes deep, "Near Black" canvases to minimize glare and eye strain during night rides, while employing vibrant, glowing accents to ensure readability in direct sunlight. Tactile feedback is simulated through soft glows and translucent layering, creating a sense of depth that separates navigation data from interface controls.

## Colors
This design system uses a hyper-functional dark palette designed for outdoor high-contrast performance.

- **Backgrounds:** The base layer is `#0B0F17` (Near Black), providing a void-like depth that makes active elements pop.
- **Surfaces:** Floating containers use `#161B22` with varying levels of opacity (80-90%) to facilitate glassmorphism.
- **Primary Accents:** Blue (`#2563EB`) is used for the primary route line and critical "Next Turn" indicators.
- **Secondary Accents:** Cyan (`#06B6D4`) provides high-visibility highlights for secondary data like ETA, distance, and weather.
- **Semantic Colors:** Success, Warning, and Error colors are saturated to ensure they are unmistakable even through a helmet visor or in peripheral vision.

## Typography
The typography is centered around **Hanken Grotesk** for its exceptional clarity and modern, technical feel. **JetBrains Mono** is introduced for labels and telemetry data (speed, coordinates, time) to evoke a professional instrumentation aesthetic.

- **Headlines:** Set in extra-bold weights for navigation instructions (e.g., "TURN LEFT").
- **Telemetry:** Labels for speed and distance use Monospaced fonts to prevent layout jitter as numbers change rapidly.
- **Scale:** Sizes are oversized compared to standard mobile apps to accommodate viewing from a distance (handlebar mount) and through vibrations.

## Layout & Spacing
The layout follows a **Safe-Zone Grid** model. Because riders often use gloves, the system mandates a minimum touch target of 56x56px for all interactive elements.

- **Content Reflow:** On mobile (portrait), primary navigation controls are anchored to the bottom third of the screen for easy thumb access.
- **Safe Areas:** A 20px outer margin is maintained to ensure content isn't obscured by phone mount brackets.
- **Visual Hierarchy:** Critical navigation prompts occupy the top 25% of the screen in a "Head-Up Display" (HUD) style.

## Elevation & Depth
Elevation is communicated through **Glassmorphism and Glows** rather than traditional drop shadows.

- **Surface Layers:** Elevated elements use a semi-transparent `#161B22` fill with a `20px` backdrop blur.
- **Outer Glows:** Active or high-priority cards (like an incoming hazard warning) feature a subtle 8px outer glow using the primary or semantic color (e.g., a soft red glow for "Hazard Ahead").
- **Borders:** Containers use a 1px "inner-glow" border (white at 10% opacity) on the top and left edges to simulate light hitting a physical edge.

## Shapes
The shape language is **distinctly rounded** to soften the technical nature of the UI and align with automotive interior design.

- **Primary Containers:** Use a `16px` (rounded-lg) radius.
- **Instructional Cards:** Larger cards use `24px` (rounded-xl) to feel like integrated dashboard modules.
- **Inputs & Buttons:** Maintain a consistent `16px` radius for a cohesive, friendly yet professional look.

## Components
Consistent component styling ensures the app remains usable under motion:

- **Buttons:** High-contrast backgrounds (`#2563EB`) with bold white text. Use "Squircle" shapes. Secondary buttons use an outlined style with a 2px stroke.
- **Navigation Cards:** Massive, glassmorphic cards at the top of the screen. The "Next Turn" icon should be the largest visual element.
- **Glove-Friendly Toggles:** Oversized switches and segmented controls with clear haptic-like visual states.
- **Lists:** High row heights (min 72px) with clear separators and large icons to prevent accidental taps.
- **Status Chips:** Small, pill-shaped indicators for GPS strength, battery, and connection, using the `label-md` JetBrains Mono font.
- **Bottom Sheet:** Persistent "Quick Actions" sheet (Gas, Food, Save) with a 24px corner radius, accessible via a large drag handle.
