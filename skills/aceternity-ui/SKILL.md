---
name: aceternity-ui
description: >-
  Use Aceternity UI components (Spotlight, Sparkles, Wavy Background, Globe, Hero Parallax, etc.)
  when the user wants animated React/Next.js components with Framer Motion + Tailwind CSS.
  Triggers on: "Aceternity", "Aceternity UI", "animated component", "Framer Motion animation",
  "spotlight effect", "hero parallax", "wavy background", "3D card", "sparkles effect",
  "globe component", "bento grid animated", "typewriter effect", "flip words", "floating dock",
  "infinite scroll cards", "lamp effect", "tracing beam", "sticky scroll reveal",
  "background beams", "aurora background", "animated tooltip", "text generate effect",
  "3D pin", "macbook scroll", "moving border", "meteors effect", "signup form animated",
  "tabs animated", "card hover effect", "layout grid", "timeline component",
  "container scroll animation", "direction aware hover", "3D marquee", "cover component",
  "radar effect", "pulse beams", "resizable navbar", "draggable card", "glowing card",
  "Framer Motion switch", "badge animated", "squiggly underline", "loader animated",
  "background boxes", "pointer highlight", "container text flip", "image slider",
  "SVG mask effect", "hero highlight", "evervault card", "navbar menu animated",
  "background gradient animation", "Google Gemini effect", "link preview",
  "stateful button", "webcam pixel grid", "multi step loader", "parallax scroll",
  "text reveal card", "floating navbar", "following pointer", "glowing stars",
  "grid and dot backgrounds", "card stack", "signup animated", "tailwind buttons animated",
  "gradient animation", "animated background", "React animation component",
  "framer motion background", "premium UI component", "copy-paste animated component".
  Use this skill for ALL Aceternity UI related tasks — never try to recall component names or props
  from memory, always reference this document.
---

# Aceternity UI — Skill pour OpenCode

Ce skill permet d'utiliser les **200+ composants**, blocs et templates
d'[Aceternity UI](https://ui.aceternity.com) dans tes projets React/Next.js.

## Stack technique

- **React 18+ / Next.js 14+**
- **Tailwind CSS** (v3 ou v4)
- **Framer Motion** (ou Motion for React)
- **shadcn/ui CLI** pour l'installation

## Installation des composants

### 1. Prérequis

Un projet existant avec Next.js + Tailwind CSS + shadcn/ui configuré.

### 2. Lister les composants disponibles

```bash
npx shadcn@latest list @aceternity
```

### 3. Installer un composant

```bash
# Par nom (recommandé)
npx shadcn@latest add @aceternity/nom-du-composant

# Par URL directe
npx shadcn@latest add https://ui.aceternity.com/registry/nom-du-composant.json

# Tout installer d'un coup
npx shadcn@latest add @aceternity --all
```

### 4. Installation manuelle

Si tu préfères ne pas utiliser la CLI :
1. Va sur la page du composant sur ui.aceternity.com
2. Copie le code source
3. Crée le fichier dans ton projet
4. Ajoute les dépendances nécessaires (framer-motion, clsx, tailwind-merge, etc.)
5. Copie les animations Tailwind depuis la page du composant

---

## 📋 Catalogue des composants

### Effets de fond / Backgrounds

