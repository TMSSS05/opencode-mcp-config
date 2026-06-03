---
name: animate-ui
description: >-
  Use Animate UI components (animated backgrounds, buttons, text animations, effects, icons)
  when the user wants animated React components with Motion (Framer Motion successor) + shadcn/ui.
  Triggers on: "Animate UI", "animate-ui", "animated background", "animated button",
  "liquid button", "ripple effect", "flip button", "animated text", "morphing text",
  "typing animation", "shimmer text", "gradient text", "rolling text", "rotating text",
  "counting number", "sliding number", "scrolling number", "splitting text",
  "particles effect", "magnetic effect", "tilt effect", "blur effect", "fade effect",
  "slide effect", "zoom effect", "shine effect", "highlight effect", "image zoom",
  "auto height", "click effect", "theme toggler", "animated tooltip", "animated cursor",
  "avatar group", "code block animation", "motion grid", "pinned list", "scroll progress",
  "spring animation", "bubble background", "fireworks background", "hexagon background",
  "gravity stars", "hole background", "stars background", "flip card", "motion carousel",
  "notification list", "pin list", "radial menu", "radial nav", "user presence avatar",
  "animated icon", "animated accordion", "animated dialog", "animated popover",
  "animated tabs", "animated switch", "motion component", "framer motion animation",
  "gesture animation", "layout animation", "mount/unmount animation",
  "entrance effect", "exit effect", "Animate UI component", "shadcn animate components",
  Use this skill for ALL Animate UI related tasks — never try to recall component names or props
  from memory, always reference this document.
---

# Animate UI — Skill pour OpenCode

Ce skill permet d'utiliser les **580+ composants**, primitives, effets et icônes
d'[Animate UI](https://animate-ui.com) dans tes projets React.

## Stack technique

- **React 18+ / Next.js 14+**
- **Tailwind CSS** (v3 ou v4)
- **Motion** (Motion for React, le successeur de Framer Motion — API compatible)
- **shadcn/ui CLI** pour l'installation (via registry @animate-ui)

## Installation des composants

### 1. Prérequis

Un projet existant avec Next.js + Tailwind CSS + shadcn/ui configuré.

### 2. Lister les composants disponibles

```bash
# Via le registry Animate UI
npx shadcn@latest add @animate-ui --list
```

### 3. Installer un composant

```bash
# Par nom (recommandé)
npx shadcn@latest add @animate-ui/nom-du-composant

# Par URL directe
npx shadcn@latest add https://animate-ui.com/r/nom-du-composant.json

# Tout installer d'un coup
npx shadcn@latest add @animate-ui --all
```

### 4. Dépendances nécessaires

```bash
npm install motion clsx tailwind-merge
```

### 5. Configuration MCP (OpenCode)

Le MCP Animate UI est déjà configuré dans opencode.json avec **7 outils** :
- `get_project_registries` — registres configurés
- `list_items_in_registries` — lister les items
- `search_items_in_registries` — recherche fuzzy
- `view_items_in_registries` — détails d'un item
- `get_item_examples_from_registries` — exemples d'utilisation avec code complet
- `get_add_command_for_items` — commande d'installation
- `get_audit_checklist` — checklist post-installation

---

## 📋 Catalogue des composants

### Backgrounds

| Composant | Description | Installation |
|-----------|-------------|-------------|
| **Bubble** | Bulles animées interactives en fond | `npx shadcn@latest add @animate-ui/backgrounds-bubble` |
| **Fireworks** | Feux d'artifice animés en arrière-plan | `npx shadcn@latest add @animate-ui/backgrounds-fireworks` |
| **Gradient** | Fond avec dégradé animé | `npx shadcn@latest add @animate-ui/backgrounds-gradient` |
| **Gravity Stars** | Étoiles à gravité animées | `npx shadcn@latest add @animate-ui/backgrounds-gravity-stars` |
| **Hexagon** | Grille d'hexagones interactive | `npx shadcn@latest add @animate-ui/backgrounds-hexagon` |
| **Hole** | Grille de trous animée | `npx shadcn@latest add @animate-ui/backgrounds-hole` |
| **Stars** | Points animés de tailles et vitesses variées | `npx shadcn@latest add @animate-ui/backgrounds-stars` |

