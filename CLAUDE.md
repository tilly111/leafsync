# LeafSync – Projektkontext für Claude

LeafSync bringt das Phytosensing der Universität Konstanz in die Anwendung: Pflanzen (v. a. Stadtbäume) werden mit dem **PhytoNode** zu lebenden Sensoren für Hitze, Trockenheit und Umweltbedingungen.
Team: **Eduard Buss** und **Till Aust** (Universität Konstanz). Ansprechperson nach außen: Till Aust.
Begleitet von **Kilometer1**, dem Gründungsnetzwerk der Hochschulen am Bodensee.
Sprache aller Außendokumente: **Deutsch** (ES-Fassungen der Folien existieren).

## Ordner

- `Projektplan/` – Projektskizze „Pilotprojekt Stephansplatz“ (LaTeX)
  - `Pitch_Stephansplatz.tex` → `Pitch_Stephansplatz.pdf` (2 Seiten, Ziel: max. 2–3 Seiten)
  - `references.bib` – lokaler Auszug aus der Dissertations-Bib; Autoren absichtlich auf „Erstautor et al.“ gekürzt (Platz). Nicht mit der Original-Bib überschreiben.
  - `figures/` – Bilder und Logos; `*_trim.png` sind zugeschnittene Kopien (Schutzrand entfernt), Originale bleiben unverändert
  - `build/` – Hilfsdateien, Logs und Sicherungen `Pitch_Stephansplatz.tex.bak*`
  - `build.sh` – Build-Skript (siehe unten)
- `Ressourcen/` – Foliensätze (`LeafSync_DE.pptx`, `LeafSync_DE_standalone.pptx/.pdf`, `LeafSync_ES_standalone.*`) und Logo-Originale

## Bauen

```bash
cd Projektplan
./build.sh          # latexmk + BibTeX nach build/, kopiert das PDF in den Projektordner
./build.sh clean    # vorher Hilfsdateien löschen
```

Nach jeder Änderung bauen und die Seiten rendern/prüfen (z. B. `magick -density 80 "Pitch_Stephansplatz.pdf[1]" out.png`).
Seite 1 ist randvoll – jede zusätzliche Zeile kann Blöcke auf eine neue Seite schieben.
Der Text in Abschnitt 3 fließt per `wrapfigure` um das Diagramm (`\begin{wrapfigure}[10]…`); bei Textänderungen die Zeilenzahl prüfen.
Vor größeren Umbauten eine Sicherung nach `build/` kopieren.

## Quellen

- Bib-Datei der Dissertation: `/Users/tillaust/PycharmProjects/my_phd_thesis/main.bib` (Citation-Keys von dort übernehmen)
- Paper-PDFs: Zotero (`~/Zotero/storage/…`), Paper-Quellen: `my_phd_thesis/papers/`
- Zuordnung der Kennzahlen zu Papern: Folien in `Ressourcen/LeafSync_DE_standalone.pptx` (Quellen [1]–[6] auf der letzten Folie)

## Fakten (geprüft) – nur das behaupten, was hier oder in den Papern steht

