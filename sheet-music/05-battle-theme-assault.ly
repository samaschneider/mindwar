\version "2.24.4"

\header {
  title = "MINDWAR - Battle Theme"
  subtitle = "Assault"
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
  \key a \minor
  \time 4/4
}

upper = \absolute {
  \clef treble
  \global
  \tempo 4 = 118
  \mp
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <a a' c' e' e''>4 r4 <a' c' c'' e'>8. r4 r16 |
    <a c' d'' e' f>4 r4 <a a' c' e'>8. r4 r16 |
    <a c'' d d' f>4 r4 <a d' f g'>8. r4 r16 |
    <b b' e e' g>4 r4 <b e' g>8. r4 r16
      }
      \new Voice { \voiceTwo
    a''16 e''16 c''16 a'16 e''16 c''16 a'16 e''16 a''16 e''16 c''16 a'16 c''16 e''16 c''16 a'16 |
    e''16 c''16 a'16 f'16 c''16 a'16 f'16 c''16 e''16 c''16 a'16 f'16 a'16 c''16 a'16 f'16 |
    d''16 a'16 f'16 d'16 a'16 f'16 d'16 a'16 d''16 a'16 f'16 d'16 f'16 a'16 f'16 d'16 |
    e''16 b'16 g'16 e'16 b'16 g'16 e'16 b'16 e''16 b'16 g'16 e'16 g'16 b'16 g'16 e'16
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
    a,8 a,8 a8 e8 a,8 a8 e8 a8 |
    f,8 f,8 f8 c8 f,8 f8 c8 f8 |
    d,8 d,8 d8 a,8 d,8 d8 a,8 d8 |
    e,8 e,8 e8 b,8 e,8 e8 b,8 e8
      }
      \new Voice { \voiceTwo
    r1 |
    f,,2 r2 |
    r1 |
    e,,2 r2
      }
    >>
  }
}

\score {
  \new PianoStaff \with { instrumentName = "Piano" } <<
    \new ChordNames \chordmode { a1:m f1:maj7 d1:m e1:m }
    \new Staff = "upper" \upper
    \new Staff = "lower" \lower
  >>
  \layout { }
  \midi { }
}

\markup { \italic "4-bar loop - repeat ad lib." }
