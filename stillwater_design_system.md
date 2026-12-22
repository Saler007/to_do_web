---
name: "Stillwater"
description: "A calm, monochrome-leaning, distraction-free design system for organized task management."
---

## Overview

Stillwater is built for quiet focus and unhurried clarity. It strips away bright, noisy colors in favor of warm paper surfaces, soft stone containers, and deep charcoal-slate typography. Inspired by structured daily planners, the interface pairs a crisp navigation sidebar with spacious, tactile task cards so users can organize their work across To-do, Doing, and Done columns without visual fatigue.

- **Style:** Quiet Minimalism — warm neutral surfaces, generous whitespace, subtle hairline borders, and restrained typography.
- **Audience:** Individuals seeking a calm, low-stimulation web workspace for daily planning and task organization.
- **Theme Polarity:** Light mode by default, using soft warm off-whites and muted slate tones.

## Colors

The palette avoids saturated hues. Deep charcoal-slate (`primary`) anchors active states, completed checkboxes, and primary actions, while warm off-white paper (`surface`) and crisp white (`surface-container-lowest`) separate the sidebar, board backdrop, and individual task cards.

- **Primary:** Deep charcoal-slate for high-contrast text, active list indicators, and checked states.
- **Secondary & Neutrals:** Warm stone and mist tones for column backdrops, subtle dividers, and muted task counts.
- **Semantic Restraint:** Status colors are reserved strictly for destructive or error feedback and never used decoratively.

```yaml
colors:
  light:
    primary: "#333E3C"
    on-primary: "#FFFFFF"
    primary-container: "#4A5553"
    on-primary-container: "#BDC9C6"
    secondary: "#5B5F5E"
    on-secondary: "#FFFFFF"
    secondary-container: "#DDE0DF"
    on-secondary-container: "#5F6362"
    tertiary: "#483834"
    on-tertiary: "#FFFFFF"
    tertiary-container: "#604F4A"
    on-tertiary-container: "#D9C2BB"
    error: "#BA1A1A"
    on-error: "#FFFFFF"
    error-container: "#FFDAD6"
    on-error-container: "#93000A"
    background: "#FBF9F8"
    on-background: "#1B1C1B"
    surface: "#FBF9F8"
    surface-dim: "#DCD9D9"
    surface-bright: "#FBF9F8"
    surface-container-lowest: "#FFFFFF"
    surface-container-low: "#F6F3F2"
    surface-container: "#F0EDEC"
    surface-container-high: "#EAE8E7"
    surface-container-highest: "#E4E2E1"
    on-surface: "#1B1C1B"
    surface-variant: "#DFE3E1"
    on-surface-variant: "#434847"
    outline: "#737877"
    outline-variant: "#C3C7C6"
    inverse-surface: "#303030"
    inverse-on-surface: "#F3F0EF"
    inverse-primary: "#BDC9C6"
    shadow: "#000000"
    scrim: "#000000"
  dark:
    primary: "#BDC9C6"
    on-primary: "#283231"
    primary-container: "#4A5553"
    on-primary-container: "#BDC9C6"
    secondary: "#C4C7C6"
    on-secondary: "#2D3130"
    secondary-container: "#434847"
    on-secondary-container: "#B2B6B4"
    tertiary: "#D9C2BB"
    on-tertiary: "#3C2D29"
    tertiary-container: "#604F4A"
    on-tertiary-container: "#D9C2BB"
    error: "#FFB4AB"
    on-error: "#690005"
    error-container: "#93000A"
    on-error-container: "#FFDAD6"
    background: "#131313"
    on-background: "#E4E2E1"
    surface: "#131313"
    surface-dim: "#131313"
    surface-bright: "#393939"
    surface-container-lowest: "#0E0E0E"
    surface-container-low: "#1B1C1B"
    surface-container: "#1F201F"
    surface-container-high: "#2A2A2A"
    surface-container-highest: "#353534"
    on-surface: "#E4E2E1"
    surface-variant: "#434847"
    on-surface-variant: "#C3C7C6"
    outline: "#8D9290"
    outline-variant: "#434847"
    inverse-surface: "#E4E2E1"
    inverse-on-surface: "#303030"
    inverse-primary: "#56615F"
    shadow: "#000000"
    scrim: "#000000"
```

## Typography

