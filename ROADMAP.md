# ROADMAP — genetrellis

The single list of what is still TO DO or to decide. What is done but needs a
human check lives in `TESTING.md`.

## Scope decisions (open)

- **Only complete dominance.** Incomplete dominance, codominance (e.g. ABO
  blood groups, which also needs multiple alleles) and sex-linked inheritance
  (`XᴬXᵃ` × `XᴬY`) are not supported: the notation "same letter, case =
  dominance" can't express them. They are usually taught right next to
  Mendel's laws in secondary school, so a biology teacher may expect them.
  To decide: leave them out of 0.1.0 (current state) and consider them for a
  later version, or hold the release for them.
- **More than two loci is allowed but not polished.** `"AaBbCc"` computes the
  right 27:9:9:3:9:3:3:1, but there is no gallery example, an 8×8 square is
  wide, and the genotype line gets very long (27 terms; 81 with four loci).
  To decide: cap at two loci with an explicit error, or keep it open.

## Possible improvements

- **Label the parents.** Nothing in the square says which parent is the rows
  and which the columns (nor ♀/♂); the top-left corner cell is empty. An
  optional pair of captions would help.
- **Color is the only cue for phenotype.** Fine for the usual 2–4 categories
  (curated palette); beyond that the generated hues haven't been checked for
  readability or color-blind safety.
- **Italic gene symbols.** Genetics typography usually sets allele symbols in
  italics; the square uses upright text.
- **`lang: auto`** — follow the document's `text.lang` instead of defaulting
  to English.

## Before publishing to Typst Universe

- [ ] **Review by someone with a biology background** — the checklist is in
  `TESTING.md` ("Terminology review"). Not the author's subject, unlike the
  other packages.
- [ ] Manual pass on the rest of `TESTING.md`.
- [x] Confirm `compiler = "0.14.0"` in `typst.toml`. The regression document,
  invalid-input tests, gallery and package import pass with 0.14.0 and 0.15.1.
- [ ] README links: `gallery/g*.png` and `ROADMAP.md` are relative, which
  breaks on Universe because those files don't ship in the package. Create
  the tag `v0.1.0` on the final commit and point the links at it (permalink,
  not `main`).
- [ ] Submit a PR to `typst/packages` (`packages/preview/genetrellis/0.1.0/`)
  with only `lib.typ`, `LICENSE`, `README.md` and `typst.toml`.
- [x] Name `genetrellis` is free in the package index, and no other Punnett
  square package exists. (checked 2026-10-12)
- [x] Create the GitHub repository `13Stokes31/genetrellis`, push. (2026-07-21)
