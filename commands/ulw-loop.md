---
description: Start an UltraWork loop for unlimited iterative development
---

# ULW-Loop Command

You are starting an ULW (UltraWork) loop. This is an unlimited iterative development technique where you work on the same task repeatedly until truly complete, seeing your previous work in files and git history.

## Setup Instructions

Execute the following steps to initialize the ULW loop:

1. Parse the arguments from: `$ARGUMENTS`

   Arguments format: `<PROMPT> [--max-iterations N] [--completion-promise TEXT]`

   - Extract the main prompt (everything that isn't a flag or flag value)
   - Extract `--max-iterations` value if provided (default: 0 for unlimited)
   - Extract `--completion-promise` value if provided (default: "DONE")

2. Create the state file at `ralph-loop.local.md` (in the project root) with this exact format:

```markdown
---
active: true
iteration: 1
max_iterations: <MAX_ITERATIONS_VALUE>
completion_promise: <COMPLETION_PROMISE_VALUE_OR_DONE>
started_at: "<CURRENT_ISO_TIMESTAMP>"
---

<THE_PROMPT_TEXT>
```

3. Output the activation message:

```
ULW-Loop activated! (Unlimited iterations)

Iteration: 1
Max iterations: unlimited
Completion promise: DONE

The ULW plugin will now monitor for session idle events. When you complete
your response, the same prompt will be fed back to continue the loop.

To stop the loop:
- Output <promise>DONE</promise> when genuinely complete
- Run /cancel-ralph to cancel manually
```

4. If a completion promise is set, display this critical warning:

```
CRITICAL - ULW-Loop Completion Promise

To complete this loop, output this EXACT text:
  <promise>DONE</promise>

STRICT REQUIREMENTS:
  - Use <promise> XML tags EXACTLY as shown above
  - The statement MUST be completely and unequivocally TRUE
  - Do NOT output false statements to exit the loop
  - Do NOT lie even if you think you should exit

IMPORTANT: Even if you believe you're stuck or the task is impossible,
you MUST NOT output a false promise. The loop continues until the
task is GENUINELY COMPLETE.
```

5. Now begin working on the task from the prompt. The ULW plugin will automatically continue feeding you the same prompt when you complete your response.

6. **Agent Spawning**: When tasks involve specialized domains, spawn relevant agents in parallel via `task(category="...", load_skills=[...], run_in_background=true)` to maximize throughput:

   **9 BUSINESS AGENTS** (use `category`):
   - **Bene2Luxe**: `bene2luxe` — Luxury fashion resale France/Switzerland
   - **CoBou Agency**: `cobou-agency` — B2B digital solutions
   - **ZovaBoost**: `zovaboost` — SMMPanel
   - **TikTok/YouTube Auto**: `tiktok-youtube-auto` — Content automation
   - **Netfluxe**: `netfluxe` — IPTV + USB
   - **Account Verification**: `account-verification` — Verified accounts
   - **SurfAI**: `surfai` — Browser SaaS (parked)
   - **OGBoujee**: `ogboujee` — Luxury bags (future)
   - **Gilfoyle**: `gilfoyle` — Backend & Full-Stack Developer (FastAPI, TypeScript, React, PostgreSQL)

   **MARKETING AGENT** (use `category`):
   - **Setbon**: `setbon` — Marketing & Conversion Expert (Alex Hormozi's system)
     - Auto-loads: marketing-strategy, persuasion-genius, sales-mastery, customer-acquisition, pricing-secrets

   **DEVELOPMENT AGENT** (use `category`):
   - **Gilfoyle**: `gilfoyle` — Backend & Full-Stack Developer
     - Auto-loads: fastapi-pro, backend-master, typescript-react-patterns, react-typescript-full, coding-agent, gemini

   **GENERAL CATEGORIES** (use `category`):
   - **Frontend/UI**: `visual-engineering` + `frontend-ui-ux`
   - **Backend/APIs**: `backend-dev`
   - **Hard Logic**: `ultrabrain`
   - **Deep Research**: `deep`
   - **Writing**: `writing`

   **SYSTEM AGENTS** (use `subagent_type`):
   - `explore` — Internal codebase search
   - `librarian` — External documentation/OSS
   - `oracle` — Architecture/consultation
   - `metis` — Pre-planning analysis
   - `momus` — Plan review

## Gilfoyle - Backend Agent Skills

Gilfoyle a accès aux compétences backend et full-stack suivantes via le système de skills OpenCode:

### Compétences Installées (Auto-chargées pour Gilfoyle)

| Skill | Source | Description |
|-------|--------|-------------|
| `fastapi-pro` | @diegosouzapw | FastAPI async, SQLAlchemy 2.0, Pydantic V2, microservices, WebSockets |
| `backend-master` | @majiayu000 | TypeScript backend, tRPC/Express, Prisma, Zod, Docker |
| `typescript-react-patterns` | @neversight | TypeScript best practices pour React |
| `react-typescript-full` | @josiahsiegel | Type-safe React components, hooks, generics |
| `coding-agent` | (local) | Codex CLI integration |
| `gemini` | (local) | Gemini API integration |

### Installation des Skills (si non présents)

```bash
# FastAPI Pro
mkdir -p ~/.config/opencode/skills/fastapi-pro
curl -sL "https://agentskill.sh/api/agent/skills/diegosouzapw%2Ffastapi-pro/install" | jq -r '.skillMd' > ~/.config/opencode/skills/fastapi-pro/SKILL.md

# Backend Master
mkdir -p ~/.config/opencode/skills/backend-master
curl -sL "https://agentskill.sh/api/agent/skills/majiayu000%2Fbackend-master/install" | jq -r '.skillMd' > ~/.config/opencode/skills/backend-master/SKILL.md

# TypeScript React Patterns
mkdir -p ~/.config/opencode/skills/typescript-react-patterns
curl -sL "https://agentskill.sh/api/agent/skills/neversight%2Ftypescript-react-patterns/install" | jq -r '.skillMd' > ~/.config/opencode/skills/typescript-react-patterns/SKILL.md

# React TypeScript Full
mkdir -p ~/.config/opencode/skills/react-typescript-full
curl -sL "https://agentskill.sh/api/agent/skills/josiahsiegel%2Freact-typescript/install" | jq -r '.skillMd' > ~/.config/opencode/skills/react-typescript-full/SKILL.md
```

## Example Usage

```
/ulw-loop Build a complete REST API with tests --completion-promise DONE
/ulw-loop Fix all bugs in the payment system
/ulw-loop Create a FastAPI microservice with PostgreSQL
```

3. Output the activation message:

```
ULW-Loop activated! (Unlimited iterations)

Iteration: 1
Max iterations: unlimited
Completion promise: DONE

The ULW plugin will now monitor for session idle events. When you complete
your response, the same prompt will be fed back to continue the loop.

To stop the loop:
- Output <promise>DONE</promise> when genuinely complete
- Run /cancel-ralph to cancel manually
```

4. If a completion promise is set, display this critical warning:

```
CRITICAL - ULW-Loop Completion Promise

To complete this loop, output this EXACT text:
  <promise>DONE</promise>

STRICT REQUIREMENTS:
  - Use <promise> XML tags EXACTLY as shown above
  - The statement MUST be completely and unequivocally TRUE
  - Do NOT output false statements to exit the loop
  - Do NOT lie even if you think you should exit

IMPORTANT: Even if you believe you're stuck or the task is impossible,
you MUST NOT output a false promise. The loop continues until the
task is GENUINELY COMPLETE.
```

5. Now begin working on the task from the prompt. The ULW plugin will automatically continue feeding you the same prompt when you complete your response.

6. **Agent Spawning**: When tasks involve specialized domains, spawn relevant agents in parallel via `task(category="...", load_skills=[...], run_in_background=true)` to maximize throughput:

   **8 BUSINESS AGENTS** (use `category`):
   - **Bene2Luxe**: `bene2luxe` — Luxury fashion resale France/Switzerland
   - **CoBou Agency**: `cobou-agency` — B2B digital solutions
   - **ZovaBoost**: `zovaboost` — SMMPanel
   - **TikTok/YouTube Auto**: `tiktok-youtube-auto` — Content automation
   - **Netfluxe**: `netfluxe` — IPTV + USB
   - **Account Verification**: `account-verification` — Verified accounts
   - **SurfAI**: `surfai` — Browser SaaS (parked)
   - **OGBoujee**: `ogboujee` — Luxury bags (future)

   **MARKETING AGENT** (use `category`):
   - **Setbon**: `setbon` — Marketing & Conversion Expert (Alex Hormozi system)
     - Auto-loads: marketing-strategy, persuasion-genius, sales-mastery, customer-acquisition, pricing-secrets

   **GENERAL CATEGORIES** (use `category`):
   - **Frontend/UI**: `visual-engineering` + `frontend-ui-ux`
   - **Backend/APIs**: `backend-dev`
   - **Hard Logic**: `ultrabrain`
   - **Deep Research**: `deep`
   - **Writing**: `writing`

   **SYSTEM AGENTS** (use `subagent_type`):
   - `explore` — Internal codebase search
   - `librarian` — External documentation/OSS
   - `oracle` — Architecture/consultation
   - `metis` — Pre-planning analysis
   - `momus` — Plan review

## Example Usage

```
/ulw-loop Build a complete REST API with tests --completion-promise DONE
/ulw-loop Fix all bugs in the payment system
```
