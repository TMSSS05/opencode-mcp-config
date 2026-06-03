#!/usr/bin/env bash
set -euo pipefail
IFS=$'\n\t'

CHROME_USER_DATA="$HOME/.config/chrome-thomas"
CHROME_EXTENSION="$HOME/.config/browser-tools-extension/chrome-extension"
DISPLAY="${DISPLAY:-:1}"

log() { echo "[$(date '+%H:%M:%S')] $*" >&2; }

if pgrep -u "$USER" -f "browser-tools-server" >/dev/null 2>&1; then
    log "server deja actif"
else
    log "Lancement server..."
    nohup browser-tools-server > /tmp/browser-tools-server.log 2>&1 &
    for i in $(seq 1 8); do
        ss -ltn 2>/dev/null | grep -q ":3025 " && { log "server OK"; break; }
        sleep 1
    done
fi

export DISPLAY="${DISPLAY:-:1}"

cdp_ok() {
    curl -s --max-time 2 "http://127.0.0.1:9222/json/version" >/dev/null 2>&1
}

chrome_sans_cdp() {
    pgrep -u "$USER" -x chrome >/dev/null 2>&1 && ! cdp_ok
}

if cdp_ok; then
    log "Chrome CDP deja actif"
else
    # ❌ COMMENTÉ — ne plus killer le Chrome de l'utilisateur
    #if chrome_sans_cdp; then
    #    log "Chrome trouve SANS CDP — arret et relance avec --remote-debugging-port=9222"
    #    killall -q chrome 2>/dev/null || true
    #    for i in $(seq 1 10); do
    #        pgrep -u "$USER" -x chrome >/dev/null 2>&1 || { log "Chrome arrete"; break; }
    #        sleep 1
    #    done
    #    pgrep -u "$USER" -x chrome >/dev/null 2>&1 && {
    #        log "Force kill..."
    #        killall -9 chrome 2>/dev/null || true
    #        sleep 2
    #    }
    #fi

    log "Lancement Chrome avec CDP..."
    /opt/google/chrome/chrome \
        --remote-debugging-port=9222 \
        --load-extension="$CHROME_EXTENSION" \
        --user-data-dir="$CHROME_USER_DATA" \
        --new-window \
        about:blank > /dev/null 2>&1 &
    for i in $(seq 1 12); do
        cdp_ok && { log "Chrome CDP OK"; break; }
        sleep 1
    done
fi

if curl -s --max-time 2 "http://127.0.0.1:9222/json" | grep -q "example.com" 2>/dev/null; then
    log "page deja chargee"
else
    curl -s --max-time 3 -X PUT "http://127.0.0.1:9222/json/new?https://example.com" >/dev/null 2>&1 || true
fi

exec browser-tools-mcp "$@"
