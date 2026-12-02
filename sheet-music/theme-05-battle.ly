\version "2.24.4"

\header {
  title = "MINDWAR - Battle Theme"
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
  \key a \minor
  \time 4/4
}

globalNoTime = {
  \key a \minor
}

%% Variation 1: Assault
upperA = \absolute {
  \clef treble
  \global
  \tempo 4 = 118
  \mf
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <a a' a'' c' e' e''>4-> r4 <a' a'' c' c'' e'>8.-> r4 r16 |
    <a c' d' d'' e' e'' f f'>4-> r4 <a a' c' e' e''>8.-> r4 r16 |
    <c c' c'' e g>4-> r4 <c' c'' e g g'>8.-> r4 r16 |
    <b b' d' g g' g''>4-> r4 <b d' e e' g' g''>8.-> r4 r16
  }
      \new Voice { \voiceTwo
    a''16-. e''16-. c''16-. a'16-. e''16-. c''16-. a'16-. e''16-. a''16-. e''16-. c''16-. a'16-. c''16-. e''16-. c''16-. a'16-. |
    e''16-. c''16-. a'16-. f'16-. c''16-. a'16-. f'16-. c''16-. e''16-. c''16-. a'16-. f'16-. a'16-. c''16-. a'16-. f'16-. |
    c''16-. g'16-. e'16-. c'16-. g'16-. e'16-. c'16-. g'16-. c''16-. g'16-. e'16-. c'16-. e'16-. g'16-. e'16-. c'16-. |
    g''16-. d''16-. b'16-. g'16-. d''16-. b'16-. g'16-. d''16-. g''16-. d''16-. b'16-. g'16-. b'16-. d''16-. b'16-. g'16-.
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
    \sustainOn <a a,>8 <a a,>8 <a a'>8 <e e'>8 <a a,>8 <a a'>8 <e e'>8 <a a'>8 \sustainOff |
    \sustainOn <f f,>8 <f f,>8 <f f'>8 <c c'>8 <f f,>8 <f f'>8 <c c'>8 <f f'>8 \sustainOff |
    \sustainOn <c c'>8 <c c'>8 <c' c''>8 <g g'>8 <c c'>8 <c' c''>8 <g g'>8 <c' c''>8 \sustainOff |
    \sustainOn <g g,>8 <g g,>8 <g g'>8 <d d'>8 <g g,>8 <g g'>8 <d d'>8 <g g'>8 \sustainOff
  }
      \new Voice { \voiceTwo
    r1 |
    <f, f,,>2 r2 |
    r1 |
    <g, g,,>2 r2
  }
    >>
  }
}

\markup { \bold "1. Assault" }
\score {
  \new PianoStaff \with { instrumentName = "Piano" } <<
    \new ChordNames \chordmode { a1:m f1 c1 g1 }
    \new Staff = "upperA" \upperA
    \new Staff = "lowerA" \lowerA
  >>
  \layout { }
}
%% Variation 2: Counter
upperB = \absolute {
  \clef treble
  \globalNoTime
  \mf
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <a a' a'' c' c'' e'>4-> r4 <a a' a'' c' e'>8.-> r4 r16 |
    <a c' e' e'' f f' f''>4-> r4 <a c' c'' e' e''>8.-> r4 r16 |
    <c c' c'' d' d'' e g>4-> r4 <a a' c' c'' e g>8.-> r4 r16 |
    <b b' d' g g' g''>4-> r4 <b d' g g' g''>8.-> r4 r16
  }
      \new Voice { \voiceTwo
    a''16-. e''16-. c''16-. a'16-. e''16-. c''16-. a'16-. e''16-. a''16-. e''16-. c''16-. a'16-. c''16-. e''16-. c''16-. a'16-. |
    e''16-. c''16-. a'16-. f'16-. c''16-. a'16-. f'16-. c''16-. e''16-. c''16-. a'16-. f'16-. a'16-. c''16-. a'16-. f'16-. |
    c''16-. g'16-. e'16-. c'16-. g'16-. e'16-. c'16-. g'16-. c''16-. g'16-. e'16-. c'16-. e'16-. g'16-. e'16-. c'16-. |
    g''16-. d''16-. b'16-. g'16-. d''16-. b'16-. g'16-. d''16-. g''16-. d''16-. b'16-. g'16-. b'16-. d''16-. b'16-. g'16-.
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
    \sustainOn <a a,>8 <a a,>8 <a a'>8 <e e'>8 <a a,>8 <a a'>8 <e e'>8 <a a'>8 \sustainOff |
    \sustainOn <f f,>8 <f f,>8 <f f'>8 <c c'>8 <f f,>8 <f f'>8 <c c'>8 <f f'>8 \sustainOff |
    \sustainOn <c c'>8 <c c'>8 <c' c''>8 <g g'>8 <c c'>8 <c' c''>8 <g g'>8 <c' c''>8 \sustainOff |
    \sustainOn <g g,>8 <g g,>8 <g g'>8 <d d'>8 <g g,>8 <g g'>8 <d d'>8 <g g'>8 \sustainOff
  }
      \new Voice { \voiceTwo
    r1 |
    <f, f,,>2 r2 |
    r1 |
    <g, g,,>2 r2
  }
    >>
  }
}

