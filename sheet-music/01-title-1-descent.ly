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
    <e' e''>4. r4. <c' c''>4 |
    <d' d''>4. r4. <a a'>4 |
    <c' c''>4. r4. <g g'>4 |
    <b b'>4. r4. <e e'>4
      }
      \new Voice { \voiceTwo
    <a' a''>8 <e' e''>8 <c' c''>8 <a a'>8 <e' e''>8 <c' c''>8 <a a'>8 <e' e''>8 |
    <e' e''>8 <c' c''>8 <a a'>8 <f f'>8 <c' c''>8 <a a'>8 <f f'>8 <c' c''>8 |
    <d' d''>8 <a a'>8 <f f'>8 <d d'>8 <a a'>8 <f f'>8 <d d'>8 <a a'>8 |
    <e' e''>8 <b b'>8 <g g'>8 <e e'>8 <b b'>8 <g g'>8 <e e'>8 <b b'>8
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
    \sustainOn <a a, e e'>2 <a, a,,>2 \sustainOff |
    \sustainOn <c c' f f,>2 <f, f,,>2 \sustainOff |
    \sustainOn <a a, d d,>2 <d, d,,>2 \sustainOff |
    \sustainOn <b b, e e,>2 <e, e,,>2 \sustainOff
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

\markup { \italic "4-bar loop - repeat ad lib. Advanced piano arrangement." }
