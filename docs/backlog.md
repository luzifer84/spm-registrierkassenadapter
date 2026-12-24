# Backlog

Mit 01 und 04 ist die Tabletansicht unabhängig vom SQL Server entwickelbar. Parallel 02 und 05 klären. 03 verbindet die Datenquelle, 06 ergänzt die QR-Ausgabe. 07 ist optional. Status und Diskussion stehen in den verlinkten Issues.

## [SPM-01 · Demo und Projektstart](https://github.com/luzifer84/spm-registrierkassenadapter/issues/1)

Als Entwickler möchte ich die Webapp ohne SQL Server starten, damit ich die Tabletansicht lokal testen kann.

- Python, FastAPI und pytest installieren und Startbefehle in README dokumentieren.
- Expliziter Demo-Modus mit synthetischen Rechnungen relativ zu einer injizierbaren Uhr. Demo sichtbar markieren.
- Fehlende produktive Konfiguration führt zu verständlichem Fehler, nie zu stiller Demo. Keine externen Zugriffe im Test.

## [SPM-02 · SQL-Server-Felder zuordnen](https://github.com/luzifer84/spm-registrierkassenadapter/issues/2)

Als Betreiber möchte ich die Rechnungsfelder anhand des lokalen Schemas zuordnen, damit jede Rechnung genau einmal erscheint.

- Export nach docs/sql-server.md lokal auswerten. Nur anonymisiertes Mapping dokumentieren.
- Schlüssel, Rechnungsnummer als Text, Rechnungsdatum, Anzeigename, Brutto, Währung und Join-Kardinalität prüfen.
- Storno, Gutschrift, Teilzahlung und mehrere Positionen fachlich klären. Keine Zahlungsart voraussetzen. Bei fehlendem Schema offene Punkte melden.

## [SPM-03 · Rechnungen lesend abrufen](https://github.com/luzifer84/spm-registrierkassenadapter/issues/3)

Als Mitarbeiter möchte ich die Rechnungen der letzten 14 Kalendertage sehen, damit ich aktuelle Vorgänge schnell finde.

- Nach 01 und 02 dieselbe Schnittstelle für Demo und pyodbc verwenden. Nur parametrisierte SELECT-Abfragen mit Timeout und begrenzten Leserechten.
- Heute und 13 Vortage in Europe/Berlin, morgen exklusiv. Grenzen auf DB-Zeitbasis umrechnen. Datum absteigend, stabiler Zweitschlüssel.
- Tests für Tagesgrenzen, Sommerzeit, doppelte Positionen, Dezimalbeträge und DB-Ausfall. Keine Filterung nach Zahlart.

## [SPM-04 · Tablet-Liste und Suche](https://github.com/luzifer84/spm-registrierkassenadapter/issues/4)

Als Mitarbeiter möchte ich nach Name oder Rechnungsnummer filtern und die richtige Rechnung antippen.

- Ab 01 mit Demo umsetzbar. Datum, Nummer, Name und Bruttobetrag mit Währung anzeigen.
- Teiltreffer in Name oder Nummer, Großschreibung ignorieren, führende Nullen erhalten. Leere Suche setzt zurück.
- Auf Tablet hoch und quer testen. Keine Treffer, Ladefehler und leere Liste unterscheiden. Zurück erhält Filter und Scrollposition.

## [SPM-05 · QR-Format am Zielgerät prüfen](https://github.com/luzifer84/spm-registrierkassenadapter/issues/5)

Als Betreiber möchte ich wissen, welche QR-Inhalte das konkrete Gerät übernimmt, damit ein Scan den richtigen Betrag liefert.

- Modell, Softwarestand, Scanner und Herstellerformat dokumentieren. Keine frei erfundene SumUp-Syntax.
- Mit synthetischen Nummern und Centbeträgen prüfen, ob Nummer und Betrag korrekt ankommen. Keine echte Zahlung starten.
- Ergebnis mit Quelle oder Testprotokoll festhalten. Bei fehlender Unterstützung QR-Ausgabe für dieses Ziel deaktiviert lassen.

## [SPM-06 · Detailansicht und QR-Code](https://github.com/luzifer84/spm-registrierkassenadapter/issues/6)

Als Mitarbeiter möchte ich zur gewählten Rechnung einen gut lesbaren QR-Code anzeigen.

- Nach 04 Detail mit Nummer, Name und Betrag. Öffnen löst keine Zahlung aus.
- Nach 05 bestätigtes Format lokal erzeugen. Nur erforderliche Felder kodieren. Fehlt das Format, klaren Hinweis anzeigen.
- Rücklesen im Test mit Sollwertvergleich, Sonderzeichen und Centbeträgen. Auf Tablet mit realem Scanner prüfen.

## [SPM-07 · Optional · SumUp im Sandbox-Modus](https://github.com/luzifer84/spm-registrierkassenadapter/issues/7)

Als Mitarbeiter möchte ich erst bei Wahl der Kartenzahlung den Betrag ans Terminal senden.

- Unabhängig von QR nach 03 und 04. Standardmäßig aus, explizite Bestätigung, nur Sandbox und Virtual Solo. Schlüssel ausschließlich im Backend.
- Betrag serverseitig erneut prüfen, in Cent senden, Referenz je Versuch zuordnen. Doppelklick sperren.
- Annahme ist kein Zahlungserfolg. Endergebnis zuordnen, Ablehnung, Abbruch und unklaren Status testen. Kein automatischer Neuversuch. Vor Livebetrieb Wiederanlauf klären.
