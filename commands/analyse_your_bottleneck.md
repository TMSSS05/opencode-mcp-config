---
description: "Analyze AI bottlenecks - reads session events to identify why problems weren't understood, wrong tools used, error patterns, and recommendations"
---

Force the AI to analyze everything it had trouble fixing and didn't understand how to fix it. Generates a comprehensive report on:

1. **Why it didn't understand the problem** - Root cause analysis of AI misunderstanding
2. **Why it didn't use the right tools** - Tool selection analysis
3. **Error patterns** - What errors keep recurring
4. **Tool usage patterns** - Which tools were used and their success rate
5. **Recommendations** - How to approach similar problems better

## Trigger

```
/analyse_your_bottleneck
```

## What It Does

1. Reads all event files from the current OpenCode session's events directory
2. Analyzes session.error events for patterns
3. Examines message parts (text, tool, reasoning) for understanding gaps
4. Checks LSP diagnostics for code issues
5. Reviews command executions for tool selection
6. Generates a detailed HTML report in French

## Required Context

This command runs in the context of the telegram-opencode-bot and reads:
- `events/session-errors.json` - Persistent error log
- `events/session-error.last.json` - Last error event
- `events/message-updated.last.json` - Last message with parts
- `events/lsp-client-diagnostics.last.json` - LSP diagnostics
- `events/session-diff.last.json` - File changes
- `events/command-executed.last.json` - Last command

## Example Report Output

```
🔍 RAPPORT D'ANALYSE - Goulots d'étranglement AI
════════════════════════════════════════════════

📊 Errors détectés: 3
  • TypeError: undefined is not a function: 2x
  • Cannot find module: 1x

📌 Dernière erreur:
  Error: TypeError
  Message: Cannot read property 'map' of undefined
  Stack: at getUserSession...

📋 Sessions récentes: 5
  1. Fix login bug
  2. Add payment gateway
  3. Refactor API

💬 Dernier message:
  Text parts: 2
  Tool calls: 5
  Reasoning: 3

🔧 LSP Diagnostics:
  Errors: 2
  Warnings: 5

  📕 Errors:
    - Cannot find name 'User'
    - Property 'id' does not exist on type

════════════════════════════════════════════════

🎯 RÉSUMÉ:
  Total issues: 5

⚠️ Problèmes détectés - Analyse recommandée:
1. Vérifier les logs d'erreur ci-dessus
2. Examiner les diagnostics LSP
3. Considérer les outils utilisés
```

## Access Control

Requires access token configured in the bot (same as other commands).
