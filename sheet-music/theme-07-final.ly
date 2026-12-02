\version "2.24.4"

\header {
  title = "MINDWAR - Final Battle"
  subtitle = "4 variations"
  composer = "MINDWAR score"
  copyright = "© 2026 MINDWAR. All rights reserved."
  tagline = ##f
}

\paper {
  #(set-paper-size "a4")
  indent = 15\mm
  ragged-right = ##f
  top-margin = 6\mm
  bottom-margin = 6\mm
  system-system-spacing = #'((basic-distance . 5) (minimum-distance . 4) (padding . 2))
}

#(set-global-staff-size 11.5)

global = {
  \key d \minor
  \time 4/4
}

globalNoTime = {
  \key d \minor
}

%% Variation 1: Last Stand
upperA = \absolute {
  \clef treble
  \global
  \tempo 4 = 144
  \mf
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <a d d' d'' d''' f>4-> r4 <a a' a'' d' f>8.-> r4 r16 |
    <bes bes'' bes, d f f' f''>4-> r4 <bes d f f' f''>8.-> r4 r16 |
    <bes, d g g' g'' g,>4-> r4 <bes, d d' d'' g>8.-> r4 r16 |
    <a a' a'' a, cis e>4-> r4 <a a' cis e>8.-> r4 r16
  }
      \new Voice { \voiceTwo
    d'16-. a'16-. f'16-. d''16-. a'16-. f'16-. d'16-. a'16-. f'16-. d''16-. a'16-. d'16-. f'16-. a'16-. d''16-. f'16-. |
    bes16-. f'16-. d'16-. bes'16-. f'16-. d'16-. bes16-. f'16-. d'16-. bes'16-. f'16-. bes16-. d'16-. f'16-. bes'16-. d'16-. |
    g16-. d'16-. bes16-. g'16-. d'16-. bes16-. g16-. d'16-. bes16-. g'16-. d'16-. g16-. bes16-. d'16-. g'16-. bes16-. |
    a16-. e'16-. cis'16-. a'16-. e'16-. cis'16-. a16-. e'16-. cis'16-. a'16-. e'16-. a16-. cis'16-. e'16-. a'16-. cis'16-.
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
    \sustainOn d,,16 d,,16 d,16 a,,16 d,,16 d,16 a,,16 d,16 d,,16 ees,,16 d,16 aes,,16 d,,16 d,16 ees,,16 a,,16 \sustainOff |
    \sustainOn bes,,,16 bes,,,16 bes,,16 f,,16 bes,,,16 bes,,16 f,,16 bes,,16 bes,,,16 b,,,16 bes,,16 e,,16 bes,,,16 bes,,16 b,,,16 f,,16 \sustainOff |
    \sustainOn g,,16 g,,16 g,16 d,16 g,,16 g,16 d,16 g,16 g,,16 aes,,16 g,16 cis,16 g,,16 g,16 aes,,16 d,16 \sustainOff |
    \sustainOn a,,,16 a,,,16 a,,16 e,,16 a,,,16 a,,16 e,,16 a,,16 a,,,16 bes,,,16 a,,16 ees,,16 a,,,16 a,,16 bes,,,16 e,,16 \sustainOff
  }
      \new Voice { \voiceTwo
    r1 |
    bes,,,2 r2 |
    r1 |
    a,,,2 r2
  }
      \new Voice { \voiceThree
    <aes, ees,>4~ <aes, ees,>16 r8. ees,8 r4. |
    <b,, e,>4~ <b,, e,>16 r8. b,,8 r4. |
    <aes, cis>4~ <aes, cis>16 r8. aes,8 r4. |
    <bes,, ees,>4~ <bes,, ees,>16 r8. bes,,8 r4.
  }
    >>
  }
}

