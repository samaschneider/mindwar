\version "2.24.4"

\header {
  title = "MINDWAR - Battle II"
  subtitle = "Charge"
  composer = "MINDWAR score"
  tagline = ##f
}

\paper {
  #(set-paper-size "a4")
  indent = 15\mm
  ragged-right = ##f
  top-margin = 18\mm
  bottom-margin = 18\mm
}

global = {
  \key d \minor
  \time 4/4
}

upper = \absolute {
  \clef treble
  \global
  \tempo 4 = 124
  \mp
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <a d d' d'' f>4 r4 <a a' d' f>8. r4 r16 |
    <bes bes, c'' d f>4 r4 <bes d f f'>8. r4 r16 |
    <a a' c' f f'>4 r4 <a c' d' f'>8. r4 r16 |
    <c c' e f' g>4 r4 <c' e f' g>8. r4 r16
      }
      \new Voice { \voiceTwo
    d'16 a'16 f'16 d''16 a'16 f'16 d'16 a'16 f'16 d''16 a'16 d'16 f'16 a'16 d''16 f'16 |
    bes16 f'16 d'16 bes'16 f'16 d'16 bes16 f'16 d'16 bes'16 f'16 bes16 d'16 f'16 bes'16 d'16 |
    f'16 c''16 a'16 f''16 c''16 a'16 f'16 c''16 a'16 f''16 c''16 f'16 a'16 c''16 f''16 a'16 |
    c'16 g'16 e'16 c''16 g'16 e'16 c'16 g'16 e'16 c''16 g'16 c'16 e'16 g'16 c''16 e'16
      }
    >>
  }
}

lower = \absolute {
  \clef bass
  \global
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    d,8 d,8 d8 a,8 d,8 d8 a,8 d8 |
    bes,,8 bes,,8 bes,8 f,8 bes,,8 bes,8 f,8 bes,8 |
    f,8 f,8 f8 c8 f,8 f8 c8 f8 |
    c,8 c,8 c8 g,8 c,8 c8 g,8 c8
      }
      \new Voice { \voiceTwo
    r1 |
    bes,,,2 r2 |
    r1 |
    c,,2 r2
      }
    >>
  }
}

\score {
  \new PianoStaff \with { instrumentName = "Piano" } <<
    \new ChordNames \chordmode { d1:m bes1 f1 c1 }
    \new Staff = "upper" \upper
    \new Staff = "lower" \lower
  >>
  \layout { }
  \midi { }
}

\markup { \italic "4-bar loop - repeat ad lib." }
