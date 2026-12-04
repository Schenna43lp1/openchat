---
description: Vollständiges Sicherheits-Audit des ganzen Repos (nicht nur Diff)
---
Setze den `security-reviewer` auf das **gesamte** Repo an, nicht nur auf den Diff, und arbeite die Pakete nacheinander ab: internal/auth, internal/web, internal/chat, internal/store, main.go und config.go, Templates und app.js, Dockerfile und .github/workflows.
Zusätzlich `go run golang.org/x/vuln/cmd/govulncheck@v1.10.0 ./...` ausführen.
Ergebnis: Liste nach Schweregrad mit Angriffsszenario und Fix-Vorschlag. **Nicht** in Dateien im Repo schreiben. Wenn ich es speichern will, nur nach `release-drafts/AUDIT_<Datum>.md`.
