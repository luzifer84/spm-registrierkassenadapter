# SPM Registrierkassenadapter

Eigenständige Tablet-Webapp für die Rechnungsauswahl. Geplant sind 14 Kalendertage aus Microsoft SQL Server, Suche nach Name oder Rechnungsnummer und eine Detailansicht mit QR-Code für ein geprüftes Zielformat.

Die Zahlungsart bleibt bis zum Kassieren offen. Die Auswahl löst keine Zahlung aus. Keine eigene Kassenführung oder Änderungen am Rechnungssystem.

## Einstieg

Das Repository enthält das Projektgerüst und die Planung. Die Anwendung ist noch nicht implementiert.

- [Schema ohne Rechnungsdaten exportieren](docs/sql-server.md)
- [Stories und Reihenfolge](docs/backlog.md)
- [Arbeitsanweisungen](AGENTS.md)

## Aufbau

- `src/spm_adapter/` für FastAPI, Datenzugriff und Ausgabe
- `tests/` für Tests mit synthetischen Daten
- `sql/` für die Metadatenabfrage
- `local/` für private lokale Dateien (ignoriert)

Die [SumUp Cloud API](https://developer.sumup.com/terminal-payments/cloud-api/) ist eine optionale Erweiterung für ein kompatibles Solo. [Virtual Solo](https://virtual-solo.sumup.com/) prüft den API-Ablauf, nicht das Scanformat.
