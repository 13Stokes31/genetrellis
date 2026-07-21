# TESTING — genetrellis

Manual verification checklist. Automated coverage is the compile-only battery
in `tests/regression.typ`; this file is for the things a human should eyeball
— and, importantly, for a **biology-terminology review** the author can't do
alone (see `ROADMAP.md`).

Render the battery with:

```sh
typst compile --root .. tests/regression.typ tests/regression.pdf
```

Then check, page by page:

- [ ] **Monohybrid, defaults** — 2×2 square; genotypes `1 AA : 2 Aa : 1 aa`;
  phenotypes `3 A_ : 1 aa`; English labels ("Genotypes:"/"Phenotypes:").
- [ ] **Monohybrid, Spanish + labels** — same square; phenotype line reads
  `3 Flor roja : 1 Flor blanca`; labels in Spanish ("Genotipos:"/"Fenotipos:").
- [ ] **Testcross (`Aa` × `aa`)** — genotypes `2 Aa : 2 aa`; phenotypes
  `2 A_ : 2 aa`.
- [ ] **`AA` × `Aa`** — genotypes `2 AA : 2 Aa`; phenotypes all dominant
  (`4 A_`), no recessive cell highlighted.
- [ ] **`AA` × `aa`** — all four cells `Aa`; phenotypes `4 A_` (or the label).
- [ ] **Dihybrid, defaults** — 4×4 square; genotype tally sums to 16; phenotype
  tally is the classic `9:3:3:1` (as shorthand codes without labels).
- [ ] **Dihybrid, with labels** — same square; phenotype line uses the given
  trait names, e.g. `9 Semilla lisa / Semilla amarilla : 3 … : 3 … : 1 …`.
- [ ] **Dihybrid testcross (`AaBb` × `aabb`)** — four phenotype categories,
  each `1` (a `1:1:1:1` ratio, not `9:3:3:1`).
- [ ] **`highlight: false`** — no cell background color, still framed/bordered.
- [ ] **Cell colors** — in the dihybrid cases, each distinct phenotype gets its
  own consistent color across the whole square (not per-cell random).

## Terminology review (biology)

- [ ] "Monohybrid"/"dihybrid" cross, "genotype"/"phenotype" — correct terms for
  what's being taught in secondary/early undergraduate biology.
- [ ] Uppercase = dominant, lowercase = recessive of the same letter — standard
  convention, no caveat missing.
- [ ] `"A_"` for "dominant phenotype, second allele unspecified" and `"aa"` for
  homozygous recessive — matches what's written on a blackboard, or is there a
  more usual shorthand?
- [ ] Anything a biology class would expect that's missing (e.g. a specific
  worked example, incomplete dominance / codominance — out of scope on
  purpose, see `ROADMAP.md`, but flag if that's actually expected).

## Gallery

- [ ] `gallery/g1.png … g4.png` match the current output after any code change:
  `typst compile --root .. --format png --ppi 150 gallery/examples.typ gallery/g{p}.png`
