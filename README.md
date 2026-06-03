# 🎨 OpenCode MCP Config

> A production-grade **MCP (Model Context Protocol) server configuration** for [OpenCode](https://opencode.ai) — powering 20 MCP servers, 16 AI agents, 61 skills, and 12 custom commands.

---

## 📦 What This Is

This repository contains the **full OpenCode configuration** of an advanced AI coding environment. It's designed as:

- 🧩 **A reference architecture** — see how 20 MCP servers integrate into a single AI workflow
- 🚀 **A starter kit** — clone, add your API keys, and get a fully-loaded AI assistant
- 📖 **A documentation hub** — every MCP server, agent, skill, and command explained
- 🔐 **A security template** — all credentials sanitized, ready for safe public sharing

---

## ✨ Quick Start

```bash
# 1. Clone the repo
git clone https://github.com/TMSSS05/opencode-mcp-config.git
cd opencode-mcp-config

# 2. Copy config to your OpenCode directory
mkdir -p ~/.config/opencode
cp -r config/* ~/.config/opencode/

# 3. Add your API keys (see table below)
# Edit ~/.config/opencode/opencode.json and replace <YOUR_...> placeholders

# 4. Restart OpenCode — done 🎉
```

---

## 🔌 MCP Servers

This configuration runs **20 Model Context Protocol servers** that give OpenCode superpowers.

### 📊 Server Overview

| # | Server | Transport | API Key Required | Category |
|---|--------|-----------|:----------------:|----------|
| 1 | **[agent-browser](#1-agent-browser)** | HTTP | No | 🧭 Browsing & Automation |
| 2 | **[21st-dev Magic](#2-21st-dev-magic)** | NPM | ✅ **Yes** | 🎨 UI Components |
| 3 | **[animate-ui](#3-animate-ui)** | NPM | No | 🎭 Animated UI |
| 4 | **[shadcn-ui](#4-shadcn-ui)** | NPM | No | 🧱 UI Framework |
| 5 | **[chrome-devtools](#5-chrome-devtools)** | NPM | No | 🕵️ Browser Debugging |
| 6 | **[firecrawl](#6-firecrawl)** | HTTP | ✅ **Yes** | 🌐 Web Scraping |
| 7 | **[exa.web](#7-exa-web)** | HTTP | ✅ **Yes** | 🔍 Web Search |
| 8 | **[tavily](#8-tavily)** | HTTP | ✅ **Yes** | 🔎 Web Search |
| 9 | **[exa.web-search](#9-exa-web-search)** | HTTP | ✅ **Yes** | 🔍 Web Search (alt) |
| 10 | **[GDELT](#10-gdelt)** | NPM | No | 📰 News Intelligence |
| 11 | **[Lighthouse](#11-lighthouse)** | NPM | No | 📊 Web Performance |
| 12 | **[Sentry](#12-sentry)** | HTTP | No | 🐛 Error Tracking |
| 13 | **[GitHub](#13-github)** | HTTP | No | 💻 Git & PRs |
| 14 | **[GSAP](#14-gsap)** | NPM | No | ✨ Animation |
| 15 | **[TradingView](#15-tradingview)** | NPM | No | 📈 Trading |
| 16 | **[TradingView (SSH)](#16-tradingview-ssh)** | NPM | ✅ **Yes** | ⚙️ Trading Backend |
| 17 | **[SSH MCP](#17-ssh-mcp)** | NPM | ✅ **Yes** | 🔗 Remote Servers |
| 18 | **[Context7](#18-context7)** | HTTP | No | 📚 Library Docs |
| 19 | **[Google Flow](#19-google-flow)** | NPM | No | 🎥 AI Media |
| 20 | **[Scraper](#20-scraper)** | HTTP | No | 📹 Video Scraping |

---

### 🗺️ API Keys Matrix

| Service | Env Variable | Required For | Get Key At |
|---------|-------------|--------------|------------|
| **21st-dev** | `21ST_MAGIC_API_KEY` | UI Component Library | [21st.dev](https://21st.dev) |
| **Firecrawl** | `FIRECRAWL_API_KEY` | Web Scraping & Crawling | [firecrawl.dev](https://firecrawl.dev) |
| **Exa** | `EXA_API_KEY` | Web Search | [exa.ai](https://exa.ai) |
| **Tavily** | `TAVILY_API_KEY` | Web Search | [tavily.com](https://tavily.com) |
| **Brave** | `BRAVE_API_KEY` | Web Search | [brave.com/search/api](https://brave.com/search/api/) |
| **SSH Password** | `SSH_PASSWORD` | Remote Server Access | Your own server |

---

### 🔍 Server Details

#### 1. agent-browser
Browser automation for web scraping, form filling, screenshotting, and UI testing.
```json
{
  "type": "http",
  "url": "http://localhost:3000/agent-browser"
}
```

#### 2. 21st-dev Magic
Premium UI component library — search, generate, and refine React components.
```json
{
  "type": "http",
  "url": "https://21st.dev/api/opencode",
  "apiKey": "<YOUR_21ST_API_KEY>"
}
```

#### 3. animate-ui
Animated React components using Motion (Framer Motion successor) + shadcn/ui.
```
npx @animate-ui/cli init
```

#### 4. shadcn-ui
Official shadcn/ui v4 component system — blocks, themes, and components.
```
npx @shadcn/ui init
```

#### 5. chrome-devtools
Chrome DevTools Protocol integration — inspect, debug, performance trace.
```
npx @opencode-ai/mcp-chrome-devtools
```

#### 6. firecrawl
Full-featured web scraping — crawl, scrape, search, extract, and monitor websites.
```
FIRECRAWL_API_KEY=... npm run firecrawl
```

#### 7. exa.web
Semantic web search API — find content by meaning, not just keywords.
```
EXA_API_KEY=... npx exa-mcp-server
```

#### 8. tavily
AI-native web search engine — optimized for LLM consumption.
```
TAVILY_API_KEY=... npx @tavily/mcp
```

#### 9. exa.web-search
Alternative Exa search server instance.
```
EXA_API_KEY=... npx @exa-labs/exa-mcp-server
```

#### 10. GDELT
Real-time global news monitoring — search, geo-analyze, and track coverage.
```
npx @opencode-ai/mcp-gdelt
```

#### 11. Lighthouse
Web performance auditing — Core Web Vitals, PWA, SEO, accessibility scores.
```
npx @opencode-ai/mcp-lighthouse
```

#### 12. Sentry
Error tracking & monitoring — search issues, analyze profiles, manage projects.
```
SENTRY_AUTH_TOKEN=... npx @sentry/mcp
```

#### 13. GitHub
Full GitHub API — issues, PRs, repos, code search, reviews, and releases.
```
GITHUB_PERSONAL_ACCESS_TOKEN=... npx @opencode-ai/mcp-github
```

#### 14. GSAP
GreenSock Animation Platform — expert-level animation patterns and debugging.
```
npx gsap-mcp-server
```

#### 15. TradingView
Live chart control — read indicators, draw shapes, manage strategies.
```
npx tradingview-mcp-server
```

#### 16. TradingView (SSH)
Trading backend via SSH connection — automated trading operations.
Requires SSH credentials.

#### 17. SSH MCP
Remote server management — execute commands, transfer files.
```
SSH_HOST=... SSH_USER=... SSH_PASSWORD=... npx ssh-mcp-server
```

#### 18. Context7
Fetch up-to-date library/framework documentation — React, Next.js, Prisma, etc.
Context-aware documentation lookup.

#### 19. Google Flow
AI media generation — images, videos, characters via Google's AI tools.

#### 20. Scraper
Multi-platform video scraping — YouTube, TikTok, Twitter, Instagram.

---

### ⚡ One-Shot Install
Run this to get all MCP servers installed locally:

```bash
npm i -g @animate-ui/cli @shadcn/ui gsap-mcp-server tradingview-mcp-server \
  @opencode-ai/mcp-chrome-devtools @opencode-ai/mcp-gdelt \
  @opencode-ai/mcp-lighthouse @opencode-ai/mcp-github \
  @tavily/mcp @exa-labs/exa-mcp-server exa-mcp-server \
  ssh-mcp-server @sentry/mcp
```

---

## 🤖 Agents

This config includes **16 specialized AI agents**, each with a distinct persona and expertise:

| Agent | Persona | Specialization |
|-------|---------|---------------|
| **elia** (default) | Strategic orchestrator | Meta-agent, delegates to sub-agents |
| **picasso** | Frontend designer | UI/UX, animations, premium interfaces |
| **markov** | Trading quant | Technical analysis, strategy development |
| **markov-technical-analyst** | Chart analyst | Technical patterns & indicators |
| **markov-fundamental-analyst** | Value investor | Fundamentals & macro analysis |
| **liquidity-reversal-executor** | Trade executor | Liquidity-based reversals |
| **netfluxe** | E-commerce strategist | Business growth & conversion |
| **ogboujee** | Copywriter | Persuasive copy & marketing |
| **gilfoyle** | Sysadmin | Infrastructure & DevOps |
| **setbon** | Lead generator | Outreach & prospecting |
| **surfai** | Fashion curator | Trend analysis & visual aesthetics |
| **cobou-agency** | Agency operator | Client delivery & operations |
| **tik-tok-youtube-auto** | Content manager | Social media automation |
| **bene2luxe** | Luxury brand agent | Brand identity & storytelling |
| **zovaboost** | Growth hacker | Scaling & optimization |
| **account-verification** | Security agent | Account checks & validation |

---

## 📟 Commands

**12 custom slash commands** for rapid workflows:

| Command | Description |
|---------|-------------|
| `/talk` | Record voice input with stop button |
| `/speak` | AI speaks in French via Elia |
| `/readtalk` | Read last voice transcription |
| `/meeting` | Full team meeting — gather all agents |
| `/verify_work` | Verify any work (frontend, backend, scrapers) |
| `/ralph-loop` | Start iterative development (Ralph Wiggum technique) |
| `/cancel-ralph` | Cancel active Ralph loop |
| `/ralph-help` | Explain Ralph Wiggum technique |
| `/ulw-loop` | Start UltraWork unlimited iterative loop |
| `/analyse_your_bottleneck` | Analyze AI session bottlenecks |
| `/test-enter` | Test ENTER key capture |
| `/test-notify` | Test notification system |

---

## 🛠️ Skills

**61 skills** bundled with this configuration, organized by domain:

| Domain | Skills |
|--------|--------|
| 🎨 **Frontend & Design** | frontend-design, picasso-ui, aceternity-ui, animate-ui, canvas-design, react-typescript, typescript-react-patterns, tailwind-mastery |
| 🏗️ **Backend** | backend-master, fastapi-pro, shopify-expert |
| 🧪 **Testing & QA** | test-driven-development, verification-before-completion, systematic-debugging, requesting-code-review |
| 📄 **Documents** | pdf, pptx, ppt-creator, doc-coauthoring |
| 🎬 **Media Generation** | higgsfield-image-generation, higgsfield-video-generation, higgsfield-video-editing, higgsfield-ugc-creation, higgsfield-video-branding, google-flow |
| 📊 **Analytics & Research** | tiktok-analytics, vision-mcp, twitter-algorithm-optimizer, tradingview-mcp |
| 💼 **Business** | brand-guidelines, marketing-strategy, sales-mastery, persuasion-genius, pricing-secrets, entrepreneurship |
| 🛠️ **Development Tools** | skill-creator, coding-agent, subagent-driven-development, dispatching-parallel-agents |
| 🔌 **Integrations** | mcp-cli, context7-mcp, chrome-extension-tester, instagram-video-retrieval |
| 🧠 **Strategy & Mindset** | leadership-wisdom, wealth-mindset, decision-framework, startup-playbook |
| 📈 **Advertising** | meta-ads-growth-architect, tiktok-ads-growth-specialist, snapchat-ads-growth-specialist |

*(and more — full 61 skills available in the `skills/` directory)*

---

## 📂 File Structure

```
opencode-mcp-config/
├── AGENTS.md                   # Agent orchestration rules & delegation logic
├── config/
│   ├── opencode.json           # Main config: all 20 MCP servers
│   └── config.json             # General OpenCode settings
├── agents/                     # 16 custom agent definitions
├── commands/                   # 12 custom slash commands
├── skills/                     # 61 specialized skill directories
├── plugin/
│   └── rate-limit-fallback/   # Plugin: graceful rate-limit handling
├── themes/
│   └── dracula.json           # Dracula color theme
└── .gitignore
```

---

## 🔌 Plugin

### rate-limit-fallback
When OpenCode hits API rate limits, this plugin automatically switches to a fallback model (`big-pickle`) with a 60-second cooldown. Keeps you coding without interruptions.

```json
{
  "model": "opencode/big-pickle",
  "cooldownMs": 60000
}
```

---

## 🎨 Theme

**Dracula** — the iconic dark theme, configured for OpenCode with carefully tuned colors for syntax highlighting, UI elements, and backgrounds.

---

## 🔐 Security Note

All credentials, API keys, and secrets have been **replaced with `<YOUR_...>` placeholders** before publishing. To use this config:

1. Copy the files to `~/.config/opencode/`
2. Replace all `<YOUR_...>` placeholders with your actual API keys
3. Never commit your real API keys to version control

---

## 📜 License

MIT — use freely, adapt, and share. Built with ❤️ for the OpenCode community.

---

<p align="center">
  <sub>Every pixel tells a story. Every MCP unlocks potential.</sub>
</p>
