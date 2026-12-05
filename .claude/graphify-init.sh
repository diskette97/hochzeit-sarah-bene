#!/usr/bin/env bash
# Graphify-Code-Graph für dieses Repo bauen oder aktualisieren.
# Lokal per Tree-sitter: keine API-Kosten, keine Tokens. Bei jedem Problem still beenden,
# damit eine Sitzung nie an diesem Skript hängt. Idempotent; läuft auch als SessionStart-Hook.
cd "$(git rev-parse --show-toplevel 2>/dev/null || pwd)" || exit 0
export PATH="$HOME/.local/bin:$PATH"

if ! command -v graphify >/dev/null 2>&1; then
  {
    { command -v uv >/dev/null 2>&1 && uv tool install -q graphifyy; } ||
    { command -v pipx >/dev/null 2>&1 && pipx install -q graphifyy; } ||
    python3 -m pip install -q --user --break-system-packages graphifyy ||
    python3 -m pip install -q --user graphifyy ||
    python -m pip install -q --user graphifyy
  } >/dev/null 2>&1
fi

if ! command -v graphify >/dev/null 2>&1; then
  echo "graphify: nicht installiert, normal mit Grep/Glob/Read arbeiten."
  exit 0
fi

graphify extract . --code-only >/dev/null 2>&1 &&
  graphify cluster-only . --no-label --no-viz >/dev/null 2>&1

if [ -f graphify-out/graph.json ]; then
  echo 'graphify: Code-Graph bereit. Suche per: graphify query "<englische Bezeichner>" --budget 800'
else
  echo "graphify: Build fehlgeschlagen, normal mit Grep/Glob/Read arbeiten."
fi
exit 0
