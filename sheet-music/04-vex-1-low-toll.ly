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
    <d d'>2 r4 <a a'>4 |
    <bes bes'>2 r4 <f f'>4 |
    <aes aes'>2 r4 <ees ees'>4 |
    <cis cis'>2 r4 <e e'>4
      }
      \new Voice { \voiceTwo
    <d d'>8 <a a'>8 <f f'>8 <d d'>8 <d d'>8 <a a'>8 <f f'>8 <a a'>8 |
    <bes bes,>8 <f f'>8 <d d'>8 <bes bes'>8 <bes bes,>8 <f f'>8 <d d'>8 <f f'>8 |
    <aes aes,>8 <ees ees'>8 <c c'>8 <aes aes'>8 <aes aes,>8 <ees ees'>8 <c c'>8 <ees ees'>8 |
    <a a,>8 <e e'>8 <cis cis'>8 <a a'>8 <a a,>8 <e e'>8 <cis cis'>8 <e e'>8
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
    \sustainOn <d d,>2 <d, d,,>4 <d d,>4 \sustainOff |
    \sustainOn <bes, bes,,>2 <bes,, bes,,,>4 <bes, bes,,>4 \sustainOff |
    \sustainOn <aes aes,>2 <aes, aes,,>4 <aes aes,>4 \sustainOff |
    \sustainOn <a a,>2 <a, a,,>4 <a a,>4 \sustainOff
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

\markup { \italic "4-bar loop - repeat ad lib. Advanced piano arrangement." }