**PhytoNode** (Buss et al. 2025, „PhytoNode Upgraded“, Key `Buss2025a`)
- Entwickelt im EU-Projekt **WatchPlant** (Horizon 2020, ab 2021, 7 europäische Partner, https://watchplantproject.eu) an der Uni Konstanz
- Zwei Elektroden messen das elektrische Potenzial der Pflanze; am Baum ca. **5 cm** tief, minimal-invasiv (Angabe Team)
- Wetterfestes Aluminiumgehäuse **IP66**, 115 × 64 × 30 mm
- Anschluss für Solarmodul + LiPo-Akku; ca. 30 Tage Betrieb ohne Nachladen (Potenzialmessung)
- Funk (BLE) oder Kabel zur Empfangsstation; KI-Modelle übersetzen die Signale in Informationen
- Versuche im Paper: Tag-Nacht (Labor am Fenster), Wärme (Klimabox), Ozon (Faraday-Käfig) – **alle drinnen**, keine Klassifikationsgenauigkeit

**Kennzahlen** (Kacheln „So genau erkennt die KI …“)
| Wert | Aussage | Quelle(n) | Vorsicht |
|---|---|---|---|
| 98 % | Reize wie Wärme, Wind, Licht im Labor | `Buss2022`, `Buss2023`, `Buss2025a` | 98 % gilt für 2 Reize (Wind vs. kein Reiz); bei 5 Reizen 86 % |
| 90 % | Wetter im Freiland über 5 Monate (4 Efeupflanzen) | `Buss2025` | – |
| 92 % | Trockenstress, auch an unbekannten Pflanzen | `Buss2026` (CEA, Jahr 2027) | – |
| 95 % | erhöhte Ozonbelastung unter Laborbedingungen | `Aust2025` (IEEE SSCI/CIETES), `Aust2025a` (IEEE SENSORS) | 94,6 % ist der beste Wert auf Analysedaten; auf Testdaten ca. 73–77 % |

Alle Ergebnisse stammen von Versuchspflanzen (v. a. Efeu), **nicht von Bäumen**. Der Pilot wäre der erste Einsatz an Stadtbäumen.
`Buss2022` (ACM GoodIT) hat einen **Best Paper Award**.

**Weitere Projekte**
- **AI4PlantPhysio_CO**: BMBF-gefördertes Vernetzungsprojekt mit Partnern in Kolumbien (Biodiversitäts-Monitoring, Luftschadstoffe in Bogotá, Vernetzung von Forschung, Wirtschaft und öffentlicher Hand)
- **EU Innovation Radar**: Bisher nur ein WatchPlant-Eintrag zum Pflanzensaft-Sensor gefunden (innovation-radar.ec.europa.eu/innovation/55999), **kein eigener Eintrag für PhytoNode bestätigt** – Logo-Nutzung ist damit angreifbar

## Pilotprojekt Stephansplatz (Stand Dezember 2026)

- Anfrage kam von Planern, die die Idee dem **Bauherrn** vorstellen (Stadt Konstanz evtl. beteiligt). Gewünscht: Projektbeschreibung 2–3 Seiten + Präsentation mit ca. 5 Folien (Folien noch offen). Interesse: Funktionsweise (bei Bäumen), praktische Voraussetzungen.
- Ansprache **neutral** halten („Projektpartner“, „Projektbeteiligte“, „der Pilot“), nicht direkt „die Stadt“.
- Ablauf: Abstimmung (Bäume, Zeitplan) → Anpassung & Installation (**innerhalb von 3 Monaten nach Mittelfreigabe**) → Messbetrieb (idealerweise eine Vegetationsperiode) → Datenbereitstellung (Live-Daten über Schnittstelle und/oder Dashboard)
- Realistisch **max. 3 Bäume**. Montage in ausreichender Höhe; QR-Code am Baum führt zum Dashboard.
- Bedarf: Stromanschluss für die Empfangsstation, Internet (Festnetz oder Mobilfunk = Mehrkosten), Zugang zu den Bäumen, Referenzdaten (Wetter-/Messstationen; sonst Referenzsensoren zukaufen)
- Datenverarbeitung/-speicherung auf Rechenkapazitäten der Uni Konstanz; Dashboard/Schnittstelle sind **nicht Teil des PhytoNode**. Daten als **Open Data**.
- Kosten (netto, zzgl. 19 % MwSt.): Empfangsstation 973 €, PhytoNode 382 € (je Baum + 1 Reserve), Wartung & Instandhaltung 100 €/Monat, Mobilfunk und Referenzsensoren auf Anfrage.
  Formel: 973 € + (Bäume + 1) × 382 € + Monate × 100 €. Vorschlag 2 Bäume / 12 Monate: **3.319 € netto** (3.949,61 € brutto).
- Abrechnung am günstigsten als **Forschungskooperation** mit der Uni (sonst müsste Infrastruktur zugekauft werden). MwSt.-Behandlung bei Forschungskooperation mit der Drittmittelverwaltung klären.

**Offene Punkte**
- Mehrkosten Mobilfunk und Referenzsensoren beziffern
- „Dem Baum schadet das nicht“ ist absolut formuliert – Beleg oder vorsichtigere Formulierung
- Luftqualität (Untertitel, Ozon-Kachel) ist an Bäumen noch nicht gezeigt
- Innovation-Radar-Logo klären
- 5 Folien für die Vorstellung beim Bauherrn

## Schreibregeln

- Begriffe: **PhytoNode**, **Phytosensing**, **Empfangsstation** (nicht „Basestation“).
- „Pflanze“ für Technologie und Forschung, „Baum“ für den Pilot und den Titel („Den Baum sprechen lassen“).
- Nichts versprechen, was die Studien nicht zeigen; Labor vs. Freiland kennzeichnen; Zahlen nur mit Quelle.
- Hervorhebungen (fett) auf **Themen/Inhalte**, nicht auf Projekt- oder Partnernamen.
- In der .tex: **ein Satz pro Zeile**.
- Schmale Spalten, Listen und Boxen linksbündig (`\raggedright`), damit es keine Trennungen/Lücken gibt.
- Englische Begriffe in `\hyphenation{…}` eintragen (z. B. Dash-board); deutsche Trennmuster trennen sie sonst falsch.
- Keine einzelnen Wörter allein in der letzten Zeile eines Absatzes; dann Text leicht kürzen.

## Corporate Design (abgeleitet aus `Pitch_Stephansplatz.pdf`)

### Farben (aus dem LeafSync-Logo)
| Name (LaTeX) | Hex | Verwendung |
|---|---|---|
| `lsdark` | `#0E3B36` | Kopfband, Überschriften, dunkle Boxen, Fließtext-Akzente |
| `lsteal` | `#14A3A0` | Linien unter Abschnittsköpfen, Infobox-Rahmen/-Titel, Kennzahlen, Nummernkreise im Ablauf |
| `lsgreen` | `#3DAE49` | Abschnittsnummern, Aufzählungszeichen, Pfeile, Funk-Linien, „Nutzen“-Box |
| `lslight` | `#EAF5EE` | Flächen: Kennzahl-Kacheln, Ablauf-Kästen, Hinweisbox |
| `lssand` | `#E8DCC0` | Dachzeile und Autorenzeile im Kopfband (auf dunklem Grund) |
| `lsgrey` | `#5A6B68` | Bildunterschriften, Legenden, Fußzeile, Nebeninfos |
| `lsstrom` | `#E0A526` | nur Diagramme: Stromleitung/Blitz |

Logo-Farben zur Info: Petrol `#093847`, Türkis `#1DC4B1`, Grün `#19B96E`, Sand `#E4DBC2`.

### Typografie
- Serifenlose Schrift: **TeX Gyre Heros** (Helvetica-Klon), `\sfdefault`; Grundschrift 10 pt, Zeilenabstand 1.08, Absatzabstand 4 pt, kein Einzug.
- Titel 25 pt fett weiß; Abschnittstitel `\Large` fett `lsdark`; Unterüberschriften `\small` fett `lsdark`; Kennzahlen 19 pt fett `lsteal`.
- Kleintext (Kacheln, Boxen, Diagramme) `\scriptsize`/`\footnotesize`.

### Seitenlayout
- A4, Ränder links/rechts 12 mm, unten 9 mm, oben 0 (Seite 1: Kopfband; Seite 2: 3 mm Abstand).
- Fußzeile `\scriptsize` `lsgrey`: links „LeafSync • Universität Konstanz • Pilotprojekt Stephansplatz“, rechts „Seite x von y“.

### Bausteine
- **Kopfband** (Seite 1): `lsdark`-Fläche 46 mm hoch, darunter Streifen `lsteal` 1,5 mm und `lsgreen` 1 mm. Logo links oben (34 mm hoch) mit **radialem Schein** dahinter (`lsteal!70!lsdark` → `lsdark`, Radius 21 mm), damit die dunklen Logo-Chevrons sichtbar sind. Rechts: Dachzeile in Versalien `lssand`, Titel weiß, Untertitel weiß, Autorenzeile `lssand`.
- **Abschnittskopf** `\sect{Nr}{Titel}`: grüner Kreis (7,5 mm) mit weißer Ziffer, Titel daneben, `lsteal`-Linie 1,2 pt darunter.
- **Aufzählungen**: kleine grüne Quadrate (`lsgreen`).
- **Kennzahl-Kachel** `\kpi{Wert}{Text}`: `lslight`, Ecken 2 mm, Höhe 19 mm, Zahl groß `lsteal`, Text zweizeilig mit Quellenverweis.
- **Infobox** `infobox`: weiß, Rahmen `lsteal` 0,8 pt, Ecken 2 mm, Titel als Reiter oben links (weiß fett auf `lsteal`); Variante „Nutzen“ mit `lsgreen`. Nebeneinander mit `equal height group`.
- **Hinweis-/Kontaktbox**: `lslight` mit 3 pt `lsgreen`-Balken links, eckig.
- **Ablaufplan**: vier `lslight`-Kästen (abgerundet), nummerierte `lsteal`-Kreise oben links, grüne Pfeile (Stealth) dazwischen.
- **Systemdiagramm**: Kästen `lsdark` (weiß fett), Ergebnis-Kasten `lsteal`; Pfeile grün; Funk = grün gestrichelt, Kabel = `lsdark` durchgezogen, Strom = `lsstrom` mit Blitz; Internet als Wolke mit `lsteal`-Rand; Legende in `lsgrey`. PhytoNode als Foto (`figures/phytonode_device.png`), Bäume `figures/baum.png`.
- **Tabellen**: `booktabs` (ohne senkrechte Linien), Summen-/Formelzeile als `lsdark`-Box mit weißem Text.
- **Logoleiste** „Gefördert und begleitet von“: `lsteal`-Linie darüber, Logos auf gemeinsamer Mittelachse, optisch gleich groß (ca. 8,5–12 mm hoch): Uni Konstanz, EU/Horizon 2020 + WatchPlant, Innovation Radar, BMBF, Kilometer1.
- **Literatur**: zweispaltig, `\scriptsize`, IEEE-Nummernstil (`ieeetr`), Überschrift mit `lsteal`-Linie.

### Logo-Nutzung
- Das LeafSync-Logo hat dunkle Petrol-Chevrons und einen sandfarbenen Schriftzug: Auf `lsdark` nur mit Schein/Aufhellung dahinter verwenden; auf hellem Grund geht der Sand-Schriftzug unter.
- Partnerlogos nicht verändern; bei großem Schutzrand eine zugeschnittene Kopie (`*_trim.png`) anlegen.
