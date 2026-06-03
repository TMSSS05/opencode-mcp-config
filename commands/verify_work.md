---
description: "Verify any work: frontend, backend, scrapers, automation. Local-first (venv/npm). Frontend: agent-browser --headed opens visible browser, waits for manual login."
---

# `/verify_work` — Universal Work Verification


${message}


## Purpose
Verify any work type with **local-first approach**: 
- Spin up servers locally (venv for Python, npm dev for frontend)
- **Frontend projects**: Open non-headless browser, **wait for manual login** before testing authenticated features
- Use safe/fake test data for sensitive operations

## ⚠️ Frontend Login Requirement

**For frontend projects, the browser opens in VISIBLE mode (`--headed` flag).**

1. Browser opens to `http://localhost:3000` (you can see the window)
2. You log in manually with your account
3. Type `done` + Enter (or wait 60-90s auto-continue)
4. We then test authenticated features safely

**Browser flag**: `--headed` removes headless mode, shows visible browser window

This ensures:
- ✅ Real authentication flow tested
- ✅ Your session/cookies used
- ✅ No fake credentials needed
- ✅ Safe - we only test read-only authenticated pages

## Usage
```
/verify_work
/verify_work --type frontend      # ⚠️ Will open browser, wait for manual login
/verify_work --type backend
/verify_work --type scraper
/verify_work --type automation
/verify_work --type fullstack     # ⚠️ Will open browser, wait for manual login
/verify_work --project ogboujee
/verify_work --path /path/to/project
/verify_work --skip-live          # Skip live API tests
/verify_work --safe-only          # Only safe tests (no live)
```

## Environment Priority

| Component | Priority 1 | Priority 2 | Priority 3 |
|-----------|-----------|------------|------------|
| **Backend** | Local venv (python -m venv) | Docker | VPS SSH |
| **Frontend** | npm run dev (localhost) | npm run build | Production URL |
| **Database** | Local SQLite/Postgres | Docker container | VPS Postgres |

**Rule**: Always prefer local environment for verification. Docker/VPS only if local fails.

### Browser Mode: Headless vs Visible

| Mode | Flag | Use When |
|------|------|----------|
| **Headless** (default) | No flag needed | Automated testing, CI/CD, screenshots |
| **Visible** | `--headed` | Manual login, debugging, user testing |

**For frontend verification**: Always use `--headed` to open visible browser:
```bash
agent-browser --profile ~/.agent-browser-profile --headed open http://localhost:3000
```

**Alternative**: Set env var `AGENT_BROWSER_HEADED=1` to make all agent-browser calls visible.

---

## Tools Used

| Tool | Purpose |
|------|---------|
| `agent-browser` | UI testing, snapshots, screenshots |
| `mcp-cli ssh-*` | VPS SSH access (fallback only) |
| `bash` | Build commands, curl tests, script execution |
| `pytest` | Backend unit/integration tests |
| `lsp_diagnostics` | TypeScript/Python diagnostics |
| `npm run dev` | Local frontend dev server |
| `npm run build` | Frontend production build |
| `venv` | Python virtual environment |

---

## Step 1: Detect Work Type

### Auto-Detection Patterns

| Pattern | Detected Type |
|---------|---------------|
| `frontend_build/` + `package.json` | `frontend` |
| `backend/` + `requirements.txt` | `backend` |
| `frontend_build/` + `backend/` (siblings) | `fullstack` |
| `scraper.py` or `scrape/` | `scraper` |
| `automation.py` or `bot/` | `automation` |

---

## Step 2: Local Environment Setup

### Python Backend (Priority 1)

```bash
# 1. Detect project root
PROJECT_ROOT="<project>/backend"

# 2. Create venv if not exists
if [ ! -d ".venv" ]; then
    python3 -m venv .venv
    source .venv/bin/activate
    pip install -r requirements.txt
fi

# 3. Activate venv
source .venv/bin/activate

# 4. Install dependencies
pip install -r requirements.txt 2>&1 | tail -10

# 5. Set environment variables (from .env.example if exists)
if [ -f .env.example ]; then
    cp .env.example .env 2>/dev/null
    # Edit .env with safe test values
fi

# 6. Run server in background
uvicorn main:app --host 0.0.0.0 --port 5000 &
sleep 3

# 7. Health check
curl -s http://localhost:5000/health || echo "Server not responding"
```

