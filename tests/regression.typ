// Regression battery for genetrellis.
// Compile-only check: `typst compile --root .. tests/regression.typ out.pdf`
// must succeed and each page must match the expected result in the comment.
#import "../lib.typ": punnett
#set page(width: auto, height: auto, margin: 1cm)
#set text(9pt)

// 1. monohybrid, defaults (lang: en)     → 1 AA : 2 Aa : 1 aa, 3 A_ : 1 aa
#punnett(parent1: "Aa", parent2: "Aa")
#pagebreak()

// 2. monohybrid, Spanish + labels        → 3 Flor roja : 1 Flor blanca
#punnett(
  parent1: "Aa", parent2: "Aa", lang: "es",
  labels: (A: (dominant: "Flor roja", recessive: "Flor blanca")),
)
#pagebreak()

// 3. testcross (Aa x aa)                 → 2 Aa : 2 aa, 2 A_ : 2 aa
#punnett(parent1: "Aa", parent2: "aa", lang: "es")
#pagebreak()

// 4. homozygous x heterozygous (AA x Aa) → 2 AA : 2 Aa, all dominant (4 A_)
#punnett(parent1: "AA", parent2: "Aa", lang: "es")
#pagebreak()

// 5. homozygous x homozygous (AA x aa)   → 4 Aa, all dominant (1 A_)
#punnett(parent1: "AA", parent2: "aa", lang: "es")
#pagebreak()

// 6. dihybrid, defaults                  → 9:3:3:1 genotype-shorthand phenotypes
#punnett(parent1: "AaBb", parent2: "AaBb")
#pagebreak()

// 7. dihybrid, with labels
#punnett(
  parent1: "AaBb", parent2: "AaBb", lang: "es",
  labels: (
    A: (dominant: "Semilla lisa", recessive: "Semilla rugosa"),
    B: (dominant: "Semilla amarilla", recessive: "Semilla verde"),
  ),
)
#pagebreak()

// 8. dihybrid testcross (AaBb x aabb)    → 1:1:1:1, four distinct phenotypes
#punnett(parent1: "AaBb", parent2: "aabb", lang: "es")
#pagebreak()

// 9. highlight: false                    → plain table, no cell fill
#punnett(parent1: "Aa", parent2: "Aa", highlight: false)
