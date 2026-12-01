\version "2.24.4"

\header {
  title = "MINDWAR - Final Battle"
  subtitle = "Last Stand"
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
  \tempo 4 = 126
  \mp
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <a d d' d'' d''' f>4 r4 <a a' a'' d' f>8. r4 r16 |
    <bes bes'' bes, d f f' f''>4 r4 <bes d f f' f''>8. r4 r16 |
    <bes, d g g' g'' g,>4 r4 <bes, d d' d'' g>8. r4 r16 |
    <a a' a'' a, cis e>4 r4 <a a' cis e>8. r4 r16
      }
      \new Voice { \voiceTwo
    d'16 a'16 f'16 d''16 a'16 f'16 d'16 a'16 f'16 d''16 a'16 d'16 f'16 a'16 d''16 f'16 |
    bes16 f'16 d'16 bes'16 f'16 d'16 bes16 f'16 d'16 bes'16 f'16 bes16 d'16 f'16 bes'16 d'16 |
    g16 d'16 bes16 g'16 d'16 bes16 g16 d'16 bes16 g'16 d'16 g16 bes16 d'16 g'16 bes16 |
    a16 e'16 cis'16 a'16 e'16 cis'16 a16 e'16 cis'16 a'16 e'16 a16 cis'16 e'16 a'16 cis'16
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
    g,8 g,8 g8 d8 g,8 g8 d8 g8 |
    a,,8 a,,8 a,8 e,8 a,,8 a,8 e,8 a,8
      }
      \new Voice { \voiceTwo
    r1 |
    bes,,,2 r2 |
    r1 |
    a,,,2 r2
      }
    >>
  }
}

\score {
  \new PianoStaff \with { instrumentName = "Piano" } <<
    \new ChordNames \chordmode { d1:m bes1 g1:m a1 }
    \new Staff = "upper" \upper
    \new Staff = "lower" \lower
  >>
  \layout { }
  \midi { }
}

\markup { \italic "4-bar loop - repeat ad lib." }