| Composant | Description | Installation |
|-----------|-------------|-------------|
| **Aurora Background** | Fond avec effets d'aurore boréale animée | `npx shadcn@latest add @aceternity/aurora-background` |
| **Background Beams** | Faisceaux lumineux en arrière-plan | `npx shadcn@latest add @aceternity/background-beams` |
| **Background Boxes** | Grille de boîtes animées en background | `npx shadcn@latest add @aceternity/background-boxes` |
| **Background Gradient Animation** | Gradient animé en fond | `npx shadcn@latest add @aceternity/background-gradient-animation` |
| **Grid and Dot Backgrounds** | Grille ou points en arrière-plan | `npx shadcn@latest add @aceternity/grid-and-dot-backgrounds` |
| **Wavy Background** | Vagues animées (canvas) | `npx shadcn@latest add @aceternity/wavy-background` |
| **Glowing Stars** | Étoiles brillantes animées | `npx shadcn@latest add @aceternity/glowing-stars` |
| **Meteors** | Pluie de météores en fond | `npx shadcn@latest add @aceternity/meteors` |
| **Radar Effect** | Effet radar animé | `npx shadcn@latest add @aceternity/radar-effect` |
| **Pulse Beams** | Faisceaux pulsatifs | `npx shadcn@latest add @aceternity/pulse-beams` |
| **Sparkles** | Particules scintillantes | `npx shadcn@latest add @aceternity/sparkles` |
| **Spotlight** | Projecteur lumineux (suit la souris) | `npx shadcn@latest add @aceternity/spotlight` |

### Cartes & Conteneurs

| Composant | Description | Installation |
|-----------|-------------|-------------|
| **3D Card Effect** | Carte avec perspective 3D au hover | `npx shadcn@latest add @aceternity/3d-card-effect` |
| **3D Pin** | Épingle 3D qui suit la souris | `npx shadcn@latest add @aceternity/3d-pin` |
| **Card Hover Effect** | Carte avec effet au survol | `npx shadcn@latest add @aceternity/card-hover-effect` |
| **Card Stack** | Pile de cartes empilées | `npx shadcn@latest add @aceternity/card-stack` |
| **Cover** | Effet cover animé | `npx shadcn@latest add @aceternity/cover` |
| **Diagram Card** | Carte avec diagramme | `npx shadcn@latest add @aceternity/diagram-card` |
| **Draggable Card** | Carte déplaçable | `npx shadcn@latest add @aceternity/draggable-card` |
| **Evervault Card** | Carte style Evervault avec effet | `npx shadcn@latest add @aceternity/evervault-card` |
| **Glowing Effect Card** | Carte avec effet lumineux | `npx shadcn@latest add @aceternity/glowing-effect-card` |
| **Text Reveal Card** | Texte révélé au survol | `npx shadcn@latest add @aceternity/text-reveal-card` |

### Hero Sections & Layout

| Composant | Description | Installation |
|-----------|-------------|-------------|
| **Hero Parallax** | Hero avec images en parallaxe | `npx shadcn@latest add @aceternity/hero-parallax` |
| **Hero Highlight** | Hero avec effet de surbrillance | `npx shadcn@latest add @aceternity/hero-highlight` |
| **Hero Section** | Section hero générique | `npx shadcn@latest add @aceternity/hero-section` |
| **Bento Grid** | Grille bento animée (comme Apple) | `npx shadcn@latest add @aceternity/bento-grid` |
| **Layout Grid** | Grille avec animation au clic | `npx shadcn@latest add @aceternity/layout-grid` |
| **Container Scroll Animation** | Animation au scroll du conteneur | `npx shadcn@latest add @aceternity/container-scroll-animation` |
| **Parallax Scroll** | Défilement parallaxe | `npx shadcn@latest add @aceternity/parallax-scroll` |
| **Sticky Scroll Reveal** | Bloc sticky qui se révèle au scroll | `npx shadcn@latest add @aceternity/sticky-scroll-reveal` |
| **Tracing Beam** | Trait SVG qui suit le scroll | `npx shadcn@latest add @aceternity/tracing-beam` |

### Navigation & Menus

| Composant | Description | Installation |
|-----------|-------------|-------------|
| **Floating Dock** | Dock flottant (comme macOS) | `npx shadcn@latest add @aceternity/floating-dock` |
| **Floating Navbar** | Navbar flottante animée | `npx shadcn@latest add @aceternity/floating-navbar` |
| **Navbar Menu** | Menu navbar avec animations | `npx shadcn@latest add @aceternity/navbar-menu` |
| **Resizable Navbar** | Navbar redimensionnable | `npx shadcn@latest add @aceternity/resizable-navbar` |
| **Tabs** | Onglets animés | `npx shadcn@latest add @aceternity/tabs` |
| **Direction Aware Hover** | Navigation avec effet directionnel au hover | `npx shadcn@latest add @aceternity/direction-aware-hover` |
| **Animated Tooltip** | Tooltip animé | `npx shadcn@latest add @aceternity/animated-tooltip` |
| **Pointer Highlight** | Surbrillance qui suit le pointeur | `npx shadcn@latest add @aceternity/pointer-highlight` |

