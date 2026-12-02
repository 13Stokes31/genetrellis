// =============================================================================
//  genetrellis · Punnett squares for classic Mendelian genetics crosses
//
//  Monohybrid and dihybrid crosses (the algorithm generalizes to any number of
//  loci). A genotype is written as concatenated locus pairs, each locus two
//  same-letter characters whose case marks dominance: "Aa" (one locus, one
//  trait) or "AaBb" (two loci, two independently assorting traits).
//
//  Internally a genotype is an array of loci, each locus an (allele, allele)
//  pair with the dominant allele first.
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
#let _is-letter(c) = upper(c) != lower(c)

// Dominant allele first.
#let _order-locus(a, b) = if _is-upper(b) and not _is-upper(a) { (b, a) } else { (a, b) }

// Validates a genotype string and splits it into loci.
#let _split-loci(genotype, name) = {
  assert(type(genotype) == str, message: name + " must be a string like \"Aa\" or \"AaBb\"")
  let cs = genotype.clusters()
  assert(
    cs.len() > 0 and calc.even(cs.len()),
    message: name + " \"" + genotype + "\" must have two alleles per locus (\"Aa\", \"AaBb\")",
  )
  let loci = range(int(cs.len() / 2)).map(i => {
    let (a, b) = (cs.at(2 * i), cs.at(2 * i + 1))
    assert(
      _is-letter(a) and _is-letter(b) and upper(a) == upper(b),
      message: name + " \"" + genotype + "\": \"" + a + b + "\" is not a locus; "
        + "both alleles must be the same letter (\"AA\", \"Aa\" or \"aa\")",
    )
    _order-locus(a, b)
  })
  let letters = loci.map(l => upper(l.first()))
  assert(
    letters.dedup().len() == letters.len(),
    message: name + " \"" + genotype + "\" repeats a locus letter",
  )
  loci
}

// Every gamete as an array of alleles, one per locus.
#let _gametes(loci) = {
  let combos = ((),)
  for locus in loci {
    let next = ()
    for c in combos {
      for a in locus {
        next.push(c + (a,))
      }
    }
    combos = next
  }
  combos
}

#let _combine(g1, g2) = g1.zip(g2).map(((a, b)) => _order-locus(a, b))

#let _geno-str(loci) = loci.map(l => l.join()).join()

#let _pheno-key(loci) = loci.map(l => _is-upper(l.first()))

// (keys, counts) in first-seen order, counts reduced to lowest terms.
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
  let d = counts.fold(0, calc.gcd)
  (keys: keys, counts: counts.map(c => calc.quo(c, d)))
}

// Unlabeled loci use genotype shorthand ("A_" dominant, "aa" recessive). With
// no labels at all the shorthand is written together ("A_B_"); as soon as one
// locus has a text label the parts are separated by " / ".
#let _pheno-label(loci, labels) = {
  let parts = loci.map(((a, b)) => {
    let entry = labels.at(upper(a), default: none)
    if entry != none {
      if _is-upper(a) { entry.dominant } else { entry.recessive }
    } else {
      if _is-upper(a) { a + "_" } else { a + b }
    }
  })
  let any-label = loci.any(l => upper(l.first()) in labels)
  parts.join(if any-label { " / " } else { "" })
}

// The whole computation, without any drawing: gametes of each parent, the
// grid of offspring genotypes, and the reduced genotype/phenotype tallies.
#let _cross(parent1, parent2, labels) = {
  let l1 = _split-loci(parent1, "parent1")
  let l2 = _split-loci(parent2, "parent2")
  let letters = l1.map(l => upper(l.first()))
  assert(
    letters == l2.map(l => upper(l.first())),
    message: "parent1 \"" + parent1 + "\" and parent2 \"" + parent2
      + "\" must list the same loci in the same order",
  )
  for (key, entry) in labels {
    assert(
      key in letters,
      message: "labels: \"" + key + "\" is not a locus of this cross; "
        + "use the uppercase letter (" + letters.join(", ") + ")",
    )
    assert(
      type(entry) == dictionary and "dominant" in entry and "recessive" in entry,
      message: "labels: \"" + key + "\" needs both `dominant` and `recessive`",
    )
  }
  let g1 = _gametes(l1)
  let g2 = _gametes(l2)
  let grid = g1.map(a => g2.map(b => _combine(a, b)))
  let flat = grid.join()
  let patterns = flat.map(_pheno-key)
  let pheno = _tally(patterns)
  let representatives = pheno.keys.map(key => flat.at(patterns.position(p => p == key)))
  let captions = representatives.map(gt => _pheno-label(gt, labels))
  let display = captions.zip(representatives).map(((caption, gt)) => {
    if captions.filter(c => c == caption).len() > 1 {
      caption + " (" + _pheno-label(gt, (:)) + ")"
    } else { caption }
  })
  (
    g1: g1,
    g2: g2,
    grid: grid,
    geno: _tally(flat.map(_geno-str)),
    pheno: (keys: display, counts: pheno.counts),
    pheno-keys: pheno.keys,
  )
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
  assert(
    lang in _i18n,
    message: "lang \"" + lang + "\" is not supported; use one of: " + _i18n.keys().join(", "),
  )
  let t = _i18n.at(lang)
  let (g1, g2, grid, geno, pheno, pheno-keys) = _cross(parent1, parent2, labels)
  let pheno-color(gt) = {
    let key = _pheno-key(gt)
    _color-for(pheno-keys.position(k => k == key))
  }

  let cells = ([],)
  for b in g2 { cells.push(strong(b.join())) }
  for (i, a) in g1.enumerate() {
    cells.push(strong(a.join()))
    for gt in grid.at(i) {
      let fill = if highlight { pheno-color(gt).transparentize(80%) } else { none }
      cells.push(table.cell(fill: fill, _geno-str(gt)))
    }
  }

  let square = table(
    columns: g2.len() + 1,
    align: center + horizon,
    stroke: 0.5pt + luma(60%),
    ..cells,
  )

  // A single category has no ratio to show: just its name.
  let fmt-ratio(tally) = {
    if tally.keys.len() == 1 { return tally.keys.first() }
    tally.keys.zip(tally.counts).map(((k, n)) => [#n #k]).join([ : ])
  }

  block(breakable: false, {
    square
    v(0.3cm)
    [*#t.genotypes* #fmt-ratio(geno)]
    linebreak()
    [*#t.phenotypes* #fmt-ratio(pheno)]
  })
}
