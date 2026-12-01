\version "2.24.4"

\header {
  title = "MINDWAR - Final Battle"
  subtitle = "Breaking Sky"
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
  \tempo 4 = 126
  \mf
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    <a d d' d'' d''' f g' g''>4-> r4 <a d' d'' d''' f>8.-> r4 r16 |
    <a' a'' bes bes' bes'' bes, d f>4-> r4 <bes bes' c'' c''' d f>8.-> r4 r16 |
    <bes, c'' c''' d g g' g'' g,>4-> r4 <a' a'' bes, d g g'>8.-> r4 r16 |
    <a a' a'' a, cis d'' d''' e>4-> r4 <a a' cis e g' g''>8.-> r4 r16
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

lower = \absolute {
  \clef bass
  \global
  \repeat volta 2 {
    <<
      \new Voice { \voiceOne
    \sustainOn <d d,>8 <d d'>8 <a a,>8 <d d'>8 <d d,>8 <a a,>8 <d d'>8 <d d,>8 \sustainOff |
    \sustainOn <bes, bes,,>8 <bes bes,>8 <f f,>8 <bes bes,>8 <bes, bes,,>8 <f f,>8 <bes bes,>8 <bes, bes,,>8 \sustainOff |
    \sustainOn <g g,>8 <g g'>8 <d d'>8 <g g'>8 <g g,>8 <d d'>8 <g g'>8 <g g,>8 \sustainOff |
    \sustainOn <a, a,,>8 <a a,>8 <e e,>8 <a a,>8 <a, a,,>8 <e e,>8 <a a,>8 <a, a,,>8 \sustainOff
      }
      \new Voice { \voiceTwo
    r1 |
    <bes,, bes,,,>2 r2 |
    r1 |
    <a,, a,,,>2 r2
      }
    >>
  }
}

\score {
  \new PianoStaff \with { instrumentName = "Piano" } <<
    \new ChordNames \chordmode { d1:m bes1 g1:m a1 }
    \new Staff = "upper" \upper
    \new Staff = "lower" \lower
  >>
  \layout { }
  \midi { }
}

\markup { \italic "4-bar loop - repeat ad lib. Advanced piano arrangement." }