### Python Backend - Docker Fallback (Priority 2)

```bash
# Only if venv fails
cd <project>
docker compose up -d db redis  # Start dependencies only
docker compose run --rm backend pytest tests/
docker compose down
```

### Python Backend - VPS (Priority 3 - Last Resort)

```bash
# Only if local and docker both fail
mcp-cli call ssh-mpc-server-multisaasdeploy execute-command \
  '{"cmdString":"cd /var/www/<project> && docker compose logs --tail=20"}'
```

### Frontend (Priority 1: npm run dev)

```bash
# 1. Install dependencies
cd <project>/frontend_build
npm install

# 2. Start dev server
npm run dev &
DEV_PID=$!
sleep 5

# 3. Wait for server ready
curl -s http://localhost:3000 > /dev/null && echo "Dev server ready" || echo "Dev server failed"

# 4. Open browser (VISIBLE MODE - --headed flag)
echo "=========================================="
echo "OPENING VISIBLE BROWSER - PLEASE LOG IN"
echo "=========================================="
agent-browser --profile ~/.agent-browser-profile --headed open http://localhost:3000

# 5. WAIT FOR MANUAL LOGIN
echo "Waiting 30 seconds for you to log in..."
echo "After logging in, type 'done' to continue or press Enter to wait more..."
read -t 30 -p "Press Enter or type 'done': " USER_INPUT
if [ "$USER_INPUT" != "done" ]; then
    echo "Waiting 30 more seconds..."
    read -t 30 -p "Press Enter or type 'done': " USER_INPUT
fi
echo "Continuing with verification..."

# 6. Take snapshot after login
agent-browser wait --load networkidle
agent-browser snapshot
agent-browser screenshot frontend_after_login.png

# 7. Kill dev server
kill $DEV_PID 2>/dev/null
```

### Frontend - Production Build Fallback (Priority 2)

```bash
# Only if npm run dev fails
npm run build
lsp_diagnostics --filePath <project>/frontend_build --extension .ts
```

---

## Step 3: Testing Strategy

### SAFE TEST DATA (Use These)

| Operation | Safe Test Data |
|-----------|----------------|
| Email | `test@test.com`, `verify@test.com` |
| Password | `Test123!`, `testpassword123` |
| Name | `Test User`, `Verify Test` |
| Phone | `+33600000000` |
| Card | `4242 4242 4242 4242` (Stripe test) |
| API Key | Use test keys, never real |

### SENSITIVE OPERATIONS - Safe Alternatives

| If You Want To Test | Instead Do |
|---------------------|------------|
| **Login with real account** | Test with fake account, verify response format |
| **Payment processing** | Test with Stripe test card, verify webhook format |
| **Password reset** | Verify endpoint exists, mock email |
| **Delete account** | Verify permission check, don't actually delete |
| **Send email** | Verify email content format, mock send |
| **Real money transaction** | Test with $0.01 or test mode |
| **API key usage** | Verify key validation, use test key |

### Test Data File
Create `tests/fixtures/safe_test_data.json`:
```json
{
  "user": {
    "email": "test@verify.local",
    "password": "TestPass123!",
    "name": "Verify Test"
  },
  "product": {
    "name": "Test Product",
    "price": 9.99
  },
  "payment": {
    "card": "4242424242424242",
    "exp": "12/29",
    "cvc": "123"
  }
}
```

---

## Step 4: Type-Specific Verification

### FRONTEND Verification

