---
name: gsap
description: "Animate a website with GSAP (GreenSock, v3.15, framework-agnostic): tweens and timelines, eases, stagger, scroll-driven animation with ScrollTrigger (and ScrollSmoother), layout animation with Flip, text with SplitText, motion paths, Draggable and Observer, the React useGSAP() hook, and reduced-motion/responsive handling with matchMedia. Use when the user types /gsap or asks to animate UI, build a scroll animation, sequence motion, morph/split text, or add physics-y interaction on the web."
---

# GSAP

GSAP is a zero-dependency JS animation library that animates anything JS can touch (CSS, SVG, canvas, WebGL, objects). As of the Webflow acquisition **the whole toolset is free, including SplitText, MorphSVG, ScrollSmoother** and the other former Club plugins. Current major is v3. Install `npm install gsap`, or CDN `<script src="https://cdn.jsdelivr.net/npm/gsap@3.15/dist/gsap.min.js"></script>`.

## 1. Core: tweens and timelines

```js
import gsap from 'gsap'

gsap.to('.box', { x: 300, rotation: 360, duration: 1, ease: 'power2.out' })
gsap.from('.card', { autoAlpha: 0, y: 40, duration: 0.6, stagger: 0.1 })
gsap.set('.hero', { autoAlpha: 0 }) // instant, no animation
```

- `gsap.to` animates to the given values; `gsap.from` animates from them to current; `gsap.fromTo(el, fromVars, toVars)` sets both ends; `gsap.set` applies instantly.
- Use `x`/`y` (transforms, GPU-friendly) rather than `left`/`top`. Use `autoAlpha` (opacity + visibility) rather than toggling `display`.
- `stagger` can be a number or `{ each, from: 'center', grid: 'auto' }`.
- `ease`: `power1..4`, `back`, `elastic`, `expo`, `sine`, `steps(n)`, each with `.in/.out/.inOut` (default `power1.out`).

Sequence with a timeline instead of hand-tuned delays:

```js
const tl = gsap.timeline({ defaults: { duration: 0.5, ease: 'power2.out' } })
tl.from('.title', { y: 30, autoAlpha: 0 })
  .from('.subtitle', { y: 20, autoAlpha: 0 }, '-=0.3') // overlap 0.3s
  .from('.cta', { scale: 0.9, autoAlpha: 0 }, '<')      // start with previous
```

Position parameter: `'+=0.2'`, `'-=0.3'`, `'<'` (start of previous), `'>'` (end of previous), a label, or an absolute time. Control with `tl.play()/pause()/reverse()/seek()/timeScale()`.

## 2. Register plugins first

Every plugin must be registered once before use:

```js
import { gsap } from 'gsap'
import { ScrollTrigger } from 'gsap/ScrollTrigger'
import { Flip } from 'gsap/Flip'
gsap.registerPlugin(ScrollTrigger, Flip)
```

`import { ... } from 'gsap/all'` re-exports everything. Package names are case-sensitive (`gsap/ScrollTrigger`).

## 3. The plugins you'll reach for

- **ScrollTrigger** — the standard for scroll-driven animation. Attach to a tween/timeline or use standalone:
  ```js
  gsap.to('.panel', {
    xPercent: -100,
    scrollTrigger: { trigger: '.panel', start: 'top top', end: '+=1000', scrub: true, pin: true }
  })
  ```
  Key options: `trigger`, `start`/`end` (`'top center'`, `'bottom top'`, `'+=500'`), `scrub` (true or seconds of catch-up), `pin`, `toggleActions: 'play pause resume reset'`, `markers: true` for debugging. Call `ScrollTrigger.refresh()` after the layout changes. To pair with Lenis smooth scroll, see the `/smoothscroll` skill's GSAP section (feed `lenis.raf` from `gsap.ticker`, `ScrollTrigger.update` on scroll).
- **ScrollSmoother** — GSAP's own smooth scroll, built on ScrollTrigger; needs the `#smooth-wrapper` > `#smooth-content` markup. Use this *or* Lenis, not both.
- **Flip** — animate layout/DOM changes: record state, change the DOM/classes, then animate the difference.
  ```js
  const state = Flip.getState('.item')
  container.appendChild(item)        // or toggle a class that changes layout
  Flip.from(state, { duration: 0.6, ease: 'power2.inOut' })
  ```
- **SplitText** — split text into chars/words/lines to animate; `const s = new SplitText('.h', { type: 'words,chars' })` then stagger `s.chars`. Call `s.revert()` to restore (do this before measuring or on cleanup); split after fonts load.
- **MotionPathPlugin** — animate along an SVG path or point array (`motionPath: { path: '#route', align: '#route', autoRotate: true }`).
- **Draggable** (often with **InertiaPlugin**) — drag/throw UI, carousels, sliders.
- **Observer** — one normalized API for wheel/touch/pointer events across devices.

## 4. React

Use the official hook, a drop-in for `useLayoutEffect` that scopes and auto-cleans:

```jsx
import { useGSAP } from '@gsap/react'   // npm i @gsap/react
import gsap from 'gsap'

function Panel() {
  const scope = useRef(null)
  useGSAP(() => {
    gsap.from('.item', { autoAlpha: 0, y: 20, stagger: 0.1 }) // selectors scoped to the ref
  }, { scope })
  return <div ref={scope}>{/* .item children */}</div>
}
```

Everything created inside `useGSAP` (tweens, timelines, ScrollTriggers) is reverted automatically on unmount. For Vue/Svelte/plain JS, create animations in the mounted hook and call `.revert()`/`ScrollTrigger.kill()` on teardown yourself.

## 5. Accessibility and responsiveness

Gate motion on the user's preference and breakpoints with `gsap.matchMedia()`:

```js
const mm = gsap.matchMedia()
mm.add('(prefers-reduced-motion: no-preference)', () => {
  // full animations here; reverted automatically when the query stops matching
  gsap.from('.hero', { y: 60, autoAlpha: 0, duration: 0.8 })
})
```

Under `prefers-reduced-motion: reduce`, show the final state with no movement (skip the block, or set end values with `gsap.set`). Use `mm.add({ isDesktop: '(min-width: 800px)', isMobile: '(max-width: 799px)' }, (ctx) => {...})` for responsive variants. Don't animate away content that must be readable without JS.

## 6. Finish well

- Animate `transform`/`opacity`; avoid animating layout properties (`width`, `height`, `top`, `left`) in hot paths.
- One `registerPlugin` call per app; register before first use.
- Always clean up outside React: `tl.kill()`, `ScrollTrigger.getAll().forEach(t => t.kill())`, `split.revert()`.
- Run the dev server and watch it at desktop and 390px, with reduced-motion on and off. Add `markers: true` while tuning ScrollTriggers, then remove.
- If a design skill (`/hallmark`, `/impeccable`, `/ai-design`) is in use, follow its motion rules (easing curve, durations, what not to animate) on top of these mechanics.
