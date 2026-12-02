# MINDWAR — Complete Piano Score

Advanced grand-staff piano transcriptions of every theme variation in MINDWAR's procedural score.

`MINDWAR-Piano-Score-Complete.pdf` contains the cover and all seven theme pages. Each theme page holds **all of its variations on the same page**, with the original/first arrangement at the top.

| Page | Theme | Variations | Tempo / key |
|---|---|---|---|
| 01 | Title Theme | Descent, Ascent, Low, Wide | 66 BPM / A minor |
| 02 | Harrow County | Open Sky, Hymnal, Frost | 60 BPM / E minor |
| 03 | Cedar's Vill | Empty Street, Colder, Static | 72 BPM / D minor |
| 04 | Vex's Theme | Low Toll, Chromatic, Hollow | 64 BPM / D minor |
| 05 | Battle Theme | Assault, Counter, Rise, Hammer | 118 BPM / A minor |
| 06 | Battle II | Charge, Drive, Low, Hammer | 124 BPM / D minor |
| 07 | Final Battle | Last Stand, Vex's Choir, Breaking Sky, The Architect | 144 BPM / D minor |

Each theme also has its own `.pdf`, `.png` preview and `.ly` LilyPond source.

## Arrangement notes

- **Advanced piano arrangement.** The hymn-like themes double the melody and bass at the octave, with fuller chord voicings, pedal markings, accents, staccato and dynamic shaping. The added notes are octave doublings and chord tones already present in the harmony. No melody note or chord was rewritten or transposed.
- **Hymn-like hope.** The title, Harrow County, Cedar's Vill and both battle themes use major-key or plagal (Amen) cadences, warm chorale pads and church-bell tones. **Vex's Theme** and **Final Battle** are the dark exception: grinding 16th-note ostinatos, minor-second/tritone clusters and no sense of resolution.
- **Vex's Theme** adds a sustained low pedal, a chord pad with a minor-second/tritone cluster, high bells, a grudge eighth-note bass and a non-stop 16th-note arpeggio.
- **Final Battle** adds a 16th-note grudge bass, low minor-second/tritone clusters and tolling octaves under the four lead arrangements.
- **Layout.** One page per theme: 17 pt for the slow themes, 14 pt for Vex and the two battle themes, and 11.5 pt for the four-variation Final Battle page so every variation stays on one page.

## Rebuilding

```sh
lilypond -o theme-01-title theme-01-title.ly
lilypond --png -dresolution=160 -o theme-01-title theme-01-title.ly
```

## Copyright

© 2026 MINDWAR. All rights reserved. The score, transcriptions and LilyPond sources may not be redistributed commercially without permission.
