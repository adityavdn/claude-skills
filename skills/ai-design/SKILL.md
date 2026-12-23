---
name: ai-design
description: "Umbrella design skill: builds and reviews landing pages, marketing sites, web UI and components in code, and designs screens, components and tokens in Figma, on one shared visual system (Tailwind type scale, named text styles, spacing and radius tokens, flat surfaces, motion curve, content realism, full UI states). Use when the user types /ai-design, or asks to design, build, restyle, review or write copy for any landing page, web page, section, component, prototype or Figma file."
---

# AI Design

One entry point for all design work. This file decides **which rulebook to load**, then you follow that rulebook in full. The rulebooks live in `references/` next to this file.

## 1. Route the request

| The user wants… | Read and follow |
|---|---|
| A new landing page, marketing site, or page copy (in code) | `references/landing-page-design.md` (Part A then Part B) |
| Web UI, a component, a section, a dashboard, or a restyle/review of existing code | `references/landing-page-design.md` (Part B visual system, B8 to B10) |
| Anything inside Figma (a figma.com link, "in Figma", tokens, components, mockups) | `references/figma-designer.md`, plus Part A of `landing-page-design.md` if it is a landing page |
| Unclear | Ask one question: "In code or in Figma?" and default to code if there is no answer |

Read the chosen file **before** writing any code or calling any Figma tool. Do not work from memory of it.

If the request is Figma work and no Figma MCP tools are available, say so plainly and offer to build it in code instead.

## 2. House rules that settle conflicts between the rulebooks

The two rulebooks come from the same designer but disagree in places. Apply these resolutions everywhere:

- **Heading weight:** Semibold, in code and in Figma.
- **Font:** use the brand's font if the user names one. Otherwise use Geist (fallback Manrope). Never default to Inter, Roboto, Arial, Open Sans or Helvetica.
- **Contrast:** the Figma contrast rules apply to code too: 4.5:1 for body text, 3:1 for large text and UI parts, checked at the lightest end of any gradient heading.
- **Hero heading:** no periods; split ideas with a line break. No eyebrow tag above headings unless the user asks for one or shows one in a reference image.
- **The user wins.** An explicit instruction from the user overrides any rule here, including the mandatory tagline section and the no-hyphens copy rule.

## 3. How to work

1. Gather the missing intake answers in **one** batch. If the user says "assume", state each assumption in one line and continue.
2. For a new page, return the outline, hero copy, benefits, how it works, FAQ, SEO and layout choice before building.
3. Build **section by section**, hero first. After each section, check it (screenshot it if a browser or Figma is available) and fix it before moving on.
4. Never invent real facts (prices, stats, testimonials, logos). Use `{{placeholder}}` markers.
5. Before reporting done, run the checklist at the end of the rulebook you used, fix the failures, then report what was built and anything skipped.

## Credits

Rulebooks from [elayadesign/ai-design-skills](https://github.com/elayadesign/ai-design-skills), MIT licensed (see `references/LICENSE-elayadesign`). Parts adapted from [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill), MIT.
