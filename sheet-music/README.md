# MINDWAR — Complete Piano Score

Advanced grand-staff piano transcriptions of every theme variation in MINDWAR's procedural score.

`MINDWAR-Piano-Score-Complete.pdf` contains the cover, contents and all **25 variations**. Each variation also has its own `.pdf`, `.png` preview and `.ly` LilyPond source.

## Contents

**01 — Title Theme (66 BPM, A minor)**
- Descent
- Ascent
- Low
- Wide

**02 — Harrow County (60 BPM, E minor)**
- Open Sky
- Hymnal
- Frost

**03 — Cedar's Vill (72 BPM, D minor)**
- Empty Street
- Colder
- Static

**04 — Vex's Theme (50 BPM, D minor)**
- Low Toll
- Chromatic
- Hollow

**05 — Battle Theme (118 BPM, A minor)**
- Assault
- Counter
- Rise
- Hammer

**06 — Battle II (124 BPM, D minor)**
- Charge
- Drive
- Low
- Hammer

**07 — Final Battle (126 BPM, D minor)**
- Last Stand
- Vex's Choir
- Breaking Sky
- The Architect

## Arrangement notes

- **Advanced piano arrangement.** The melody, arpeggio and bass notes are doubled at the octave, with fuller chord voicings, pedal markings, accents, staccato and dynamic shaping. The added notes are octave doublings and chord tones already present in the harmony. No melody note or chord was rewritten or transposed.
- The four Title sheets pair the four title melodies with different arpeggio and bass patterns from the game's title pool. The other themes use their named in-game arrangements.
- Pitches, harmony, tempo, key and attack rhythm follow `src/audio.js` and `public/score.html`. Sustained WebAudio tails are written as standard piano note values.
- Each sheet is a **four-bar loop**, marked with repeat signs; play it ad lib.

## Rebuilding

```sh
lilypond -o 01-title-1-descent 01-title-1-descent.ly
lilypond --png -dresolution=160 -o 01-title-1-descent 01-title-1-descent.ly
```
