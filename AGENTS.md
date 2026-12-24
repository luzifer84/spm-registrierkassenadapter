# Arbeitsanweisungen

1. README und docs/backlog.md lesen. Pro Auftrag eine Story samt Akzeptanzkriterien bearbeiten. Ohne Vorgabe mit SPM-01 beginnen.
2. Eigenständige Python-Webapp mit FastAPI, pyodbc und schlankem HTML/CSS/JS. UI und Doku deutsch, Code englisch. Keine Abhängigkeit vom Intranet und keine zusätzliche Datenbank im MVP.
3. Datenzugriff, Darstellung und QR-Kodierung trennen. Keine Tabellennamen erfinden. Bis zum Mapping den Demo-Adapter verwenden. Nur parametrisierte SELECTs, Beträge mit Decimal oder ganzzahligen Cent, Rechnungsnummern als Text.
4. Keine Zahlungsart bei Rechnungserstellung voraussetzen. Keine automatischen Zahlungsaufträge. SumUp nur explizit in der Sandbox testen.
5. Keine echten Kundendaten, internen Schemas oder Schlüssel in Logs, Fixtures oder Git. Vor Commit den Diff prüfen.
6. Ab SPM-01 mit python -m pytest testen. Tests müssen offline ohne Datenbank funktionieren. Für UI-Änderungen zusätzlich Tabletansicht prüfen. Start- und Testanleitung aktuell halten.
7. Bei Übergabe Story, Änderungen, Testergebnisse und offene Punkte nennen. Hardwaretests und unbestätigte Annahmen ausdrücklich kennzeichnen.
