---
description: PR-Beschreibung nach .github/pull_request_template.md erstellen
---
1. `git log --oneline dev..HEAD` und `git diff --stat dev...HEAD` lesen.
2. Prüfen, ob `/check` für den aktuellen Stand gelaufen ist. Wenn nicht, zuerst ausführen.
3. PR-Titel im Conventional-Commits-Format und Beschreibung nach `.github/pull_request_template.md` (Summary, Type of change, What was tested) ausgeben, auf Englisch, als Markdown-Block zum Kopieren.
4. Sicherheitsrelevante Fixes nur allgemein beschreiben. Nichts aus `release-drafts/` übernehmen.
5. Nicht pushen und keinen PR anlegen.
