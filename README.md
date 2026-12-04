# LF_SHORTPROMPTS

**Version 1.2.0 – 80/20-Workspace mit Floating-Promptgenerator**

Deutschsprachiges HTML-Verzeichnis mit ursprünglich 846 Kurzprompts in 54 Kategorien. Der Auslieferungsdatenbestand entspricht der gelieferten JSON-Datei vollständig. Schwarz-oranges Metallicdesign, eckige animierte Buttons mit Symbol und Text, responsive Darstellung.

## Start unter Windows

1. Das ZIP vollständig in einen beschreibbaren Ordner entpacken.
2. Python 3.9 oder neuer muss installiert sein. Externe Python-Pakete werden nicht benötigt.
3. `START_LF_SHORTPROMPTS.bat` doppelklicken. Die Datei startet `server.py` über den Python-Launcher `py -3` oder alternativ `python` und öffnet die Seite automatisch.
4. Der Server lauscht ausschließlich auf `http://127.0.0.1:8765/`. Das Fenster der Startdatei geöffnet lassen; zum Beenden Strg+C drücken oder das Fenster schließen. Ist der Port bereits belegt, meldet der Server den Startfehler. Bei Bedarf die bereits gestartete Instanz im Browser aufrufen.

Die Startlogik bevorzugt unter Windows den in der Fensterreihenfolge zuletzt aktiven erkennbaren Browser (Chrome, Edge, Firefox, Brave, Vivaldi, Opera, Opera GX, Waterfox oder LibreWolf). Firefox-basierte Browser erhalten den neuen-Tab-Parameter; Chromium-basierte Browser erhalten die URL zur Übergabe an ihre laufende Instanz. Ist kein unterstütztes Fenster erkennbar, wird der Standardbrowser über `webbrowser.open_new_tab` geöffnet. Die tatsächliche Tab-/Fensterwahl und Profilzuordnung hängen vom Browser und dessen Einstellungen ab. Die Windows-spezifische Ausführung konnte nicht in der Linux-Testumgebung verifiziert werden.

Alternativ kann der Server auf anderen Betriebssystemen mit `python -B server.py --open-browser` gestartet werden. Ein direktes Öffnen der index.html ohne Server unterstützt die Dateiverwaltung nicht. Für die Nutzung ist keine Internetverbindung erforderlich.

## Bedienung

- Unterhalb der Such-/Aktionsleiste befindet sich der Workspace: Ab 1.200 CSS-Pixeln stehen die unveränderten Themengebiete links (4/5) und der Promptgenerator rechts (1/5) der verfügbaren Spaltenbreite, abzüglich des 16-Pixel-Abstands. Der Generator bleibt beim Scrollen innerhalb des Workspace mit 16 px Abstand zum oberen Fensterrand sichtbar. Unter 1.200 px steht der Generator aus Platzgründen oberhalb der Themengebiete in voller Breite; bei sehr niedrigen Fenstern (bis 360 px) wird die Sticky-Positionierung ebenfalls deaktiviert, damit keine Inhalte verdeckt werden.
- Im Feld „Promptgenerator“ lassen sich kopierte Kurzprompts über die üblichen Einfügefunktionen des Browsers einfügen, kombinieren und frei um eigene mehrzeilige Anweisungen ergänzen. Das Textfeld ist vertikal vergrößerbar. „KOPIEREN“ übernimmt den vollständigen Feldinhalt einschließlich Leerzeichen, Zeilenumbrüchen und Sonderzeichen; bei leerem Feld ist der Button deaktiviert. Bei verweigertem Clipboard-Zugriff wird die alternative Kopiermethode versucht; schlägt auch diese fehl, wird der gesamte Text zum manuellen Kopieren ausgewählt.
- Der Entwurf bleibt bei Suchvorgängen, Accordion-Wechseln und erfolgreicher Prompt-/Kategorieverwaltung erhalten. Er wird ausschließlich im aktuellen Textfeld gehalten, nicht in der JSON-Datei oder im Browserspeicher abgelegt. Das Projekt speichert den Entwurf beim Neuladen oder Schließen nicht dauerhaft.