### Texte & Typographie

| Composant | Description | Installation |
|-----------|-------------|-------------|
| **Typewriter Effect** | Texte qui s'écrit en direct | `npx shadcn@latest add @aceternity/typewriter-effect` |
| **Flip Words** | Mots qui défilent en rotation | `npx shadcn@latest add @aceternity/flip-words` |
| **Text Generate Effect** | Texte qui apparaît lettre par lettre | `npx shadcn@latest add @aceternity/text-generate-effect` |
| **Container Text Flip** | Texte qui flip dans un conteneur | `npx shadcn@latest add @aceternity/container-text-flip` |
| **Squiggly Underline** | Soulignement ondulé animé | `npx shadcn@latest add @aceternity/squiggly-underline` |
| **Lamp Effect** | Effet lampe (comme linear.app) | `npx shadcn@latest add @aceternity/lamp` |
| **Google Gemini Effect** | Effet style Google Gemini | `npx shadcn@latest add @aceternity/google-gemini-effect` |
| **SVG Mask Effect** | Révélation par masque SVG | `npx shadcn@latest add @aceternity/svg-mask-effect` |

### Média & Images

| Composant | Description | Installation |
|-----------|-------------|-------------|
| **Images Slider** | Slider d'images animé | `npx shadcn@latest add @aceternity/images-slider` |
| **Infinite Moving Cards** | Cartes qui défilent en infini | `npx shadcn@latest add @aceternity/infinite-moving-cards` |
| **3D Marquee** | Marquee 3D animée | `npx shadcn@latest add @aceternity/3d-marquee` |
| **Globe** | Globe terrestre 3D (Three.js) | `npx shadcn@latest add @aceternity/globe` |
| **Macbook Scroll** | MacBook avec contenu qui sort de l'écran au scroll | `npx shadcn@latest add @aceternity/macbook-scroll` |
| **Moving Border** | Bordure qui se déplace | `npx shadcn@latest add @aceternity/moving-border` |

### Formulaires & Interactions

| Composant | Description | Installation |
|-----------|-------------|-------------|
| **Signup Form** | Formulaire d'inscription animé | `npx shadcn@latest add @aceternity/signup-form` |
| **Stateful Button** | Bouton avec états (loading, success) | `npx shadcn@latest add @aceternity/stateful-button` |
| **Multi Step Loader** | Loader multi-étapes | `npx shadcn@latest add @aceternity/multi-step-loader` |
| **Loaders** | Collection de loaders (simple, shimmer, compact, SVG, glitch) | `npx shadcn@latest add @aceternity/loader` |
| **Framer Motion Switch** | Toggle switch animé | `npx shadcn@latest add @aceternity/framer-motion-switch` |
| **Webcam Pixel Grid** | Grille de pixels depuis webcam | `npx shadcn@latest add @aceternity/webcam-pixel-grid` |
| **Badge** | Badge animé | `npx shadcn@latest add @aceternity/badge` |

### Autres

| Composant | Description | Installation |
|-----------|-------------|-------------|
| **Timeline** | Frise chronologique animée | `npx shadcn@latest add @aceternity/timeline` |
| **Link Preview** | Aperçu de lien au hover | `npx shadcn@latest add @aceternity/link-preview` |
| **Following Pointer** | Élément qui suit le curseur | `npx shadcn@latest add @aceternity/following-pointer` |
| **Sticky Banner** | Bannière sticky | `npx shadcn@latest add @aceternity/sticky-banner` |
| **Tailwind CSS Buttons** | Collection de boutons Tailwind | `npx shadcn@latest add @aceternity/tailwind-css-buttons` |

