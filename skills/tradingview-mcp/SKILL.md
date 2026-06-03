---
name: tradingview-mcp
description: "Read and control live TradingView Desktop charts via MCP (78 tools). Use when: (1) Analyzing charts in real-time, (2) Reading indicator values (RSI, MACD, EMA, etc.), (3) Getting price data (OHLCV), (4) Reading Pine Script indicator drawings (lines, labels, tables, boxes), (5) Launching TradingView in debug mode, (6) Running batch analysis across symbols, (7) Working with Pine Script, (8) Setting alerts and drawing on charts. Triggers: analyze chart, read indicators, check price, TradingView, chart analysis, candle data, market data, Pine Script."
---

# TradingView MCP — Instructions OpenCode

78 tools for reading and controlling a live TradingView Desktop chart via CDP (port 9222). Le serveur MCP `tradingview` est déjà configuré dans OpenCode.

## Architecture

```
OpenCode ─→ MCP Server (stdio) ─→ CDP (localhost:9222) ─→ TradingView Desktop (Electron)
```

## Activer la skill

```bash
skill(name="tradingview-mcp")
```

Puis appeler les tools via le MCP server `tradingview`.

---

## Decision Tree — Which Tool When

### "What's on my chart right now?"
1. `chart_get_state` → symbol, timeframe, chart type, list of all indicators with entity IDs
2. `data_get_study_values` → current numeric values from all visible indicators (RSI, MACD, BBands, EMAs)
3. `quote_get` → real-time price, OHLC, volume for current symbol

### "What levels/lines/labels are showing?"
Custom Pine indicators draw with `line.new()`, `label.new()`, `table.new()`, `box.new()`. Invisible to data tools. Use:
1. `data_get_pine_lines` → horizontal price levels (deduplicated, sorted high→low)
2. `data_get_pine_labels` → text annotations with prices ("PDH 24550", "Bias Long ✓")
3. `data_get_pine_tables` → table data as rows (session stats, analytics)
4. `data_get_pine_boxes` → price zones as {high, low} pairs

→ Toujours utiliser `study_filter` pour cibler un indicateur spécifique par nom.

### "Give me price data"
- `data_get_ohlcv` with `summary: true` → compact stats (high, low, range, change%, avg volume, last 5 bars)
- `data_get_ohlcv` without summary → all bars (use `count` to limit, default 100)
- `quote_get` → single latest price snapshot

### "Analyze my chart" (full report workflow)
1. `quote_get` → current price
2. `data_get_study_values` → all indicator readings
3. `data_get_pine_lines` → key price levels
4. `data_get_pine_labels` → labeled levels
5. `data_get_pine_tables` → session stats
6. `data_get_ohlcv` with `summary: true` → price action summary
7. `capture_screenshot` → visual confirmation

### "Change the chart"
- `chart_set_symbol` → switch ticker ("AAPL", "ES1!", "NYMEX:CL1!")
- `chart_set_timeframe` → switch resolution ("1", "5", "15", "60", "D", "W")
- `chart_set_type` → Candles, HeikinAshi, Line, Area, Renko...
- `chart_manage_indicator` → add/remove studies (**USE FULL NAMES**: "Relative Strength Index" not "RSI")
- `chart_scroll_to_date` → jump to date (ISO format)
- `chart_set_visible_range` → zoom to date range (unix timestamps)

### "Work on Pine Script"
- `pine_set_source` → inject code
- `pine_smart_compile` → compile + check errors
- `pine_get_errors` → read compilation errors
- `pine_get_console` → read log.info() output
- `pine_save` → save to TradingView cloud
- `pine_new` → create blank indicator/strategy/library
- `pine_open` → load a saved script by name

### "Practice trading with replay"
- `replay_start` with `date: "2025-03-01"` → enter replay mode
- `replay_step` → advance one bar
- `replay_autoplay` → auto-advance
- `replay_trade` with `action: "buy"/"sell"/"close"` → execute trades
- `replay_status` → check position, P&L, current date
- `replay_stop` → return to realtime

### "Screen multiple symbols"
- `batch_run` with `symbols: ["ES1!", "NQ1!"]` and `action: "screenshot"` or `"get_ohlcv"`

### "Draw on the chart"
- `draw_shape` → horizontal_line, trend_line, rectangle, text
- `draw_list` → see what's drawn
- `draw_remove_one` → remove by ID
- `draw_clear` → remove all

### "Manage alerts"
- `alert_create` → set price alert (condition: "crossing", "greater_than", "less_than")
- `alert_list` → view active alerts
- `alert_delete` → remove alerts

### "Navigate the UI"
- `ui_open_panel` → open/close pine-editor, strategy-tester, watchlist, alerts, trading
- `ui_click` → click buttons by aria-label, text, or data-name
- `layout_switch` → load a saved layout by name
- `capture_screenshot` → take screenshot ("full", "chart", "strategy_tester")

### "TradingView isn't running"
- `tv_launch` → auto-detect and launch TradingView with CDP on Mac/Win/Linux
- `tv_health_check` → verify connection is working

---

## Context Management

1. **Toujours utiliser `summary: true`** sur `data_get_ohlcv` sauf si barres individuelles nécessaires
2. **Toujours utiliser `study_filter`** sur les outils pine pour cibler un indicateur spécifique
3. **Ne jamais utiliser `verbose: true`** sauf si demandé explicitement
4. **Éviter `pine_get_source`** sur les scripts complexes (200KB+)
5. **Utiliser `capture_screenshot`** pour le contexte visuel au lieu de gros datasets
6. **Appeler `chart_get_state` une fois** au début, réutiliser les entity IDs
7. **Capper les requêtes OHLCV** — `count: 20` pour rapide, `count: 100` pour profond

### Taille des réponses
| Tool | Typical Output |
|------|---------------|
| `quote_get` | ~200 bytes |
| `data_get_study_values` | ~500 bytes |
| `data_get_pine_lines` | ~1-3 KB |
| `data_get_pine_labels` | ~2-5 KB |
| `data_get_ohlcv` (summary) | ~500 bytes |
| `data_get_ohlcv` (100 bars) | ~8 KB |
| `capture_screenshot` | ~300 bytes (path) |

---

## Tool Conventions

- All tools return `{ success: true/false, ... }`
- Entity IDs sont session-specific — ne pas cacher entre sessions
- Les indicateurs Pine doivent être **visibles** sur le chart
- `chart_manage_indicator` nécessite les **noms complets**: "Relative Strength Index" pas "RSI"
- Screenshots sauvegardés dans `screenshots/`
- OHLCV cap à 500 bars, trades à 20 par requête
- Pine labels cap à 50 par étude

## Rules File

La stratégie est stockée dans `~/tradingview-mcp-jackson/rules.json`:
- Watchlist, timeframe, indicateurs, critères d'entrée/sortie
- Scores de validité des setups
- Règles de risque (0.25%-0.5% par trade, max 2% daily loss)

Toujours lire `rules.json` avant d'analyser les charts pour comprendre la stratégie active.
