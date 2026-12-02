# TESTING — genetrellis

Manual verification checklist: what is already DONE but a human should still
look at. Automated coverage is described first so it isn't repeated by hand.

## Automated (run after any change to `lib.typ`)

From the repository root:

```sh
# 1. Computed gametes and ratios (asserts) + the visual pages. Must compile.
typst compile --root . tests/regression.typ tests/regression.pdf

# 2. Malformed calls. Every case must print an "error: assertion failed: ..."
#    line; a "NOT REJECTED" line is a failure.
for i in $(seq 0 10); do
  if output=$(typst compile --root . --format pdf --input "case=$i" tests/invalid.typ /dev/null 2>&1); then
    echo "case $i: NOT REJECTED" >&2
    exit 1
  fi
  printf '%s\n' "$output" | grep -m1 '^error: assertion failed:' || exit 1
done
```

The asserts in `tests/regression.typ` already cover the numbers (1:2:1, 3:1,
1:1 testcross, 9:3:3:1, 1:1:1:1, allele order, overlapping labels, non-ASCII letters), so
the checklist below is only about what the pages look like.

## Visual pass on `tests/regression.pdf`

- [ ] **Page 1, monohybrid defaults** — 2×2 square, header row and column in
  bold, English "Genotypes:"/"Phenotypes:".
- [ ] **Page 2, Spanish + labels** — "Genotipos:"/"Fenotipos:", phenotype line
  `3 Flor roja : 1 Flor blanca`.
- [ ] **Page 3, testcross** — reads `1 Aa : 1 aa` and `1 A_ : 1 aa` (reduced,
  not 2:2); two colors.
- [ ] **Page 5, `AA` × `aa`** — a single category: the lines read just `Aa`
  and `A_`, with no number; all four cells the same color. Does that read
  well, or would "100 %" be clearer?
- [ ] **Page 6, dihybrid defaults** — 4×4 square; `9 A_B_ : 3 A_bb : 3 aaB_ :
  1 aabb`; each phenotype keeps one color across the whole square.
- [ ] **Page 7, dihybrid with labels** — phenotypes as
  `9 Semilla lisa / Semilla amarilla : 3 … : 3 … : 1 …`.
- [ ] **Page 8, dihybrid testcross** — `1:1:1:1`, four colors in rows.
- [ ] **Page 9, `highlight: false`** — no cell background, borders intact.
- [ ] **Page 10, surrounded by text** — "Text before." and "Text after." are
  separate paragraphs, not glued to the ratio lines.
- [ ] **Page 11, overlapping labels** — the two identical captions show `A_B_`
  and `aabb` in parentheses, and the corresponding cells use distinct colors.
- [ ] **In a real document** — place a square near the bottom of an A4 page:
  it must jump whole to the next page, never split from its ratios.

## Terminology review (biology)

- [ ] "Monohybrid"/"dihybrid" cross, "genotype"/"phenotype" — correct terms for
  what's being taught in secondary/early undergraduate biology.
- [ ] Uppercase = dominant, lowercase = recessive of the same letter — standard
  convention, no caveat missing.
- [ ] `A_` for "dominant phenotype, second allele unspecified" and `aa` for
  homozygous recessive; two loci written together as `A_B_` — matches what's
  written on a blackboard, or is `A–` / another shorthand more usual?
- [ ] A homozygous parent still gets two (identical) gamete columns, so the
  square is always 2×2 or 4×4 — is that how it is drawn in class?
- [ ] Missing inheritance patterns (incomplete dominance, codominance,
  sex-linked): acceptable to leave out of a first version? See the scope
  decision in `ROADMAP.md`.

## Gallery

- [ ] `gallery/g1.png … g4.png` match the current output after any code change
  (regenerated 2026-10-12):
  `typst compile --root . --format png --ppi 150 gallery/examples.typ "gallery/g{p}.png"`