### Boutons

| Composant | Description | Installation |
|-----------|-------------|-------------|
| **Button** | Bouton avec styles et animations variés | `npx shadcn@latest add @animate-ui/buttons-button` |
| **Copy** | Bouton copier avec animation | `npx shadcn@latest add @animate-ui/buttons-copy` |
| **Flip** | Bouton qui flip entre deux états au hover | `npx shadcn@latest add @animate-ui/buttons-flip` |
| **GitHub Stars** | Bouton lien GitHub avec compteur d'étoiles | `npx shadcn@latest add @animate-ui/buttons-github-stars` |
| **Icon** | Bouton icône animé | `npx shadcn@latest add @animate-ui/buttons-icon` |
| **Liquid** | Bouton qui se remplit au hover (effet liquide) | `npx shadcn@latest add @animate-ui/buttons-liquid` |
| **Ripple** | Bouton avec effet ripple au clic | `npx shadcn@latest add @animate-ui/buttons-ripple` |
| **Theme Toggler** | Bouton de basculement de thème progressif | `npx shadcn@latest add @animate-ui/buttons-theme-toggler` |

### Composants Animate

| Composant | Description | Installation |
|-----------|-------------|-------------|
| **Avatar Group** | Groupe d'avatars superposés animés | `npx shadcn@latest add @animate-ui/components-animate-avatar-group` |
| **Code** | Bloc de code qui s'anime comme tapé | `npx shadcn@latest add @animate-ui/components-animate-code` |
| **Code Tabs** | Onglets de code pour différents langages | `npx shadcn@latest add @animate-ui/components-animate-code-tabs` |
| **Cursor** | Curseur personnalisé animé | `npx shadcn@latest add @animate-ui/components-animate-cursor` |
| **GitHub Stars Wheel** | Roue scrollable affichant les stars GitHub | `npx shadcn@latest add @animate-ui/components-animate-github-stars-wheel` |
| **Tabs** | Onglets avec couches de contenu superposées | `npx shadcn@latest add @animate-ui/components-animate-tabs` |
| **Tooltip** | Infobulle animée au survol | `npx shadcn@latest add @animate-ui/components-animate-tooltip` |

### Primitives — Animate

| Composant | Description | Installation |
|-----------|-------------|-------------|
| **Avatar Group** | Groupe d'avatars chevauchés avec transitions | `npx shadcn@latest add @animate-ui/primitives-animate-avatar-group` |
| **Code Block** | Bloc de code avec animation d'écriture | `npx shadcn@latest add @animate-ui/primitives-animate-code-block` |
| **Cursor** | Curseur personnalisable avec animations | `npx shadcn@latest add @animate-ui/primitives-animate-cursor` |
| **GitHub Stars** | Compteur d'étoiles animé | `npx shadcn@latest add @animate-ui/primitives-animate-github-stars` |
| **Motion Grid** | Grille d'animations Motion | `npx shadcn@latest add @animate-ui/primitives-animate-motion-grid` |
| **Pinned List** | Liste avec éléments épinglables en haut | `npx shadcn@latest add @animate-ui/primitives-animate-pinned-list` |
| **Scroll Progress** | Progression du scroll | `npx shadcn@latest add @animate-ui/primitives-animate-scroll-progress` |
| **Slot** | Slot pour utiliser Motion avec n'importe quel élément | `npx shadcn@latest add @animate-ui/primitives-animate-slot` |
| **Spring** | Ressort animé déplaçable avec élasticité | `npx shadcn@latest add @animate-ui/primitives-animate-spring` |
| **Tabs** | Onglets avec animation de contenu | `npx shadcn@latest add @animate-ui/primitives-animate-tabs` |
| **Tooltip** | Infobulle avec apparition/disparition fluide | `npx shadcn@latest add @animate-ui/primitives-animate-tooltip` |

### Primitives — Effets

