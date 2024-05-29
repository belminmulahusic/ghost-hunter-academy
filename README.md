# Ghost Hunter Academy


[![Latest Release](https://git.thm.de/rbhl98/swtp-ghost-hunter-academy/-/badges/release.svg)](https://git.thm.de/rbhl98/swtp-ghost-hunter-academy/-/releases)
Main: [![pipeline status](https://git.thm.de/rbhl98/swtp-ghost-hunter-academy/badges/main/pipeline.svg)](https://git.thm.de/rbhl98/swtp-ghost-hunter-academy/-/commits/main)
Dev: [![pipeline status](https://git.thm.de/rbhl98/swtp-ghost-hunter-academy/badges/dev/pipeline.svg)](https://git.thm.de/rbhl98/swtp-ghost-hunter-academy/-/commits/dev)

Ein SWT Projekt von Anhelina Nazarchuk, Belmin Mulahusic, Nils Polek, Ramon Biehl, Thorben Winkler und Tom Graf


## Development
Engine: https://godotengine.org/download \
Editor > Editor Settings > Text Editor > Completion > Add Type Hint

Linter: https://github.com/Scony/godot-gdscript-toolkit

## Repo
- main -> Sprint Release (Siehe Definition of Done)
- dev -> Aktueller lauffähiger Entwicklungsstand (Idealerweise ist auch hier die DoD weitestgehend erfüllt)
- feature/... -> Feature Branches
- assetsRaw -> Hier werden Projektdateien für Grafikassets gelagert

## Definition of Done
- Alle Tests laufen durch
- Die Software läuft auf allen Endgeräten
- Alle Akzeptanzkriteren sind erfüllt
- Alle Features sind dokumentiert
- Der Code erfüllt die Codestyle - Vorgaben
- Der Code ist Peer Reviewed

## Projekteinstellungen
Mit dem Anlegen der Datei override.cfg im src Verzeichnis, können Projekteinstellungen lokal überschrieben werden.

### Touch Features Testen
`input_devices/pointing/emulate_touch_from_mouse = true` - Mauseingaben werden als Touchinput gewertet.

## Pipeline
Jeder Commit überpüft die Codequalität und lässt die Unittests laufen.

Commits zu Dev erstellen eine Debug Versions des Spiels für alle Plattformen

Commits zu Main erstellen einen Release mit einer Version für jede Plattform und publishen die Web Version.
