// Hoja para que un docente de Biología revise la notación y los resultados.
//   typst compile --root . tests/revision-biologia.typ tests/revision-biologia.pdf
#import "../lib.typ": punnett
#set page(paper: "a4", margin: 1.8cm, numbering: "1 / 1")
#set text(10pt, lang: "es")
#set par(justify: true)

#let caso(n, titulo, cuadro, preguntas) = block(breakable: false, width: 100%, {
  text(11pt, weight: "bold")[#n. #titulo]
  v(0.2em)
  cuadro
  v(0.2em)
  for p in preguntas [☐ #p \ ]
  v(0.8em)
})

#align(center, text(15pt, weight: "bold")[Cuadros de Punnett — revisión de Biología])

Estos cuadros los genera automáticamente una herramienta para preparar apuntes
y exámenes. Antes de publicarla necesito que alguien de Biología confirme que
*la notación y los resultados son los que se usan en clase* (4.º ESO /
Bachillerato). Basta con marcar cada casilla si está bien o anotar al lado qué
cambiarías. En todos los cuadros, un progenitor da las filas y el otro las
columnas; el color agrupa las casillas con el mismo fenotipo.

#v(0.5em)

#grid(columns: (1fr, 1fr), column-gutter: 1cm,
  caso(1, [Monohíbrido: `Aa` × `Aa`],
    punnett(parent1: "Aa", parent2: "Aa", lang: "es",
      labels: (A: (dominant: "Semilla amarilla", recessive: "Semilla verde"))),
    (
      [Proporciones genotípica 1 : 2 : 1 y fenotípica 3 : 1 correctas.],
      [El heterocigoto se escribe `Aa` (dominante primero).],
    )),
  caso(2, [Cruzamiento prueba: `Aa` × `aa`],
    punnett(parent1: "Aa", parent2: "aa", lang: "es"),
    (
      [Proporción 1 : 1 (simplificada, no 2 : 2).],
      [`A_` como «fenotipo dominante, segundo alelo sin determinar»: ¿se usa así, o es más habitual `A–` u otra forma?],
      [El progenitor `aa` aparece con dos gametos iguales (`a`, `a`): ¿se dibuja así en clase, o con una sola columna?],
    )),
)

#grid(columns: (1fr, 1fr), column-gutter: 1cm,
  caso(3, [Razas puras: `AA` × `aa`],
    punnett(parent1: "AA", parent2: "aa", lang: "es"),
    (
      [Toda la descendencia es `Aa` (1.ª ley, uniformidad).],
      [Al haber una sola clase no se pone número: ¿está bien así, o preferirías «100 %»?],
    )),
  caso(4, [Homocigoto × heterocigoto: `AA` × `Aa`],
    punnett(parent1: "AA", parent2: "Aa", lang: "es"),
    (
      [Genotipos 1 `AA` : 1 `Aa`; un único fenotipo.],
    )),
)

#caso(5, [Dihíbrido: `AaBb` × `AaBb` (sin nombres de carácter)],
  punnett(parent1: "AaBb", parent2: "AaBb", lang: "es"),
  (
    [Gametos `AB`, `Ab`, `aB`, `ab` y orden en que aparecen.],
    [Proporción fenotípica 9 : 3 : 3 : 1.],
    [Notación `A_B_`, `A_bb`, `aaB_`, `aabb` para los cuatro fenotipos.],
    [¿Es útil la línea de genotipos (1 : 2 : 2 : 4 : 1 : 2 : 1 : 2 : 1) o sobra?],
  ))

#caso(6, [Dihíbrido con los caracteres de Mendel],
  punnett(parent1: "AaBb", parent2: "AaBb", lang: "es", labels: (
    A: (dominant: "Lisa", recessive: "Rugosa"),
    B: (dominant: "Amarilla", recessive: "Verde"),
  )),
  (
    [Fenotipos escritos como «Lisa / Amarilla»: ¿se entiende, o mejor «lisa y amarilla»?],
  ))

#caso(7, [Cruzamiento prueba dihíbrido: `AaBb` × `aabb`],
  punnett(parent1: "AaBb", parent2: "aabb", lang: "es"),
  (
    [Proporción 1 : 1 : 1 : 1.],
    [El progenitor `aabb` aparece con cuatro gametos `ab` iguales: ¿aceptable, o debería reducirse a una sola columna?],
  ))

#block(breakable: false)[
  #text(11pt, weight: "bold")[Preguntas generales]

  ☐ Los términos «genotipos» y «fenotipos» son los adecuados para rotular las dos líneas. \
  ☐ La convención «misma letra, mayúscula = dominante, minúscula = recesivo» no necesita ninguna aclaración. \
  ☐ ¿Debería indicarse qué progenitor es cuál (♀ / ♂, o su genotipo) junto al cuadro? \
  ☐ ¿Los símbolos de los alelos deberían ir en cursiva (_A_, _a_)? \
  ☐ La herramienta *solo* cubre dominancia completa. ¿Echarías de menos herencia
  intermedia, codominancia (grupos sanguíneos) o herencia ligada al sexo hasta el
  punto de no usarla sin ellas?

  #v(0.5em)
  Otras observaciones:
  #v(3cm)
]
