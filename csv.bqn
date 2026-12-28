# A forgiving CSV parser, for parsing cells like a"b
# Works with matrices instead of nested lists

FromString‿ToString‿FromLines‿ToLines⇐

dq‿cm‿nl ← control ← ∾⍟(≡-1˙)(""","∾@+10)⍟(0=≠)•args

FromString ← {𝕊⁼:ToString𝕩;
  [q,c,r] ← control=⌜𝕩
  d ← 0⊑⟜[1‿2‿0,1‿1‿0,2‿0‿2]∘⋈`q+2×c∨r
  m ← q¬⊸∨q∧(d=1)∨q»⊸∧d=2
  b ← m/q¬⊸∧d=0
  e ← (1++´b)↑⊔⟜(m/𝕩)(+`×¬)⊸-b
  v ← e⊔˜¯1⊸«⊸⌈(+`×¬)⊸-0∾b/m/r
  >↑¨⟜v⌈´≠¨v
}

ToCell   ← (dq∾(1+dq=⊢)⊸/∾dq˙)⍟(∨´control∊⊢)
ToString ← {𝕊⁼:FromString𝕩;∾⥊(nl«·⥊cm≍˘⊢)˘ToCell¨𝕩}

FromLines ← {𝕊⁼:ToLines𝕩;FromString∾⥊𝕩≍˘nl}
ToLines   ← {𝕊⁼:FromLines𝕩;(+`×¬)⊸-∘=⟜nl⊸⊔ToString𝕩}