\markup { \bold "1. Last Stand" }
\score {
  \new PianoStaff \with { instrumentName = "Piano" } <<
    \new ChordNames \chordmode { d1:m bes1 g1:m a1 }
    \new Staff = "upperA" \upperA
    \new Staff = "lowerA" \lowerA
  >>
  \layout { }
}
%% Variation 2: Vex's Choir
upperB = \absolute {
  \clef treble
  \globalNoTime
  \mf
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <a d d' d'' d''' f>4-> r4 <a c'' c''' d' f>8.-> r4 r16 |
    <bes bes'' bes, d f f' f''>4-> r4 <a' a'' bes d f>8.-> r4 r16 |
    <a' a'' bes, d g g'' g,>4-> r4 <bes, d f' f'' g>8.-> r4 r16 |
    <a a'' a, c'' c''' cis e>4-> r4 <a cis d' d'' e>8.-> r4 r16
  }
      \new Voice { \voiceTwo
    d'16-. f'16-. a'16-. d''16-. d''16-. a'16-. f'16-. d'16-. a'16-. d''16-. f'16-. a'16-. d'16-. f'16-. d''16-. a'16-. |
    bes16-. d'16-. f'16-. bes'16-. bes'16-. f'16-. d'16-. bes16-. f'16-. bes'16-. d'16-. f'16-. bes16-. d'16-. bes'16-. f'16-. |
    g16-. bes16-. d'16-. g'16-. g'16-. d'16-. bes16-. g16-. d'16-. g'16-. bes16-. d'16-. g16-. bes16-. g'16-. d'16-. |
    a16-. cis'16-. e'16-. a'16-. a'16-. e'16-. cis'16-. a16-. e'16-. a'16-. cis'16-. e'16-. a16-. cis'16-. a'16-. e'16-.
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
    \sustainOn d,,16 d,,16 d,16 a,,16 d,,16 d,16 a,,16 d,16 d,,16 ees,,16 d,16 aes,,16 d,,16 d,16 ees,,16 a,,16 \sustainOff |
    \sustainOn bes,,,16 bes,,,16 bes,,16 f,,16 bes,,,16 bes,,16 f,,16 bes,,16 bes,,,16 b,,,16 bes,,16 e,,16 bes,,,16 bes,,16 b,,,16 f,,16 \sustainOff |
    \sustainOn g,,16 g,,16 g,16 d,16 g,,16 g,16 d,16 g,16 g,,16 aes,,16 g,16 cis,16 g,,16 g,16 aes,,16 d,16 \sustainOff |
    \sustainOn a,,,16 a,,,16 a,,16 e,,16 a,,,16 a,,16 e,,16 a,,16 a,,,16 bes,,,16 a,,16 ees,,16 a,,,16 a,,16 bes,,,16 e,,16 \sustainOff
  }
      \new Voice { \voiceTwo
    r1 |
    bes,,,2 r2 |
    r1 |
    a,,,2 r2
  }
      \new Voice { \voiceThree
    <aes, ees,>4~ <aes, ees,>16 r8. ees,8 r4. |
    <b,, e,>4~ <b,, e,>16 r8. b,,8 r4. |
    <aes, cis>4~ <aes, cis>16 r8. aes,8 r4. |
    <bes,, ees,>4~ <bes,, ees,>16 r8. bes,,8 r4.
  }
    >>
  }
}

\markup { \bold "2. Vex's Choir" }
\score {
  \new PianoStaff <<
    \new Staff = "upperB" \upperB
    \new Staff = "lowerB" \lowerB
  >>
  \layout { }
}
%% Variation 3: Breaking Sky
upperC = \absolute {
  \clef treble
  \globalNoTime
  \mf
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <a d d' d''' f g' g''>4-> r4 <a d' d'' d''' f>8.-> r4 r16 |
    <a' a'' bes bes'' bes, d f>4-> r4 <bes c'' c''' d f>8.-> r4 r16 |
    <bes, c'' c''' d g g'' g,>4-> r4 <a' a'' bes, d g>8.-> r4 r16 |
    <a a'' a, cis d'' d''' e>4-> r4 <a cis e g' g''>8.-> r4 r16
  }
      \new Voice { \voiceTwo
    f'16-. d''16-. a'16-. d'16-. d''16-. f'16-. a'16-. d'16-. d''16-. a'16-. f'16-. d'16-. a'16-. d''16-. f'16-. a'16-. |
    d'16-. bes'16-. f'16-. bes16-. bes'16-. d'16-. f'16-. bes16-. bes'16-. f'16-. d'16-. bes16-. f'16-. bes'16-. d'16-. f'16-. |
    bes16-. g'16-. d'16-. g16-. g'16-. bes16-. d'16-. g16-. g'16-. d'16-. bes16-. g16-. d'16-. g'16-. bes16-. d'16-. |
    cis'16-. a'16-. e'16-. a16-. a'16-. cis'16-. e'16-. a16-. a'16-. e'16-. cis'16-. a16-. e'16-. a'16-. cis'16-. e'16-.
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
    \sustainOn d,,16 d,,16 d,16 a,,16 d,,16 d,16 a,,16 d,16 d,,16 ees,,16 d,16 aes,,16 d,,16 d,16 ees,,16 a,,16 \sustainOff |
    \sustainOn bes,,,16 bes,,,16 bes,,16 f,,16 bes,,,16 bes,,16 f,,16 bes,,16 bes,,,16 b,,,16 bes,,16 e,,16 bes,,,16 bes,,16 b,,,16 f,,16 \sustainOff |
    \sustainOn g,,16 g,,16 g,16 d,16 g,,16 g,16 d,16 g,16 g,,16 aes,,16 g,16 cis,16 g,,16 g,16 aes,,16 d,16 \sustainOff |
    \sustainOn a,,,16 a,,,16 a,,16 e,,16 a,,,16 a,,16 e,,16 a,,16 a,,,16 bes,,,16 a,,16 ees,,16 a,,,16 a,,16 bes,,,16 e,,16 \sustainOff
  }
      \new Voice { \voiceTwo
    r1 |
    bes,,,2 r2 |
    r1 |
    a,,,2 r2
  }
      \new Voice { \voiceThree
    <aes, ees,>4~ <aes, ees,>16 r8. ees,8 r4. |
    <b,, e,>4~ <b,, e,>16 r8. b,,8 r4. |
    <aes, cis>4~ <aes, cis>16 r8. aes,8 r4. |
    <bes,, ees,>4~ <bes,, ees,>16 r8. bes,,8 r4.
  }
    >>
  }
}

