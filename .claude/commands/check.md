---
description: Alle CI-Prüfungen lokal ausführen und Fehler zusammenfassen
---
Führe nacheinander aus und brich nicht beim ersten Fehler ab:

1. `gofmt -l .` (Ausgabe muss leer sein)
2. `go vet ./...`
3. `go test -race -cover -coverpkg=./... ./...`
4. `go run honnef.co/go/tools/cmd/staticcheck@v0.8.2 ./...`
5. `go run golang.org/x/vuln/cmd/govulncheck@v1.10.0 ./...`

Fasse am Ende als Tabelle zusammen (Schritt / OK oder Fehler / Kurzbeschreibung).
Bei Fehlern: Ursache nennen und Fix vorschlagen, aber nichts ändern, bis ich zustimme.
$ARGUMENTS