```bash
# === PHASE 1: Setup ===
cd <project>/frontend_build
npm install 2>&1 | tail -5

# === PHASE 2: Code Quality ===
npm run lint 2>&1 | grep -E "error|warning" || echo "Lint OK"
lsp_diagnostics --filePath <project>/frontend_build --extension .ts

# === PHASE 3: Build ===
npm run build 2>&1
BUILD_EXIT=$?
if [ $BUILD_EXIT -ne 0 ]; then
    echo "BUILD FAILED"
    exit 1
fi

# === PHASE 4: Local Dev Server ===
npm run dev &
DEV_PID=$!
sleep 8

# Verify server is running
curl -s http://localhost:3000 > /dev/null && echo "Dev server ready on http://localhost:3000"

# === PHASE 5: MANUAL LOGIN (VISIBLE BROWSER --headed) ===
echo ""
echo "=============================================="
echo "🔐 MANUAL LOGIN REQUIRED"
echo "=============================================="
echo "Browser is opening in VISIBLE mode (--headed)."
echo "Please log in with your account."
echo "This ensures we test authenticated features safely."
echo ""
echo "Options:"
echo "  1. Log in with your real account"
echo "  2. Register a test account (use: test@verify.local / TestPass123!)"
echo ""
echo "After logged in, come back here and type 'done' + Enter"
echo "=============================================="

# Open browser in VISIBLE mode (--headed flag removes headless)
agent-browser --profile ~/.agent-browser-profile --headed open http://localhost:3000
agent-browser wait --load networkidle
agent-browser snapshot

# WAIT for user to log in
read -t 60 -p "Type 'done' after logging in (or wait 60s auto-continue): " USER_READY
if [ "$USER_READY" != "done" ]; then
    echo "Auto-continuing in 60 seconds..."
    sleep 60
fi

# === PHASE 6: Post-Login Testing ===
echo "Running post-login tests..."

# Take authenticated snapshot
agent-browser wait --load networkidle
agent-browser snapshot
agent-browser screenshot frontend_authenticated.png

# Test navigation (read-only authenticated pages)
agent-browser find text "Account" click 2>/dev/null || true
agent-browser snapshot

agent-browser find text "Home" click 2>/dev/null || true
agent-browser snapshot

# === PHASE 7: Cleanup ===
kill $DEV_PID 2>/dev/null
agent-browser close

echo "[PASS] Frontend verification complete"
```

### BACKEND Verification

```bash
# === PHASE 1: Environment ===
cd <project>/backend

# Create venv if needed
if [ ! -d ".venv" ]; then
    python3 -m venv .venv
fi
source .venv/bin/activate

pip install -r requirements.txt 2>&1 | tail -5

# === PHASE 2: Code Quality ===
lsp_diagnostics --filePath <project>/backend --extension .py

# === PHASE 3: Start Server ===
# Use .env.test for safe testing
export TESTING=1
export DATABASE_URL="sqlite:///test.db"
uvicorn main:app --host 0.0.0.0 --port 5000 &
SERVER_PID=$!
sleep 4

# === PHASE 4: Tests ===
# Unit tests (safe)
pytest tests/ -v --tb=short -x

# === PHASE 5: Live API Tests (Safe Only) ===
BASE="http://localhost:5000"

# SAFE: Health check
curl -s $BASE/health | python3 -m json.tool

# SAFE: Get public data
curl -s $BASE/api/products | head -c 500

# SAFE: Register fake user
curl -s $BASE/api/user/signup \
  -X POST -H "Content-Type: application/json" \
  -d '{"email":"test_verify_'"$(date +%s)"'@test.com","password":"TestPass123!","name":"Verify Test"}' \
  | head -c 300

# SAFE: Login with test user
curl -s $BASE/api/user/signin \
  -X POST -H "Content-Type: application/json" \
  -d '{"email":"test_verify@test.com","password":"TestPass123!"}' \
  | head -c 300

# SAFE: Verify error handling
curl -s $BASE/api/user/signin \
  -X POST -H "Content-Type: application/json" \
  -d '{"email":"bad","password":"x"}' \
  | head -c 200

# === PHASE 6: Cleanup ===
kill $SERVER_PID 2>/dev/null
deactivate 2>/dev/null

echo "[PASS] Backend verification complete"
```

