# Friendica E-Mail Denylist Skript

Ein Bash-Skript, um eine aktualisierte **Denylist für E-Mail-Domänen** in Friendica zu verwalten. Das Skript kombiniert öffentliche Blocklisten mit einer benutzerdefinierten Denylist und trägt diese in die Friendica-Konfiguration ein.

---

## Beschreibung

Dieses Skript:

- Lädt und aktualisiert zwei öffentliche Blocklisten für Einweg-E-Mail-Domänen:
  - [disposable-email-domains/disposable-email-domains](https://github.com/disposable-email-domains/disposable-email-domains)
  - [disposable/disposable](https://github.com/disposable/disposable)
- Kombiniert diese mit einer benutzerdefinierten Denylist (`owndenylist.conf`).
- Bereitet die Liste auf (Entfernen von Kommentaren, Leerzeichen, Duplikaten, Umwandeln in Kleinbuchstaben).
- Trägt die finale Blockliste in die **Friendica-Konfiguration** (`disallowed_email`) ein.

---

## Voraussetzungen

- **Friendica-Installation** (Pfad in `FRIENDICA_HOME` anpassen).
- **Git** (zum Klonen der Blocklisten-Repositories).
- **Bash** (für die Skriptausführung).
- Schreibrechte für:
  - Das Friendica-Verzeichnis (z. B. `/var/www/html/friendica`).
  - Den Skript-Ordner (z. B. `/home/scripts`).

---

## Installation &amp; Konfiguration

1. **Skript speichern** (z. B. als `blocklist_import.sh`).
2. **Pfade anpassen**:
  ```bash
   FRIENDICA_HOME=/var/www/html/friendica  # Pfad zu deiner Friendica-Installation
   SCRIPT_HOME=/home/scripts               # Ablageort des Skripts
  ```
3. **Ausführbar machen**:
  ```bash
   chmod +x blocklist_import.sh
  ```
4. **Benutzerdefinierte Denylist erstellen** (optional):
  - Erstelle eine Datei `owndenylist.conf` im `SCRIPT_HOME`-Verzeichnis.
  - Trage dort Domänen ein, die blockiert werden sollen (eine pro Zeile).
  - Kommentare (mit `#`) und Leerzeilen werden ignoriert.

---

## Ausführung

```bash
./update_denylist.sh
```

**Ausgabe:**

- Aktualisiert die Blocklisten-Repositories.
- Erstellt eine kombinierte, bereinigte Denylist.
- Trägt die Liste in Friendica ein (`bin/console config system disallowed_email`).
- Löscht temporäre Dateien.

---

## Dateien & Verzeichnisse


| Datei/Verzeichnis           | Beschreibung                                      |
| --------------------------- | ------------------------------------------------- |
| `owndenylist.conf`          | Benutzerdefinierte Denylist (manuell editierbar). |
| `disposable-email-domains/` | Repository mit Blocklisten für Einweg-E-Mails.    |
| `disposable/`               | Weitere Blocklisten für temporäre E-Mail-Domänen. |
| `final_denylist.tmp`        | Temporäre Datei (wird nach Ausführung gelöscht).  |


---

## Automatisierung (optional)

Füge das Skript zu einem **Cron-Job** hinzu, um die Denylist regelmäßig zu aktualisieren:

```bash
# Beispiel: Tägliche Ausführung um 3 Uhr morgens
0 3 * * * /pfad/zum/blocklist_import.sh
```

---

## Beiträge & Feedback

- **Originalautor**: [@gunchleoc@mastodon.scot](https://mastodon.scot/@gunchleoc)
- **Wartung**: [@feb@loma.ml](https://loma.ml/@feb)