**Mulish** brings soft geometric clarity to list titles and column headers, while **Instrument Sans** keeps task titles and sidebar items effortless to scan at small sizes. **Spline Sans Mono** is reserved for tabular counts and keyboard shortcut hints.

```yaml
typography:
  display-lg:
    fontFamily: "Mulish"
    fontSize: 36px
    fontWeight: 700
    lineHeight: 44px
    letterSpacing: -0.5px
  display-lg-mobile:
    fontFamily: "Mulish"
    fontSize: 28px
    fontWeight: 700
    lineHeight: 34px
    letterSpacing: -0.25px
  headline-lg:
    fontFamily: "Mulish"
    fontSize: 28px
    fontWeight: 700
    lineHeight: 36px
    letterSpacing: -0.25px
  headline-md:
    fontFamily: "Mulish"
    fontSize: 20px
    fontWeight: 600
    lineHeight: 28px
    letterSpacing: -0.1px
  title-md:
    fontFamily: "Mulish"
    fontSize: 16px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: 0px
  body-lg:
    fontFamily: "Instrument Sans"
    fontSize: 15px
    fontWeight: 400
    lineHeight: 22px
    letterSpacing: 0px
  body-md:
    fontFamily: "Instrument Sans"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 20px
    letterSpacing: 0px
  label-lg:
    fontFamily: "Instrument Sans"
    fontSize: 14px
    fontWeight: 500
    lineHeight: 20px
    letterSpacing: 0px
  label-sm:
    fontFamily: "Instrument Sans"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 16px
    letterSpacing: 0.2px
  mono-sm:
    fontFamily: "Spline Sans Mono"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 16px
    letterSpacing: 0px
```

## Layout & Spacing

The desktop web application uses a fixed `260px` left navigation sidebar paired with a fluid main board workspace. Inside the board, three equal-width columns (`To-do`, `Doing`, `Done`) sit in a balanced CSS Grid with generous `24px` gutters. All spacing follows a strict `4px` / `8px` scale.

```yaml
spacing:
  gutter-xs: 4px
  gutter-sm: 8px
  gutter-md: 12px
  gutter-lg: 16px
  gutter-xl: 24px
  section: 32px
  page-margin: 32px
```

## Elevation & Depth

Hierarchy relies on tonal layering and low-contrast hairline outlines rather than heavy drop shadows. The sidebar sits on `surface-container-lowest` (`#FFFFFF`) separated from the `surface-container-low` (`#F6F3F2`) board canvas by a subtle `outline-variant` border. Task cards lift gently on `surface-container-lowest` (`#FFFFFF`) with a soft `1px` `outline-variant` border and no harsh shadows.

## Shapes

Corners are softly rounded to keep the interface approachable and calm without feeling bubbly. Task cards and input bars use `8px` (`DEFAULT`), columns use `12px` (`md`), and task checkboxes use `full` (`9999px`) for a tactile, pen-on-paper feel.

```yaml
rounded:
  sm: 4px
  DEFAULT: 8px
  md: 12px
  lg: 16px
  full: 9999px
```

## Motion & Micro-interaction

Motion is quiet and unhurried. Checkbox toggles, hover highlights, and column transitions settle smoothly without bounce or overshoot. Respect `prefers-reduced-motion` and animate only `opacity`, `transform`, and color properties.

```yaml
motion:
  state-change:
    duration: 150ms
    delay: 0ms
    timingFunction: ease-out
  surface-enter:
    duration: 220ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
  surface-exit:
    duration: 150ms
    delay: 0ms
    timingFunction: cubic-bezier(0.3, 0, 1, 1)
```

## Voice & Content Strategy

- **Tone of Voice:** Calm, concise, and matter-of-fact. Avoids exclamation marks, hustle-culture jargon, or gamified streaks.
- **Capitalisation:** Sentence case for task titles, buttons, and placeholders; short title case for list names and column headers (`To-do`, `Doing`, `Done`).
- **Action Labels:** Clear, brief verbs (`Add a task`, `New list`, `Clear completed`).
- **Empty States:** Quiet reassurance (`Nothing here yet. Take a breath or add a task.`).

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Checkbox** → `@components/checkbox.html` — `checkbox-standard`, `checkbox-group`
- **Input Field** → `@components/input-field.html` — `input-field-text`, `input-field-icon`
- **Typography** → `@components/typography.html` — `typography-display`, `typography-body`, `typography-label`