| Composant | Description | Installation |
|-----------|-------------|-------------|
| **Auto Height** | Ajustement automatique de la hauteur | `npx shadcn@latest add @animate-ui/primitives-effects-auto-height` |
| **Blur** | Animation flou à l'entrée dans le viewport | `npx shadcn@latest add @animate-ui/primitives-effects-blur` |
| **Click** | Effet à la position du clic | `npx shadcn@latest add @animate-ui/primitives-effects-click` |
| **Effect** | Animation générique à la première vue | `npx shadcn@latest add @animate-ui/primitives-effects-effect` |
| **Fade** | Apparition/disparition en fondu | `npx shadcn@latest add @animate-ui/primitives-effects-fade` |
| **Highlight** | Surbrillance au hover/click | `npx shadcn@latest add @animate-ui/primitives-effects-highlight` |
| **Image Zoom** | Zoom d'image au survol | `npx shadcn@latest add @animate-ui/primitives-effects-image-zoom` |
| **Magnetic** | Magnétisme qui attire l'élément vers le curseur | `npx shadcn@latest add @animate-ui/primitives-effects-magnetic` |
| **Particles** | Système de particules | `npx shadcn@latest add @animate-ui/primitives-effects-particles` |
| **Shine** | Balayage lumineux configurable | `npx shadcn@latest add @animate-ui/primitives-effects-shine` |
| **Slide** | Glissement à l'entrée dans le viewport | `npx shadcn@latest add @animate-ui/primitives-effects-slide` |
| **Theme Toggler** | Basculement progressif du thème | `npx shadcn@latest add @animate-ui/primitives-effects-theme-toggler` |
| **Tilt** | Inclinaison 3D au mouvement de souris | `npx shadcn@latest add @animate-ui/primitives-effects-tilt` |
| **Zoom** | Zoom à l'entrée dans le viewport | `npx shadcn@latest add @animate-ui/primitives-effects-zoom` |

### Primitives — Textes animés

| Composant | Description | Installation |
|-----------|-------------|-------------|
| **Counting Number** | Nombre qui compte vers le haut | `npx shadcn@latest add @animate-ui/primitives-texts-counting-number` |
| **Gradient** | Texte avec dégradé animé | `npx shadcn@latest add @animate-ui/primitives-texts-gradient` |
| **Highlight** | Texte surligné animé | `npx shadcn@latest add @animate-ui/primitives-texts-highlight` |
| **Morphing** | Texte qui morph entre différentes chaînes | `npx shadcn@latest add @animate-ui/primitives-texts-morphing` |
| **Rolling** | Texte qui roule | `npx shadcn@latest add @animate-ui/primitives-texts-rolling` |
| **Rotating** | Texte rotatif | `npx shadcn@latest add @animate-ui/primitives-texts-rotating` |
| **Scrolling Number** | Nombre qui défile | `npx shadcn@latest add @animate-ui/primitives-texts-scrolling-number` |
| **Shimmering** | Texte brillant animé | `npx shadcn@latest add @animate-ui/primitives-texts-shimmering` |
| **Sliding Number** | Nombre qui glisse | `npx shadcn@latest add @animate-ui/primitives-texts-sliding-number` |
| **Splitting** | Texte qui se sépare | `npx shadcn@latest add @animate-ui/primitives-texts-splitting` |
| **Typing** | Texte qui se tape en direct | `npx shadcn@latest add @animate-ui/primitives-texts-typing` |

### Composants Base (Headless & Radix)

