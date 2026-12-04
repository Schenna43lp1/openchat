# Open chat

Selbst gehosteter Echtzeit-Chat: ein Go-Binary, eine SQLite-Datei, kein externer Dienst.
Öffentliches Repo: github.com/Schenna43lp1/openchat. Nutzerdoku steht in README.md, Architekturentscheidungen in docs/adr/.

## Stack
- Go (Version: go.mod), `gorilla/websocket`, `modernc.org/sqlite` (ohne cgo), `golang.org/x/crypto` (bcrypt)
- Frontend: Go-Templates + Vanilla JS (`internal/web/static/app.js`) + CSS, keine externen Ressourcen, kein Build-Schritt
- Docker: distroless, läuft als UID 65532, Daten in `/app/data`
- Entwicklung unter Windows (PowerShell / Git Bash)

## Struktur
```
main.go, config.go   Konfiguration (OPENCHAT_*), Start, Shutdown
internal/web         HTTP, WebSocket-Upgrade, Schutz (Origin, Ratelimit, Loginguard), Templates, Assets
internal/chat        Hub und Verbindungen
internal/auth        Accounts, Rollen, Sessions
internal/store       SQLite, Migrationen, Import aus v1.0.x
```
Abhängigkeiten nur in diese Richtung: `web` → `chat`, `auth` → `store`. Nie umgekehrt.

## Befehle
- Starten: `$env:OPENCHAT_ADMIN_USERNAME="admin"; $env:OPENCHAT_ADMIN_PASSWORD="testtest1"; go run .`
- Schnelltest: `go test ./...`
- Vollständig wie CI (vor jedem Commit):
  ```
  gofmt -l .            # muss leer sein
  go vet ./...
  go test -race -cover -coverpkg=./... ./...
  go run honnef.co/go/tools/cmd/staticcheck@v0.8.2 ./...
  go run golang.org/x/vuln/cmd/govulncheck@v1.10.0 ./...
  ```
- Container: `docker build --tag openchat:smoke .` und `bash scripts/container-smoke.sh openchat:smoke`
- Nach Änderungen an Abhängigkeiten: `go mod tidy`, go.mod/go.sum mitcommitten.

## Architekturregeln
- **Hub:** besitzt alle Verbindungen in einer Goroutine und wartet nie auf einen Schreibzugriff. Der Sender speichert, danach verteilt der Hub. Keine Locks oder blockierenden Aufrufe im Hub-Loop.
- **Schema:** Änderungen nur als neue nummerierte Datei in `internal/store/migrations`. Veröffentlichte Migrationen nie ändern.
- **Identität** ist die Nutzer-ID, nicht der Name. Namen in `messages` sind nur Anzeige.
- **Sessions** nur als SHA-256 des Tokens speichern.
- **Konfiguration:** neue Variablen heißen `OPENCHAT_*`, werden in `config.go` validiert (ungültig = Startabbruch) und in der README-Tabelle dokumentiert.
- Neue Architekturentscheidungen als ADR in `docs/adr/` (Format wie 0001).

## Sicherheit (hat Vorrang)
- Jede Änderung an Auth, Sessions, Rollen, WebSocket, DMs oder Limits braucht Tests, auch für den Missbrauchsfall (anderer Nutzer, gesperrter Nutzer, abgelaufene Session, fremde Origin).
- DMs sieht nur Sender und Empfänger, auch in History, Reconnect und Admin-Ansicht.
- Sperre/Logout müssen Sessions **und** offene WebSockets beenden.
- Keine neuen Abhängigkeiten ohne Rückfrage.
- `release-drafts/` ist vertraulich (ungepatchte Lücken, Advisories). Nie committen, pushen, in Issues, PRs oder Commit-Messages zitieren.
- Sicherheitslücken nie öffentlich beschreiben, siehe SECURITY.md.

## Git
- Branch von `dev`, PRs nach `dev`. `main` = Release, Tags `vX.Y.Z` veröffentlichen Images.
- Conventional Commits: `type(scope): summary`, Scopes z. B. `auth`, `chat`, `store`, `web`, `websocket`, `ci`, `docs`.
- Kleine, fokussierte Commits. Verhalten geändert → README im selben Commit anpassen.
- Nicht pushen, taggen oder mergen ohne ausdrückliche Anweisung.

## Definition of Done
Eine Änderung ist fertig, wenn:
1. alle `/check`-Schritte grün sind (inklusive `-race`),
2. Tests den neuen Fall **und** den Missbrauchsfall abdecken,
3. `/review` keine kritischen oder hohen Befunde mehr meldet,
4. README und ADR zum neuen Verhalten passen,
5. eine Commit-Message im Format `type(scope): summary` vorgeschlagen ist.

## Subagents (.claude/agents)
Delegiere, statt alles selbst zu machen. Unabhängige Reviews parallel starten.

| Agent | Wann |
|---|---|
| `architect` | vor Features über mehrere Pakete, neuen Abhängigkeiten, Änderungen am Speicher- oder Sicherheitsmodell |
| `db-migration` | neue Tabelle, Spalte oder Index |
| `test-writer` | nach jeder Code-Änderung, bei fehlenden Tests |
| `debugger` | rote oder flaky Tests, Race-Meldungen, Stacktraces |
| `go-reviewer` | nach jeder Go-Änderung |
| `security-reviewer` | Änderungen an auth, web, chat, config, Sessions, Rollen, DMs, Limits |
| `ui-reviewer` | Änderungen an Templates, app.js, CSS |
| `docs-writer` | geändertes Verhalten, Config, Endpunkte, Limits, Protokoll |
| `release-manager` | nur auf Anfrage vor einem Release |

Commands: `/feature`, `/check`, `/review`, `/pr`, `/release`, `/audit`.
Hooks blockieren das Ändern bestehender Migrationen, `.env`, `data/`, `git add .`, push, tag und reset. Ein Block ist Absicht: nicht umgehen, sondern nachfragen.

## Code-Stil
- Code und Kommentare englisch, Doku (README, ADR) deutsch.
- Kommentare erklären das Warum, nicht das Was.
- Tests neben dem Code (`*_test.go`), table-driven wo sinnvoll, `-race` muss grün sein.

## Stolperfallen
- Session-Cookie ist `Secure`: lokal nur über `localhost` testen, sonst `OPENCHAT_COOKIE_SECURE=false`.
- `-race` braucht unter Windows einen C-Compiler (gcc im PATH).
- Git Bash schreibt Container-Pfade um, deshalb `MSYS_NO_PATHCONV=1` (siehe container-smoke.sh).
- `.claude/worktrees/` sind Arbeitskopien paralleler Agents, dort nichts anfassen.