### SCRAPER Verification

```bash
cd <project>

# === PHASE 1: Syntax Check ===
python3 -m py_compile scraper.py

# === PHASE 2: Dry Run (if supported) ===
python3 scraper.py --dry-run --limit=5 2>&1 | head -50

# === PHASE 3: Output Check ===
ls -la output/ data/ 2>/dev/null
head -20 output/*.json 2>/dev/null | head -50

# === PHASE 4: Limited Real Run ===
python3 scraper.py --limit=1 --delay=2 2>&1 | head -100

# === PHASE 5: Log Check ===
tail -30 logs/scraper.log 2>/dev/null | grep -iE "error|warning|success" || echo "No errors"
```

### AUTOMATION Verification

```bash
cd <project>

# === PHASE 1: Import Check ===
source .venv/bin/activate 2>/dev/null
python3 -c "import sys; sys.path.insert(0, '.'); import bot; print('Import OK')"

# === PHASE 2: Dry Run ===
python3 automation.py --dry-run --max-iterations=1 2>&1 | head -100

# === PHASE 3: Test Mode ===
# If automation supports test mode, use it
python3 automation.py --test-mode --max-iterations=1 2>&1 | head -100

# === PHASE 4: Check Scheduled Jobs ===
crontab -l 2>/dev/null | grep -E "automation|bot" || echo "No cron jobs"

# === PHASE 5: Mock Run ===
# Create mock data for testing
echo '{"test": true}' > tests/fixtures/mock_data.json
python3 automation.py --data=tests/fixtures/mock_data.json 2>&1 | head -50
```

### FULLSTACK Verification

```bash
PROJECT="<project>"
cd $PROJECT

# === PHASE 1: Backend First ===
cd backend
[ -d .venv ] || python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
export TESTING=1
uvicorn main:app --host 0.0.0.0 --port 5000 &
BACKEND_PID=$!
sleep 4

# Backend health
curl -s http://localhost:5000/health && echo "Backend OK"

# === PHASE 2: Frontend ===
cd ../frontend_build
npm install
npm run dev &
FRONTEND_PID=$!
sleep 8

# Frontend health
curl -s http://localhost:3000 > /dev/null && echo "Frontend OK on http://localhost:3000"

# === PHASE 3: MANUAL LOGIN (VISIBLE BROWSER --headed) ===
echo ""
echo "=============================================="
echo "🔐 MANUAL LOGIN REQUIRED"
echo "=============================================="
echo "Frontend: http://localhost:3000"
echo "Backend:  http://localhost:5000"
echo ""
echo "Browser opening in VISIBLE mode (--headed flag)."
echo "Please log in to test authenticated features."
echo "Test account: test@verify.local / TestPass123!"
echo ""
read -t 90 -p "Type 'done' after logging in (max wait 90s): " USER_READY
if [ "$USER_READY" != "done" ]; then
    echo "Auto-continuing..."
    sleep 90
fi

# === PHASE 4: UI Tests (POST-LOGIN) ===
# VISIBLE mode with --headed flag
agent-browser --profile ~/.agent-browser-profile --headed open http://localhost:3000
agent-browser wait --load networkidle
agent-browser snapshot
agent-browser screenshot fullstack_authenticated.png

# Test authenticated navigation
agent-browser find text "Account" click 2>/dev/null || true
agent-browser snapshot

agent-browser find text "Dashboard" click 2>/dev/null || true
agent-browser snapshot

# === PHASE 5: API Integration Tests ===
# Test that frontend can reach backend API
curl -s http://localhost:5000/api/products | head -c 200

# Test authenticated endpoint (should work with session)
curl -s -b cookies.txt http://localhost:5000/api/user/me | head -c 200 || \
echo "Note: Auth cookies may need manual handling"

# === PHASE 6: VPS Docker Check (Final) ===
mcp-cli call ssh-mpc-server-multisaasdeploy execute-command \
  '{"cmdString":"docker ps --format \"table {{.Names}}\\t{{.Status}}\" | grep '"$PROJECT"'"}'

# === PHASE 7: Cleanup ===
kill $BACKEND_PID $FRONTEND_PID 2>/dev/null
deactivate 2>/dev/null
agent-browser close

echo "[PASS] Fullstack verification complete"
```