---

## Patterns d'utilisation

### Structure d'import typique

```tsx
// Les composants Aceternity sont importés depuis des chemins locaux
// après installation via la CLI shadcn
import { Spotlight } from "@/components/ui/spotlight";
import { SparklesCore } from "@/components/ui/sparkles";
import { WavyBackground } from "@/components/ui/wavy-background";
```

### Configuration Tailwind nécessaire

La plupart des composants nécessitent des animations Tailwind custom.
Après installation, vérifie et ajoute dans `globals.css` :

```css
@tailwind base;
@tailwind components;
@tailwind utilities;

/* Animations spécifiques au composant (voir la doc de chaque composant) */
@keyframes shimmer {
  0% { background-position: -1000px 0; }
  100% { background-position: 1000px 0; }
}
```

### Framer Motion

Tous les composants Aceternity utilisent Framer Motion.
Assure-toi que `framer-motion` est installé :

```bash
npm install framer-motion
# ou
npm install motion
```

### Attribution

Aceternity UI est créé par [Manu Arora](https://twitter.com/mannupaaji).
Les composants gratuits sont utilisables sans attribution requise mais
un crédit est apprécié. Les composants Pro nécessitent un achat.

---

## Composants les plus utilisés — Props rapides

### Spotlight

```tsx
<Spotlight
  className="-top-40 left-0 md:left-60 md:-top-20"
  fill="white"
/>
```

Props : `fill` (string), `className` (string)

### Sparkles

```tsx
<SparklesCore
  id="tsparticles"
  background="transparent"
  minSize={0.6}
  maxSize={1.4}
  particleDensity={100}
  className="w-full h-full"
  particleColor="#FFFFFF"
/>
```

Props : `id` (string), `background` (string), `minSize` (number), `maxSize` (number),
`particleDensity` (number), `className` (string), `particleColor` (string)

### WavyBackground

```tsx
<WavyBackground
  className="max-w-4xl mx-auto pb-40"
  colors={["#38bdf8", "#818cf8", "#c084fc"]}
  waveWidth={50}
  backgroundFill="#000"
  speed="slow"
  waveOpacity={0.6}
>
  {/* children */}
</WavyBackground>
```

Props : `children` (ReactNode), `className` (string), `containerClassName` (string),
`colors` (string[]), `waveWidth` (number), `backgroundFill` (string), `blur` (number),
`speed` ("slow" | "fast"), `waveOpacity` (number)

### TypewriterEffect

```tsx
const words = [
  { text: "Build" },
  { text: "awesome", className: "text-blue-500" },
  { text: "apps", className: "text-blue-500" },
  { text: "with" },
  { text: "Aceternity." }
];

<TypewriterEffect words={words} />
```

Props : `words` (Array<{text: string, className?: string}>), `className` (string),
`cursorClassName` (string)

### HeroParallax

```tsx
<HeroParallax products={[
  { title: "Product 1", link: "/", thumbnail: "/img1.png" },
  { title: "Product 2", link: "/", thumbnail: "/img2.png" },
]} />
```

Props : `products` (Array<{title: string, link: string, thumbnail: string}>)

---

## Blocs et Templates

Aceternity propose aussi des **blocs** (sections complètes) et **templates** (pages entières) :

- **Blocs** : Hero Sections, Features, Bento Grids, CTA Sections, Contact Forms, FAQ, Pricing Tables
- **Templates** : Landing pages SaaS, Portfolios, Sites marketing, AI product pages

Les blocs s'installent via `npx shadcn@latest add @aceternity/[block-name]`

---

## Ressources

- Site officiel : https://ui.aceternity.com
- Composants : https://ui.aceternity.com/components
- Blocs : https://ui.aceternity.com/blocks
- Templates : https://ui.aceternity.com/templates
- Documentation CLI : https://ui.aceternity.com/docs/cli
- GitHub (créateur) : https://github.com/manuarora700
- npm : https://www.npmjs.com/package/aceternity-ui