- Kategorien per Maus, Touch oder Tastatur auf- und zuklappen. „Alle öffnen“ und „Alle schließen“ wirken auf die aktuell gefilterten Kategorien.
- Die Live-Suche berücksichtigt Kurzprompt, Beschreibung und Kategoriename unabhängig von Groß-/Kleinschreibung. Mehrere durch Leerzeichen getrennte Begriffe müssen alle vorkommen; sie können über die drei Felder verteilt sein. Trefferzahlen werden direkt berechnet. Bis einschließlich 80 Treffern werden passende Kategorien bei einer nichtleeren Suche automatisch geöffnet. Bei mehr Treffern bleiben sie zunächst geschlossen; alle Treffer bleiben zugänglich. „Leeren“ setzt die Suche zurück.
- „Kopieren“ kopiert den Kurzprompt exakt ohne Beschreibung. Bei verweigertem Clipboard-Zugriff wird die alternative Kopiermethode versucht; bei deren Fehlschlag wird der Befehl für manuelles Kopieren markiert. Die Seite führt keine KI-Prompts aus.
- „Prompt hinzufügen“ öffnet ein Formular für Kategorie, Kurzprompt und Beschreibung. Eine bestehende Kategorie auswählen oder „+ Neue Kategorie hinzufügen“ wählen und den Namen eintragen. „Speichern“ schreibt den Eintrag dauerhaft in die JSON-Datei. Der Kurzprompt muss mit `/` beginnen. Doppelte Kurzprompts und doppelte Kategorienamen werden ohne Beachtung der Groß-/Kleinschreibung abgelehnt. Neue Kategorien werden nur zusammen mit ihrem ersten Prompt angelegt. Eingabefelder haben Längenbegrenzungen (Kategorie 200, Prompt 300, Beschreibung 10.000 Zeichen).
- „Löschen“ auf einer Promptkarte öffnet genau einen Bestätigungsdialog. „Abbrechen“ oder Escape verwirft den Vorgang; „Endgültig löschen“ entfernt den ausgewählten Prompt aus der Datei. Wird der letzte Prompt gelöscht, bleibt die leere Kategorie erhalten und kann separat gelöscht oder neu befüllt werden.
- „Kategorie löschen“ öffnet genau einen Bestätigungsdialog mit dem Namen und der Gesamtzahl der enthaltenen Prompts. Die Bestätigung löscht die Kategorie einschließlich aller Einträge, auch wenn eine Suche nur einen Teil davon anzeigt. Abbrechen verändert keine Daten.
- Nach erfolgreicher Dateiänderung werden Summen, Treffer und Kategorien aktualisiert. Beim Hinzufügen wird die Suche zurückgesetzt und die Zielkategorie geöffnet. Vorher geöffnete weiterhin sichtbare Kategorien bleiben grundsätzlich geöffnet. Die Änderungen bleiben nach dem Neuladen und Serverneustart erhalten. Bei einem Fehler erscheint eine Meldung statt einer Erfolgsmeldung. Bei mehreren geöffneten Tabs zeigt ein erneutes Laden den aktuellen Dateistand; der Server liest vor jeder Änderung die aktuelle Datei neu.

## Datenhaltung und Architektur

`prompt_generator_defaults.json` ist die einzige dauerhafte Datenquelle. Keine lokale Browserspeicherung (LocalStorage, SessionStorage, IndexedDB), keine Datenbank, kein Suchindex, kein Service Worker und kein Anwendungs- oder Berechnungscache. Die HTTP-Antworten verwenden `Cache-Control: no-store`; die Oberfläche lädt den aktuellen Bestand beim Start sowie nach jeder erfolgreichen Änderung. Suche und Zählung arbeiten direkt auf den aktuell geladenen Daten.

Der lokale Python-Server liest die JSON-Datei bei jeder API-Anfrage. Änderungen werden unter einer Schreibsperre auf den aktuellen Dateistand angewendet. Die vollständige neue Datei wird zunächst in eine temporäre Datei im selben Ordner geschrieben, synchronisiert und erst danach mittels `os.replace` ersetzt. Scheitert der Schreibvorgang, wird die ursprüngliche Datei nicht durch eine unvollständige JSON-Datei überschrieben. Die temporäre Datei wird anschließend entfernt. Es gibt keine automatische Kopie der gelöschten Inhalte. Der Server ist nur für lokale Nutzung gedacht; Schreibzugriffe erfordern einen passenden Origin- und Host-Header und JSON-Daten.

## Projektstruktur

- `START_LF_SHORTPROMPTS.bat` – Windows-Doppelklickstart mit Python-Prüfung
- `server.py` – lokaler HTTP-Server, Datenvalidierung, direkte JSON-Dateiverwaltung, Browserstart
- `prompt_generator_defaults.json` – vollständiger, veränderbarer Datenbestand
- `index.html` – Oberfläche, SVG-Symbole, Verwaltungsdialoge und Promptgenerator
- `assets/style.css` – Metallicdesign, volle Browserbreite mit kleinem Rand, responsives 80/20-Raster, Floating-Generator und Animationen
- `assets/app.js` – Suche, Kategorien, gemeinsame Kopierfunktion, Promptgenerator, Verwaltung und API-Anbindung
- `assets/favicon.svg` – lokales Projektsymbol
- `README.md` – Projektdokumentation

