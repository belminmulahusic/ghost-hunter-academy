# Ghost Hunter Academy

Ein SWT Projekt von Anhelina Nazarchuk, Belmin Mulahusic, Nils Polek, Ramon Biehl, Thorben Winkler und Tom Graf


## Installation
https://godotengine.org/download

Editor > Editor Settings > Text Editor > Completion > Add Type Hint

## Nutzung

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
