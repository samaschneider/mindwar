# MINDWAR — Piano Score

Classical grand-staff piano transcriptions of the seven themes in MINDWAR's procedural score.

| # | Theme | Variation | Tempo | Key |
|---|---|---|---|---|
| 01 | Title Theme | Descent | 66 BPM | A minor |
| 02 | Harrow County | Open Sky | 60 BPM | E minor |
| 03 | Cedar's Vill | Empty Street | 72 BPM | D minor |
| 04 | Vex's Theme | Low Toll | 50 BPM | D minor |
| 05 | Battle Theme | Assault | 118 BPM | A minor |
| 06 | Battle II | Charge | 124 BPM | D minor |
| 07 | Final Battle | Last Stand | 126 BPM | D minor |

`MINDWAR-Piano-Score.pdf` contains the cover and all seven scores. The numbered `.pdf` files are the individual sheets, with matching `.ly` LilyPond sources and `.png` previews.

## Notes on the transcription

- Each sheet is the **first/default four-bar arrangement** of its theme. The game rotates melodic, arpeggio and bass variations every four bars; the written variation is named on the title line.
- Pitches, harmony, tempo, key and attack rhythm follow the procedural score data in `src/audio.js` and `public/score.html`.
- The sustained WebAudio piano tails are written as standard piano note values, and block chords stand in for simultaneous sustained voices, so the result is playable at the keyboard.
- No melody or harmony notes were added, removed or transposed. The 4-bar loop is marked with repeat signs; play it ad lib.

## Rebuilding

Edit the `.ly` files and run LilyPond, for example:

```sh
lilypond -o 01-title-descent 01-title-descent.ly
lilypond --png -dresolution=160 -o 01-title-descent 01-title-descent.ly
```
