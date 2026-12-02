// Calls that must be REJECTED with a clear message. Typst can't catch a failed
// assert, so each case is compiled on its own and has to fail. See TESTING.md.
#import "../lib.typ": punnett
#let cases = (
  () => punnett(parent1: "Aa", parent2: "AaBb"), // different number of loci
  () => punnett(parent1: "AaBb", parent2: "Aa"),
  () => punnett(parent1: "Aa", parent2: "Bb"), // different loci
  () => punnett(parent1: "Aab", parent2: "Aa"), // odd length
  () => punnett(parent1: "", parent2: "Aa"), // empty
  () => punnett(parent1: "Ab", parent2: "Ab"), // a pair that is not one locus
  () => punnett(parent1: "A1", parent2: "A1"), // not letters
  () => punnett(parent1: "AaAa", parent2: "AaAa"), // repeated locus
  () => punnett(labels: (a: (dominant: "x", recessive: "y"))), // lowercase key
  () => punnett(labels: (A: (dominant: "x"))), // incomplete label
  () => punnett(lang: "fr"), // unknown language
)
#(cases.at(int(sys.inputs.case)))()
