\version "2.24.4"

\header {
  title = "MINDWAR - Vex's Theme"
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

%% Variation 1: Low Toll
upperA = \absolute {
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

lowerA = \absolute {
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

\markup { \bold "1. Low Toll" }
\score {
  \new PianoStaff \with { instrumentName = "Piano" } <<
    \new ChordNames \chordmode { d1:m bes1 aes1 a1 }
    \new Staff = "upperA" \upperA
    \new Staff = "lowerA" \lowerA
  >>
  \layout { system-count = 1 }
}
%% Variation 2: Chromatic
upperB = \absolute {
  \clef treble
  \globalNoTime
  \mp
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <cis cis'>2 r4 <aes aes'>4 |
    <c c'>2 r4 <g g'>4 |
    <bes bes'>2 r4 <f f'>4 |
    <a a'>2 r4 <e e'>4
      }
      \new Voice { \voiceTwo
    <f f'>8 <a a'>8 <d d'>8 <f f'>8 <d d'>8 <a a'>8 <f f'>8 <d d'>8 |
    <d d'>8 <f f'>8 <bes bes,>8 <d d'>8 <bes bes'>8 <f f'>8 <d d'>8 <bes bes,>8 |
    <c c'>8 <ees ees'>8 <aes aes,>8 <c c'>8 <aes aes'>8 <ees ees'>8 <c c'>8 <aes aes,>8 |
    <cis cis'>8 <e e'>8 <a a,>8 <cis cis'>8 <a a'>8 <e e'>8 <cis cis'>8 <a a,>8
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
    \sustainOn <d d,>2 <cis cis,>4 <d, d,,>4 \sustainOff |
    \sustainOn <bes, bes,,>2 <a, a,,>4 <bes,, bes,,,>4 \sustainOff |
    \sustainOn <aes aes,>2 <g g,>4 <aes, aes,,>4 \sustainOff |
    \sustainOn <a a,>2 <aes aes,>4 <a, a,,>4 \sustainOff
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

\markup { \bold "2. Chromatic" }
\score {
  \new PianoStaff <<
    \new Staff = "upperB" \upperB
    \new Staff = "lowerB" \lowerB
  >>
  \layout { system-count = 1 }
}
%% Variation 3: Hollow
upperC = \absolute {
  \clef treble
  \globalNoTime
  \mp
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <d d'>2 r4 <a a,>4 |
    <f f'>2 r4 <c c'>4 |
    <aes aes'>2 r4 <ees ees'>4 |
    <bes bes'>2 r4 <f f'>4
      }
      \new Voice { \voiceTwo
    <d d'>8 <f f'>8 <d d'>8 <a a'>8 <d d'>8 <f f'>8 <d d'>8 <a a'>8 |
    <bes bes,>8 <d d'>8 <bes bes,>8 <f f'>8 <bes bes,>8 <d d'>8 <bes bes,>8 <f f'>8 |
    <aes aes,>8 <c c'>8 <aes aes,>8 <ees ees'>8 <aes aes,>8 <c c'>8 <aes aes,>8 <ees ees'>8 |
    <a a,>8 <cis cis'>8 <a a,>8 <e e'>8 <a a,>8 <cis cis'>8 <a a,>8 <e e'>8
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
    \sustainOn <d d,>2 <d, d,,>4 <a a,>4 \sustainOff |
    \sustainOn <bes, bes,,>2 <bes,, bes,,,>4 <f f,>4 \sustainOff |
    \sustainOn <aes aes,>2 <aes, aes,,>4 <ees ees'>4 \sustainOff |
    \sustainOn <a a,>2 <a, a,,>4 <e e'>4 \sustainOff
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

\markup { \bold "3. Hollow" }
\score {
  \new PianoStaff <<
    \new Staff = "upperC" \upperC
    \new Staff = "lowerC" \lowerC
  >>
  \layout { system-count = 1 }
}
