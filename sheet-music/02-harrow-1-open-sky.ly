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
    <b b'>2 r4 <g g'>4 |
    <e' e''>2 r4 <e e'>4 |
    <d' d''>2 r4 <d d'>4 |
    <fis fis'>2 r4 <d d'>4
      }
      \new Voice { \voiceTwo
    <b b'>8 <g g'>8 <e e'>8 <b b'>8 <g g'>8 <e e'>8 <b b'>8 <g g'>8 |
    <g g'>8 <e e'>8 <c c'>8 <g g'>8 <e e'>8 <c c'>8 <g g'>8 <e e'>8 |
    <d d'>8 <b b'>8 <g g'>8 <d d'>8 <b b'>8 <g g'>8 <d d'>8 <b b'>8 |
    <a a'>8 <fis fis'>8 <d d'>8 <a a'>8 <fis fis'>8 <d d'>8 <a a'>8 <fis fis'>8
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
    \sustainOn <b b, e e,>2 <e, e,,>2 \sustainOff |
    \sustainOn <c c, g g,>2 <c, c,,>2 \sustainOff |
    \sustainOn <d d' g g,>2 <g, g,,>2 \sustainOff |
    \sustainOn <a a, d d,>2 <d, d,,>2 \sustainOff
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

\markup { \italic "4-bar loop - repeat ad lib. Advanced piano arrangement." }
