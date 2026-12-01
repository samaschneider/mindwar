\version "2.24.4"

\header {
  title = "MINDWAR - Title Theme"
  subtitle = "Descent"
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
  \key a \minor
  \time 4/4
}

upper = \absolute {
  \clef treble
  \global
  \tempo 4 = 66
  \mp
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    e''4. r4. c''4 |
    d''4. r4. a'4 |
    c''4. r4. g'4 |
    b'4. r4. e'4
      }
      \new Voice { \voiceTwo
    a''8 e''8 c''8 a'8 e''8 c''8 a'8 e''8 |
    e''8 c''8 a'8 f'8 c''8 a'8 f'8 c''8 |
    d''8 a'8 f'8 d'8 a'8 f'8 d'8 a'8 |
    e''8 b'8 g'8 e'8 b'8 g'8 e'8 b'8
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
    <a, e>2 a,,2 |
    <c f,>2 f,,2 |
    <a, d,>2 d,,2 |
    <b, e,>2 e,,2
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
    \new ChordNames \chordmode { a1:m f1:maj7 d1:m e1:m }
    \new Staff = "upper" \upper
    \new Staff = "lower" \lower
  >>
  \layout { }
  \midi { }
}

\markup { \italic "4-bar loop - repeat ad lib." }
