# SQL-Server-Struktur mit SSMS exportieren

Ziel ist die Zuordnung von Rechnungsnummer, Datum, Kundenname, Bruttobetrag und Währung. Es werden keine Rechnungszeilen benötigt.

## Wenn die Tabellen noch unbekannt sind

1. SQL Server Management Studio (SSMS) öffnen und mit der Instanz verbinden. Im Objekt-Explorer die Rechnungsdatenbank markieren und **Neue Abfrage** wählen.
2. [metadata.sql](../sql/metadata.sql) hineinkopieren. Oben die ausgewählte Datenbank kontrollieren und mit F5 ausführen. Die Abfrage liest nur den Systemkatalog.
3. Im Ergebnisraster rechtsklicken und **Ergebnisse speichern unter** wählen. Als CSV außerhalb des Repos oder unter `local/spalten.csv` sichern. Für Überschriften ggf. unter Extras → Optionen → Abfrageergebnisse → SQL Server → Ergebnisse im Raster die Spaltenüberschriften beim Kopieren/Speichern einschalten und ein neues Abfragefenster öffnen.
4. Nach Begriffen wie Rechnung, Beleg, Invoice, Debitor, Kunde oder Brutto suchen. Interessant sind der Rechnungskopf und der Verweis auf den Kunden. Fehlende Objekte können an eingeschränkter Metadatensicht liegen.

## Wenn die Tabellen bekannt sind

1. Rechtsklick auf die **Datenbank** → **Tasks** → **Skripts generieren** (Generate Scripts).
2. Bestimmte Datenbankobjekte auswählen. Nur relevante Tabellen und gegebenenfalls die Rechnungsansicht markieren.
3. Bei den Skripterstellungsoptionen **Erweitert** öffnen. **Types of data to script** auf **Schema only** (Nur Schema) setzen. Primär- und Fremdschlüssel einschließen.
4. Als einzelne Datei `local/schema.sql` speichern und den Assistenten abschließen. Die Datei nur als Text öffnen. Sie enthält DDL und muss nicht ausgeführt werden.
5. Vor Weitergabe auf INSERT-Anweisungen mit Nutzdaten, interne Namen, Kommentare, Literale und View-Definitionen prüfen. Für die Zuordnung reichen meist ausgewählte Spalten und Schlüssel. Dieses Repo ist öffentlich. Keine Originalexporte in Git, Issues oder PRs hochladen.

[Microsoft-Anleitung zu SSMS](https://learn.microsoft.com/de-de/ssms/tutorials/scripting-ssms)