\markup { \bold "3. Breaking Sky" }
\score {
  \new PianoStaff <<
    \new Staff = "upperC" \upperC
    \new Staff = "lowerC" \lowerC
  >>
  \layout { }
}
%% Variation 4: The Architect
upperD = \absolute {
  \clef treble
  \globalNoTime
  \mf
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <a a' d d' d''' f>4-> r4 <a d' f f' f''>8.-> r4 r16 |
    <bes bes'' bes, c' c'' d f>4-> r4 <bes d d' d'' f>8.-> r4 r16 |
    <bes, d d' d'' g g'' g,>4-> r4 <bes, c' c'' d g>8.-> r4 r16 |
    <a a'' a, cis e f' f''>4-> r4 <a a' cis e>8.-> r4 r16
  }
      \new Voice { \voiceTwo
    d''16-. a'16-. f'16-. d'16-. a'16-. f'16-. d''16-. d'16-. a'16-. d'16-. f'16-. d''16-. d'16-. a'16-. f'16-. d''16-. |
    bes'16-. f'16-. d'16-. bes16-. f'16-. d'16-. bes'16-. bes16-. f'16-. bes16-. d'16-. bes'16-. bes16-. f'16-. d'16-. bes'16-. |
    g'16-. d'16-. bes16-. g16-. d'16-. bes16-. g'16-. g16-. d'16-. g16-. bes16-. g'16-. g16-. d'16-. bes16-. g'16-. |
    a'16-. e'16-. cis'16-. a16-. e'16-. cis'16-. a'16-. a16-. e'16-. a16-. cis'16-. a'16-. a16-. e'16-. cis'16-. a'16-.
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
    \sustainOn d,,16 d,,16 d,16 a,,16 d,,16 d,16 a,,16 d,16 d,,16 ees,,16 d,16 aes,,16 d,,16 d,16 ees,,16 a,,16 \sustainOff |
    \sustainOn bes,,,16 bes,,,16 bes,,16 f,,16 bes,,,16 bes,,16 f,,16 bes,,16 bes,,,16 b,,,16 bes,,16 e,,16 bes,,,16 bes,,16 b,,,16 f,,16 \sustainOff |
    \sustainOn g,,16 g,,16 g,16 d,16 g,,16 g,16 d,16 g,16 g,,16 aes,,16 g,16 cis,16 g,,16 g,16 aes,,16 d,16 \sustainOff |
    \sustainOn a,,,16 a,,,16 a,,16 e,,16 a,,,16 a,,16 e,,16 a,,16 a,,,16 bes,,,16 a,,16 ees,,16 a,,,16 a,,16 bes,,,16 e,,16 \sustainOff
  }
      \new Voice { \voiceTwo
    r1 |
    bes,,,2 r2 |
    r1 |
    a,,,2 r2
  }
      \new Voice { \voiceThree
    <aes, ees,>4~ <aes, ees,>16 r8. ees,8 r4. |
    <b,, e,>4~ <b,, e,>16 r8. b,,8 r4. |
    <aes, cis>4~ <aes, cis>16 r8. aes,8 r4. |
    <bes,, ees,>4~ <bes,, ees,>16 r8. bes,,8 r4.
  }
    >>
  }
}

\markup { \bold "4. The Architect" }
\score {
  \new PianoStaff <<
    \new Staff = "upperD" \upperD
    \new Staff = "lowerD" \lowerD
  >>
  \layout { }
}
