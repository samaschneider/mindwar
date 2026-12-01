\version "2.24.4"

\header {
  title = "MINDWAR - Harrow County"
  subtitle = "Open Sky"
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
  \key e \minor
  \time 4/4
}

upper = \absolute {
  \clef treble
  \global
  \tempo 4 = 60
  \mp
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    b'2 r4 g'4 |
    e''2 r4 e'4 |
    d''2 r4 d'4 |
    fis'2 r4 d'4
      }
      \new Voice { \voiceTwo
    b'8 g'8 e'8 b'8 g'8 e'8 b'8 g'8 |
    g'8 e'8 c'8 g'8 e'8 c'8 g'8 e'8 |
    d'8 b8 g8 d'8 b8 g8 d'8 b8 |
    a'8 fis'8 d'8 a'8 fis'8 d'8 a'8 fis'8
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
    <b, e,>2 e,,2 |
    <c, g,>2 c,,2 |
    <d g,>2 g,,2 |
    <a, d,>2 d,,2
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
    \new ChordNames \chordmode { e1:m c1 g1 d1 }
    \new Staff = "upper" \upper
    \new Staff = "lower" \lower
  >>
  \layout { }
  \midi { }
}

\markup { \italic "4-bar loop - repeat ad lib." }
