\version "2.24.4"

\header {
  title = "MINDWAR - Battle II"
  subtitle = "4 variations"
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

%% Variation 1: Charge
upperA = \absolute {
  \clef treble
  \global
  \tempo 4 = 124
  \mf
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <a d d' d'' f>4-> r4 <a a' d' d'' f>8.-> r4 r16 |
    <bes bes' bes, c' c'' d f>4-> r4 <bes bes' d f f'>8.-> r4 r16 |
    <a a' c' f f' f''>4-> r4 <a c' d d' f' f''>8.-> r4 r16 |
    <c c' c'' e f f' g>4-> r4 <c' c'' e f f' g>8.-> r4 r16
      }
      \new Voice { \voiceTwo
    d'16-. a'16-. f'16-. d''16-. a'16-. f'16-. d'16-. a'16-. f'16-. d''16-. a'16-. d'16-. f'16-. a'16-. d''16-. f'16-. |
    bes16-. f'16-. d'16-. bes'16-. f'16-. d'16-. bes16-. f'16-. d'16-. bes'16-. f'16-. bes16-. d'16-. f'16-. bes'16-. d'16-. |
    f'16-. c''16-. a'16-. f''16-. c''16-. a'16-. f'16-. c''16-. a'16-. f''16-. c''16-. f'16-. a'16-. c''16-. f''16-. a'16-. |
    c'16-. g'16-. e'16-. c''16-. g'16-. e'16-. c'16-. g'16-. e'16-. c''16-. g'16-. c'16-. e'16-. g'16-. c''16-. e'16-.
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
    \sustainOn <d d,>8 <d d,>8 <d d'>8 <a a,>8 <d d,>8 <d d'>8 <a a,>8 <d d'>8 \sustainOff |
    \sustainOn <bes, bes,,>8 <bes, bes,,>8 <bes bes,>8 <f f,>8 <bes, bes,,>8 <bes bes,>8 <f f,>8 <bes bes,>8 \sustainOff |
    \sustainOn <f f,>8 <f f,>8 <f f'>8 <c c'>8 <f f,>8 <f f'>8 <c c'>8 <f f'>8 \sustainOff |
    \sustainOn <c c,>8 <c c,>8 <c c'>8 <g g,>8 <c c,>8 <c c'>8 <g g,>8 <c c'>8 \sustainOff
      }
      \new Voice { \voiceTwo
    r1 |
    <bes,, bes,,,>2 r2 |
    r1 |
    <c, c,,>2 r2
      }
    >>
  }
}

\markup { \bold "1. Charge" }
\score {
  \new PianoStaff \with { instrumentName = "Piano" } <<
    \new ChordNames \chordmode { d1:m bes1 f1 c1 }
    \new Staff = "upperA" \upperA
    \new Staff = "lowerA" \lowerA
  >>
  \layout { }
}
%% Variation 2: Drive
upperB = \absolute {
  \clef treble
  \globalNoTime
  \mf
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <a a' d d' d'' f>4-> r4 <a d' d'' f f'>8.-> r4 r16 |
    <bes bes' bes, d d' d'' f>4-> r4 <a a' bes bes' d f>8.-> r4 r16 |
    <a c' f f' f''>4-> r4 <a c' c'' f' f''>8.-> r4 r16 |
    <c c' c'' d' d'' e g>4-> r4 <a a' c' c'' e g>8.-> r4 r16
      }
      \new Voice { \voiceTwo
    d'16-. a'16-. f'16-. d''16-. a'16-. f'16-. d'16-. a'16-. f'16-. d''16-. a'16-. d'16-. f'16-. a'16-. d''16-. f'16-. |
    bes16-. f'16-. d'16-. bes'16-. f'16-. d'16-. bes16-. f'16-. d'16-. bes'16-. f'16-. bes16-. d'16-. f'16-. bes'16-. d'16-. |
    f'16-. c''16-. a'16-. f''16-. c''16-. a'16-. f'16-. c''16-. a'16-. f''16-. c''16-. f'16-. a'16-. c''16-. f''16-. a'16-. |
    c'16-. g'16-. e'16-. c''16-. g'16-. e'16-. c'16-. g'16-. e'16-. c''16-. g'16-. c'16-. e'16-. g'16-. c''16-. e'16-.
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
    \sustainOn <d d,>8 <d d,>8 <d d'>8 <a a,>8 <d d,>8 <d d'>8 <a a,>8 <d d'>8 \sustainOff |
    \sustainOn <bes, bes,,>8 <bes, bes,,>8 <bes bes,>8 <f f,>8 <bes, bes,,>8 <bes bes,>8 <f f,>8 <bes bes,>8 \sustainOff |
    \sustainOn <f f,>8 <f f,>8 <f f'>8 <c c'>8 <f f,>8 <f f'>8 <c c'>8 <f f'>8 \sustainOff |
    \sustainOn <c c,>8 <c c,>8 <c c'>8 <g g,>8 <c c,>8 <c c'>8 <g g,>8 <c c'>8 \sustainOff
      }
      \new Voice { \voiceTwo
    r1 |
    <bes,, bes,,,>2 r2 |
    r1 |
    <c, c,,>2 r2
      }
    >>
  }
}

