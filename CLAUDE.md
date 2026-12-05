# Hinweise für Claude

## Graphify (Code-Graph)
- Sitzungsstart: `bash .claude/graphify-init.sh` (lokal, keine API-Kosten; läuft sonst per Hook). Fehlt `graphify`, normal mit Grep/Glob arbeiten.
- Das Repo ist klein: gezieltes Grep ist hier meist billiger als der Graph (eine Graph-Antwort kostet ca. 800 Token). Graph nur, wenn der Name unbekannt ist oder es um Beziehungen geht: `graphify query "<Bezeichner aus dem Code>" --budget 800`, `graphify path "A" "B"`, `graphify explain "<pfad>::<Symbol>"`.
- Der Graph liefert Fundstellen, keine Vollständigkeit: vor Umbauten, Umbenennungen und Löschungen alle Verwendungen zusätzlich per `grep -rw` prüfen.
- `graphify-out/` ist erzeugt und in `.gitignore`: nie committen, `GRAPH_REPORT.md` nicht komplett lesen.
