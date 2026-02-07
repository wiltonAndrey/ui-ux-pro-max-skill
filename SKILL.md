---
name: UI/UX Pro Max
description: AI-powered design intelligence toolkit with searchable databases for UI styles, colors, typography, charts, and UX guidelines
---

# UI/UX Pro Max Skill

**IMPORTANTE**: Todas las implementaciones, comentarios de código y explicaciones deben ser entregadas estrictamente en **castellano**.

Design system intelligence toolkit providing searchable databases and intelligent recommendations for UI/UX development.

## Quick Reference

```bash
# Generar sistema de diseño para Amalis Cafeteria
.\.agent\skills\ui-ux-pro-max\scripts\amalis_design.ps1
```

---

## Prerequisites

Python 3.x (no external dependencies required)

---

## How to Use This Skill

When user requests UI/UX work (design, build, create, implement, review, fix, improve), follow this workflow:

### Paso 1: Generar Sistema de Diseño Amalis (REQUERIDO)

Ejecuta el script pre-configurado para generar o regenerar el sistema de diseño específico de Amalis:

```powershell
.\.agent\skills\ui-ux-pro-max\scripts\amalis_design.ps1
```

Este comando:
1.  Utiliza los parámetros exactos para "Amalis Cafeteria" (Premium, Artesanal, Dark Mode).
2.  Busca en dominios de cafetería, pastelería y lujo.
3.  Guarda el resultado en `design-system/amalis-cafeteria/MASTER.md`.

### Paso 2: Consultas Específicas

Para buscar componentes específicos (ej. "tarjeta de menú", "galería de fotos"):

```bash
python .agent/skills/ui-ux-pro-max/src/ui-ux-pro-max/scripts/search.py "tarjeta producto pasteleria" --domain style
```

### Paso 3: Stack Tecnológico

El proyecto utiliza **HTML + Tailwind**.

```bash
python .agent/skills/ui-ux-pro-max/src/ui-ux-pro-max/scripts/search.py "cafeteria" --stack html-tailwind
```

---

## Search Reference

### Available Domains

| Domain | Use For | Example Keywords |
|--------|---------|------------------|
| `product` | Product type recommendations | SaaS, e-commerce, portfolio, healthcare, beauty, service |
| `style` | UI styles, colors, effects | glassmorphism, minimalism, dark mode, brutalism |
| `typography` | Font pairings, Google Fonts | elegant, playful, professional, modern |
| `color` | Color palettes by product type | saas, ecommerce, healthcare, beauty, fintech, service |
| `landing` | Page structure, CTA strategies | hero, hero-centric, testimonial, pricing, social-proof |
| `chart` | Chart types, library recommendations | trend, comparison, timeline, funnel, pie |
| `ux` | Best practices, anti-patterns | animation, accessibility, z-index, loading |
| `react` | React/Next.js performance | waterfall, bundle, suspense, memo, rerender, cache |
| `web` | Web interface guidelines | aria, focus, keyboard, semantic, virtualize |
| `prompt` | AI prompts, CSS keywords | (style name) |

### Available Stacks

| Stack | Focus |
|-------|-------|
| `html-tailwind` | Tailwind utilities, responsive, a11y (DEFAULT) |
| `react` | State, hooks, performance, patterns |
| `nextjs` | SSR, routing, images, API routes |
| `vue` | Composition API, Pinia, Vue Router |
| `svelte` | Runes, stores, SvelteKit |
| `swiftui` | Views, State, Navigation, Animation |
| `react-native` | Components, Navigation, Lists |
| `flutter` | Widgets, State, Layout, Theming |
| `shadcn` | shadcn/ui components, theming, forms, patterns |
| `jetpack-compose` | Composables, Modifiers, State Hoisting, Recomposition |

---

## Data Files Available

| File | Content |
|------|---------|
| `products.csv` | Product type patterns and recommendations |
| `styles.csv` | 96KB+ of UI styles with AI prompts and CSS |
| `colors.csv` | Color palettes by product/industry |
| `typography.csv` | Font pairings with Google Fonts imports |
| `landing.csv` | Page structures and CTA strategies |
| `charts.csv` | Chart types and library recommendations |
| `ux-guidelines.csv` | Best practices and anti-patterns |
| `react-performance.csv` | React/Next.js optimization tips |
| `web-interface.csv` | Web accessibility guidelines |
| `icons.csv` | Icon recommendations and sources |
| `ui-reasoning.csv` | Decision rules for design systems |
| `stacks/` | 13 stack-specific guideline files |

---

## Pre-Delivery Checklist

Before delivering UI code, verify:

### Visual Quality
- [ ] No emojis used as icons (use SVG instead)
- [ ] All icons from consistent icon set (Heroicons/Lucide)
- [ ] Brand logos are correct (verified from Simple Icons)
- [ ] Hover states don't cause layout shift

### Interaction
- [ ] All clickable elements have `cursor-pointer`
- [ ] Hover states provide clear visual feedback
- [ ] Transitions are smooth (150-300ms)
- [ ] Focus states visible for keyboard navigation

### Light/Dark Mode
- [ ] Light mode text has sufficient contrast (4.5:1 minimum)
- [ ] Glass/transparent elements visible in light mode
- [ ] Borders visible in both modes

### Layout
- [ ] Floating elements have proper spacing from edges
- [ ] No content hidden behind fixed navbars
- [ ] Responsive at 375px, 768px, 1024px, 1440px
- [ ] No horizontal scroll on mobile

### Accessibility
- [ ] All images have alt text
- [ ] Form inputs have labels
- [ ] Color is not the only indicator
- [ ] `prefers-reduced-motion` respected
