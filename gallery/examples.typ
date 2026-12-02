// Source for the README gallery images. Render with:
//   typst compile --root . --format png --ppi 150 gallery/examples.typ "gallery/g{p}.png"
#import "../lib.typ": punnett
#set page(width: auto, height: auto, margin: 8pt, fill: white)
#set text(10pt)

// g1 — monohybrid, with phenotype labels (flower color)
#punnett(
  parent1: "Aa", parent2: "Aa", lang: "es",
  labels: (A: (dominant: "Flor roja", recessive: "Flor blanca")),
)
#pagebreak()

// g2 — monohybrid, no labels (raw genotype/phenotype shorthand)
#punnett(parent1: "Aa", parent2: "Aa", lang: "es")
#pagebreak()

// g3 — dihybrid, with phenotype labels
#punnett(
  parent1: "AaBb", parent2: "AaBb", lang: "es",
  labels: (
    A: (dominant: "Semilla lisa", recessive: "Semilla rugosa"),
    B: (dominant: "Semilla amarilla", recessive: "Semilla verde"),
  ),
)
#pagebreak()

// g4 — highlight: false
#punnett(parent1: "Aa", parent2: "aa", lang: "es", highlight: false)