| Composant | Description | Installation |
|-----------|-------------|-------------|
| **Accordion** | Panneaux repliables stylés | `npx shadcn@latest add @animate-ui/components-base-accordion` |
| **Alert Dialog** | Dialogue nécessitant confirmation | `npx shadcn@latest add @animate-ui/components-base-alert-dialog` |
| **Checkbox** | Case à cocher stylable | `npx shadcn@latest add @animate-ui/components-base-checkbox` |
| **Dialog** | Popup modale | `npx shadcn@latest add @animate-ui/components-base-dialog` |
| **Files** | Liste de fichiers/dossiers | `npx shadcn@latest add @animate-ui/components-base-files` |
| **Menu** | Liste d'actions en dropdown avec navigation clavier | `npx shadcn@latest add @animate-ui/components-base-menu` |
| **Popover** | Popup accessible ancrée à un bouton | `npx shadcn@latest add @animate-ui/components-base-popover` |
| **Preview Card** | Aperçu au survol d'un lien | `npx shadcn@latest add @animate-ui/components-base-preview-card` |
| **Preview Link Card** | Image d'aperçu au survol | `npx shadcn@latest add @animate-ui/components-base-preview-link-card` |
| **Progress** | Barre de progression | `npx shadcn@latest add @animate-ui/components-base-progress` |
| **Radio** | Bouton radio stylable | `npx shadcn@latest add @animate-ui/components-base-radio` |
| **Switch** | Interrupteur on/off | `npx shadcn@latest add @animate-ui/components-base-switch` |
| **Tabs** | Panneaux d'onglets | `npx shadcn@latest add @animate-ui/components-base-tabs` |
| **Toggle** | Bouton deux-états | `npx shadcn@latest add @animate-ui/components-base-toggle` |
| **Toggle Group** | Groupe de boutons toggle | `npx shadcn@latest add @animate-ui/components-base-toggle-group` |
| **Tooltip** | Infobulle au survol | `npx shadcn@latest add @animate-ui/components-base-tooltip` |

### Composants Headless (renderless, full accessibilité)

| Composant | Description | Installation |
|-----------|-------------|-------------|
| **Accordion** | Accordéon headless accessible | `npx shadcn@latest add @animate-ui/components-headless-accordion` |
| **Checkbox** | Checkbox headless | `npx shadcn@latest add @animate-ui/components-headless-checkbox` |
| **Dialog** | Dialogue headless full a11y | `npx shadcn@latest add @animate-ui/components-headless-dialog` |
| **Popover** | Popover headless | `npx shadcn@latest add @animate-ui/components-headless-popover` |
| **Switch** | Switch headless | `npx shadcn@latest add @animate-ui/components-headless-switch` |
| **Tabs** | Tabs headless personnalisables | `npx shadcn@latest add @animate-ui/components-headless-tabs` |

### Composants Radix (wrappers shadcn/ui style)

Radix propose des wrappers des composants Radix UI avec les styles Animate UI :
accordion, alert-dialog, checkbox, dialog, dropdown-menu, files, hover-card,
popover, preview-link-card, progress, radio-group, sheet, sidebar, switch,
tabs, toggle, toggle-group, tooltip.

```bash
npx shadcn@latest add @animate-ui/components-radix-accordion
npx shadcn@latest add @animate-ui/components-radix-sidebar
# etc.
```

### Composants Communauté

| Composant | Description | Installation |
|-----------|-------------|-------------|
| **Flip Card** | Carte 3D qui flip au hover | `npx shadcn@latest add @animate-ui/components-community-flip-card` |
| **Management Bar** | Barre de gestion d'éléments | `npx shadcn@latest add @animate-ui/components-community-management-bar` |
| **Motion Carousel** | Carrousel Embla + Motion | `npx shadcn@latest add @animate-ui/components-community-motion-carousel` |
| **Notification List** | Liste notifications animées | `npx shadcn@latest add @animate-ui/components-community-notification-list` |
| **Pin List** | Liste avec épinglage animé | `npx shadcn@latest add @animate-ui/components-community-pin-list` |
| **Playful Todolist** | Todo-list avec barrés ondulés | `npx shadcn@latest add @animate-ui/components-community-playful-todolist` |
| **Radial Intro** | Animation d'introduction radiale | `npx shadcn@latest add @animate-ui/components-community-radial-intro` |
| **Radial Menu** | Menu contextuel radial | `npx shadcn@latest add @animate-ui/components-community-radial-menu` |
| **Radial Nav** | Navigation radiale animée | `npx shadcn@latest add @animate-ui/components-community-radial-nav` |
| **Share Button** | Bouton de partage | `npx shadcn@latest add @animate-ui/components-community-share-button` |
| **User Presence Avatar** | Avatars de présence en ligne/offline | `npx shadcn@latest add @animate-ui/components-community-user-presence-avatar` |

