# ROADMAP — genetrellis

## Known limitations

- **More than two loci is untested.** The gamete/combination algorithm doesn't
  hard-code "one or two loci" anywhere, so a genotype like `"AaBbCc"` likely
  works, but it isn't part of the agreed scope, has no gallery example or
  regression case, and the phenotype-color palette (4 curated colors, then a
  generated hue) hasn't been checked for readability past 4 categories.
- No validation of malformed input (mismatched loci count between parents,
  odd-length genotype strings, non-letter characters) — trusts well-formed
  calls, consistent with this author's other packages.

## Before publishing to Typst Universe

- [ ] **Review by someone with a biology background** — notation (uppercase =
  dominant, `A_`/`aa` genotype shorthand for unlabeled phenotypes), the
  monohybrid/dihybrid terminology, and whether anything is missing that a
  biology teacher would expect. Not the author's subject, unlike the other
  packages.
- [ ] Confirm the name `genetrellis` is free in the Typst package index.
- [x] Create the GitHub repository `13Stokes31/genetrellis`, push. (2026-07-21)
- [ ] Manual pass on `TESTING.md`.
- [ ] Submit a PR to `typst/packages` (`packages/preview/genetrellis/0.1.0/`).
