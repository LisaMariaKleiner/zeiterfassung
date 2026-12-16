# Zeiterfassung

Persönliche Arbeitszeiterfassung als Web-App fürs iPhone (zum Home-Bildschirm hinzufügen).

- Start, Pause, Stopp mit Countdown und voraussichtlichem Schichtende
- Wochenarbeitsstunden und Arbeitstage einstellbar
- Urlaub, Krankheit, Feiertage, Überstundenabbau
- Optionale Projekte
- Wochenübersicht mit Diagramm und Monatsliste mit Stunden je Tag, Export als CSV
- Gesetzliche Feiertage je Bundesland (in den Einstellungen wählbar)
- Sicherung/Wiederherstellung als Datei (z. B. iCloud Drive)

Alle Daten bleiben lokal auf dem Gerät (IndexedDB) und werden bei jeder Aktion automatisch gespeichert. Die App funktioniert offline.

## Installation auf dem iPhone

1. Die Pages-Adresse in **Safari** öffnen.
2. Teilen-Symbol → **Zum Home-Bildschirm**.
3. Die App ab jetzt immer über das Symbol auf dem Home-Bildschirm öffnen.

## Cloud-Sync (optional, kostenlos über Supabase)

Mit Cloud-Sync sind die Daten auf iPhone und Mac gleich. Jede Änderung wird automatisch übertragen; ohne Internet arbeitet die App lokal weiter und gleicht später ab. Pro Datensatz gewinnt die neueste Änderung, Löschungen werden mit übertragen.

1. Kostenloses Projekt auf [supabase.com](https://supabase.com) anlegen.
2. Im **SQL Editor** den Inhalt von [`supabase/setup.sql`](supabase/setup.sql) ausführen (Tabelle + Row-Level-Security).
3. Unter **Authentication › Users** über **Add user › Create new user** einen Benutzer mit E-Mail und Passwort anlegen, Haken bei **Auto Confirm User**. (Es wird keine E-Mail verschickt.)
4. **Project URL** und **Publishable key** (bzw. „anon key“) in `config.js` eintragen – oder in der App unter Einstellungen › Cloud-Sync.
5. In der App mit E-Mail und Passwort anmelden. Vorhandene Daten auf dem Gerät werden übernommen.
