---
name: smoothscroll
description: "Add smooth scrolling to a website with Lenis (darkroomengineering/lenis): set up the RAF loop and CSS, tune feel (lerp, duration, easing, orientation), wire scrollTo/anchors/start/stop, use the React (ReactLenis/useLenis) or Vue adapter, and sync it with GSAP ScrollTrigger or a WebGL/parallax loop. Use when the user types /smoothscroll or asks for smooth/inertia/momentum scrolling, scroll-synced animation, or Lenis."
---

# Smooth scroll (Lenis)

Lenis is a tiny, dependency-free smooth-scroll library (v1.3.x, MIT). It wraps the browser's native scroll, so `position: sticky`, anchor links, and accessibility keep working. Install with the project's package manager: `npm i lenis`.

## 1. Set it up

Always import the stylesheet (`import 'lenis/dist/lenis.css'` or link `https://unpkg.com/lenis@1.3.27/dist/lenis.css`). It sets the html/body rules Lenis needs.

Simplest (Lenis runs its own loop):

```js
import 'lenis/dist/lenis.css'
import Lenis from 'lenis'

const lenis = new Lenis({ autoRaf: true })
lenis.on('scroll', (e) => { /* e.scroll, e.velocity, e.direction */ })
```

Custom RAF loop (use this when you drive other animation on the same frame; do **not** also set `autoRaf`):

```js
const lenis = new Lenis()
function raf(time) { lenis.raf(time); requestAnimationFrame(raf) }
requestAnimationFrame(raf)
```

## 2. Tune the feel

Pass options to `new Lenis({...})`. Most-used:
- `lerp` (0–1, default `0.1`) — smoothing intensity; lower is heavier/slower. Setting `lerp` makes `duration`/`easing` irrelevant.
- `duration` (seconds, default `1.2`) and `easing` (fn) — the alternative to `lerp` for wheel smoothing.
- `orientation` `vertical` | `horizontal`, and `gestureOrientation` `vertical` | `horizontal` | `both`.
- `smoothWheel` (default `true`), `wheelMultiplier`, `touchMultiplier`.
- `syncTouch` (default `false`) — smooth on touch too; needed with `infinite` on touch, can be rough on old iOS.
- `anchors` (`true` or `ScrollToOptions`) — smooth in-page anchor links.
- `wrapper` / `content` — for a scroll container that isn't the window.
- `prevent` / `virtualScroll` — exclude elements (e.g. a modal: `(node) => node.classList.contains('cookie-modal')`) or reshape events.
- `autoResize` (default `true`); call `.resize()` yourself only if you turn it off.

Keep `respectReducedMotion` at its default `true`: when the OS asks for reduced motion Lenis forces `lerp:1` (1:1 tracking) and makes `scrollTo`/anchors instant, while still running so synced animation stays intact. Check `lenis.prefersReducedMotion` to adapt your own effects. Never disable this to force smoothing on everyone.

## 3. Drive it

- `lenis.scrollTo(target, options)` — `target` is pixels, a CSS selector or keyword (`top`,`bottom`,`start`,`end`...), or an element. Options: `offset`, `duration`, `lerp`, `easing`, `immediate`, `lock`, `force`, `onComplete`.
- `lenis.stop()` / `lenis.start()` — pause/resume (e.g. stop while a menu or modal is open).
- `lenis.destroy()` on teardown. Read state from `lenis.scroll`, `lenis.velocity`, `lenis.direction`, `lenis.isScrolling`, `lenis.progress`.

## 4. Sync with other animation

**GSAP ScrollTrigger** (if the `/gsap` skill is also in use, follow it for the ScrollTrigger side):

```js
lenis.on('scroll', ScrollTrigger.update)
gsap.ticker.add((time) => lenis.raf(time * 1000)) // ticker time is seconds → ms
gsap.ticker.lagSmoothing(0)
```

Here GSAP's ticker is the single RAF loop, so don't also pass `autoRaf` or run your own `requestAnimationFrame`. For a WebGL/parallax scene, read `lenis.scroll`/`lenis.velocity` inside that same loop.

## 5. Frameworks

**React** — `npm i lenis`, import the CSS, wrap once:

```jsx
import { ReactLenis, useLenis } from 'lenis/react'

function App() {
  const lenis = useLenis(({ scroll }) => { /* every scroll */ })
  return (<><ReactLenis root options={{ lerp: 0.1 }} />{/* content */}</>)
}
```

`<ReactLenis root>` uses the page scroll and exposes the instance through `useLenis` anywhere. For its own RAF or GSAP sync, pass `options={{ autoRaf: false }}` and drive `.raf()` from your loop. **Vue**: `lenis/vue` provides the matching `<VueLenis>` / `useLenis`. **Next.js App Router**: put `<ReactLenis>` in a `'use client'` component.

## 6. Check it

Run the dev server and look: scrolling feels smooth without lag, anchor links and sticky elements still work, nested scroll areas (modals, code blocks) are excluded via `prevent`, and with OS reduced-motion on the page tracks the wheel 1:1 and jumps on anchor clicks. No layout shift from the CSS. One Lenis instance per scroll container.
