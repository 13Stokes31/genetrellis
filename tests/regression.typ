// Regression battery for genetrellis.
//   typst compile --root . tests/regression.typ tests/regression.pdf
// The asserts below check the computed gametes and ratios, so a wrong result
// fails the compile. The pages after them are for eyeballing layout and color
// (see TESTING.md).
#import "../lib.typ": punnett, _cross, _gametes, _split-loci
#set page(width: auto, height: auto, margin: 1cm)
#set text(9pt)

#let ratio(tally) = tally.keys.zip(tally.counts)
#let check(p1, p2, geno, pheno, labels: (:)) = {
  let c = _cross(p1, p2, labels)
  assert.eq(ratio(c.geno), geno)
  assert.eq(ratio(c.pheno), pheno)
}

#assert.eq(_gametes(_split-loci("Aa", "p")).map(g => g.join()), ("A", "a"))
#assert.eq(_gametes(_split-loci("AaBb", "p")).map(g => g.join()), ("AB", "Ab", "aB", "ab"))

#check("Aa", "Aa", (("AA", 1), ("Aa", 2), ("aa", 1)), (("A_", 3), ("aa", 1)))
// Allele order inside a locus doesn't matter.
#check("aA", "Aa", (("AA", 1), ("Aa", 2), ("aa", 1)), (("A_", 3), ("aa", 1)))
// Ratios are reduced: a testcross is 1:1, not 2:2.
#check("Aa", "aa", (("Aa", 1), ("aa", 1)), (("A_", 1), ("aa", 1)))
#check("AA", "Aa", (("AA", 1), ("Aa", 1)), (("A_", 1),))
#check("AA", "aa", (("Aa", 1),), (("A_", 1),))
#check(
  "AaBb", "AaBb",
  (
    ("AABB", 1), ("AABb", 2), ("AaBB", 2), ("AaBb", 4), ("AAbb", 1),
    ("Aabb", 2), ("aaBB", 1), ("aaBb", 2), ("aabb", 1),
  ),
  (("A_B_", 9), ("A_bb", 3), ("aaB_", 3), ("aabb", 1)),
)
#check(
  "AaBb", "aabb",
  (("AaBb", 1), ("Aabb", 1), ("aaBb", 1), ("aabb", 1)),
  (("A_B_", 1), ("A_bb", 1), ("aaB_", 1), ("aabb", 1)),
)
// Labels: " / " separator, and shorthand for the locus left unlabeled.
#check(
  "RrYy", "RrYy",
  (
    ("RRYY", 1), ("RRYy", 2), ("RrYY", 2), ("RrYy", 4), ("RRyy", 1),
    ("Rryy", 2), ("rrYY", 1), ("rrYy", 2), ("rryy", 1),
  ),
  (("Lisa / Y_", 9), ("Lisa / yy", 3), ("Rugosa / Y_", 3), ("Rugosa / yy", 1)),
  labels: (R: (dominant: "Lisa", recessive: "Rugosa")),
)
// Non-ASCII letters.
#check("Ññ", "Ññ", (("ÑÑ", 1), ("Ññ", 2), ("ññ", 1)), (("Ñ_", 3), ("ññ", 1)))

// Text labels can coincide without describing the same dominance pattern.
#let overlapping = (
  A: (dominant: "Liso", recessive: "Liso / oscuro"),
  B: (dominant: "oscuro / grande", recessive: "grande"),
)
#let labeled = _cross("AaBb", "AaBb", overlapping)
#assert.eq(labeled.pheno.counts, (9, 3, 3, 1))
#assert.eq(labeled.pheno.keys.first(), "Liso / oscuro / grande (A_B_)")
#assert.eq(labeled.pheno.keys.last(), "Liso / oscuro / grande (aabb)")
#let same = _cross("Aa", "Aa", (A: (dominant: "Liso", recessive: "Liso")))
#assert.eq(ratio(same.pheno), (("Liso (A_)", 3), ("Liso (aa)", 1)))

// 1. monohybrid, defaults (lang: en)     → 1 AA : 2 Aa : 1 aa, 3 A_ : 1 aa
#punnett(parent1: "Aa", parent2: "Aa")
#pagebreak()

// 2. monohybrid, Spanish + labels        → 3 Flor roja : 1 Flor blanca
#punnett(
  parent1: "Aa", parent2: "Aa", lang: "es",
  labels: (A: (dominant: "Flor roja", recessive: "Flor blanca")),
)
#pagebreak()

// 3. testcross (Aa x aa)                 → 1 Aa : 1 aa, 1 A_ : 1 aa
#punnett(parent1: "Aa", parent2: "aa", lang: "es")
#pagebreak()

// 4. homozygous x heterozygous (AA x Aa) → 1 AA : 1 Aa, phenotype just "A_"
#punnett(parent1: "AA", parent2: "Aa", lang: "es")
#pagebreak()

// 5. homozygous x homozygous (AA x aa)   → just "Aa" and "A_", no numbers
#punnett(parent1: "AA", parent2: "aa", lang: "es")
#pagebreak()

// 6. dihybrid, defaults                  → 9 A_B_ : 3 A_bb : 3 aaB_ : 1 aabb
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
#pagebreak()

// 10. surrounded by text                 → its own block, not glued to the text
Text before.
#punnett(parent1: "Aa", parent2: "Aa")
Text after.

// 11. overlapping labels keep the four phenotype colors and the 9:3:3:1 ratio.
#pagebreak()
#punnett(parent1: "AaBb", parent2: "AaBb", labels: overlapping, lang: "es")
