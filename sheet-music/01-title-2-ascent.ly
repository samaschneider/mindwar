\version "2.24.4"

\header {
  title = "MINDWAR - Title Theme"
  subtitle = "Ascent"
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
    <c' c''>4. r4. <a a'>4 |
    <d' d''>4. r4. <c' c''>4 |
    <f' f''>4. r4. <d' d''>4 |
    <e' e''>4. r4. <c' c''>4
      }
      \new Voice { \voiceTwo
    <e' e''>8 <a' a''>8 <c' c''>8 <a a'>8 <a' a''>8 <e' e''>8 <c' c''>8 <a a'>8 |
    <c' c''>8 <e' e''>8 <a a'>8 <f f'>8 <e' e''>8 <c' c''>8 <a a'>8 <f f'>8 |
    <a a'>8 <d' d''>8 <f f'>8 <d d'>8 <d' d''>8 <a a'>8 <f f'>8 <d d'>8 |
    <b b'>8 <e' e''>8 <g g'>8 <e e'>8 <e' e''>8 <b b'>8 <g g'>8 <e e'>8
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
    \sustainOn <a a,>4 <e e'>4 <a, a,,>4 <e e'>4 \sustainOff |
    \sustainOn <f f,>4 <c c'>4 <f, f,,>4 <c c'>4 \sustainOff |
    \sustainOn <d d,>4 <a a,>4 <d, d,,>4 <a a,>4 \sustainOff |
    \sustainOn <e e,>4 <b b,>4 <e, e,,>4 <b b,>4 \sustainOff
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
