---
description: Aktuelle Änderungen von allen passenden Reviewern parallel prüfen lassen
argument-hint: [Basis, Standard dev]
---
Basis: $ARGUMENTS (leer = `dev`)

1. `git diff --stat <Basis>...HEAD` und `git diff --stat` (uncommittet) ansehen und die betroffenen Bereiche bestimmen.
2. **Parallel** starten:
   - immer `go-reviewer`
   - `security-reviewer`, wenn internal/auth, internal/web, internal/chat, config.go oder main.go betroffen sind
   - `ui-reviewer`, wenn internal/web/templates oder internal/web/static betroffen sind
   - `db-migration` nur als Prüfer (nichts schreiben), wenn internal/store/migrations betroffen ist
3. Ergebnisse zu **einer** Liste zusammenführen, Duplikate entfernen, sortiert nach Kritisch, Hoch, Mittel, Hinweis, jeweils mit Datei:Zeile und Quelle (welcher Reviewer).
4. Nichts ändern. Frag mich, welche Punkte behoben werden sollen.
