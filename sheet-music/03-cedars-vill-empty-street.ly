\version "2.24.4"

\header {
  title = "MINDWAR - Cedar's Vill"
  subtitle = "Empty Street"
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
  \tempo 4 = 72
  \mp
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    f''2 r4 c''4 |
    d''2 r4 a'4 |
    c''2 r4 f'4 |
    g'2 r4 e'4
      }
      \new Voice { \voiceTwo
    f'8 a'8 d'8 f'8 a'8 d'8 f'8 a'8 |
    d'8 f'8 bes8 d'8 f'8 bes8 d'8 f'8 |
    a'8 c''8 f'8 a'8 c''8 f'8 a'8 c''8 |
    e'8 g'8 c'8 e'8 g'8 c'8 e'8 g'8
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
    d,4 a,4 d,,2 |
    bes,,4 f,4 bes,,,2 |
    f,4 c4 f,,2 |
    c,4 g,4 c,,2
      }
      \new Voice { \voiceTwo
    r1 |
    r1 |
    r1 |
    r1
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
