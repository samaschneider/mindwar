\version "2.24.4"

\header {
  title = "MINDWAR - Cedar's Vill"
  subtitle = "Static"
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
    <f' f''>2 r4 <c' c''>4 |
    <e' e''>2 r4 <a a'>4 |
    <d' d''>2 r4 <g g'>4 |
    <c' c''>2 r4 <f f'>4
      }
      \new Voice { \voiceTwo
    <f f'>8 <a a'>8 <d' d''>8 <f f'>8 <a a'>8 <d' d''>8 <d d'>8 <f f'>8 |
    <d d'>8 <f f'>8 <bes bes'>8 <d d'>8 <f f'>8 <bes bes'>8 <bes bes'>8 <d d'>8 |
    <a a'>8 <c' c''>8 <f' f''>8 <a a'>8 <c' c''>8 <f' f''>8 <f f'>8 <a a'>8 |
    <e e'>8 <g g'>8 <c' c''>8 <e e'>8 <g g'>8 <c' c''>8 <c c'>8 <e e'>8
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
    \sustainOn <d d,>4 <d d'>4 <d, d,,>4 <a a,>4 \sustainOff |
    \sustainOn <bes, bes,,>4 <bes bes,>4 <bes,, bes,,,>4 <f f,>4 \sustainOff |
    \sustainOn <f f,>4 <f f'>4 <f, f,,>4 <c c'>4 \sustainOff |
    \sustainOn <c c,>4 <c c'>4 <c, c,,>4 <g g,>4 \sustainOff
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

\markup { \italic "4-bar loop - repeat ad lib. Advanced piano arrangement." }
