# MINDWAR — Complete Piano Score

Advanced grand-staff piano transcriptions of every theme variation in MINDWAR's procedural score.

**`MINDWAR-Piano-Score-Complete.pdf`** now has **two sections**:

1. **Official** — the original arrangements for every theme, except Vex's Theme, which uses the new 64 BPM arrangement.
2. **The Other Set** — the new arrangements for every theme, except Vex's Theme, which uses the original 50 BPM arrangement.

Each theme page holds **all of its variations on one page**, with the first arrangement at the top.

## Section I — Official

| Page | Theme | Variations | Tempo / key |
|---|---|---|---|
| 01 | Title Theme | Descent, Ascent, Low, Wide | 66 BPM / A minor |
| 02 | Harrow County | Open Sky, Hymnal, Frost | 60 BPM / E minor |
| 03 | Cedar's Vill | Empty Street, Colder, Static | 72 BPM / D minor |
| 04 | Vex's Theme | Low Toll, Chromatic, Hollow | 64 BPM / D minor |
| 05 | Battle Theme | Assault, Counter, Rise, Hammer | 118 BPM / A minor |
| 06 | Battle II | Charge, Drive, Low, Hammer | 124 BPM / D minor |
| 07 | Final Battle | Last Stand, Vex's Choir, Breaking Sky, The Architect | 126 BPM / D minor |

Official harmony: **Am–Fmaj7–Dm–Em** for the title and Battle Theme, **Dm–B♭–F–C** for Battle II, the new 64 BPM Vex theme, and the original 126 BPM finale.

## Section II — The Other Set

| Page | Theme | Variations | Tempo / key |
|---|---|---|---|
| 01 | Title Theme | Descent, Ascent, Low, Wide | 66 BPM / A minor |
| 02 | Harrow County | Open Sky, Hymnal, Frost | 60 BPM / E minor |
| 03 | Cedar's Vill | Empty Street, Colder, Static | 72 BPM / D minor |
| 04 | Vex's Theme | Low Toll, Chromatic, Hollow | 50 BPM / D minor |
| 05 | Battle Theme | Assault, Counter, Rise, Hammer | 118 BPM / A minor |
| 06 | Battle II | Charge, Drive, Low, Hammer | 124 BPM / D minor |
| 07 | Final Battle | Last Stand, Vex's Choir, Breaking Sky, The Architect | 144 BPM / D minor |

Other-set harmony: **Am–F–C–G** for the title and Battle Theme, **F–C–Dm–B♭** for Battle II, the original 50 BPM Vex theme, and the new 144 BPM finale.

## Separate editions

- **`MINDWAR-Piano-Score-New.pdf`** — all seven themes in their new arrangements.
- **`original/MINDWAR-Piano-Score-Original.pdf`** — all seven themes in their original arrangements.

Each individual theme also has its own `.pdf`, `.png` preview and `.ly` LilyPond source in this folder or `original/`.

## Arrangement notes

- **Advanced piano arrangement.** The hymn-like themes double the melody and bass at the octave, with fuller chord voicings, pedal markings, accents, staccato and dynamic shaping. The added notes are octave doublings and chord tones already present in the harmony. No melody note or chord was rewritten or transposed.
- **Hymn-like hope (new arrangements).** The title, Harrow County, Cedar's Vill and both battle themes use major-key or plagal (Amen) cadences, warm chorale pads and church-bell tones. **Vex's Theme** and **Final Battle** are the dark exception.
- **Vex's Theme (new)** adds a sustained low pedal, a cold chord pad, high bells and a non-stop 16th-note arpeggio.
- **Final Battle (new)** adds a fast 16th-note arpeggio and sustained low tolling octaves under the four lead arrangements.
- **Playback sustain.** Long notes release after 1.1 seconds instead of ringing through the whole loop, so sustained bass and pad notes do not pile up at the end of a song.
- **Layout.** One page per theme: 17 pt for the slow themes, 14 pt for Vex and the battle/final themes.

## Rebuilding

```sh
lilypond -o theme-01-title theme-01-title.ly
lilypond --png -dresolution=160 -o theme-01-title theme-01-title.ly
```

## Copyright

© 2026 MINDWAR. All rights reserved. The scores, transcriptions and LilyPond sources may not be redistributed commercially without permission.
