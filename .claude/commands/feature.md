---
description: Feature oder Fix strukturiert umsetzen (Plan, Umsetzung, Tests, Review, Doku)
argument-hint: <Beschreibung>
---
Aufgabe: $ARGUMENTS

1. **Verstehen:** relevanten Code lesen, betroffene Pakete und bestehende Tests nennen.
2. **Plan:** Betrifft es mehrere Pakete, eine neue Abhängigkeit oder das Speicher- oder Sicherheitsmodell, den `architect` einsetzen. Sonst selbst einen kurzen Plan schreiben: Dateien, Migration ja/nein, neue Config ja/nein, Tests, README-Änderung. Warte auf meine Freigabe.
3. **Umsetzen:** in kleinen Schritten. Braucht es eine Schemaänderung, den `db-migration`-Agent einsetzen.
4. **Tests:** `test-writer` einsetzen, Missbrauchsfälle inklusive.
5. **Prüfen:** `/check`-Schritte ausführen. Bei roten Tests oder Race-Meldungen den `debugger` einsetzen.
6. **Review:** `/review` ausführen. Kritische und hohe Befunde beheben, den Rest mir vorlegen.
7. **Doku:** `docs-writer` einsetzen, wenn sich Verhalten, Config, Limits oder Endpunkte ändern.
8. **Abschluss:** Commit-Message im Conventional-Commits-Format vorschlagen, nicht committen.
