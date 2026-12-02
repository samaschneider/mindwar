\version "2.24.4"

\header {
  title = "MINDWAR - Vex's Theme"
  subtitle = "Original score - 3 variations"
  composer = "MINDWAR score"
  copyright = "© 2026 MINDWAR. All rights reserved."
  tagline = ##f
}

\paper {
  #(set-paper-size "a4")
  indent = 15\mm
  ragged-right = ##f
  top-margin = 10\mm
  bottom-margin = 10\mm
  system-system-spacing = #'((basic-distance . 8) (minimum-distance . 4) (padding . 2))
}

#(set-global-staff-size 14)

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
    d'4.~ d'16 r4 r16 a4 |
    bes4.~ bes16 r4 r16 f4 |
    aes4.~ aes16 r4 r16 ees4 |
    cis'4.~ cis'16 r4 r16 e4
  }
      \new Voice { \voiceTwo
    d8 a8 f8 d'8 d8 a8 f8 a8 |
    bes,8 f8 d8 bes8 bes,8 f8 d8 f8 |
    aes,8 ees8 c8 aes8 aes,8 ees8 c8 ees8 |
    a,8 e8 cis8 a8 a,8 e8 cis8 e8
  }
      \new Voice { \voiceThree
    <a' d' d'' f'>2. r4 |
    <bes bes' d' f'>2. r4 |
    <aes aes' c' ees'>2. r4 |
    <a a' cis' e'>2. r4
  }
      \new Voice { \voiceFour
    ees'4. r8 ees'4. r8 |
    b4. r8 b4. r8 |
    a'4. r8 a'4. r8 |
    bes'4. r8 bes'4. r8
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
    \sustainOn d,2 d,,4 d,4 \sustainOff |
    \sustainOn bes,,2 bes,,,4 bes,,4 \sustainOff |
    \sustainOn aes,2 aes,,4 aes,4 \sustainOff |
    \sustainOn a,2 a,,4 a,4 \sustainOff
  }
      \new Voice { \voiceTwo
    d,,1 |
    bes,,,1 |
    aes,,1 |
    a,,1
  }
      \new Voice { \voiceThree
    r4 a,,8. r4 r16 a,,8. r16 |
    r4 f,,8. r4 r16 f,,8. r16 |
    r4 ees,8. r4 r16 ees,8. r16 |
    r4 e,8. r4 r16 e,8. r16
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
  \layout { }
}
%% Variation 2: Chromatic
upperB = \absolute {
  \clef treble
  \globalNoTime
  \mp
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    cis'4.~ cis'16 r4 r16 aes4 |
    c'4.~ c'16 r4 r16 g4 |
    bes4.~ bes16 r4 r16 f4 |
    a4.~ a16 r4 r16 e4
  }
      \new Voice { \voiceTwo
    f8 a8 d8 f8 d'8 a8 f8 d8 |
    d8 f8 bes,8 d8 bes8 f8 d8 bes,8 |
    c8 ees8 aes,8 c8 aes8 ees8 c8 aes,8 |
    cis8 e8 a,8 cis8 a8 e8 cis8 a,8
  }
      \new Voice { \voiceThree
    <a' d' d'' f'>2. r4 |
    <bes bes' d' f'>2. r4 |
    <aes aes' c' ees'>2. r4 |
    <a a' cis' e'>2. r4
  }
      \new Voice { \voiceFour
    ees'4. r8 ees'4. r8 |
    b4. r8 b4. r8 |
    a'4. r8 a'4. r8 |
    bes'4. r8 bes'4. r8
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
    \sustainOn d,2 cis,4 d,,4 \sustainOff |
    \sustainOn bes,,2 a,,4 bes,,,4 \sustainOff |
    \sustainOn aes,2 g,4 aes,,4 \sustainOff |
    \sustainOn a,2 aes,4 a,,4 \sustainOff
  }
      \new Voice { \voiceTwo
    d,,1 |
    bes,,,1 |
    aes,,1 |
    a,,1
  }
      \new Voice { \voiceThree
    r4 a,,8. r4 r16 a,,8. r16 |
    r4 f,,8. r4 r16 f,,8. r16 |
    r4 ees,8. r4 r16 ees,8. r16 |
    r4 e,8. r4 r16 e,8. r16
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
  \layout { }
}
%% Variation 3: Hollow
upperC = \absolute {
  \clef treble
  \globalNoTime
  \mp
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    d4.~ d16 r4 r16 a,4 |
    f4.~ f16 r4 r16 c4 |
    aes4.~ aes16 r4 r16 ees4 |
    bes4.~ bes16 r4 r16 f4
  }
      \new Voice { \voiceTwo
    d8 f8 d8 a8 d8 f8 d8 a8 |
    bes,8 d8 bes,8 f8 bes,8 d8 bes,8 f8 |
    aes,8 c8 aes,8 ees8 aes,8 c8 aes,8 ees8 |
    a,8 cis8 a,8 e8 a,8 cis8 a,8 e8
  }
      \new Voice { \voiceThree
    <a' d' d'' f'>2. r4 |
    <bes bes' d' f'>2. r4 |
    <aes aes' c' ees'>2. r4 |
    <a a' cis' e'>2. r4
  }
      \new Voice { \voiceFour
    ees'4. r8 ees'4. r8 |
    b4. r8 b4. r8 |
    a'4. r8 a'4. r8 |
    bes'4. r8 bes'4. r8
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
    \sustainOn d,2 d,,4 a,4 \sustainOff |
    \sustainOn bes,,2 bes,,,4 f,4 \sustainOff |
    \sustainOn aes,2 aes,,4 ees4 \sustainOff |
    \sustainOn a,2 a,,4 e4 \sustainOff
  }
      \new Voice { \voiceTwo
    d,,1 |
    bes,,,1 |
    aes,,1 |
    a,,1
  }
      \new Voice { \voiceThree
    r4 a,,8. r4 r16 a,,8. r16 |
    r4 f,,8. r4 r16 f,,8. r16 |
    r4 ees,8. r4 r16 ees,8. r16 |
    r4 e,8. r4 r16 e,8. r16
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
  \layout { }
}
