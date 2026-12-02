\version "2.24.4"

\header {
  title = "MINDWAR - Title Theme"
  subtitle = "4 variations"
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
  \key a \minor
  \time 4/4
}

globalNoTime = {
  \key a \minor
}

%% Variation 1: Descent
upperA = \absolute {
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
    <c' c''>8 <g g'>8 <e e'>8 <c c'>8 <g g'>8 <e e'>8 <c c'>8 <g g'>8 |
    <g' g''>8 <d' d''>8 <b b'>8 <g g'>8 <d' d''>8 <b b'>8 <g g'>8 <d' d''>8
  }
      \new Voice { \voiceThree
    <a' a'' c'' e''>2. r4 |
    <a' c'' e'' f'>2. r4 |
    <c' c'' e' g'>2. r4 |
    <b' d'' g' g''>2. r4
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
    \sustainOn <a a, e e'>2 <a, a,,>2 \sustainOff |
    \sustainOn <c c' f f,>2 <f, f,,>2 \sustainOff |
    \sustainOn <c c' g g'>2 <c c,>2 \sustainOff |
    \sustainOn <d d' g g,>2 <g, g,,>2 \sustainOff
  }
    >>
  }
}

\markup { \bold "1. Descent" }
\score {
  \new PianoStaff \with { instrumentName = "Piano" } <<
    \new ChordNames \chordmode { a1:m f1 c1 g1 }
    \new Staff = "upperA" \upperA
    \new Staff = "lowerA" \lowerA
  >>
  \layout { system-count = 1 }
}
%% Variation 2: Ascent
upperB = \absolute {
  \clef treble
  \globalNoTime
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
    <g g'>8 <c' c''>8 <e e'>8 <c c'>8 <c' c''>8 <g g'>8 <e e'>8 <c c'>8 |
    <d' d''>8 <g' g''>8 <b b'>8 <g g'>8 <g' g''>8 <d' d''>8 <b b'>8 <g g'>8
  }
      \new Voice { \voiceThree
    <a' a'' c'' e''>2. r4 |
    <a' c'' e'' f'>2. r4 |
    <c' c'' e' g'>2. r4 |
    <b' d'' g' g''>2. r4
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
    \sustainOn <a a,>4 <e e'>4 <a, a,,>4 <e e'>4 \sustainOff |
    \sustainOn <f f,>4 <c c'>4 <f, f,,>4 <c c'>4 \sustainOff |
    \sustainOn <c c'>4 <g g'>4 <c c,>4 <g g'>4 \sustainOff |
    \sustainOn <g g,>4 <d d'>4 <g, g,,>4 <d d'>4 \sustainOff
  }
    >>
  }
}

\markup { \bold "2. Ascent" }
\score {
  \new PianoStaff <<
    \new Staff = "upperB" \upperB
    \new Staff = "lowerB" \lowerB
  >>
  \layout { system-count = 1 }
}
%% Variation 3: Low
upperC = \absolute {
  \clef treble
  \globalNoTime
  \mp
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <a a'>4. r4. <f f'>4 |
    <c' c''>4. r4. <a a'>4 |
    <d' d''>4. r4. <c' c''>4 |
    <b b'>4. r4. <g g'>4
  }
      \new Voice { \voiceTwo
    <c' c''>8 <e' e''>8 <a' a''>8 <e' e''>8 <a a'>8 <c' c''>8 <e' e''>8 <c' c''>8 |
    <a a'>8 <c' c''>8 <e' e''>8 <c' c''>8 <f f'>8 <a a'>8 <c' c''>8 <a a'>8 |
    <e e'>8 <g g'>8 <c' c''>8 <g g'>8 <c c'>8 <e e'>8 <g g'>8 <e e'>8 |
    <b b'>8 <d' d''>8 <g' g''>8 <d' d''>8 <g g'>8 <b b'>8 <d' d''>8 <b b'>8
  }
      \new Voice { \voiceThree
    <a' a'' c'' e''>2. r4 |
    <a' c'' e'' f'>2. r4 |
    <c' c'' e' g'>2. r4 |
    <b' d'' g' g''>2. r4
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
    \sustainOn <a a,>4. <a, a,,>2~ <a, a,,>8 \sustainOff |
    \sustainOn <f f,>4. <f, f,,>2~ <f, f,,>8 \sustainOff |
    \sustainOn <c c'>4. <c c,>2~ <c c,>8 \sustainOff |
    \sustainOn <g g,>4. <g, g,,>2~ <g, g,,>8 \sustainOff
  }
    >>
  }
}

\markup { \bold "3. Low" }
\score {
  \new PianoStaff <<
    \new Staff = "upperC" \upperC
    \new Staff = "lowerC" \lowerC
  >>
  \layout { system-count = 1 }
}
%% Variation 4: Wide
upperD = \absolute {
  \clef treble
  \globalNoTime
  \mp
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <e' e''>4. r4. <c' c''>4 |
    <c' c''>4. r4. <a a'>4 |
    <d' d''>4. r4. <g g'>4 |
    <g g'>4. r4. <e e'>4
  }
      \new Voice { \voiceTwo
    <a' a''>8 <c' c''>8 <e' e''>8 <a a'>8 <e' e''>8 <a a'>8 <c' c''>8 <e' e''>8 |
    <e' e''>8 <a a'>8 <c' c''>8 <f f'>8 <c' c''>8 <f f'>8 <a a'>8 <c' c''>8 |
    <c' c''>8 <e e'>8 <g g'>8 <c c'>8 <g g'>8 <c c'>8 <e e'>8 <g g'>8 |
    <g' g''>8 <b b'>8 <d' d''>8 <g g'>8 <d' d''>8 <g g'>8 <b b'>8 <d' d''>8
  }
      \new Voice { \voiceThree
    <a' a'' c'' e''>2. r4 |
    <a' c'' e'' f'>2. r4 |
    <c' c'' e' g'>2. r4 |
    <b' d'' g' g''>2. r4
  }
    >>
  }
}

lowerD = \absolute {
  \clef bass
  \globalNoTime
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    \sustainOn <a a,>2 <e e'>2 \sustainOff |
    \sustainOn <f f,>2 <c c'>2 \sustainOff |
    \sustainOn <c c'>2 <g g'>2 \sustainOff |
    \sustainOn <g g,>2 <d d'>2 \sustainOff
  }
    >>
  }
}

\markup { \bold "4. Wide" }
\score {
  \new PianoStaff <<
    \new Staff = "upperD" \upperD
    \new Staff = "lowerD" \lowerD
  >>
  \layout { system-count = 1 }
}