\markup { \bold "2. Drive" }
\score {
  \new PianoStaff <<
    \new Staff = "upperB" \upperB
    \new Staff = "lowerB" \lowerB
  >>
  \layout { }
}
%% Variation 3: Low
upperC = \absolute {
  \clef treble
  \globalNoTime
  \mf
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <a d d' d'' f>4-> r4 <a a, d' d'' f>8.-> r4 r16 |
    <bes bes' bes, d f f'>4-> r4 <bes bes' d d' f>8.-> r4 r16 |
    <a a' c' f f' f''>4-> r4 <a c' f f' f''>8.-> r4 r16 |
    <c c' c'' e g>4-> r4 <c' c'' d d' e g>8.-> r4 r16
      }
      \new Voice { \voiceTwo
    d'16-. a'16-. f'16-. d''16-. a'16-. f'16-. d'16-. a'16-. f'16-. d''16-. a'16-. d'16-. f'16-. a'16-. d''16-. f'16-. |
    bes16-. f'16-. d'16-. bes'16-. f'16-. d'16-. bes16-. f'16-. d'16-. bes'16-. f'16-. bes16-. d'16-. f'16-. bes'16-. d'16-. |
    f'16-. c''16-. a'16-. f''16-. c''16-. a'16-. f'16-. c''16-. a'16-. f''16-. c''16-. f'16-. a'16-. c''16-. f''16-. a'16-. |
    c'16-. g'16-. e'16-. c''16-. g'16-. e'16-. c'16-. g'16-. e'16-. c''16-. g'16-. c'16-. e'16-. g'16-. c''16-. e'16-.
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
    \sustainOn <d d,>8 <d d,>8 <d d'>8 <a a,>8 <d d,>8 <d d'>8 <a a,>8 <d d'>8 \sustainOff |
    \sustainOn <bes, bes,,>8 <bes, bes,,>8 <bes bes,>8 <f f,>8 <bes, bes,,>8 <bes bes,>8 <f f,>8 <bes bes,>8 \sustainOff |
    \sustainOn <f f,>8 <f f,>8 <f f'>8 <c c'>8 <f f,>8 <f f'>8 <c c'>8 <f f'>8 \sustainOff |
    \sustainOn <c c,>8 <c c,>8 <c c'>8 <g g,>8 <c c,>8 <c c'>8 <g g,>8 <c c'>8 \sustainOff
      }
      \new Voice { \voiceTwo
    r1 |
    <bes,, bes,,,>2 r2 |
    r1 |
    <c, c,,>2 r2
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
  \layout { }
}
%% Variation 4: Hammer
upperD = \absolute {
  \clef treble
  \globalNoTime
  \mf
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <a d d' d'' f>4-> r4 <a a' d' d'' f>8.-> r4 r16 |
    <bes bes' bes, d d' d'' f>4-> r4 <a a' bes bes' d f>8.-> r4 r16 |
    <a c' f f' f''>4-> r4 <a c' f f' f''>8.-> r4 r16 |
    <c c' c'' e g>4-> r4 <c' c'' d d' e g>8.-> r4 r16
      }
      \new Voice { \voiceTwo
    d'16-. a'16-. f'16-. d''16-. a'16-. f'16-. d'16-. a'16-. f'16-. d''16-. a'16-. d'16-. f'16-. a'16-. d''16-. f'16-. |
    bes16-. f'16-. d'16-. bes'16-. f'16-. d'16-. bes16-. f'16-. d'16-. bes'16-. f'16-. bes16-. d'16-. f'16-. bes'16-. d'16-. |
    f'16-. c''16-. a'16-. f''16-. c''16-. a'16-. f'16-. c''16-. a'16-. f''16-. c''16-. f'16-. a'16-. c''16-. f''16-. a'16-. |
    c'16-. g'16-. e'16-. c''16-. g'16-. e'16-. c'16-. g'16-. e'16-. c''16-. g'16-. c'16-. e'16-. g'16-. c''16-. e'16-.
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
    \sustainOn <d d,>8 <d d,>8 <d d'>8 <a a,>8 <d d,>8 <d d'>8 <a a,>8 <d d'>8 \sustainOff |
    \sustainOn <bes, bes,,>8 <bes, bes,,>8 <bes bes,>8 <f f,>8 <bes, bes,,>8 <bes bes,>8 <f f,>8 <bes bes,>8 \sustainOff |
    \sustainOn <f f,>8 <f f,>8 <f f'>8 <c c'>8 <f f,>8 <f f'>8 <c c'>8 <f f'>8 \sustainOff |
    \sustainOn <c c,>8 <c c,>8 <c c'>8 <g g,>8 <c c,>8 <c c'>8 <g g,>8 <c c'>8 \sustainOff
      }
      \new Voice { \voiceTwo
    r1 |
    <bes,, bes,,,>2 r2 |
    r1 |
    <c, c,,>2 r2
      }
    >>
  }
}

\markup { \bold "4. Hammer" }
\score {
  \new PianoStaff <<
    \new Staff = "upperD" \upperD
    \new Staff = "lowerD" \lowerD
  >>
  \layout { }
}