### Icônes animées

Animate UI propose **200+ icônes animées** (inspirées de Lucide) avec animations au hover :

```bash
# Exemples
npx shadcn@latest add @animate-ui/icons-bell
npx shadcn@latest add @animate-ui/icons-heart
npx shadcn@latest add @animate-ui/icons-search
npx shadcn@latest add @animate-ui/icons-star
npx shadcn@latest add @animate-ui/icons-sun
npx shadcn@latest add @animate-ui/icons-moon
npx shadcn@latest add @animate-ui/icons-phone-call  # avec ondes animées
npx shadcn@latest add @animate-ui/icons-sparkles
npx shadcn@latest add @animate-ui/icons-loading
```

Toutes les icônes disponibles : https://animate-ui.com/docs/icons

### Hooks

| Hook | Description | Installation |
|------|-------------|-------------|
| **use-auto-height** | Ajuste auto la hauteur selon le contenu | `npx shadcn@latest add @animate-ui/hooks-use-auto-height` |
| **use-controlled-state** | État contrôlé | `npx shadcn@latest add @animate-ui/hooks-use-controlled-state` |
| **use-data-state** | Récupère data-state d'un élément | `npx shadcn@latest add @animate-ui/hooks-use-data-state` |
| **use-is-in-view** | Vérifie si élément est visible | `npx shadcn@latest add @animate-ui/hooks-use-is-in-view` |
| **use-motion-value-state** | Utilise Motion Value State | `npx shadcn@latest add @animate-ui/hooks-use-motion-value-state` |

---

## Patterns d'utilisation

### Structure d'import typique

```tsx
// Après installation via shadcn CLI
import { Button } from "@/components/ui/button";
import { LiquidButton } from "@/components/ui/buttons-liquid";
import { MorphingText } from "@/components/ui/primitives-texts-morphing";
```

### Utilisation des Effets (composants wrapper)

Les effets Animate UI s'utilisent comme wrappers autour de n'importe quel contenu :

```tsx
import { Fade } from "@/components/ui/primitives-effects-fade";
import { Magnetic } from "@/components/ui/primitives-effects-magnetic";
import { Tilt } from "@/components/ui/primitives-effects-tilt";

// Effet fade au scroll
<Fade>
  <div>Contenu qui apparaît en fondu</div>
</Fade>

// Effet magnétique qui suit la souris
<Magnetic>
  <button>Bouton attiré par le curseur</button>
</Magnetic>

// Effet tilt 3D
<Tilt>
  <div className="card">Carte inclinable</div>
</Tilt>
```

### Texte animé

```tsx
import { TypingText } from "@/components/ui/primitives-texts-typing";
import { MorphingText } from "@/components/ui/primitives-texts-morphing";
import { GradientText } from "@/components/ui/primitives-texts-gradient";
import { ShimmeringText } from "@/components/ui/primitives-texts-shimmering";

// Texte qui se tape
<TypingText text="Hello World" />

// Texte qui morph
<MorphingText texts={["Design", "Develop", "Deploy"]} />

// Texte avec dégradé animé
<GradientText>Premium Content</GradientText>

// Texte brillant
<ShimmeringText>Shine Bright</ShimmeringText>
```

### Icônes animées

```tsx
import { Bell } from "@/components/ui/icons-bell";
import { Heart } from "@/components/ui/icons-heart";

// Ces icônes s'animent automatiquement au hover
<Bell className="w-6 h-6" />
<Heart className="w-6 h-6 text-red-500" />
```

---

## Ressources

- Site officiel : https://animate-ui.com
- Composants : https://animate-ui.com/docs/components
- Icônes : https://animate-ui.com/docs/icons
- Installation : https://animate-ui.com/docs/installation
- Docs MCP : https://animate-ui.com/docs/mcp
- Registry JSON : https://animate-ui.com/r/registry.json
- GitHub : https://github.com/animate-ui
