// =============================================================================
//  genetrellis · Punnett squares for classic Mendelian genetics crosses
//
//  Monohybrid and dihybrid crosses (the algorithm generalizes to any number of
//  loci). A genotype is written as concatenated locus pairs, each locus two
//  same-letter characters whose case marks dominance: "Aa" (one locus, one
//  trait) or "AaBb" (two loci, two independently assorting traits).
//
//  No CeTZ dependency — the square is a plain Typst table().
//  Public API in English; rendered text localizable via `lang` ("en" default,
//  "es").
// =============================================================================

#let _i18n = (
  en: (genotypes: "Genotypes:", phenotypes: "Phenotypes:"),
  es: (genotypes: "Genotipos:", phenotypes: "Fenotipos:"),
)

#let _is-upper(c) = c == upper(c) and c != lower(c)

#let _split-loci(genotype) = {
  let n = int(genotype.len() / 2)
  range(n).map(i => (genotype.at(2 * i), genotype.at(2 * i + 1)))
}

#let _gametes(genotype) = {
  let combos = ("",)
  for locus in _split-loci(genotype) {
    let next = ()
    for c in combos {
      for a in locus {
        next.push(c + a)
      }
    }
    combos = next
  }
  combos
}

#let _combine-locus(a, b) = {
  if _is-upper(a) and not _is-upper(b) { a + b }
  else if _is-upper(b) and not _is-upper(a) { b + a }
  else { a + b }
}

#let _combine(g1, g2) = {
  range(g1.len()).map(i => _combine-locus(g1.at(i), g2.at(i))).join("")
}

// Array of (item, count), in first-seen order.
#let _tally(items) = {
  let keys = ()
  let counts = ()
  for item in items {
    let idx = keys.position(k => k == item)
    if idx == none {
      keys.push(item)
      counts.push(1)
    } else {
      counts.at(idx) = counts.at(idx) + 1
    }
  }
  (keys: keys, counts: counts)
}

#let _pheno-label(genotype, n-loci, labels) = {
  range(n-loci).map(i => {
    let a = genotype.at(2 * i)
    let b = genotype.at(2 * i + 1)
    let letter = upper(a)
    let dominant = _is-upper(a) or _is-upper(b)
    let entry = labels.at(letter, default: none)
    if entry != none {
      if dominant { entry.dominant } else { entry.recessive }
    } else {
      if dominant { letter + "_" } else { lower(letter) + lower(letter) }
    }
  }).join(" / ")
}

#let _color-for(k) = {
  let palette = (rgb("#2e5fa3"), rgb("#c0392b"), rgb("#2b8a3e"), rgb("#c9950a"))
  if k < palette.len() { palette.at(k) } else { color.hsl(calc.rem(k * 137.5, 360) * 1deg, 62%, 45%) }
}

#let punnett(
  parent1: "Aa",
  parent2: "Aa",
  labels: (:),
  highlight: true,
  lang: "en",
) = {
  let t = _i18n.at(lang)
  let n-loci = int(parent1.len() / 2)
  let g1 = _gametes(parent1)
  let g2 = _gametes(parent2)
  let grid = g1.map(a => g2.map(b => _combine(a, b)))
  let flat = grid.flatten()

  let geno = _tally(flat)
  let pheno = _tally(flat.map(gt => _pheno-label(gt, n-loci, labels)))
  let pheno-color(p) = _color-for(pheno.keys.position(k => k == p))

  let ncols = g2.len() + 1
  let cells = ([],)
  for b in g2 { cells.push(strong[#b]) }
  for (i, a) in g1.enumerate() {
    cells.push(strong[#a])
    for j in range(g2.len()) {
      let gt = grid.at(i).at(j)
      let fill = if highlight { pheno-color(_pheno-label(gt, n-loci, labels)).transparentize(80%) } else { none }
      cells.push(table.cell(fill: fill)[#gt])
    }
  }

  let square = table(
    columns: ncols,
    align: center + horizon,
    stroke: 0.5pt + luma(60%),
    ..cells,
  )

  let fmt-ratio(tally) = {
    range(tally.keys.len()).map(i => [#tally.counts.at(i) #tally.keys.at(i)]).join([ : ])
  }

  square
  v(0.3cm)
  [*#t.genotypes* #fmt-ratio(geno)]
  linebreak()
  [*#t.phenotypes* #fmt-ratio(pheno)]
}