\markup { \bold "2. Counter" }
\score {
  \new PianoStaff <<
    \new Staff = "upperB" \upperB
    \new Staff = "lowerB" \lowerB
  >>
  \layout { }
}
%% Variation 3: Rise
upperC = \absolute {
  \clef treble
  \globalNoTime
  \mf
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <a a' a'' c' e'>4-> r4 <a' a'' c' e' f f'>8.-> r4 r16 |
    <a c' c'' e' e'' f f'>4-> r4 <a a' c' e' e''>8.-> r4 r16 |
    <c c' c'' d' d'' e g>4-> r4 <c' c'' e g>8.-> r4 r16 |
    <b d' e' e'' g g' g''>4-> r4 <b b' d' g' g''>8.-> r4 r16
  }
      \new Voice { \voiceTwo
    a''16-. e''16-. c''16-. a'16-. e''16-. c''16-. a'16-. e''16-. a''16-. e''16-. c''16-. a'16-. c''16-. e''16-. c''16-. a'16-. |
    e''16-. c''16-. a'16-. f'16-. c''16-. a'16-. f'16-. c''16-. e''16-. c''16-. a'16-. f'16-. a'16-. c''16-. a'16-. f'16-. |
    c''16-. g'16-. e'16-. c'16-. g'16-. e'16-. c'16-. g'16-. c''16-. g'16-. e'16-. c'16-. e'16-. g'16-. e'16-. c'16-. |
    g''16-. d''16-. b'16-. g'16-. d''16-. b'16-. g'16-. d''16-. g''16-. d''16-. b'16-. g'16-. b'16-. d''16-. b'16-. g'16-.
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
    \sustainOn <a a,>8 <a a,>8 <a a'>8 <e e'>8 <a a,>8 <a a'>8 <e e'>8 <a a'>8 \sustainOff |
    \sustainOn <f f,>8 <f f,>8 <f f'>8 <c c'>8 <f f,>8 <f f'>8 <c c'>8 <f f'>8 \sustainOff |
    \sustainOn <c c'>8 <c c'>8 <c' c''>8 <g g'>8 <c c'>8 <c' c''>8 <g g'>8 <c' c''>8 \sustainOff |
    \sustainOn <g g,>8 <g g,>8 <g g'>8 <d d'>8 <g g,>8 <g g'>8 <d d'>8 <g g'>8 \sustainOff
  }
      \new Voice { \voiceTwo
    r1 |
    <f, f,,>2 r2 |
    r1 |
    <g, g,,>2 r2
  }
    >>
  }
}

\markup { \bold "3. Rise" }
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
    <a a' a'' c' c'' e'>4-> r4 <a a' a'' c' e'>8.-> r4 r16 |
    <a c' c'' e' e'' f f'>4-> r4 <a a' c' e' e''>8.-> r4 r16 |
    <c c' c'' d' d'' e g>4-> r4 <c' c'' e g g'>8.-> r4 r16 |
    <b b' d' g g' g''>4-> r4 <b d' e e' g' g''>8.-> r4 r16
  }
      \new Voice { \voiceTwo
    a''16-. e''16-. c''16-. a'16-. e''16-. c''16-. a'16-. e''16-. a''16-. e''16-. c''16-. a'16-. c''16-. e''16-. c''16-. a'16-. |
    e''16-. c''16-. a'16-. f'16-. c''16-. a'16-. f'16-. c''16-. e''16-. c''16-. a'16-. f'16-. a'16-. c''16-. a'16-. f'16-. |
    c''16-. g'16-. e'16-. c'16-. g'16-. e'16-. c'16-. g'16-. c''16-. g'16-. e'16-. c'16-. e'16-. g'16-. e'16-. c'16-. |
    g''16-. d''16-. b'16-. g'16-. d''16-. b'16-. g'16-. d''16-. g''16-. d''16-. b'16-. g'16-. b'16-. d''16-. b'16-. g'16-.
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
    \sustainOn <a a,>8 <a a,>8 <a a'>8 <e e'>8 <a a,>8 <a a'>8 <e e'>8 <a a'>8 \sustainOff |
    \sustainOn <f f,>8 <f f,>8 <f f'>8 <c c'>8 <f f,>8 <f f'>8 <c c'>8 <f f'>8 \sustainOff |
    \sustainOn <c c'>8 <c c'>8 <c' c''>8 <g g'>8 <c c'>8 <c' c''>8 <g g'>8 <c' c''>8 \sustainOff |
    \sustainOn <g g,>8 <g g,>8 <g g'>8 <d d'>8 <g g,>8 <g g'>8 <d d'>8 <g g'>8 \sustainOff
  }
      \new Voice { \voiceTwo
    r1 |
    <f, f,,>2 r2 |
    r1 |
    <g, g,,>2 r2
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
