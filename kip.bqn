# Shows 𝕩 in a terminal with Kitty image protocol support
# 𝕨 configures number of rows & columns of the output region
{
  "𝕩 rank must be 2 or 3"                 !⊑∊⟜2‿3=𝕩
  "𝕩 must not have dimensions =0"         !∧´0<≢𝕩
  "last axis of 𝕩 must be ≤4"             !4≥⊢´≢𝕩 (⊢⥊˜(3⥊1)»˜≢)↩
  "𝕩 must consist of numbers"             !∧´⥊1=•Type¨𝕩
  "𝕩 must consist of integers"            !∧´⥊0=1|𝕩
  "elements of 𝕩 must be in range [0;255]"!∧´⥊(𝕩≥0)∧𝕩≤255
  "𝕨 rank must be 0 or 1"                 !1≥=𝕨
  "𝕨 size must be ≤2"                     !2≥≠𝕨
  "𝕨 must consist of numbers or ∘"        !∧´⥊({∘}˙⊸=∨1=•Type)¨𝕨
  s ← ∾(','∾⊣∾'='∾•Fmt∘⊢)´¨({∘}≠⊢´)¨⊸/"rc"⋈¨(𝕨⊣⟨⟩)»∘‿∘
  m ← ∾"vsf"(','∾⊣∾'='∾•Fmt∘⊢)¨×⟜8⌾(⊑⌽)≢𝕩
  c ← ∾⟨⥊"Aa"+⌜↕26,'0'+↕10,"+/"⟩
  d ← '='¨⌾((-3|-≠⥊𝕩)↑⊢)⥊c⊏˜(64⋆⌽↕4)(64|⌊∘÷⌜˜)+´˘(256⋆⌽↕3)×⎉1↑‿3⥊𝕩
  •Out∾⟨@+27,"_Ga=T",s,m,';',d,@+27,'\'⟩
@}