## Technische Umsetzung und Performance

- Native HTML-Accordions und modale Dialoge mit Tastaturbedienung. Alle Buttons sind eckig, haben Symbol und Text und reagieren mit CSS-Übergängen auf Hover/Fokus/Betätigung. Bei aktivierter Systemeinstellung für reduzierte Bewegung werden Bewegungsanimationen reduziert. Nicht anwendbare Aktionen sind deaktiviert; während eines Schreibvorgangs sind die Dialogaktionen gesperrt.
- Direkte lineare Suche und Zählung, keine vorberechneten Suchdaten. Geschlossene Kategorien enthalten keine Promptkarten im DOM. Beim Öffnen werden nur die passenden Karten erzeugt, beim Schließen entfernt. DOM-Fragmente bündeln Einfügungen; delegierte Ereignisse vermeiden separate Listener für jede Promptkarte und jeden Löschbutton.
- Die frühere maximale Inhaltsbreite von 1.200 px wurde entfernt. Flexible Außenabstände und ein adaptives Kartenraster nutzen auch große Browserbreiten. Auf kleinen Displays bleiben Karten einspaltig und Kategorielöschbuttons separat zugänglich. Offscreen-Karten können vom Browser beim Rendering übersprungen werden.
- Keine externen Bibliotheken, Fonts, CDN-Dienste oder API-Abhängigkeiten. Die vollständige JSON-Datei wird bei jeder Änderung neu geschrieben; das ist für die beauftragte dauerhafte Dateiverwaltung erforderlich. Eine Garantie für vollständige Beseitigung sämtlicher denkbarer Performance-Engpässe ist nicht möglich.

## Abschlussprüfung Version 1.2.0

- Projektgrundlage: Alle acht vorhandenen Projektdateien wurden vor der Änderung byteweise mit dem vollständigen ZIP der Version 1.1.0 abgeglichen. Nur HTML, CSS, JavaScript und README wurden geändert. Python-Server, BAT-Datei, Symbol und vollständige JSON-Datei sind unverändert.
- JavaScript-Syntax und Python-Syntax erfolgreich geprüft. 846 Kurzprompts und 54 Kategorien vollständig erhalten; die JSON-Datei ist bytegleich mit der vorherigen Version und der ursprünglichen Vorlage.
- Chromium-Interaktionen: einzelne Kurzprompts kopieren, mehrzeiligen Generatorinhalt einschließlich Leerzeichen und Sonderzeichen unverändert kopieren, leeres Feld deaktivieren, alternative Kopiermethode bei abgewiesener Clipboard-API sowie vollständige Textmarkierung bei beiden verweigerten Kopiermethoden geprüft. Clipboard-Schnittstellen wurden simuliert; tatsächliche Systemzwischenablage und native Einfügevorgänge wurden nicht verifiziert.
- Entwurf bleibt nach Suche, Zurücksetzen, Öffnen/Schließen aller Kategorien, Abbrechen von Verwaltungsdialogen, tatsächlichem Hinzufügen einer Testkategorie mit Prompt und anschließender vollständiger Löschung erhalten. Reale JSON-Dateiänderungen über den Python-HTTP-Server geprüft; Originaldatei anschließend bytegenau wiederhergestellt.
- Responsive Geometrie bei 280, 320, 390, 640, 768, 1024, 1199, 1200, 1440, 1920, 2560 und 3840 CSS-Pixeln (900 px Höhe) mit allen 846 geöffneten Karten: kein horizontaler Seitenüberlauf; ab 1200 px exaktes Verhältnis 4:1 ohne Spaltenabstand und Sticky-Verhalten beim Scrollen nachgewiesen. Eckige Buttons, Symbole und sichtbare Beschriftungen geprüft.
- Performance: Der Generator liegt außerhalb des neu gerenderten Kategorien-Containers. Einfügen und Bearbeiten lösen keine Neuberechnung der Bibliothek und keine Serveranfragen aus. CSS übernimmt das Sticky-Verhalten ohne Scroll-Listener. Die synchrone JavaScript-Ausführungszeit für alle 846 Promptkarten betrug beim Öffnen 20,8 ms und beim Schließen 2,4 ms in der Testumgebung (keine vollständige Messung von Paint oder Layout). Keine zusätzlichen Bibliotheken, Suchindizes oder Berechnungscaches eingeführt.
- Einschränkungen: Direkte Chromium-Navigation auf localhost war durch eine Administratorrichtlinie blockiert. Die unveränderten Laufzeitressourcen wurden daher im Speicher in Chromium gerendert, API-Anfragen über eine Testbrücke an den echten Python-Server gesendet. Weitere Browser, physische Geräte und die unveränderte native Windows-Startlogik wurden nicht erneut ausgeführt. Keine Garantie für die Abwesenheit sämtlicher theoretischer Performance-Engpässe.
- Keine Testdateien, Testdaten oder Screenshots im Auslieferungspaket.

