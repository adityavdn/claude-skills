---
name: shadergradient
description: "Add an animated 3D gradient background (ShaderGradient, ruucm/shadergradient) to a React, Next.js, Vite, Vue 3 or Nuxt project: install the right package versions, place ShaderGradientCanvas and ShaderGradient, use presets or a shadergradient.co/customize URL, tune colours, shape, motion, camera and grain, and keep it fast and accessible. Use when the user types /shadergradient or asks for a shader, mesh or 3D animated gradient hero/background."
---

# ShaderGradient

Moving 3D gradients for React (`@shadergradient/react` 2.4.x) and Vue (`@shadergradient/vue` 0.1.x). MIT licensed. Also available as a [Figma plugin](https://www.figma.com/community/plugin/1203016883447870818) and a [Framer component](https://framer.com/m/ShaderGradient-oWuS.js) when the user is not in code.

## 1. Check the stack first

Read `package.json` for the framework, React and three versions before installing anything.

| Environment | React | @react-three/fiber | three |
|---|---|---|---|
| Next 15, App Router | `^19` | `^9` (v8 is incompatible) | `>=0.158` |
| Next 14, Next 15 Pages, Vite, other React | `^18` or `^19` | `8.x` with React 18, `9.x` with React 19 | `>=0.158` |
| Vue 3 / Nuxt | Vue `^3.5` | TresJS `@tresjs/core@^5` | `^0.186` |

No `next.config` aliases or `transpilePackages` are needed on these combinations. Use the project's package manager.

**React:** `npm i @shadergradient/react @react-three/fiber three three-stdlib camera-controls` and `npm i -D @types/three`
**Vue/Nuxt:** `pnpm add @shadergradient/vue vue@^3.5 @tresjs/core@^5 three@^0.186.0` and `pnpm add -D @types/three@^0.186.0`

## 2. Place it

React:

```tsx
'use client' // Next App Router: the canvas is client-only
import { ShaderGradientCanvas, ShaderGradient } from '@shadergradient/react'

export function GradientBackground() {
  return (
    <ShaderGradientCanvas style={{ position: 'absolute', inset: 0 }} pixelDensity={1.5} fov={45} lazyLoad>
      <ShaderGradient type="waterPlane" color1="#ff5005" color2="#dbba95" color3="#d0bce1" uSpeed={0.3} grain="on" />
    </ShaderGradientCanvas>
  )
}
```

Vue (Nuxt is SSR-safe as is, no module or `ssr: false` needed; give a `#fallback` slot with a flat colour):

```vue
<script setup lang="ts">
import { ShaderGradient, ShaderGradientCanvas, presets } from '@shadergradient/vue'
</script>
<template>
  <ShaderGradientCanvas style="height: 400px" :pixel-density="1.5">
    <ShaderGradient v-bind="presets.mint.props" />
    <template #fallback><div style="height: 100%; background: #94ffd1" /></template>
  </ShaderGradientCanvas>
</template>
```

Rules: the canvas wrapper needs a nonzero height (or `inset: 0` inside a positioned parent). Canvas settings (`pixelDensity`, `fov`, `lazyLoad`, `threshold`, `rootMargin`, `envBasePath`, `preserveDrawingBuffer`, `powerPreference`) go on `ShaderGradientCanvas`, never on `ShaderGradient`. Put page content above it with its own stacking context.

## 3. Choose the look

Fastest path, in order:
1. **Preset:** `import { presets } from '@shadergradient/react'` then `<ShaderGradient {...presets.halo.props} />`. Presets: `halo`, `pensive`, `mint`, `interstella`, `nightyNight`, `violaOrientalis`, `universe`, `sunset`, `mandarin`, `cottonCandy`.
2. **Customizer URL:** the user designs it at <https://www.shadergradient.co/customize> and pastes the URL: `<ShaderGradient control="query" urlString="<url>" />`. Missing keys keep defaults; invalid values are ignored.
3. **Props** (`control="props"`, the default):
   - Shape: `type` `plane` | `sphere` | `waterPlane`; `positionX/Y/Z`, `rotationX/Y/Z` (degrees); `wireframe`
   - Colour and material: `color1`, `color2`, `color3` (hex), `shader` `defaults` | `positionMix` | `cosmic` | `glass`, `reflection`, `brightness`, `lightType` `3d` | `env`, `envPreset` `city` | `dawn` | `lobby`
   - Motion: `animate` `on` | `off`, `uSpeed`, `uStrength`, `uDensity`, `uFrequency`, `uAmplitude`, `uTime`, `loop`, `loopDuration`, `range`, `rangeStart`, `rangeEnd`
   - Camera: `cDistance`, `cPolarAngle`, `cAzimuthAngle`, `cameraZoom`, `zoomOut`, `smoothTime`, `enableCameraUpdate`, `onCameraUpdate`
   - Texture: `grain` `on` | `off`, `grainBlending`

Take colours from the project's tokens or brand when it has them, rather than inventing a palette. If a design skill (`/hallmark`, `/impeccable`, `/ai-design`) is also in use, follow its colour and gradient rules: `/ai-design` bans background gradients, so say so before adding one.

## 4. Ship it well

- **Performance:** keep `pixelDensity` at 1 to 1.5, use `lazyLoad` below the fold, one canvas per page. Each canvas is a WebGL context.
- **Reduced motion:** set `animate="off"` when `prefers-reduced-motion: reduce` matches (Vue respects it already; in React read `matchMedia` and pass the value), and give a visible pause control for long-running motion.
- **Fallback:** a flat CSS background in the brand colour behind or under the canvas, so the page reads before WebGL loads and where it fails.
- **Contrast:** check text over the lightest part of the gradient, or add a scrim behind the text.
- **Verify:** run the dev server and look at it, at desktop and 390px wide, with motion on and off.
