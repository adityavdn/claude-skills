---
name: 3d-animation-for-website
description: "Add an animated 3D WebGL background to a web page with Vanta.js (tengbao/vanta): pick an effect (birds, waves, fog, net, clouds, globe, dots, cells, halo, rings, ripple, topology, trunk), mount it on a container with three.js or p5.js, brand it with colour/parameter options, update or resize it live, and clean it up (including in React/Vue). Use when the user types /3d-animation-for-website or asks for an animated 3D/WebGL hero or background."
---

# 3D animated background (Vanta.js)

Vanta inserts an animated WebGL effect as the background of any element. ~120 KB gzipped (mostly three.js), smaller than a background video. Each effect needs its renderer loaded first: **three.js** for most, **p5.js** for a few (`topology`, `trunk`). Fourteen effects: `birds, cells, clouds, clouds2, dots, fog, globe, halo, net, rings, ripple, topology, trunk, waves`.

## 1. Script tags (vanilla)

```html
<script src="https://cdnjs.cloudflare.com/ajax/libs/three.js/r134/three.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/vanta@0.5.24/dist/vanta.waves.min.js"></script>
<div id="bg" style="position:fixed; inset:0; z-index:-1"></div>
<script>
  VANTA.WAVES({ el: '#bg', color: 0x1a1a2e, waveHeight: 20, waveSpeed: 1.5, zoom: 0.75 })
</script>
```

Pin three.js to the version Vanta expects (r134 works with 0.5.x). Load three.js (or p5.js) **before** the Vanta effect script.

## 2. Mounting rules

- `el` is the container. Vanta appends its canvas inside it and takes that element's width/height, so for a full-screen background the container must be full-screen (e.g. `position: fixed; inset: 0`). Give it a `z-index` below your content.
- The container can hold other children; they render in front of the canvas as foreground content.
- `mouseControls` / `touchControls` default `true`; `gyroControls` defaults `false`. Set to `false` to disable interaction (some effects only).
- Each effect has its own extra parameters (colours, counts, speed). The full set and a live customizer are at vantajs.com; take the exact option names from there.

## 3. Update, resize, destroy

```js
const effect = VANTA.WAVES({ el: '#bg', color: 0x000000 })
effect.setOptions({ color: 0xff88cc }) // change live, e.g. on theme switch
effect.resize()                        // after the container changes size
effect.destroy()                       // required on teardown — frees the WebGL context
```

## 4. React

```jsx
import { useState, useEffect, useRef } from 'react'
import NET from 'vanta/dist/vanta.net.min' // window.THREE must already be loaded (script tag)

export function Hero() {
  const ref = useRef(null)
  const [fx, setFx] = useState(null)
  useEffect(() => {
    if (!fx) setFx(NET({ el: ref.current, color: 0x3fa9f5, backgroundColor: 0x0a0a0a }))
    return () => fx?.destroy()
  }, [fx])
  return <div ref={ref} style={{ position: 'fixed', inset: 0, zIndex: -1 }}>{/* content */}</div>
}
```

Next.js App Router: put this in a `'use client'` component. Make `window.THREE` available before the effect import (a `<script>` in the document head, or `import * as THREE from 'three'; window.THREE = THREE` before importing the effect). Vue/Angular follow the same init-on-mount, `destroy()`-on-unmount pattern.

## 5. Ship it well

- **One effect per page.** Each is a live WebGL context and a running RAF loop; several will tax the GPU.
- **Reduced motion:** check `matchMedia('(prefers-reduced-motion: reduce)')` and skip Vanta (render a flat `backgroundColor` instead) when it matches; there is no built-in setting.
- **Performance/battery:** heavy on low-end and mobile GPUs. Consider a static image or a lighter effect on small screens, and pause/`destroy()` when the hero scrolls out of view.
- **Contrast:** set `backgroundColor` and effect `color` so text over the busiest frame still meets contrast; add a scrim behind text if needed.
- **Brand colours** come from the project's tokens, not invented. Colours are hex numbers (`0xRRGGBB`). If a design skill (`/hallmark`, `/impeccable`, `/ai-design`) is in use, follow its background rules first — note `/ai-design` bans busy/gradient backgrounds, so confirm before adding one.
- **Verify:** run the dev server and look at desktop and 390px, with reduced-motion on and off, and confirm the canvas sits behind the content and the page still reads before WebGL loads.
