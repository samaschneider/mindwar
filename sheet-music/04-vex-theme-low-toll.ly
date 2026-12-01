\version "2.24.4"

\header {
  title = "MINDWAR - Vex's Theme"
  subtitle = "Low Toll"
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
  \tempo 4 = 50
  \mp
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    d'2 r4 a4 |
    bes2 r4 f4 |
    aes2 r4 ees4 |
    cis'2 r4 e4
      }
      \new Voice { \voiceTwo
    d8 a8 f8 d'8 d8 a8 f8 a8 |
    bes,8 f8 d8 bes8 bes,8 f8 d8 f8 |
    aes,8 ees8 c8 aes8 aes,8 ees8 c8 ees8 |
    a,8 e8 cis8 a8 a,8 e8 cis8 e8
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
    d,2 d,,4 d,4 |
    bes,,2 bes,,,4 bes,,4 |
    aes,2 aes,,4 aes,4 |
    a,2 a,,4 a,4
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
    \new ChordNames \chordmode { d1:m bes1 aes1 a1 }
    \new Staff = "upper" \upper
    \new Staff = "lower" \lower
  >>
  \layout { }
  \midi { }
}

\markup { \italic "4-bar loop - repeat ad lib." }
