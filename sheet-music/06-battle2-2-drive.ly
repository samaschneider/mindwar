\version "2.24.4"

\header {
  title = "MINDWAR - Battle II"
  subtitle = "Drive"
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
  \tempo 4 = 124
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

lower = \absolute {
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

\score {
  \new PianoStaff \with { instrumentName = "Piano" } <<
    \new ChordNames \chordmode { d1:m bes1 f1 c1 }
    \new Staff = "upper" \upper
    \new Staff = "lower" \lower
  >>
  \layout { }
  \midi { }
}

\markup { \italic "4-bar loop - repeat ad lib. Advanced piano arrangement." }
