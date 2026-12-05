# Hinweise für Claude

## Graphify (Code-Graph)
- Sitzungsstart: `bash .claude/graphify-init.sh` (lokal, keine API-Kosten; läuft sonst per Hook). Fehlt `graphify`, normal mit Grep/Glob arbeiten.
- Suche: erst zählen, dann wählen. `git grep -l "<Stichwort>" | wc -l` (ca. 40 Token). Bis 30 Trefferdateien: Grep (`grep -n` in der wahrscheinlichen Datei, dann Fenster per `Read` mit `offset`/`limit`). Über 30, keine Treffer, unbekannter Name oder Beziehungsfrage: `graphify query "<Bezeichner aus dem Code>" --budget 800`, dann nur das Fenster lesen; Beziehungen: `graphify path "A" "B"`, `graphify explain "<pfad>::<Symbol>"`. Bringt eine Methode nichts, einmal die andere nehmen. Die Schwelle stammt aus Messungen (Skill `token-effizienz-graphify`) und wird nachgezogen.
- Der Graph liefert Fundstellen, keine Vollständigkeit: vor Umbauten, Umbenennungen und Löschungen alle Verwendungen zusätzlich per `grep -rw` prüfen.
- `graphify-out/` ist erzeugt und in `.gitignore`: nie committen, `GRAPH_REPORT.md` nicht komplett lesen.
