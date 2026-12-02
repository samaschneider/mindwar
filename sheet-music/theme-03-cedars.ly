\version "2.24.4"

\header {
  title = "MINDWAR - Cedar's Vill"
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
  \key d \minor
  \time 4/4
}

globalNoTime = {
  \key d \minor
}

%% Variation 1: Empty Street
upperA = \absolute {
  \clef treble
  \global
  \tempo 4 = 72
  \mp
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <f' f''>2 r4 <c' c''>4 |
    <d' d''>2 r4 <a a'>4 |
    <c' c''>2 r4 <f f'>4 |
    <g g'>2 r4 <e e'>4
  }
      \new Voice { \voiceTwo
    <f f'>8 <a a'>8 <d d'>8 <f f'>8 <a a'>8 <d d'>8 <f f'>8 <a a'>8 |
    <d d'>8 <f f'>8 <bes bes'>8 <d d'>8 <f f'>8 <bes bes'>8 <d d'>8 <f f'>8 |
    <a a'>8 <c' c''>8 <f f'>8 <a a'>8 <c' c''>8 <f f'>8 <a a'>8 <c' c''>8 |
    <e e'>8 <g g'>8 <c c'>8 <e e'>8 <g g'>8 <c c'>8 <e e'>8 <g g'>8
  }
      \new Voice { \voiceThree
    d'2 r2 |
    bes2 r2 |
    f'2 r2 |
    c'2 r2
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
    \sustainOn <d d,>4 <a a,>4 <d, d,,>2 \sustainOff |
    \sustainOn <bes, bes,,>4 <f f,>4 <bes,, bes,,,>2 \sustainOff |
    \sustainOn <f f,>4 <c c'>4 <f, f,,>2 \sustainOff |
    \sustainOn <c c,>4 <g g,>4 <c, c,,>2 \sustainOff
  }
    >>
  }
}

\markup { \bold "1. Empty Street" }
\score {
  \new PianoStaff \with { instrumentName = "Piano" } <<
    \new ChordNames \chordmode { d1:m bes1 f1 c1 }
    \new Staff = "upperA" \upperA
    \new Staff = "lowerA" \lowerA
  >>
  \layout { system-count = 1 }
}
%% Variation 2: Colder
upperB = \absolute {
  \clef treble
  \globalNoTime
  \mp
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <d' d''>2 r4 <a a'>4 |
    <c' c''>2 r4 <f f'>4 |
    <a a'>2 r4 <d d'>4 |
    <f f'>2 r4 <a a'>4
  }
      \new Voice { \voiceTwo
    <a a'>8 <f f'>8 <d d'>8 <a a'>8 <d d'>8 <f f'>8 <a a'>8 <f f'>8 |
    <f f'>8 <d d'>8 <bes bes'>8 <f f'>8 <bes bes'>8 <d d'>8 <f f'>8 <d d'>8 |
    <c' c''>8 <a a'>8 <f f'>8 <c' c''>8 <f f'>8 <a a'>8 <c' c''>8 <a a'>8 |
    <g g'>8 <e e'>8 <c c'>8 <g g'>8 <c c'>8 <e e'>8 <g g'>8 <e e'>8
  }
      \new Voice { \voiceThree
    d'2 r2 |
    bes2 r2 |
    f'2 r2 |
    c'2 r2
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
    \sustainOn <d d,>4 <a a,>4 <d, d,,>4 <a a,>4 \sustainOff |
    \sustainOn <bes, bes,,>4 <f f,>4 <bes,, bes,,,>4 <f f,>4 \sustainOff |
    \sustainOn <f f,>4 <c c'>4 <f, f,,>4 <c c'>4 \sustainOff |
    \sustainOn <c c,>4 <g g,>4 <c, c,,>4 <g g,>4 \sustainOff
  }
    >>
  }
}

\markup { \bold "2. Colder" }
\score {
  \new PianoStaff <<
    \new Staff = "upperB" \upperB
    \new Staff = "lowerB" \lowerB
  >>
  \layout { system-count = 1 }
}
%% Variation 3: Static
upperC = \absolute {
  \clef treble
  \globalNoTime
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
      \new Voice { \voiceThree
    d'2 r2 |
    bes2 r2 |
    f'2 r2 |
    c'2 r2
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
    \sustainOn <d d,>4 <d d'>4 <d, d,,>4 <a a,>4 \sustainOff |
    \sustainOn <bes, bes,,>4 <bes bes,>4 <bes,, bes,,,>4 <f f,>4 \sustainOff |
    \sustainOn <f f,>4 <f f'>4 <f, f,,>4 <c c'>4 \sustainOff |
    \sustainOn <c c,>4 <c c'>4 <c, c,,>4 <g g,>4 \sustainOff
  }
    >>
  }
}

\markup { \bold "3. Static" }
\score {
  \new PianoStaff <<
    \new Staff = "upperC" \upperC
    \new Staff = "lowerC" \lowerC
  >>
  \layout { system-count = 1 }
}