---

## Step 5: Verification Report

```
╔══════════════════════════════════════════════════════════════════╗
║                     VERIFY WORK REPORT                           ║
║                       $(date '+%Y-%m-%d %H:%M:%S')                    ║
╠══════════════════════════════════════════════════════════════════╣
║ Type: <frontend|backend|scraper|automation|fullstack>          ║
║ Project: <name>                                                 ║
║ Environment: LOCAL (venv/npm) | DOCKER | VPS                    ║
╠══════════════════════════════════════════════════════════════════╣
║ [1/8] Dependencies installation ..... <PASS/FAIL/SKIP>         ║
║ [2/8] Code diagnostics (LSP) ........ <PASS/FAIL/SKIP>          ║
║ [3/8] Local server startup .......... <PASS/FAIL/SKIP>          ║
║ [4/8] Build/Compile .................. <PASS/FAIL/SKIP>          ║
║ [5/8] Unit tests ..................... <PASS/FAIL/SKIP>           ║
║ [6/8] Safe API tests ................ <PASS/FAIL/SKIP>           ║
║ [7/8] UI/Integration tests .......... <PASS/FAIL/SKIP>          ║
║ [8/8] VPS/Docker status .............. <PASS/FAIL/SKIP>           ║
╠══════════════════════════════════════════════════════════════════╣
║ Environment Used: <local venv|docker|vps>                        ║
║ Sensitive Ops Tested: <mocked|safe|skipped>                      ║
╠══════════════════════════════════════════════════════════════════╣
║ OVERALL STATUS: <PASS/FAIL/PARTIAL>                              ║
╚══════════════════════════════════════════════════════════════════╝
```

---

## Exit Codes
- **0** = All verifications passed
- **1** = One or more failures
- **2** = Unknown work type / cannot detect

---

## Examples

### Frontend with local dev server
```
/verify_work --type frontend --path /path/to/frontend
```

### Backend with venv (safe tests only)
```
/verify_work --type backend --path /path/to/backend --safe-only
```

### Fullstack (local first)
```
/verify_work --type fullstack --project ogboujee
```

### Skip live tests (offline verification only)
```
/verify_work --type fullstack --skip-live
```

### Quick local check
```bash
# Frontend
cd /path/to/frontend && npm install && npm run dev &
sleep 5 && agent-browser open http://localhost:3000

# Backend
cd /path/to/backend && python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
uvicorn main:app --port 5000 &
sleep 3 && curl http://localhost:5000/health
```

---

## Quick Reference

| Situation | Action |
|-----------|--------|
| Backend not running | Start venv + uvicorn locally first |
| Frontend not running | Start npm run dev locally first |
| **Frontend test** | **agent-browser --headed → Browser visible → Log in → Type "done"** |
| Visible browser | Use `--headed` flag: `agent-browser --headed open <url>` |
| Need to test login | Log in manually (browser is visible for you) |
| Need to test payment | Use Stripe test card `4242 4242 4242 4242` |
| Need to test delete | Verify permission only, mock the delete |
| Docker available but slow | Use local venv/npm instead |
| VPS only option | Use mcp-cli SSH, minimal commands |
| Browser stuck | Type `done` + Enter to skip waiting |

---

## Safety Rules

1. **NEVER** use real credentials for testing (backend API tests only)
2. **ALWAYS** use test data (`test@verify.local`, `TestPass123!`) for API tests
3. **FOR FRONTEND**: Log in manually with YOUR account (browser is visible for you)
4. **NEVER** actually delete real data
5. **MOCK** sensitive operations (payments, password reset, etc.)
6. **USE** `--dry-run`, `--test-mode`, `--limit` flags when available
7. **CHECK** for `.env.test` or `settings.test` configs
8. **VERIFY** response format, not actual side effects
