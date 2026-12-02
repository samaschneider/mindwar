\version "2.24.4"

\header {
  title = "MINDWAR - Harrow County"
  subtitle = "3 variations"
  composer = "MINDWAR score"
  copyright = "© 2026 MINDWAR. All rights reserved."
  tagline = ##f
}

\paper {
  #(set-paper-size "a4")
  indent = 15\mm
  ragged-right = ##f
  top-margin = 12\mm
  bottom-margin = 12\mm
  system-system-spacing = #'((basic-distance . 10) (minimum-distance . 6) (padding . 2))
}

#(set-global-staff-size 17)

global = {
  \key e \minor
  \time 4/4
}

globalNoTime = {
  \key e \minor
}

%% Variation 1: Open Sky
upperA = \absolute {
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
      \new Voice { \voiceThree
    e'2 r2 |
    c'2 r2 |
    g'2 r2 |
    d'2 r2
  }
    >>
  }
}

lowerA = \absolute {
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
    >>
  }
}

\markup { \bold "1. Open Sky" }
\score {
  \new PianoStaff \with { instrumentName = "Piano" } <<
    \new ChordNames \chordmode { e1:m c1 g1 d1 }
    \new Staff = "upperA" \upperA
    \new Staff = "lowerA" \lowerA
  >>
  \layout { system-count = 1 }
}
%% Variation 2: Hymnal
upperB = \absolute {
  \clef treble
  \globalNoTime
  \mp
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <a a'>2 r4 <e e'>4 |
    <b b'>2 r4 <g g'>4 |
    <d' d''>2 r4 <b b'>4 |
    <e' e''>2 r4 <d' d''>4
  }
      \new Voice { \voiceTwo
    <e e'>8 <g g'>8 <b b'>8 <e' e''>8 <b b'>8 <g g'>8 <e e'>8 <b b'>8 |
    <c c'>8 <e e'>8 <g g'>8 <c' c''>8 <g g'>8 <e e'>8 <c c'>8 <g g'>8 |
    <g g'>8 <b b'>8 <d d'>8 <g g'>8 <d d'>8 <b b'>8 <g g'>8 <d d'>8 |
    <d d'>8 <fis fis'>8 <a a'>8 <d' d''>8 <a a'>8 <fis fis'>8 <d d'>8 <a a'>8
  }
      \new Voice { \voiceThree
    e'2 r2 |
    c'2 r2 |
    g'2 r2 |
    d'2 r2
  }
    >>
  }
}

lowerB = \absolute {
  \clef bass
  \globalNoTime
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    \sustainOn <e e,>4 <b b,>4 <e, e,,>4 <b b,>4 \sustainOff |
    \sustainOn <c c,>4 <g g,>4 <c, c,,>4 <g g,>4 \sustainOff |
    \sustainOn <g g,>4 <d d'>4 <g, g,,>4 <d d'>4 \sustainOff |
    \sustainOn <d d,>4 <a a,>4 <d, d,,>4 <a a,>4 \sustainOff
  }
    >>
  }
}

\markup { \bold "2. Hymnal" }
\score {
  \new PianoStaff <<
    \new Staff = "upperB" \upperB
    \new Staff = "lowerB" \lowerB
  >>
  \layout { system-count = 1 }
}
%% Variation 3: Frost
upperC = \absolute {
  \clef treble
  \globalNoTime
  \mp
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <e e'>2 r4 <b b'>4 |
    <g g'>2 r4 <d d'>4 |
    <b b'>2 r4 <g g'>4 |
    <d' d''>2 r4 <b b'>4
  }
      \new Voice { \voiceTwo
    <e' e''>8 <b b'>8 <g g'>8 <e e'>8 <b b'>8 <e e'>8 <g g'>8 <e' e''>8 |
    <c' c''>8 <g g'>8 <e e'>8 <c c'>8 <g g'>8 <c c'>8 <e e'>8 <c' c''>8 |
    <g g'>8 <d d'>8 <b b'>8 <g g'>8 <d d'>8 <g g'>8 <b b'>8 <g g'>8 |
    <d' d''>8 <a a'>8 <fis fis'>8 <d d'>8 <a a'>8 <d d'>8 <fis fis'>8 <d' d''>8
  }
      \new Voice { \voiceThree
    e'2 r2 |
    c'2 r2 |
    g'2 r2 |
    d'2 r2
  }
    >>
  }
}

lowerC = \absolute {
  \clef bass
  \globalNoTime
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    \sustainOn <e e,>2 <e, e,,>4 <b b,>4 \sustainOff |
    \sustainOn <c c,>2 <c, c,,>4 <g g,>4 \sustainOff |
    \sustainOn <g g,>2 <g, g,,>4 <d d'>4 \sustainOff |
    \sustainOn <d d,>2 <d, d,,>4 <a a,>4 \sustainOff
  }
    >>
  }
}

\markup { \bold "3. Frost" }
\score {
  \new PianoStaff <<
    \new Staff = "upperC" \upperC
    \new Staff = "lowerC" \lowerC
  >>
  \layout { system-count = 1 }
}
