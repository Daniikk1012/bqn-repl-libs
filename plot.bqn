# Functions accept a single array or a list of arrays, one for each set of data
# Each array is either a list for series, or an array of shape n‿2 for points

# This file only works with CBQN because of the •SH extension that allows to
# pass strings as stdin to a program

Points‿Lines⇐

lf ← @+10
title ← "set title 'Plot'"∾lf
Norm ← ⋈⍟(2-2⌊≡)
Titles ← {Norm 𝕨⊣("data "∾•Fmt)¨↕≠Norm 𝕩}
Data ← ∾·(lf∾˜'e'∾˜·∾(<lf∾˜·∾(' '∾·'¯'⊸=⊸(@+(⊣×'-'-@˙)+¬⊸×⟜(-⟜@))•Fmt)¨)˘)¨Norm
Show ← {𝕊s: {stdin⇐s}•SH"gnuplot"‿"--persist"}

Points ← {
  s  ← title
  s ∾↩ "plot "∾(∾("'-' title '"∾⊢∾"',"˙)¨𝕨 Titles 𝕩)∾lf
  s ∾↩ Data 𝕩
  Show s
}

Lines ← {
  s  ← title
  s ∾↩ "plot "∾(∾("'-' with lines title '"∾⊢∾"',"˙)¨𝕨 Titles 𝕩)∾lf
  s ∾↩ Data 𝕩
  Show s
}
