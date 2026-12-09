# LeafSync – Press Package

Dies ist das **Press Package von LeafSync**: Unterlagen zum Phytosensing der Universität Konstanz und zum **Pilotprojekt Stephansplatz** in Konstanz.
Pflanzen, vor allem Stadtbäume, werden mit dem **PhytoNode** zu lebenden Sensoren für Hitze, Trockenheit und Umweltbedingungen.

Team: Eduard Buss und Till Aust (Universität Konstanz) · Kontakt: Till Aust

## Inhalt

| Was | Wo |
|---|---|
| **Projektskizze** Pilotprojekt Stephansplatz (2 Seiten, PDF) | [`Projektskizze_StephansPlatz/Projektskizze_Stephansplatz.pdf`](Projektskizze_StephansPlatz/Projektskizze_Stephansplatz.pdf) |
| **Pitch-Slides** Pilotprojekt Stephansplatz (5 Folien, PDF) | [`Pitchdeck_StephansPlatz/Pitchdeck_Stephansplatz.pdf`](Pitchdeck_StephansPlatz/Pitchdeck_Stephansplatz.pdf) |
| Allgemeiner Foliensatz LeafSync (DE / ES, PDF) | [`Ressourcen/`](Ressourcen/) |
| Logos | [`Ressourcen/`](Ressourcen/) und `*/figures/` |
| Projektkontext, Fakten und Corporate Design | [`CLAUDE.md`](CLAUDE.md) |

Die PowerPoint-Originale in `Ressourcen/` sind wegen ihrer Größe (> 100 MB) nicht im Repository.

## Selbst bauen

Skizze und Slides sind in LaTeX geschrieben (pdflatex, latexmk):

```bash
cd Projektskizze_StephansPlatz && ./build.sh   # Projektskizze
cd Pitchdeck_StephansPlatz && ./build.sh       # Pitch-Slides
```

Das fertige PDF landet jeweils im selben Ordner, Hilfsdateien in `build/`.