## Historische Abschlussprüfung Version 1.1.0

- Python- und JavaScript-Syntax erfolgreich geprüft. Die ursprünglichen 846 Einträge und 54 Kategorien sind in Reihenfolge, Text und Inhalt unverändert; die auszuliefernde JSON-Datei ist bytegleich mit der Vorlage.
- Tatsächlicher Python-Serverstart auf Port 8765, HTTP-Abrufe aller benötigten Ressourcen, No-Store-Header und Abweisung einer fremden Origin geprüft.
- Chromium-Interaktionen mit realem Python-HTTP-Backend über eine Testbrücke: Hinzufügen zu bestehenden und neuen Kategorien, Sonderzeichen, Ablehnung von Duplikaten, Löschen einzelner Prompts, vollständiges Löschen einer gefilterten Kategorie, Abbrechen und Escape ohne Schreibvorgang, Erhalt einer leeren Kategorie, Suche, Treffer-/Gesamtzahlen, Accordions und Kopier-Handler (simulierte Clipboard-API) erfolgreich geprüft.
- Tatsächliche Dateiänderungen anhand erneuter JSON-Lesevorgänge bestätigt. Ein simulierter Fehlschlag beim Ersetzen der Datei ließ die ursprüngliche Datei unverändert und entfernte die temporäre Datei. Teständerungen wurden vollständig zurückgesetzt.
- Layout bei 280, 320, 390, 640, 768, 1024, 1440, 1920, 2560 und 3840 CSS-Pixeln mit allen 846 Promptkarten geöffnet ohne horizontalen Seitenüberlauf geprüft. Buttonform, Symbole und Beschriftungen geprüft.
- Einschränkungen: Direkte Chromium-Navigation auf localhost wird in der Testumgebung durch eine Administratorrichtlinie blockiert. Die Original-HTML/CSS/JS-Ressourcen wurden deshalb im Browser im Speicher geladen, API-Aufrufe über eine Testbrücke an den echten lokalen HTTP-Server gesendet. Die native Windows-BAT-Ausführung, Browser-/Tab-Auswahl, echte Clipboard-Berechtigungen, weitere Browser und physische Geräte wurden nicht verifiziert.
- Keine Testdateien, Testdaten oder Screenshots im Auslieferungspaket.

## Technische Referenzen

- [MDN – CSS position (sticky)](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Properties/position)
- [MDN – CSS minmax()](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Values/minmax)
- [MDN – HTML textarea](https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Elements/textarea)

- [Python – HTTPServer und ThreadingHTTPServer](https://docs.python.org/3/library/http.server.html)
- [Python – os.replace](https://docs.python.org/3/library/os.html#os.replace)
- [Python – webbrowser.open_new_tab](https://docs.python.org/3/library/webbrowser.html#webbrowser.open_new_tab)
- [MDN – HTML dialog](https://developer.mozilla.org/de/docs/Web/HTML/Reference/Elements/dialog)
- [MDN – Request cache](https://developer.mozilla.org/de/docs/Web/API/Request/cache)
- [MDN – Responsive Web Design](https://developer.mozilla.org/en-US/docs/Learn_web_development/Core/CSS_layout/Responsive_Design)
- [web.dev – DOM size and interactivity](https://web.dev/articles/dom-size-and-interactivity)

## Regelkatalog für spätere Änderungen

Schwarz/oranges Metallic-Premiumdesign, responsive Gestaltung und eckige, interaktive, animierte Buttons mit passendem Symbol und Beschriftung beibehalten, soweit keine ausdrückliche abweichende Vorgabe vorliegt. Berechnungen direkt ohne Cache, Suchindex oder Datenbank ausführen. Keine lokale Browserspeicherung; Datenänderungen direkt in der JSON-Projektdatei ausführen. Änderungen auf den beauftragten Umfang begrenzen und betroffene Funktionen prüfen. Keine Testdateien ausliefern; bei einem Release README und Version aktualisieren und das vollständige Projektarchiv kontrollieren.
