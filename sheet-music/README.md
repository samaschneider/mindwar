# MINDWAR — Complete Piano Score

Advanced grand-staff piano transcriptions of the **official** MINDWAR score.

`MINDWAR-Piano-Score-Complete.pdf` contains the cover and all seven official theme pages. Each theme page holds **all of its variations on the same page**, with the first arrangement at the top.

| Page | Theme | Variations | Tempo / key |
|---|---|---|---|
| 01 | Title Theme | Descent, Ascent, Low, Wide | 66 BPM / A minor |
| 02 | Harrow County | Open Sky, Hymnal, Frost | 60 BPM / E minor |
| 03 | Cedar's Vill | Empty Street, Colder, Static | 72 BPM / D minor |
| 04 | Vex's Theme | Low Toll, Chromatic, Hollow | 64 BPM / D minor |
| 05 | Battle Theme | Assault, Counter, Rise, Hammer | 118 BPM / A minor |
| 06 | Battle II | Charge, Drive, Low, Hammer | 124 BPM / D minor |
| 07 | Final Battle | Last Stand, Vex's Choir, Breaking Sky, The Architect | 126 BPM / D minor |

The official score uses the **original arrangements** for the title, Harrow County, Cedar's Vill, Battle Theme, Battle II and Final Battle, with the **new 64 BPM Vex's Theme**. The alternative Audio score edition is not included in this PDF.

Each theme also has its own `.pdf`, `.png` preview and `.ly` LilyPond source.

## Arrangement notes

- **Advanced piano arrangement.** The hymn-like themes double the melody and bass at the octave, with fuller chord voicings, pedal markings, accents, staccato and dynamic shaping. The added notes are octave doublings and chord tones already present in the harmony. No melody note or chord was rewritten or transposed.
- **Original harmony.** The title and Battle Theme use **Am–Fmaj7–Dm–Em**; Battle II uses **Dm–B♭–F–C**; the Final Battle is the original 126 BPM arrangement.
- **Vex's Theme** is the new official version: a sustained low pedal, cold chord pad, high bells and a non-stop 16th-note arpeggio.
- **Playback sustain.** Long notes release after 1.1 seconds instead of ringing through the whole loop, so sustained bass and pad notes do not pile up at the end of a song.
- **Layout.** One page per theme: 17 pt for the slow themes, 14 pt for Vex and the battle/final themes.

## Rebuilding

```sh
lilypond -o theme-01-title theme-01-title.ly
lilypond --png -dresolution=160 -o theme-01-title theme-01-title.ly
```

## Copyright

© 2026 MINDWAR. All rights reserved. The score, transcriptions and LilyPond sources may not be redistributed commercially without permission.
