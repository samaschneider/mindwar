# MINDWAR — Complete Piano Score

Advanced grand-staff piano transcriptions of every theme variation in MINDWAR's procedural score.

`MINDWAR-Piano-Score-Complete.pdf` contains the cover and all seven theme pages. Each theme page holds **all of its variations on the same page**, with the original/first arrangement at the top.

| Page | Theme | Variations | Tempo / key |
|---|---|---|---|
| 01 | Title Theme | Descent, Ascent, Low, Wide | 66 BPM / A minor |
| 02 | Harrow County | Open Sky, Hymnal, Frost | 60 BPM / E minor |
| 03 | Cedar's Vill | Empty Street, Colder, Static | 72 BPM / D minor |
| 04 | Vex's Theme | Low Toll, Chromatic, Hollow | 50 BPM / D minor |
| 05 | Battle Theme | Assault, Counter, Rise, Hammer | 118 BPM / A minor |
| 06 | Battle II | Charge, Drive, Low, Hammer | 124 BPM / D minor |
| 07 | Final Battle | Last Stand, Vex's Choir, Breaking Sky, The Architect | 126 BPM / D minor |

Each theme also has its own `.pdf`, `.png` preview and `.ly` LilyPond source.

## Arrangement notes

- **Advanced piano arrangement.** The melody, arpeggio and bass notes are doubled at the octave, with fuller chord voicings, pedal markings, accents, staccato and dynamic shaping. The added notes are octave doublings and chord tones already present in the harmony. No melody note or chord was rewritten or transposed.
- **Vex's Theme** adds its coercive low pedal, mid-register chord pad, high minor-second siren and slow root/fifth heartbeat as extra piano voices and bass pulses.
- The four Title sheets pair the four title melodies with different arpeggio and bass patterns from the game's title pool. The other themes use their named in-game arrangements.
- Pitches, harmony, tempo, key and attack rhythm follow `src/audio.js` and `public/score.html`. Sustained WebAudio tails are written as standard piano note values.
- Each variation is a **four-bar loop**, marked with repeat signs; play it ad lib.

## Rebuilding

```sh
lilypond -o theme-01-title theme-01-title.ly
lilypond --png -dresolution=160 -o theme-01-title theme-01-title.ly
```

## Copyright

© 2026 MINDWAR. All rights reserved. The score, transcriptions and LilyPond sources may not be redistributed commercially without permission.
