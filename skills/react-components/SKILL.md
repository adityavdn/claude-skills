---
name: react-components
description: "Add animated React components and backgrounds from React Bits (DavidHDev/react-bits, 215+ free components) to a project: pick from text animations, animations, components, micro-interactions and backgrounds, install one with the jsrepo or shadcn CLI in the right flavor (JS/TS, CSS/Tailwind), then brand and wire it. Use when the user types /react-components (or /react-animation…) or asks for a ready-made animated React component, text effect, hover/cursor effect, carousel, or animated section background."
---

# React components (React Bits)

React Bits is a library of 215+ free animated React components. Each installs as **source you own** (not an npm dependency), in the flavor you pick, so you then edit and brand it directly. Browse live demos with controls at **reactbits.dev**; this skill is how to pull one into a project.

> Invoke name: the `&` in `/react-animation&components-for-website` isn't a legal skill name, so this is installed as **`/react-components`**.

## Categories

- **Text Animations** (33) — split text, typewriters, rotating words, scroll reveals
- **Animations** (38) — cursor effects, hover interactions, animated borders, image effects
- **Components** (48) — cards, navigation, carousels, galleries
- **Micro** (34) — buttons, toggles, indicators, small details
- **Backgrounds** (63) — gradients, particles, grids, shader effects for whole sections

## Install one component

Every component comes in four flavors; the suffix on the name picks it:
- `JS-CSS`, `TS-CSS`, `JS-TW` (Tailwind), `TS-TW`. Match the project (read `package.json`/`tsconfig` for TS, and whether Tailwind is set up).

Use whichever CLI the project already has (both install the same source):

```bash
# shadcn
npx shadcn@latest add @react-bits/SplitText-TS-TW
# jsrepo
npx jsrepo@latest add https://reactbits.dev/r/SplitText-TS-TW
```

Swap `SplitText` for the component name and the suffix for the flavor. On pnpm/yarn/bun replace `npx` with `pnpm dlx` / `yarn dlx` / `bunx`. If neither CLI fits, the component's page on reactbits.dev shows the full source to copy by hand into `src/components/`.

Some components need peer libraries (GSAP, three.js, framer-motion/motion, matter.js, OGL). The CLI reports them; install what it names. Tailwind variants assume Tailwind is already configured.

## MCP (optional)

React Bits ships a registry the shadcn MCP can read, so an agent can search and add components without leaving the editor: `npx shadcn@latest mcp init --client claude` (or `cursor`/`vscode`), then the project's `components.json` points at the React Bits registry. Use this when the user wants ongoing component pulls; for a one-off, the `add` command above is simpler.

## Pick well and brand it

1. Match the component to the job and the category's purpose; don't drop a heavy particle background behind dense text.
2. After install, open the source and replace demo colours, fonts, timings and copy with the project's tokens. These are starting points, not finished design.
3. Respect `prefers-reduced-motion`: many effects don't gate motion themselves, so wrap or disable the animation when the user asks for reduced motion.
4. Performance: shader and particle backgrounds are WebGL/canvas and GPU-heavy — one per page, and check mobile and 390px width.
5. If a design skill (`/hallmark`, `/impeccable`, `/ai-design`) is in use, make the component follow its rules (one accent, the motion curve, no banned patterns) rather than shipping the demo look.
6. Verify in the running app at desktop and phone widths, with reduced motion on and off.

## License note

React Bits is **MIT + Commons Clause**. Using the components in a project, including commercial, is fine. You may **not** sell, sublicense or redistribute the components (or React Bits' tools/sounds) *themselves* — alone, bundled, or ported. Don't repackage them as your own component library or template for sale.
