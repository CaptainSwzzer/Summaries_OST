#set text(font: "Ubuntu Sans", size: 8pt)
#set page(margin: 2cm)
#import "@preview/mannot:0.4.0": *
#import "@preview/lilaq:0.6.0" as lq
 
// Dokumentinfos
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[*Dokumentinfos*]
]
#box(
    width: 20%,
    fill: rgb("#6bae5b91"),
    inset: 5pt,
[*Theorie und Regeln*]
)
#box(
    width: 20%,
    fill: rgb("#c9c9c991"),
    inset: 5pt,
[*Beispiele*]
)
#box(
    width: 20%,
    fill: rgb("#94cef6d2"),
    inset: 5pt,
[*Beweise*]
 
)
 
// Aussagenlogik
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[1. *Aussagenlogik*]
]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: 1fr,
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Definition Aussage
      [Eine *Aussage* ist ein feststellender Satz, dem eindeutig einer der beiden Wahrheitswerte *wahr* oder *falsch* zugeordnet werden kann.],
    )
  }
)
 
// Symbole
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[1.1 *Symbole*]
]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: 1fr,
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Junktoren
      table(
        columns: (auto, auto), stroke: none,
        align: left,
        [*Negation:*], [$not A$ = "nicht A"],
        [*Konjunktion:*], [$A and B$ = "A und B"],
        [*Disjunktion:*], [$A or B$ = "A oder B"],
        [*Implikation:*], [$A arrow.r.double B$ = "wenn A, dann B"],
        [*Bikonditional:*], [$A arrow.l.r.double B$ = "A genau dann, wenn B"],
      ),
    )
  }
)
 
// Wahrheitstabelle
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[1.2 *Wahrheitstabelle*]]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    text[*Theorie für jede Form:*]
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Einleitung
      grid.cell(colspan: 2)[Mit der Wahrheitstabelle kann sehr einfach der Wahrheitswert einer bestimmten Formel bestimmt werden. Weiter kann man mithilfe dieser eine Formel in eine Normalform bringen.],
 
      // Konzept
      {
        [*Konzept*]
        grid(
          align: center,
          stroke: rgb(black),
          inset: 5pt,
          columns: (1fr, 1fr, 1fr, 1fr, 2fr),
          fill: (x, y) => if y == 0 {
            rgb("#a6a3a3")
          } else if y > 0 and x == 4 {
            rgb("#e0e1e1")
          } else {rgb("#ffffff")},
          [A], [B], [$A and B$], [$not A$], [$(A and B) or (not A)$],
          [w], [w], [w], [f], [w],
          [w], [f], [f], [f], [f],
          [f], [w], [f], [w], [w],
          [f], [f], [f], [w], [w],
        )
      },
 
      // Konjunktion
      {
        [*mit Konjunktion:*]
        grid(
          stroke: rgb(black),
          columns: (1fr, 1fr, 1fr, 1fr),
          inset: 5pt,
          align: center,
          fill: (x, y) => if y == 0 {
            rgb("#a6a3a3")
          } else if y > 0 and (x == 3 or x == 2) {
            rgb("#e0e1e1")
          } else { rgb("#ffffff")},
          [A], [B], [$A and B$], [$B and A$],
          [w], [w], [w], [w],
          [w], [f], [f], [f],
          [f], [w], [f], [f],
          [f], [f], [f], [f],
        )
      },
 
      // Disjunktion
      {
        [*mit Disjunktion:*]
        grid(
          stroke: rgb(black),
          columns: (1fr, 1fr, 1fr, 1fr),
          inset: 5pt,
          align: center,
          fill: (x, y) => if y == 0 {
            rgb("#a6a3a3")
          } else if y > 0 and (x == 3 or x == 2) {
            rgb("#e0e1e1")
          } else { rgb("#ffffff")},
          [A], [B], [$A or B$], [$B or A$],
          [w], [w], [w], [w],
          [w], [f], [w], [w],
          [f], [w], [w], [w],
          [f], [f], [f], [f],
        )
      },
 
      // Implikation
      {
        [*mit Implikation:*]
        grid(
          stroke: rgb(black),
          columns: (1fr, 1fr, 1fr),
          inset: 5pt,
          align: center,
          fill: (x, y) => if y == 0 {
            rgb("#a6a3a3")
          } else if y > 0 and x == 2 {
            rgb("#e0e1e1")
          } else { rgb("#ffffff")},
          [A], [B], [$A arrow.r.double B$],
          [w], [w], [w],
          [w], [f], [f],
          [f], [w], [w],
          [f], [f], [w],
        )
      },
    )
  }
)
 
// Anmerkung Implikation
#box(
  width: 100%,
  fill: rgb("#94cef6d2"),
  inset: 4pt,
  {
    grid(
      columns: 1fr,
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      [Anmerkung: $A arrow.r.double B$ heisst "*Wenn A wahr, dann B wahr*". Wenn also B falsch ist, ist auch A falsch.
 
      *Zudem:* Wenn A falsch ist, ist $A arrow.r.double B$ immer wahr.],
    )
  }
)
#pagebreak()
 
// Rechenregeln
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[1.3 *Rechenregeln und Bindungsstärken*]
]
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: 1fr,
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Rechenregeln
      table(
        columns: (auto, auto, auto, auto, auto),
        stroke: none,
        align: left,
        [ ],[*Regel*],[*Beispiel 1*],[*Beispiel 2*],[*Beispiel 3*],table.hline(),
 
        [1.],[*Kommutativität:*],[$A and B arrow.l.r.double B and A$],[$A or B arrow.l.r.double B or A$],[],
        [2.],[*Assoziativität:*],[$A and (B and C) arrow.l.r.double (A and B) and C$],[$A or (B or C) arrow.l.r.double (A or B) or C$],[],
        [3.],[*Distributivität:*],[$A and (B or C) arrow.l.r.double (A and B) or (A and C)$],[$A or (B and C) arrow.l.r.double (A or B) and (A or C)$],[],
        [4.],[*Absorption:*],[$A or (A and B) arrow.l.r.double A$],[$A and (A or B) arrow.l.r.double A$],[],
        [5.],[*Idempotenz:*],[$A and A arrow.l.r.double A$],[$A or A arrow.l.r.double A$],[],
        [6.],[*Doppelte Negation:*],[$not(not A) arrow.l.r.double not not A arrow.l.r.double A$],[$$],[],
        [7.],[*Konstanten:*],[],[],[],
        [],[a)],[$A and W arrow.l.r.double A$],[$A or W arrow.l.r.double W$],[$A or not A arrow.l.r.double W$],
        [],[b)],[$A and F arrow.l.r.double F$],[$A or F arrow.l.r.double A$],[$A and not A arrow.l.r.double F$],
      ),
    )
  }
)
 
// De Morgan
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%,
 
text(fill: white, size: 12pt)[*Der Satz von De Morgan*]
)
 
#show math.equation.where(block: true): set align(left)
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Satz von De Morgan
      {
        [*De Morgan*]
        linebreak()
        [Für jede beliebige Aussage von *A* und *B* gilt:]
        grid(
          stroke: none,
          columns: (auto, auto, auto, auto),
          inset: 5pt,
          [a)], [$not(A and B)$], [$arrow.l.r.double$], [$not A or not B$],
          [b)], [$not(A or B)$], [$arrow.l.r.double$], [$not A and not B$],
        )
      },
 
      // Bindungsstärken
      {
        [*Bindungsstärken*]
        linebreak()
        [Die *Bindungsstärke* legt fest, welche Junktoren (Symbole) bei Aussagenlogik zuerst ausgeführt werden:]
        grid(
          stroke: none,
          columns: (auto, auto, auto),
          inset: 5pt,
          [$not$],[vor],[$and, or$],
          [$and, or$],[vor],[$arrow.r.double, arrow.l.r.double$],
        )
        [Beispiel: $(A and B) or (not C and A) arrow.r.double D or C$ wird gelesen als $((A and B) or (not C and A)) arrow.r.double (D or C)$]
      },
    )
  }
)
 
// Beweis De Morgan
#box(
  width: 100%,
  fill: rgb("#94cef6d2"),
  inset: 4pt,
  {
    grid(
      columns: 1fr,
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Beweis Regel a)
      {
        [*Beweis Regel a) durch Wahrheitstabelle:*]
        grid(
          align: center,
          stroke: rgb(black),
          inset: 5pt,
          columns: (1fr,1fr,2fr,2fr,1fr,1fr,2fr),
          fill: (x, y) => if y == 0 {
              rgb("#c9c6c6")
          } else if y > 0 and (x == 3 or x == 6)
          {rgb("#f9241471")} else {rgb("#ffffff")},
          [A],[B],[$A and B$],[$not(A and B)$],[$not A$],[$not B$],[$not A or not B$],
          [w],[w],[w],[f],[f],[f],[f],
          [w],[f],[f],[w],[f],[w],[w],
          [f],[w],[f],[w],[w],[f],[w],
          [f],[f],[f],[w],[w],[w],[w],
        )
        [Die Tabelle veranschaulicht, dass beide identische Einträge haben.]
      },
    )
  }
)
 
#let yellowcell = table.cell.with(fill: rgb("#decf4a"))
 
// Normalformen
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[1.4 *Normalformen*]
]
 
TODO: Implikation durch Negation
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: 1fr,
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Einleitung
      [Die Normalformen sind standardisierte Formeln für aussagenlogische Formeln. Sie können über mehrere Wege erreicht werden.],
 
      // Negationsnormalform
      {
        [*Negationsnormalform*]
        linebreak()
        [Das $not$ steht ausschliesslich direkt vor einer Aussage.]
        grid(
          align: left,
          stroke: none,
          columns: (auto,auto),
          inset: 5pt,
          [$(not A and B) or not C$],[ist in der Negations-NF],
          [$not(A and B) or not C $],[ist nicht in der Negations-NF],
        )
        [Man erhält die Negations-NF durch mehrfaches Anwenden von *De Morgan*:]
        linebreak()
        [$not(A and B) or not C arrow.l.r.double (not A or not B) or not C$]
      },
 
      // Disjunktive Normalform
      {
        [*Disjunktive Normalform*]
        linebreak()
        [Eine disjunktive Normalform ist eine Verknüpfung durch $or$ von verallgemeinerten Konjunktionen:]
        linebreak()
        [$(A_(1 1) and A_(1 2) and A_(1 3)) markhl(or) (A_(2 1) and A_(2 2) and A_(2 3)) markhl(or) ... markhl(or) (A_(k 1) and A_(k 2) and A_(k 3))$]
      },
 
      // Konjunktive Normalform
      {
        [*Konjunktive Normalform*]
        linebreak()
        [Eine konjunktive Normalform ist eine Verknüpfung durch $and$ von verallgemeinerten Disjunktionen:]
        linebreak()
        [$(A_(1 1) or A_(1 2) or A_(1 3)) markhl(and) (A_(2 1) or A_(2 2) or A_(2 3)) markhl(and) ... markhl(and) (A_(k 1) or A_(k 2) or A_(k 3))$]
      },
    )
  }
)
 
#let g = rgb("#adffc8ac")
#let r = rgb("#f7060693")
#let b = rgb("#7eb2fa92")
#let ge = rgb("#f9dc4bd5")
 
// Normalformen über Wahrheitstafel
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Variante 1: über Wahrheitstafel*])
    grid(
      columns: 1fr,
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Disjunktive Normalform ablesen
      {
        grid(
          align: center,
          stroke: (x,y) => if y == 0 and x >3 {r} else {none},
          inset: 5pt,
          columns: (auto,auto,auto,auto,auto,auto),
          [$A$],[$ arrow.l.r.double$],[$ (x and not y)$],[$or$],[$ (not x and$],grid.cell(fill:g, [$ (y or not z))$])
        )
        box(
          width: 60%,
          grid(
            align: center,
            stroke: rgb(black),
            inset: 5pt,
            columns: (1fr,1fr,1fr,1fr,1fr,2fr,1fr),
            fill: (x, y) => if y == 0 {
                rgb("#c9c6c6")
            } else if x == 6 and y > 0 {rgb("#d7d7d7")},
 
            [x],[y],[z],[$x and not y$],grid.cell(fill: r,[$y or not z$]),grid.cell(fill: g,[$not x and (y or not z)$]),[$A$],
            grid.cell(fill: ge,[w]),grid.cell(fill: ge,[w]),grid.cell(fill: ge,[w]),[f],[w],[f],grid.cell(fill: ge,[f]),
            grid.cell(fill: ge,[w]),grid.cell(fill: ge,[w]),grid.cell(fill: ge,[f]),[f],[w],[f],grid.cell(fill: ge,[f]),
            grid.cell(fill: b,[w]),grid.cell(fill: b,[f]),grid.cell(fill: b,[w]),[w],[f],[f],grid.cell(fill: b,[w]),
            grid.cell(fill: b,[w]),grid.cell(fill: b,[f]),grid.cell(fill: b,[f]),[w],[w],[f],grid.cell(fill: b,[w]),
            grid.cell(fill: b,[f]),grid.cell(fill: b,[w]),grid.cell(fill: b,[w]),[f],[w],[w],grid.cell(fill: b,[w]),
            grid.cell(fill: b,[f]),grid.cell(fill: b,[w]),grid.cell(fill: b,[f]),[f],[w],[w],grid.cell(fill: b,[w]),
            grid.cell(fill: ge,[f]),grid.cell(fill: ge,[f]),grid.cell(fill: ge,[w]),[f],[f],[f],grid.cell(fill: ge,[f]),
            grid.cell(fill: b,[f]),grid.cell(fill: b,[f]),grid.cell(fill: b,[f]),[f],[w],[w],grid.cell(fill: b,[w]),
          )
        )
        linebreak()
        [Die *disjunktive Normalform* kann direkt durch Ablesen aller *w-Zeilen* erzeugt werden (blau markiert).]
        linebreak()
        [*Daraus folgt:*]
        linebreak()
        [$A arrow.l.r.double (not x and not y and not z) or (not x and y and not z) or (not x and y and z) or (x and not y and not z) or (x and not y and z)$]
      },
 
      // Konjunktive Normalform ablesen
      {
        [Die *konjunktive Normalform* kann direkt durch Ablesen aller *f-Zeilen und Anwenden von De Morgan* erzeugt werden (gelb markiert).]
        grid(
          align: (x,y) => if x == 0 { right
          } else if x == 1 {center} else { left },
          inset: 5pt,
          stroke: none,
          columns: (auto, auto, 1fr),
          [$not A$],[$arrow.l.r.double$],[$(x and y and z) or (x and y and not z) or (not x and not y and z)$],
          [$not not A$],[$arrow.l.r.double$],[$not((x and y and z) or (x and y and not z) or (not x and not y and z))$],
          [$A$],[$arrow.l.r.double$],[$not (x and y and z) and not (x and y and not z) and not (not x and not y and z)$],
          [$A$],[$arrow.l.r.double$],[$(not x or not y or not z) and (not x or not y or z) and (x or y or not z)$],
        )
        [*Mit den De Morgan'schen Gesetzen wurde in die konj. Normalform umgewandelt.* Trick: den Umstand $not not A arrow.l.r.double A$ ausnutzen. So weit als möglich vereinfachen.]
      },
 
      // Vereinfachen
      {
        [*Beispiel vereinfachen:*]
        grid(
          align: (x,y) => if x == 0 { right
          } else if x == 1 {center} else { left },
          inset: 4pt,
          stroke: (x,y) => if y == 3 and x < 3
            { (bottom : rgb("#000000"))}
            else { none },
 
          columns: (auto, auto, auto, 1fr),
          [$D$],[$arrow.l.r.double$],[$(A and B and C) or (A and B and not C) or (A and not B and C) or (not A and not B and C)$],[Geschickt Klammern setzen, um Terme zu kürzen],
          [$D$],[$arrow.l.r.double$],[$((A and B) and C) or ((A and B) and not C) or ((not B and C) and A) or ((not B and C) and not A)$],[Distributivität],
          [$D$],[$arrow.l.r.double$],[$[(A and B) and (C or not C)] or [(not B and C) and (A or not A)]$],[Tautologien wurden erzeugt],
          [$D$],[$arrow.l.r.double$],[$(A and B) or (not B and C)$],[],
        )
        [Somit wurde durch Klammern von selben Termen und Tautologien eine Vereinfachung erzeugt.]
      },
    )
  }
)
#pagebreak()
 
// Karnaugh-Veitch-Diagramm
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[1.5 *Karnaugh-Veitch-Diagramm*]]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: 1fr,
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Vorgehen
      {
        [Mit dem Karnaugh-Veitch-Diagramm lassen sich vereinfachte Formeln einfach ablesen.]
        linebreak()
        [*1.* Erzeuge für n Aussagen $2^n$ Zellen.]
        linebreak()
        [*2.* Die Zellen sind so zu beschriften, dass sich zwei benachbarte Zellen in *einem* Wahrheitswert unterscheiden.]
        linebreak()
        [#h(1em) Sprich: Zelle 1: $A = w, B = w$ / Zelle 2: $A = w, not B = w$]
        linebreak()
        [*3.* Nun gemäss Wahrheitstabelle die Zellen ausfüllen.]
        linebreak()
        [*4.* Benachbarte *w-Zellen* zusammenfassen: vertikal, horizontal oder randübergreifend. Blockgrösse: $2^k$]
        linebreak()
        [*5.* Die Blöcke ablesen.]
      },
    )
  }
)
 
#let r = rgb("#d40000")
#let b = rgb("#59abfd71")
#let g = rgb("#27c408")
#let rt = text.with(rgb("#d40000"))
 
// Beispiel Karnaugh-Veitch-Diagramm
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiel:*])
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Wahrheitstabelle
      {
        [*Wahrheitstabelle:*]
        grid(
          align: center,
          stroke: rgb(black),
          inset: 5pt,
          columns: (1fr,1fr,1fr,1fr),
          fill: (x, y) => if y == 0 {
              rgb("#a6a3a3")
          } else if y > 0 and x == 3 {rgb("#e0e1e1")},
 
          [A],[B],[C],[G],
          [w],[w],[w],[f],
          [w],[w],[f],grid.cell(stroke : r + 1.5pt)[w],
          [w],[f],[w],grid.cell(stroke : r + 1.5pt)[w],
          [w],[f],[f],grid.cell(stroke : r + 1.5pt)[w],
          [f],[w],[w],[f],
          [f],[w],[f],[f],
          [f],[f],[w],[f],
          [f],[f],[f],[f],
        )
        [Trick: Den Wahrheitswert von geringerer Anzahl (im Beispiel *w*) ausfüllen, dann auffüllen mit dem Rest.]
      },
 
      // Diagramm
      {
        [*Karnaugh-Veitch-Diagramm:*]
        grid(
          align: (x,y) => if x == 0 {right} else {center},
          columns: (1fr,1fr,1fr,1fr,1fr,),
          inset: 5pt,
          stroke: (x, y) => if x > 0 and y < 3 and y > 0 and x < 5 { rgb("#000000") } else { none },
          [], [B], [B], [$not B$], [$not B$],
          [A], [f],
          grid.cell(stroke: (y: 2pt +g, left: 2pt +g), rt([*w*])),
          grid.cell(fill: b, stroke: (y: 2pt +g, right: 2pt +g), rt([*w*])),
          grid.cell(fill: b, rt([*w*])),
          [$not A$], [f], [f], [f], [f],
          [], [C], [$not C$], [$not C$], [$C$],
        )
      },
 
      // Blöcke ablesen
      grid.cell(colspan: 2, {
        [*Blöcke ablesen:*]
        linebreak()
        [*Block 1 (grün):* $(B or not B) and (A and not C) arrow.r.double$ B entfällt, da $B or not B$ eine Tautologie ist. Also: $A and not C$]
        linebreak()
        [*Block 2 (blau):* $(C or not C) and (A and not B) arrow.r.double$ C entfällt, da $C or not C$ eine Tautologie ist. Also: $A and not B$]
        linebreak()
        underline([*Somit bleibt: $G arrow.l.r.double (A and not C) or (A and not B)$*])
      }),
    )
  }
)
 
// Quantoren und Notationen
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[1.6 *Quantoren und Notationen*]
]
TODO: Prädikatenlogik
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Fragestellungen
      grid.cell(colspan: 2, {
        [*Fragestellungen:*]
        linebreak()
        [a) Gilt $A(m)$ für alle zugelassenen m? z.B: $m in ZZ$]
        linebreak()
        [b) Gilt $A(m)$ für mindestens ein zugelassenes m?]
      }),
 
      // Einführung von Quantoren
      {
        [*Einführung von Quantoren:*]
        grid(
          align: (x,y) => if x == 2 {left} else {center},
          inset: 3pt,
          stroke: none,
          columns: (2fr, 1.5fr, 4fr),
          [$forall m in ZZ$],[$:$],[$1 | m$],
          ["für alle"],["gilt"],["1 teilt m"],
          [],[],[],
          [$exists m in ZZ$],[$:$],[m ist Primzahl],
          ["Es existiert"],["so dass"],[],
        )
      },
 
      // Negiert
      {
        [*Negiert:*]
        grid(
          align: (x,y) => if x == 2 {left} else {center},
          inset: 4pt,
          stroke: none,
          columns: (3fr, 1.5fr, 4fr),
          [$not forall m in ZZ$],[$:$],[$m > 5$],
          ["nicht für alle"],["gilt"],["m grösser 5"],
          [],[],[],
          [$exists.not m in NN$],[$:$],[$m < 0$],
          ["Es existiert kein"],["so dass"],[],
          [],[],[],
          [$exists ! m in ZZ$],[$:$], [$m = 5$],
          ["Es existiert genau ein"],["so dass"],[],
        )
      },
 
      // Summenzeichen
      {
        [*Summen:*]
        grid(
          align: (x,y) => if x == 2 {left} else if x == 0 {right} else {center},
          inset: 7pt,
          stroke: none,
          columns: (2.2fr, 0.3fr, 2fr),
          [$1 + 2 + 3 + ... + 24 + 25$],[$=$],[$display(sum_(i=1)^25 i)$],
          [$(1 + 2 + 3 + ... + 24) + 25$],[$=$],[$display((sum_(i=1)^24 i)) + 25$],
          [$display(sum_(k=1)^(n+1) f(k))$],[$=$],[$display((sum_(k=1)^n f(k))) + f(n+1)$],
        )
      },
 
      // Produktzeichen
      {
        [*Produkte:*]
        grid(
          align: (x,y) => if x == 2 {left} else if x == 0 {right} else {center},
          inset: 7pt,
          stroke: none,
          columns: (2.2fr, 0.3fr, 2fr),
          [$1 dot 2 dot 3 dot 4 dot 5$],[$=$],[$display(product_(k=1)^5 k)$],
          [$f(1) dot f(2) dot ... dot f(n) dot f(n+1)$],[$=$],[$display(product_(k=1)^(n+1) f(k))$],
          [],[$=$],[$display((product_(k=1)^(n) f(k)) dot f(n+1))$],
        )
      },
    )
  }
)
 
#pagebreak()
 
// Beweistechniken
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[1.7 *Beweistechniken*]
]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    text[*1.7.1 Die vollständige Induktion*]
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Ziel und Abtrennungsregel
      {
        [Ziel: Zu zeigen, dass $A(n)$ für $forall n in NN$ gilt.]
        linebreak()
        linebreak()
        [*Abtrennungsregel wird genutzt:*]
        linebreak()
        [$(A and (A arrow.r.double B)) arrow.r.double B$]
      },
 
      // Induktionsschema
      {
        [*Für die Induktion also:*]
        grid(
          align: (x,y) => if x == 3 {left}
          else if x == 0 and y != 3 {center}
          else if y == 0 and x == 3 {right}
          else if x == 1 {left} else {center},
          inset: 7pt,
          stroke: none,
          columns: (1.25fr, 1.6fr, 0.25fr, 1.25fr),
          [$[A(n_0) and$],[$(A(n_0) arrow.r.double A(n_0 + 1))]$],[$arrow.r.double$],[$A(n_0 + 1)$],
          [*iterativ:*],[],[],[],
          [$[A(n_0) and $],[$(forall n gt.eq n_0 : A(n) arrow.r.double A(n + 1))]$],[$arrow.r.double$],[$forall n gt.eq n_0 : A(n)$],
          [*Verankerung*],[*Induktionsschritt*],[],[],
        )
      },
    )
  }
)
 
// Beispiel vollständige Induktion
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiel: Arithmetische Summenformel*])
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Aussage
      grid.cell(colspan: 2, {
        [Die arithmetische Summenformel eignet sich, da sie genau das besagt, was wir mit der Induktion zeigen wollen:]
        linebreak()
        linebreak()
        [$S(n) = display(sum_(k=1)^n) k = 1/2 n dot (n+1), forall n in NN, n gt.eq 1$]
      }),
 
      // Verankerung
      {
        [*1. Verankerung: n = 1*]
        grid(
          stroke: none,
          align: (x,y)
          => if x==0 {right}
          else if x==1 or x==2 {left}
          else {center},
          columns: (auto,auto,auto,auto),
          inset: 5pt,
          [$"Linke Seite"$],[$$],[$"Rechte Seite"$],[$"Folgerung"$],
          [$S(1) = display(sum_(k=1)^1) k = 1$],[$=$],[$1/2 dot 1 dot (1 + 1) = 1$],[$arrow.r.double S(1) = W$],
        )
      },
 
      // Annahme und Behauptung
      {
        [*2. Induktionsschritt*: $n arrow.r n+1, " also " S(n) arrow.r.double S(n+1)$]
        linebreak()
        [*a) Die Annahme: Formel gilt für n:*]
        grid(
          stroke: none,
          align: (x,y)
          => if x==0 {left}
          else {center},
          columns: (auto,auto),
          inset: 5pt,
          fill: (x,y) => if x==1{rgb("#6cff3152")},
          [$S(n) = display(sum_(k=1)^n) k $],[$= 1/2 n dot (n+1)$],
        )
        [*b) Es ist zu zeigen, dass sie auch für n+1 gilt:*]
        grid(
          stroke: none,
          align: (x,y)
          => if x==0 {left}
          else {center},
          columns: (auto,auto),
          inset: 5pt,
          fill: (x,y) => if x == 1 and y == 0 {rgb("#f0ea6f")},
          [$S(n+1) = display(sum_(k=1)^(n+1)) k$], [$= 1/2 (n+1) dot (n+2)$],
          [],[$(n+2) = (n+1) + 1$],
        )
      },
 
      // Beweis von b)
      grid.cell(colspan: 2, {
        [*c) Beweis von b) unter der Annahme, dass a) stimmt:*]
        grid(
          stroke: none,
          align: (x,y)
          => if x==0 and y != 1  {right}
          else if x == 1 and y != 1 {left}
          else {center},
          columns: (auto,auto,auto,auto),
          inset: (x,y) => if y==1 {2pt} else {5pt},
          fill: (x,y) => if x==2 and y==3{rgb("#6cff3152")}
          else if y==3 and x==3 or y==0 and x==3{rgb("#ff493152")},
 
          [$S(n+1) = display(sum_(k=1)^(n+1)) k$],[$=$],[$display(sum_(k=1)^n) k$],[$ + (n+1)$],
          [$arrow.b.double$],[$$],[$arrow.b.double$],[],
          [$1+2+...+n+(n+1)$],[$$],[$1+2+...+n$],[],
          [$$],[$=$],[$1/2 n dot (n+1)$],[$+(n+1)$],
        )
      }),
 
      // Es bleibt zu zeigen
      grid.cell(colspan: 2, {
        [*Es bleibt nun zu zeigen, dass:*]
        let b = rgb("#000000")
        grid(
          stroke: (x,y) => if x==3 and y==2 or y==2 and x==2{(bottom: b)} else {none},
          align: (x,y)
          => if x == 1 or x == 2{right}
          else if x == 3 {left}
          else if x==4 {left}
          else {center},
          columns: (auto,auto,auto,auto,auto),
          inset: 5pt,
 
          [$$],[$1/2 n(n+1) + (n+1)$],[$?=$],[$1/2(n+1)(n+2)$],[| $: (n+1)$],
          [$arrow.l.r.double$],[$1/2 dot n + 1$],[$=$],[$1/2(n+2)$],[|$" umformen"$],
          [$arrow.l.r.double$],[$1/2 dot n + 1$],[$=$],[$1/2 dot n + 1$],[$checkmark$],
        )
      }),
    )
  }
)
 
#pagebreak()
 
// Modulo-Rechnen
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[2. *Modulo-Rechnen*]
]
 
// Teiler-Relation
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[2.1 *Teiler-Relation*]
]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Definition Teiler
      grid.cell(colspan: 2, {
        [*Definition:* Für $a, b in ZZ, b eq.not 0$ sagen wir *b teilt a* und schreiben $b | a$, wenn]
        linebreak()
        [#h(2em) $exists q in ZZ : a = q dot b$]
        linebreak()
        [Dann heisst b *Teiler* von a.]
        linebreak()
        [#h(2em) $T = {(b, a) in ZZ times ZZ | b eq.not 0 and b | a} subset ZZ times ZZ$ #h(1em) heisst *Teiler-Relation*.]
      }),
 
      // Eigenschaften
      grid.cell(colspan: 2, {
        [*Eigenschaften:*]
        grid(
          columns: (auto, auto, 1fr),
          stroke: none,
          inset: 5pt,
          align: (x,y) => if x == 0 {right} else {left},
          [i)],[$forall a in ZZ without {0} : a | a$],[$arrow.l.r.double (a,a) in T$, d.h. *T ist reflexiv*],
          [ii)],[$forall b in ZZ without {0} : b | 0$],[weil $0 = 0 dot b$. Achtung: $0 | 2$ gilt nicht, weil $exists.not q in ZZ : q dot 0 = 2$],
          [iii)],[$b | a arrow.l.r.double -b | a$],[],
          [iv)],[$b_1 | a_1 and b_2 | a_2 arrow.r.double (b_1 dot b_2) | (a_1 dot a_2)$],[],
          [v)],[$b | a_1 and b | a_2 arrow.r.double b | (alpha dot a_1 + beta dot a_2)$],[$forall alpha, beta in ZZ$],
          [vi)],[$a | b and b | c arrow.r.double a | c$],[*T ist transitiv*],
          [vii)],[$a | b and b | a arrow.r.double a = b$],[falls $a, b > 0$, *T ist antisymmetrisch*],
        )
        [*Anmerkung:* Die Teiler-Relation T ist eine *Ordnungsrelation* auf $NN times NN$ (reflexiv, transitiv, antisymmetrisch).]
      }),
 
      // Primfaktorzerlegung
      {
        [*Satz: Primfaktorzerlegung*]
        linebreak()
        [Jede natürliche Zahl $n in NN without {0, 1}$ lässt sich als Produkt von Primzahlen schreiben, als Produkt seiner *Primteiler*.]
      },
 
      // ggT und kgV
      {
        [*Definition 31: ggT und kgV*]
        linebreak()
        [Seien $a, b in NN, a eq.not 0, b eq.not 0$. Dann heisst]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 5pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$op("ggT")(a,b)$],[$=$],[$max{d in NN | d | a and d | b}$],
          grid.cell(colspan: 3)[der *grösste gemeinsame Teiler* von a und b und],
          [$op("kgV")(a,b)$],[$=$],[$min{m in NN without {0} | a | m and b | m}$],
          grid.cell(colspan: 3)[das *kleinste gemeinsame Vielfache* von a und b.],
        )
      },
 
      // Satz kgV
      {
        [*Satz:* Für zwei natürliche Zahlen $a, b in NN, a eq.not 0, b eq.not 0$ gilt:]
        linebreak()
        [#h(2em) $op("kgV")(a,b) = (a dot b)/(op("ggT")(a,b))$]
      },
 
      // Teilerfremd
      {
        [*Definition:* Zwei natürliche Zahlen $a, b in NN$ heissen *teilerfremd*, wenn $op("ggT")(a,b) = 1$.]
        linebreak()
        [*Hinweis:* Sei $p in NN$ eine Primzahl und $q in NN, 0 < q < p$. Dann ist $op("ggT")(p,q) = 1$.]
      },
    )
  }
)
 
// Beispiele Teiler-Relation
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiele:*])
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Beispiele Eigenschaften
      {
        [*Teiler:*]
        grid(
          columns: (auto, auto, 1fr),
          stroke: none,
          inset: 5pt,
          align: (x,y) => if x == 0 {right} else {left},
          [],[$2 | 6$],[weil für $q = 3 in ZZ : 3 dot 2 = 6$],
          [],[$(2,6) in T$],[$(5,6) in.not T$],
          [i)],[$6 | 6$],[weil für $q = 1 in ZZ : 1 dot 6 = 6$],
          [ii)],[$2 | 0$],[weil für $q = 0 in ZZ : 0 dot 2 = 0$],
          [iii)],[$2 | 6 arrow.l.r.double -2 | 6$],[weil $3 dot 2 = 6 arrow.l.r.double (-3) dot (-2) = 6$],
          [iv)],[$2 | 4 and 7 | 21 arrow.r.double 14 | 84$],[weil $(2 dot 2) dot (7 dot 3) = 84$],
          [v)],[$3 | 6 and 3 | 15 arrow.r.double 3 | (2 dot 6 + 4 dot 15) = 72$],[$alpha = 2, beta = 4$],
          [vi)],[$2 | 6 and 6 | 12 arrow.r.double 2 | 12$],[],
        )
      },
 
      // Beispiele ggT und kgV
      {
        [*Primfaktorzerlegung, ggT und kgV:*]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 5pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$84$],[$=$],[$2 dot 2 dot 3 dot 7$],
          [],[],[],
          [$a = 12$],[$=$],[$2 dot 2 dot 3$],
          [$b = 18$],[$=$],[$2 dot 3 dot 3$],
          [$op("ggT")(12,18)$],[$=$],[$2 dot 3 = 6$],
          [$op("kgV")(12,18)$],[$=$],[$36 = 3 dot 12 = 2 dot 18$],
          [$op("kgV")(12,18)$],[$=$],[$(12 dot 18)/6 = 216/6 = 36$],
          [],[],[],
          grid.cell(colspan: 3)[2 und 5 sind teilerfremd, weil $op("ggT")(2,5) = 1$.],
        )
      },
    )
  }
)
 
// Division mit Rest und Modulo-Relation
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[2.2 / 2.3 *Division mit Rest und Modulo-Relation*]
]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Division mit Rest
      {
        [*Satz 13: Division mit Rest*]
        linebreak()
        [Zu jeder Zahl $a in ZZ$ und jeder Zahl $b in NN without {0}$ gibt es eindeutig bestimmte Zahlen $q, r in ZZ$ mit]
        linebreak()
        [#h(2em) $a = q dot b + r, quad 0 lt.eq r < b$]
        linebreak()
        [q nennt man *Quotient*, r nennt man *Rest*.]
      },
 
      // Kongruent modulo q
      {
        [*Definition: kongruent modulo q*]
        linebreak()
        [Zwei Zahlen $a_1, a_2 in ZZ$ heissen *kongruent modulo q* ($q in NN, q > 0$), wenn q ein Teiler von $(a_1 - a_2)$ ist, d.h. $q | (a_1 - a_2)$. Wir schreiben:]
        linebreak()
        [#h(2em) $a_1 equiv a_2 mod q$]
      },
 
      // Modulo-Operator
      {
        [*Hinweis: Modulo-Operator*]
        linebreak()
        [Der Modulo-Operator berechnet den Rest bei Division durch q:]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 5pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$4 mod 3$],[$=$],[$1$],
          [$16 mod 3$],[$=$],[$1 quad arrow.r.double quad 4 equiv 16 mod 3$],
        )
      },
 
      // Modulo-Relation
      {
        [*Definition: Modulo-Relation*]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 5pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$R_q$],[$=$],[${(a,b) in ZZ times ZZ | a equiv b mod q}$],
          [],[$=$],[${(a,b) in ZZ times ZZ | q | (a - b)} subset ZZ times ZZ$],
        )
        [heisst *Modulo-Relation*.]
      },
 
      // Äquivalenzrelation
      grid.cell(colspan: 2, {
        [*Satz:* "Kongruent mod q" bzw. die Modulo-Relation ist eine *Äquivalenzrelation* auf $ZZ times ZZ$. Denn:]
        grid(
          columns: (auto, auto),
          stroke: none,
          inset: 5pt,
          align: left,
          [• Reflexiv:],[$a equiv a mod q, quad forall a in ZZ$],
          [• Symmetrisch:],[$a equiv b mod q arrow.r.double b equiv a mod q$],
          [• Transitiv:],[$a equiv b mod q and b equiv c mod q arrow.r.double a equiv c mod q$],
        )
      }),
    )
  }
)
 
// Beispiele Division mit Rest und Modulo-Relation
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiele:*])
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Beispiele Division mit Rest
      {
        [*Division mit Rest:*]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 5pt,
          align: (x,y) => if x == 0 {left} else {left},
          [$a = 7, b = 3$],[$7 = 2 dot 3 + 1$],[$q = 2, r = 1$],
          [$a = -7, b = 3$],[$-7 = (-3) dot 3 + 2$],[$q = -3, r = 2$],
          [$a = 4, b = 3$],[$4 = 1 dot 3 + 1$],[$q = 1, r = 1$],
          [$a = 16, b = 3$],[$16 = 5 dot 3 + 1$],[$q = 5, r = 1$],
        )
      },
 
      // Beispiele Kongruenz
      {
        [*Kongruenz:*]
        linebreak()
        [$a_1 = 4, a_2 = 16, q = 3 : quad 3 | (4 - 16) arrow.l.r.double 3 | -12$, weil $-12 = (-4) dot 3$]
        linebreak()
        [Somit ist 4 kongruent 16 modulo 3.]
        linebreak()
        linebreak()
        [Transitiv: $5 equiv 2 mod 3 and 2 equiv 8 mod 3 arrow.r.double 5 equiv 8 mod 3$]
      },
 
      // Beispiele Modulo-Relation
      grid.cell(colspan: 2, {
        [*Modulo-Relation:*]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 5pt,
          align: (x,y) => if x == 0 {right} else {left},
          [a)],[$7 equiv 22 mod 5$],[weil $5 | (7 - 22) arrow.l.r.double 5 | (-15)$, d.h. $(7,22) in R_5$],
          [],[$8 equiv.not 22 mod 5$],[d.h. $(8,22) in.not R_5$],
          [b)],[Welche Zahlen $b in ZZ$ sind so, dass $b equiv 35 mod 12$?],[],
          [],[$b in {..., -13, -1, 11, 23, 35, 47, ...}$],[(Abstand jeweils 12) z.B. $(-1 - 35) = -36 = (-3) dot 12$],
        )
      }),
    )
  }
)
 
#pagebreak()
 
// Restklassen und Rechnen in Z_q
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[2.4 *Restklassen und Rechnen in $ZZ_q$*]
]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Restklassen
      {
        [*Definition: Restklassen*]
        linebreak()
        [Die Äquivalenzklassen der Modulo-q-Relation $R_q$ sind *Restklassen*:]
        linebreak()
        [#h(2em) $[b]_q = {a in ZZ | a equiv b mod q}, quad b = 0, 1, 2, ..., q-1$]
        linebreak()
        [mit $q eq.not 0$ (für uns $q in NN, q > 0$).]
      },
 
      // Notation Z_q
      {
        [*Notation:*]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 5pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$ZZ_q$],[$=$],[${[0]_q, [1]_q, [2]_q, ..., [q-1]_q}$],
          [],[$=$],[${0, 1, 2, ..., q-1}$ #h(1em) (Notations-Konvention)],
        )
        [Ziel: Wir zeigen, dass sich in $ZZ_q$ ähnlich rechnen lässt wie in $ZZ$.]
      },
 
      // Rechenregeln
      {
        [*Satz 22: Rechenregeln mod n*]
        grid(
          align: (x,y) => if x == 0 {right} else if x == 1 {right} else if x == 2 {center} else {left},
          inset: 5pt,
          stroke: none,
          columns: (auto, auto, auto, auto),
          [1.],[$(a + b) mod n$],[$=$],[$((a mod n) + (b mod n)) mod n$],
          [2.],[$(a - b) mod n$],[$=$],[$((a mod n) - (b mod n)) mod n$],
          [3.],[$(a dot b) mod n$],[$=$],[$((a mod n) dot (b mod n)) mod n$],
          [4.],[$a^d mod n$],[$=$],[$(a^(d-x) dot a^x) mod n$],
          [],[],[$=$],[$((a^(d-x) mod n) dot (a^x mod n)) mod n quad (x lt.eq d)$],
        )
        [*Folgerung:* Bei Berechnungen modulo n kann man Zwischenergebnisse (alle Summen, Differenzen und Produkte) auf Werte in ${0, ..., n-1}$ reduzieren.]
      },
 
      // Hinweis Schreibweise
      {
        [*Hinweis:*]
        linebreak()
        [In einer Kongruenz-Gleichung muss $... mod q$ nur einmal (am Schluss) stehen:]
        linebreak()
        [#h(2em) $4 + 5 equiv 9 equiv 3 mod 6$]
        linebreak()
        [ist gleichbedeutend mit $(4 + 5) mod 6 = 9 mod 6 = 3 mod 6$.]
      },
 
      // Verknüpfungstafeln
      grid.cell(colspan: 2, {
        [*Rechnen in $ZZ_q$ systematisch:* Verknüpfungstafeln, Bsp. $ZZ_5$]
        grid(
          columns: (1fr, 1fr),
          column-gutter: 10pt,
          inset: 5pt,
 
          "Addition", "Multiplikation",
 
          grid(
            align: center,
            fill: (x, y) => if x == y { rgb("#0088ff7a") } else { none },
            inset: 7pt,
            stroke: rgb("#000000"),
            columns: (auto, auto, auto, auto, auto, auto),
            [$+$], [$0$], [$1$], [$2$], [$3$], [$4$],
            [$0$], [$0$], [$1$], [$2$], [$3$], [$4$],
            [$1$], [$1$], [$2$], [$3$], [$4$], [$0$],
            [$2$], [$2$], [$3$], [$4$], [$0$], [$1$],
            [$3$], [$3$], [$4$], [$0$], [$1$], [$2$],
            [$4$], [$4$], [$0$], [$1$], [$2$], [$3$],
          ),
 
          grid(
            align: center,
            fill: (x, y) => if x == y { rgb("#0088ff80") } else { none },
            inset: 7pt,
            stroke: rgb("#000000"),
            columns: (auto, auto, auto, auto, auto, auto),
            [$dot$], [$0$], [$1$], [$2$], [$3$], [$4$],
            [$0$], [$0$], [$0$], [$0$], [$0$], [$0$],
            [$1$], [$0$], [$1$], [$2$], [$3$], [$4$],
            [$2$], [$0$], [$2$], [$4$], [$1$], [$3$],
            [$3$], [$0$], [$3$], [$1$], [$4$], [$2$],
            [$4$], [$0$], [$4$], [$3$], [$2$], [$1$],
          ),
        )
      }),
 
      // Multiplikatives Inverses und Nullteiler
      {
        [*Definition: Multiplikatives Inverses und Nullteiler*]
        linebreak()
        [• Für $a in ZZ_q$ ist $b in ZZ_q$ das *multiplikative Inverse* von a, wenn]
        linebreak()
        [#h(2em) $a dot b equiv 1 mod q$]
        linebreak()
        [• Wenn für $a, b in ZZ_q$ gilt: $a dot b equiv 0 mod q$ und $a equiv.not 0 mod q$, $b equiv.not 0 mod q$, dann heissen a, b *Nullteiler*.]
      },
 
      // Satz 19
      {
        [*Satz 19:*]
        linebreak()
        [• Sei $q in NN, q eq.not 0$ und $m in NN$:]
        linebreak()
        [#h(2em) $exists n in NN: n dot m equiv 1 mod q arrow.l.r.double op("ggT")(m,q) = 1$]
        linebreak()
        [#h(2em) (m hat ein multiplikatives Inverses)]
        linebreak()
        [• Im Besonderen: Wenn q Primzahl ist, haben alle Zahlen $0 < m < q$ $op("ggT")(m,q) = 1$ und somit ein multiplikatives Inverses in $ZZ_q$.]
      },
    )
  }
)
 
// Beispiele Restklassen und Rechnen in Z_q
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiele:*])
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Restklassen q = 2 und q = 6
      grid.cell(colspan: 2, {
        [*Restklassen:*]
        grid(
          columns: (auto, auto, auto, auto, auto),
          stroke: none,
          inset: 5pt,
          align: (x,y) => if x == 0 {left} else if x == 1 {right} else if x == 2 or x == 4 {center} else {left},
          [$q = 2:$],[$[0]_2$],[$=$],[${z in ZZ | z equiv 0 mod 2}$],[$= {..., -4, -2, 0, 2, 4, ...}$],
          [],[$[1]_2$],[$=$],[${z in ZZ | z equiv 1 mod 2}$],[$= {..., -3, -1, 1, 3, 5, ...}$],
          [],[$[2]_2$],[$=$],[$[0]_2$],[$[0]_2 union [1]_2 = ZZ$],
          [],[$ZZ_2$],[$=$],[${[0]_2, [1]_2} = {0, 1}$],[(vereinfacht)],
          [$q = 6:$],[$ZZ_6$],[$=$],[${0, 1, 2, 3, 4, 5}$],[],
        )
      }),
 
      // Addition in Z_6
      {
        [*Addition in $ZZ_6$:*]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 5pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$1 + 2$],[$equiv$],[$3 mod 6$],
          [$4 + 5$],[$equiv$],[$9 equiv 3 mod 6$],
          [$8 + 17$],[$equiv$],[$25 equiv 1 mod 6$],
          grid.cell(colspan: 3)[Wir hätten auch rechnen können ($8 in [2]_6, 17 in [5]_6$):],
          [$8 + 17$],[$equiv$],[$2 + 5 equiv 7 equiv 1 mod 6$],
        )
      },
 
      // Multiplikation in Z_7
      {
        [*Multiplikation in $ZZ_7$:*]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 5pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$33 dot 2 mod 7$],[$equiv$],[$66 mod 7 equiv 3 mod 7$],
          [],[$equiv$],[$5 dot 2 equiv 10 equiv 3 mod 7$],
          [],[$equiv$],[$(-2) dot 2 equiv -4 equiv 3 mod 7$],
        )
      },
 
      // Potenzen
      grid.cell(colspan: 2, {
        [*Potenzen mit Rechenregeln:*]
        grid(
          columns: (auto, auto, auto, auto),
          stroke: none,
          inset: 5pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [in $ZZ_7$: $2^33 mod 7$],[$equiv$],[$2^(3 dot 11) equiv (2^3)^11 equiv 8^11 equiv 1^11 equiv 1 mod 7$],[$33 = 3 dot 11$, Potenzregel $x^(a dot b) = (x^a)^b$],
          [in $ZZ_6$: $11^5 mod 6$],[$equiv$],[$5^5 equiv 5^2 dot 5^3 equiv 25 dot 5^3 equiv 1 dot 5^3 equiv 25 dot 5 equiv 1 dot 5 equiv 5 mod 6$],[],
          [],[$equiv$],[$(-1)^5 equiv -1 equiv 5 mod 6$],[],
        )
      }),
 
      // Inverses in Z_5
      {
        [*Multiplikatives Inverses in $ZZ_5$:*]
        linebreak()
        [$3 dot 2 equiv 1 mod 5$]
        linebreak()
        [Vergleich in $QQ$: $3 dot 1/3 = 1$]
        linebreak()
        [In $ZZ_5$: 2 ist das multiplikative Inverse von 3.]
        linebreak()
        [In $ZZ_5$ hat jedes Element (ausser 0) ein multiplikatives Inverses.]
      },
 
      // Nullteiler in Z_4
      {
        [*Nullteiler in $ZZ_4$:*]
        grid(
          align: center,
          inset: 5pt,
          stroke: rgb("#000000"),
          columns: (auto, auto, auto, auto, auto),
          fill: (x, y) => if x == 3 and y == 3 { rgb("#f9dc4bd5") } else if x == y and (x == 2 or x == 4) { rgb("#0088ff80") } else { none },
          [$dot$], [$0$], [$1$], [$2$], [$3$],
          [$0$], [$0$], [$0$], [$0$], [$0$],
          [$1$], [$0$], [$1$], [$2$], [$3$],
          [$2$], [$0$], [$2$], [$0$], [$2$],
          [$3$], [$0$], [$3$], [$2$], [$1$],
        )
        [In $ZZ_4$ hat 2 kein multiplikatives Inverses. Dafür gilt: $2 dot 2 equiv 0 mod 4$, d.h. 2 ist ein Nullteiler.]
      },
    )
  }
)
 
#pagebreak()
 
// Euklidischer Algorithmus
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[2.5 *Euklidischer Algorithmus zum Finden des ggT*]
]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Euklidischer Algorithmus
      {
        [*Euklidischer Algorithmus*]
        linebreak()
        [Seien $a, b in NN, a gt.eq b, b eq.not 0$]
        grid(
          columns: (auto, 1fr),
          stroke: none,
          inset: 4pt,
          align: left,
          [*Initialisierung:*],[],
          [],[Setze $x_0 = a, y_0 = b$ und],
          [],[$q_0 = x_0 op("div") y_0, quad r_0 = x_0 - q_0 dot y_0$],
          [],[(d.h. bestimme q und r so, dass $x = q dot y + r$ ist)],
          [*Wiederhole bis $r = 0$:*],[],
          [],[$x_(i+1) = y_i, quad y_(i+1) = r_i$],
          [],[$q_(i+1) = x_(i+1) op("div") y_(i+1), quad r_(i+1) = x_(i+1) - q_(i+1) dot y_(i+1)$],
          [*Ergebnis:*],[],
          [],[$y = op("ggT")(a,b)$ (y der letzten Zeile)],
        )
      },
 
      // Erweiterter Euklidischer Algorithmus
      {
        [*Erweiterter Euklidischer Algorithmus*]
        linebreak()
        [Wie oben, zusätzlich mit den Spalten u, s, v, t:]
        grid(
          columns: (auto, 1fr),
          stroke: none,
          inset: 4pt,
          align: left,
          [*Initialisierung:*],[],
          [],[$(u_0, s_0, v_0, t_0) = (1, 0, 0, 1)$],
          [*Wiederhole bis $r = 0$:*],[],
          [],[$u_(i+1) = s_i, quad s_(i+1) = u_i - q_i dot s_i$],
          [],[$v_(i+1) = t_i, quad t_(i+1) = v_i - q_i dot t_i$],
          [*Ergebnis:*],[],
          [],[In der letzten Zeile gilt: $y = op("ggT")(a,b) = s dot a + t dot b$],
          [],[Wenn $op("ggT")(a,b) = 1$, dann folgt: $t dot b equiv 1 mod a$],
        )
        [D.h. der ggT ist eine *Linearkombination* der zwei Zahlen.]
      },
 
      // Hinweise
      grid.cell(colspan: 2, {
        [*Hinweise:*]
        grid(
          columns: (auto, 1fr),
          stroke: none,
          inset: 4pt,
          align: left,
          [1.],[Üblicherweise wählt man $x_0 gt.eq y_0$. Wenn nicht: eine Iteration mehr und die Rollen von s und t sind vertauscht.],
          [2.],[Anforderung DM1 ist die Anwendung des erweiterten Euklidischen Algorithmus gemäss Formelsammlung oder Alternative (siehe Übungsserie 6, Aufgaben 1 & 3).],
          [3.],[Siehe auch: www.linalg.ch, Kap. 3C und Tabellenkalkulationsprogramm: https://linalg.ch/files/ggt/],
        )
      }),
    )
  }
)
 
// Beispiele Euklidischer Algorithmus
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiele:*])
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // ggT(122, 72)
      {
        [*$op("ggT")(122, 72)$*, d.h. $a = 122, b = 72$]
        linebreak()
        [Init: $x_0 = a = 122, y_0 = b = 72$]
        grid(
          columns: (auto, auto, auto, auto, auto),
          align: center,
          inset: 4pt,
          stroke: (x, y) => if y == 0 { (bottom: 0.5pt + rgb("#000000")) } else if x == 0 { (right: 0.5pt + rgb("#000000")) } else { none },
          fill: (x, y) => if x == 2 and y == 6 { rgb("#f9dc4bd5") } else if x == 4 and y == 6 { rgb("#0088ff7a") } else { none },
          [],[$x_i$],[$y_i$],[$q_i = x_i op("div") y_i$],[$r_i = x_i - q_i y_i$],
          [$i=0$],[$122$],[$72$],[$1$],[$50$],
          [$i=1$],[$72$],[$50$],[$1$],[$22$],
          [$i=2$],[$50$],[$22$],[$2$],[$6$],
          [$i=3$],[$22$],[$6$],[$3$],[$4$],
          [$i=4$],[$6$],[$4$],[$1$],[$2$],
          [$i=5$],[$4$],[$2$],[$2$],[$0$],
        )
        [$arrow.r.double op("ggT")(122, 72) = 2$ #h(1em) (r ist am Schluss immer 0)]
        linebreak()
        [Test: $122 = 2 dot 61, quad 72 = 2 dot 2 dot 2 dot 3 dot 3$]
      },
 
      // Rückwärts einsetzen
      {
        [*Rückwärts einsetzen* mit $y_(i+1) = r_i = x_i - q_i y_i$:]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$i = 4:$],[$2$],[$= 6 - 1 dot 4$],
          [$i = 3:$],[],[$= 6 - 1 dot (22 - 3 dot 6) = 4 dot 6 - 1 dot 22$],
          [$i = 2:$],[],[$= 4 dot (50 - 2 dot 22) - 1 dot 22 = 4 dot 50 - 9 dot 22$],
          [$i = 1:$],[],[$= 4 dot 50 - 9 dot (72 - 1 dot 50) = 13 dot 50 - 9 dot 72$],
          [$i = 0:$],[],[$= 13 dot (122 - 1 dot 72) - 9 dot 72 = 13 dot 122 - 22 dot 72$],
        )
        [*Es folgt:* $op("ggT")(122, 72) = 2 = 13 dot 122 - 22 dot 72$]
        linebreak()
        [d.h. der ggT ist eine Linearkombination der zwei Zahlen.]
      },
 
      // Erweiterter Euklid ggT(99, 79)
      grid.cell(colspan: 2, {
        [*Erweiterter Euklid: $op("ggT")(99, 79)$*]
        grid(
          columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto),
          align: center,
          inset: 4pt,
          stroke: (x, y) => if y == 0 { (bottom: 0.5pt + rgb("#000000")) } else if x == 0 { (right: 0.5pt + rgb("#000000")) } else { none },
          fill: (x, y) => if y == 4 and (x == 6 or x == 8) { rgb("#f9dc4bd5") } else if y == 4 and x == 2 { rgb("#0088ff7a") } else { none },
          [],[$x_i$],[$y_i$],[$q_i = x_i op("div") y_i$],[$r_i = x_i - q_i y_i$],[$u_(i+1) = s_i$],[$s_(i+1) = u_i - q_i s_i$],[$v_(i+1) = t_i$],[$t_(i+1) = v_i - q_i t_i$],
          [$i=0$],[$99$],[$79$],[$1$],[$20$],[$1$],[$0$],[$0$],[$1$],
          [$i=1$],[$79$],[$20$],[$3$],[$19$],[$0$],[$1$],[$1$],[$-1$],
          [$i=2$],[$20$],[$19$],[$1$],[$1$],[$1$],[$-3$],[$-1$],[$4$],
          [$i=3$],[$19$],[$1$],[$19$],[$0$],[$-3$],[$4$],[$4$],[$-5$],
        )
        [$arrow.r.double op("ggT")(99, 79) = 1 = 4 dot 99 - 5 dot 79$ #h(1em) Test: $396 - 395 = 1$]
      }),
 
      // Inverse ablesen mod 99
      {
        [*Wir beobachten:* $1 = 4 dot 99 - 5 dot 79 quad | mod 99$]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$1 mod 99$],[$equiv$],[$(-5) dot 79 mod 99$],
          [],[$equiv$],[$94 dot 79 mod 99$],
        )
        [d.h. $-5$ bzw. 94 ist das multiplikative Inverse von 79 in $ZZ_99 = {0, 1, 2, ..., 98}$.]
      },
 
      // Inverse ablesen mod 79
      {
        [$1 = 4 dot 99 - 5 dot 79 quad | mod 79$]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$1 mod 79$],[$equiv$],[$4 dot 99 mod 79$],
          [],[$equiv$],[$4 dot 20 mod 79$],
        )
        [d.h. 4 ist das multiplikative Inverse von 20 in $ZZ_79$ (und umgekehrt).]
      },
    )
  }
)
 
// Beweise Euklid und Satz 19
#box(
  width: 100%,
  fill: rgb("#94cef6d2"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Beweisidee Euklid
      {
        [*Zum Beweis des Euklidischen Algorithmus:*]
        linebreak()
        [• Man kann zeigen, dass]
        linebreak()
        [#h(2em) $op("ggT")(a,b) = op("ggT")(r_0, r_1) = op("ggT")(r_1, r_2) = ... = r_(n-1)$]
        linebreak()
        [• Man nutzt dazu:]
        linebreak()
        [#h(2em) $op("ggT")(a,b) = d arrow.l.r.double d = op("ggT")(b, a - q dot b), quad a, b, q in NN$]
      },
 
      // Satz 19 über Linearkombination
      {
        [*Satz 19 als Linearkombination:*]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [],[],[$n dot m equiv 1 mod q$],
          [$arrow.l.r.double$],[],[$n dot m = k dot q + 1, quad k in ZZ$],
          [$arrow.l.r.double$],[],[$n dot m - k dot q = 1$],
          [$arrow.l.r.double$],[],[$n dot m + tilde(k) dot q = 1, quad tilde(k) = -k$],
        )
        [$arrow.l.r.double$ Es gibt eine Linearkombination von m und q, so dass $n dot m + tilde(k) dot q = 1 = op("ggT")(m,q)$]
      },
 
      // Beweis Satz 19
      grid.cell(colspan: 2, {
        [*Beweis Satz 19:* $exists n in NN : m dot n equiv 1 mod q arrow.l.r.double op("ggT")(m,q) = 1$]
        grid(
          columns: (auto, auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$arrow.l.double$:],[],[$op("ggT")(m,q) = 1$],[],
          [],[$arrow.r.double$],[$1 = s dot m + t dot q, quad s, t in ZZ$],[(erweiterter Euklid)],
          [],[$arrow.r.double$],[$1 mod q equiv s dot m$],[$arrow.r.double$ s ist das gesuchte multiplikative Inverse],
          [$arrow.r.double$:],[],[$m dot n equiv 1 mod q$],[],
          [],[$arrow.r.double$],[$(n dot m - 1) = k dot q, quad k in ZZ$],[],
          [],[$arrow.r.double$],[$n dot m - k dot q = 1$],[],
          grid.cell(colspan: 4)[Wenn c ein gemeinsamer Teiler von m und q ist, dann gilt:],
          [],[],[$c | m and c | q arrow.r.double c | (n dot m - k dot q) arrow.r.double c | 1 arrow.r.double c = 1$],[(Teiler-Eigenschaft v)],
          [],[],[Somit ist $op("ggT")(m,q) = 1$ #h(1em) $square$],[],
        )
      }),
    )
  }
)
 
#pagebreak()
 
// Anwendungen des Modulo-Rechnens
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[2.6 *Anwendungen des Modulo-Rechnens*]
]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // GTIN
      {
        [*Prüfziffer GTIN / EAN*]
        linebreak()
        [EAN: 13-stellige "European Article Number", 2009 umbenannt in "Global Trade Item Number" (GTIN), bestehend aus:]
        linebreak()
        [• Länderpräfix (z.B. 40–44 für Deutschland)]
        linebreak()
        [• Unternehmensnummer]
        linebreak()
        [• Artikelnummer des Herstellers]
        linebreak()
        [• Prüfziffer $x_13$]
        linebreak()
        [Präfix, Unternehmensnummer und Artikelnummer zusammen: 12 Ziffern $x_1, ..., x_12 in {0, ..., 9}$.]
        linebreak()
        linebreak()
        [GTIN ist *gültig*, wenn]
        linebreak()
        [#h(2em) $(x_1 + 3 x_2 + x_3 + 3 x_4 + ... + 3 x_12 + x_13) mod 10 equiv 0$]
        linebreak()
        [d.h.]
        linebreak()
        [#h(2em) $x_13 equiv -(x_1 + 3 x_2 + x_3 + 3 x_4 + ... + 3 x_12) mod 10$]
      },
 
      // Fehlererkennung GTIN
      {
        [*Fehlererkennung GTIN*]
        linebreak()
        [• Eine falsche einzelne Ziffer erkennt man immer.]
        linebreak()
        [• Ein Tausch von zwei benachbarten Ziffern wird fast immer erkannt. Nur nicht, wenn:]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$3 x_n + 1 x_(n+1)$],[$equiv$],[$1 x_n + 3 x_(n+1) mod 10$],
          [$2 x_n - 2 x_(n+1)$],[$equiv$],[$0 mod 10$],
          [$2 (x_n - x_(n+1))$],[$equiv$],[$0 mod 10$],
        )
        [d.h. wenn $|x_n - x_(n+1)| = 5$.]
        linebreak()
        linebreak()
        [Prüfziffer-Rechner: https://www.gs1.ch/en/barcodes-standards/check-digit-calculator]
      },
 
      // ISBN
      grid.cell(colspan: 2, {
        [*International Standard Book Number (ISBN, veraltet)*]
        linebreak()
        [Eine ISBN $(x_1, ..., x_9, x_10)$ ist *gültig*, falls]
        linebreak()
        [#h(2em) $x_1 + 2 x_2 + 3 x_3 + 4 x_4 + 5 x_5 + 6 x_6 + 7 x_7 + 8 x_8 + 9 x_9 equiv x_10 mod 11$]
        linebreak()
        [• Die 11 möglichen Prüfziffern sind ${0, 1, ..., 9, X}$.]
        linebreak()
        [• *Veränderung* einer gültigen ISBN in nur *einer Ziffer* erkennt man immer.]
        linebreak()
        [• Das *Vertauschen zweier benachbarter Ziffern* erkennt man immer, sogar das *Vertauschen zweier beliebiger Ziffern*.]
        linebreak()
        [• Statt der alten 10-stelligen ISBN verwendet man inzwischen 13-stellige: Pseudo-Ländercode 978, 9-stellige ISBN (ohne Prüfziffer) und GTIN-Prüfziffer.]
      }),
 
      // Affine Chiffre
      grid.cell(colspan: 2, {
        [*Chiffren: Nachricht verschlüsseln (und entschlüsseln)*]
        linebreak()
        [Vorgehen: (0) Codieren $A arrow.r 0, B arrow.r 1, ..., Z arrow.r 25$, (1) Verschlüsseln:]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {left} else if x == 1 {center} else {left},
          [– ganz einfach (Verschiebung):],[$n arrow.bar$],[$(n + delta) mod 26$],
          [– etwas komplexer (affine Abbildung):],[$n arrow.bar$],[$n' = (alpha dot n + beta) mod 26$],
          [– Entschlüsseln:],[$n' arrow.bar$],[$n = (n' - beta) dot tilde(alpha) mod 26$],
        )
        [$tilde(alpha)$ ist das multiplikative Inverse von $alpha$ in $ZZ_26$ ($tilde(alpha) hat(=) 1/alpha$). Damit die Operation rückgängig gemacht werden kann, muss also $op("ggT")(alpha, 26) = 1$ gelten.]
      }),
    )
  }
)
 
// Beispiele Anwendungen
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiele:*])
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Beispiel GTIN
      grid.cell(colspan: 2, {
        [*GTIN 5 901234 12345*#text(fill: rgb("#d40000"))[*7*]]
        grid(
          columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto),
          align: center,
          inset: 4pt,
          stroke: (x, y) => if y == 0 { (bottom: 0.5pt + rgb("#000000")) } else { none },
          fill: (x, y) => if x == 13 { rgb("#0088ff7a") } else { none },
          [Ziffer],[5],[9],[0],[1],[2],[3],[4],[1],[2],[3],[4],[5],[7],
          [Gewicht],[1],[3],[1],[3],[1],[3],[1],[3],[1],[3],[1],[3],[1],
          [Produkt],[5],[27],[0],[3],[2],[9],[4],[3],[2],[9],[4],[15],[7],
        )
        grid(
          columns: (auto, auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {left} else if x == 1 {right} else if x == 2 {center} else {left},
          [Prüfziffer:],[$x_13$],[$equiv$],[$-(5 + 27 + 0 + 3 + 2 + 9 + 4 + 3 + 2 + 9 + 4 + 15) = -83 equiv 7 mod 10$ #h(1em) ✓],
          [Gültig:],[$83 + 7$],[$=$],[$90 equiv 0 mod 10$ #h(1em) ✓],
          [Ziffer falsch ($9 arrow.r 2$):],[$90 - 27 + 6$],[$=$],[$69 equiv 9 equiv.not 0 mod 10$ #h(1em) $arrow.r.double$ Fehler in GTIN erkannt],
          [Tausch ($9 arrow.l.r 0$):],[$90 - 27 + 9$],[$=$],[$72 equiv 2 equiv.not 0 mod 10$ #h(1em) $arrow.r.double$ Fehler in GTIN erkannt],
        )
      }),
 
      // Beispiel Verschiebung
      {
        [*Verschiebung mit $delta = 5$:*]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$C hat(=) 2$],[$arrow.bar$],[$2 + 5 = 7 hat(=) H$],
          [$X hat(=) 23$],[$arrow.bar$],[$23 + 5 = 28 equiv 2 mod 26 hat(=) C$],
        )
      },
 
      // Beispiel schlechtes alpha
      {
        [*Affin mit $alpha = 13, beta = 4$:* $n arrow.bar n' = (13 dot n + 4) mod 26$]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {left} else {left},
          [INPUT],[$arrow.r$],[ALTER],
          [$8, 13, 15, 20, 19$],[codieren],[$0, 11, 19, 4, 17$],
          [$4, 17, 17, 4, 17$],[chiffrieren],[$4, 17, 17, 4, 17$],
          [ERRER],[ent-codieren],[ERRER],
        )
        [z.B. $8 arrow.bar 13 dot 8 + 4 = 108 equiv 4 mod 26$]
        linebreak()
        [13 ist keine gute Wahl für $alpha$, weil $op("ggT")(13, 26) eq.not 1$.]
      },
 
      // Beispiel gutes alpha
      grid.cell(colspan: 2, {
        [Ein besseres $alpha$ wäre z.B. $alpha = 3$, weil $3 dot 9 = 27 equiv 1 mod 26$ ($tilde(alpha) = 9$), oder $alpha = 25$, weil $25 dot (-1) equiv 1 mod 26$.]
        grid(
          columns: (auto, auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {left} else if x == 2 {center} else {left},
          [*$alpha = 3, beta = 4$:*],[Verschlüsseln:],[$I hat(=) 8$],[$arrow.bar 8 dot 3 + 4 = 28 equiv 2 mod 26 hat(=) C$],
          [],[Entschlüsseln:],[$C hat(=) 2$],[$arrow.bar (2 - 4) dot 9 = -18 equiv 8 mod 26 hat(=) I$],
        )
      }),
    )
  }
)
 
#pagebreak()
 
// Satz des kleinen Fermat
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[2.7 *Satz des kleinen Fermat*]
]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Satz 18
      {
        [*Satz 18 (Satz des kleinen Fermat)*]
        linebreak()
        [Sei $p in NN$ eine Primzahl und $x in ZZ without {0}$, so dass $op("ggT")(x,p) = 1$. Dann gilt:]
        linebreak()
        [#h(2em) $x^(p-1) equiv 1 mod p$]
        linebreak()
        [*Hinweis:* Wenn $0 < x < p$, dann ist $op("ggT")(x,p) = 1$ und das Resultat gilt.]
      },
 
      // Lemma
      {
        [*Lemma* (auf dem Weg zum Beweis)]
        linebreak()
        [Sei $p in NN$ eine Primzahl und $a, b, x in ZZ without {0}$. Dann gilt:]
        grid(
          columns: (auto, auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {left} else if x == 1 {right} else if x == 2 {center} else {left},
          [(1)],[$(a + b)^p$],[$equiv$],[$(a^p + b^p) mod p$],
          [(2)],[$x^p$],[$equiv$],[$x mod p$],
        )
      },
 
      // Binomialkoeffizienten
      grid.cell(colspan: 2, {
        [*Binomialkoeffizienten:* Die Koeffizienten im Pascal'schen Dreieck sind die *Binomialkoeffizienten*]
        grid(
          columns: (auto, auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$binom(p, k)$],[$=$],[$(p!)/(k! dot (p-k)!)$],[],
          [$binom(p, k) mod p$],[$equiv$],[$0$],[für $0 < k < p$, wenn p Primzahl],
          [$binom(p, k) mod p$],[$equiv$],[$1$],[für $k = 0 or k = p$],
        )
      }),
    )
  }
)
 
// Beispiele kleiner Fermat
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiele:*])
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Inverses mit Fermat
      {
        [*Beispiel 1: Inverses finden*]
        linebreak()
        [$5 in ZZ_31, quad op("ggT")(5, 31) = 1$, 31 ist Primzahl ($p = 31$). Gemäss Satz:]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$5^30$],[$equiv$],[$1 mod 31$],
          [$5 dot 5^29$],[$equiv$],[$1 mod 31 quad arrow.r.double 5^29$ ist multiplikatives Inverses von 5 in $ZZ_31$],
          [$5^29 mod 31$],[$equiv$],[$(5^3)^9 dot 5^2 equiv 1^9 dot 5^2 equiv 25 mod 31$],
          grid.cell(colspan: 3)[($29 = 3 dot 9 + 2$ und $5^3 = 125 equiv 1 mod 31$)],
        )
        [*Schlussresultat:* 25 ist das multiplikative Inverse von 5 in $ZZ_31$.]
      },
 
      // Grosse Potenzen
      {
        [*Beispiel 2: Vereinfachen von grossen Potenzen*]
        linebreak()
        [$5^101 mod 7 equiv ?$]
        linebreak()
        [• kl. Fermat: $5^(7-1) = 5^6 equiv 1 mod 7$]
        linebreak()
        [• $101 = 6 dot 16 + 5$]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$5^101 mod 7$],[$equiv$],[$(5^6)^16 dot 5^5 equiv 5^5$],
          [],[$equiv$],[$(5^2)^2 dot 5 equiv 25^2 dot 5 equiv 4^2 dot 5$],
          [],[$equiv$],[$16 dot 5 equiv 2 dot 5 = 10 equiv 3 mod 7$],
        )
      },
 
      // Pascal'sches Dreieck
      grid.cell(colspan: 2, {
        [*Pascal'sches Dreieck:*]
        grid(
          columns: (auto, auto, auto, 1fr),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$(a + b)^1$],[$=$],[$a + b$],[$1 quad 1$],
          [$(a + b)^2$],[$=$],[$a^2 + 2 a b + b^2$],[$1 quad 2 quad 1$],
          [$(a + b)^3$],[$=$],[$a^3 + 3 a^2 b + 3 a b^2 + b^3$],[$1 quad 3 quad 3 quad 1$],
          [$(a + b)^4$],[$=$],[$a^4 + 4 a^3 b + 6 a^2 b^2 + 4 a b^3 + b^4$],[$1 quad 4 quad 6 quad 4 quad 1$],
          [$(a + b)^5$],[$=$],[$a^5 + 5 a^4 b + 10 a^3 b^2 + 10 a^2 b^3 + 5 a b^4 + b^5$],[$1 quad 5 quad 10 quad 10 quad 5 quad 1$],
        )
        [z.B. $binom(5, 2) = (5!)/(2! dot 3!) = (5 dot 4)/(2 dot 1) = 10$]
      }),
    )
  }
)
 
// Beweise kleiner Fermat
#box(
  width: 100%,
  fill: rgb("#94cef6d2"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Beweis Lemma
      {
        [*"Beweis" Lemma:*]
        linebreak()
        [(1) Da $binom(p, k) mod p equiv 0$ für $0 < k < p$, fallen alle mittleren Terme weg:]
        linebreak()
        [#h(2em) $(a + b)^p equiv (a^p + b^p) mod p$]
        linebreak()
        [(2) Für $x in NN$ mit (1) mehrfach angewendet:]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$x^p$],[$equiv$],[$(underbrace(1 + 1 + ... + 1, x"-mal"))^p equiv (underbrace((1 + ... + 1), (x-1)"-mal") + 1)^p$],
          [],[$equiv$],[$(underbrace(1 + ... + 1, (x-1)"-mal"))^p + 1^p equiv ...$],
          [],[$equiv$],[$underbrace(1^p + 1^p + ... + 1^p, x"-mal") = x mod p$ #h(1em) $square$],
        )
      },
 
      // Beweis kleiner Fermat
      {
        [*Beweis kleiner Fermat:*]
        linebreak()
        [• Ausgangslage: p Primzahl, $op("ggT")(p, x) = 1$]
        linebreak()
        [• Somit: $exists y in ZZ : x dot y equiv 1 mod p$ (x hat ein mult. Inverses y in $ZZ_p$)]
        linebreak()
        [und es folgt mit Lemma (2):]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$x^(p-1)$],[$equiv$],[$x^(p-1) dot (x dot y) equiv x^p dot y$],
          [],[$equiv$],[$x dot y equiv 1 mod p$ #h(1em) $square$],
        )
      },
    )
  }
)
 
#pagebreak()
 
// Satz von Euler
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[2.8 *Satz von Euler*]
]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Eulersche phi-Funktion
      {
        [*Definition 35: Eulersche $phi$-Funktion* (auch *Totient* genannt)]
        grid(
          columns: (auto,auto,auto,auto),
          inset: 5pt,
          align: (x,y) => if x == 0 {left} else if x == 2 {center} else {left},
 
          [Sei],[$n in NN$],[],[],
          [],[$ZZ^*_n$],[$=$],[${x in ZZ_n | x "hat ein mult. Inverses"}$],
          [Dann ist],[],[],[],
          [],[$phi(n)$],[$=$],[$|ZZ^*_n|$],
          [],[],[$hat(=)$],[Anzahl Elemente in $ZZ^*_n$],
          [],[],[$hat(=)$],[Anzahl Elemente in $ZZ_n$ mit mult. Inversem],
          [],[],[$hat(=)$],[Anzahl Elemente $x in ZZ_n$ mit $op("ggT")(n,x) = 1$],
        )
      },
 
      // Satz von Euler
      {
        [*Satz von Euler*]
        linebreak()
        [Sei $n in NN without {0}, z in ZZ, op("ggT")(n,z) = 1$. Dann gilt:]
        linebreak()
        [#h(2em) $z^(phi(n)) equiv 1 mod n$]
        linebreak()
        linebreak()
        [*Im Vergleich zum kleinen Fermat:*]
        linebreak()
        [#h(2em) $z^(p-1) equiv 1 mod p$, p Primzahl]
        linebreak()
        [denn p Primzahl $arrow.r.double^((1)) phi(p) = p - 1$]
      },
 
      // Eigenschaften
      grid.cell(colspan: 2, {
        [*Eigenschaften*]
        grid(
          columns: (auto, auto, auto, 1fr),
          inset: 5pt,
          align: (x,y) => if x == 0 {left} else if x == 2 {center} else {left},
 
          [(1)],[p Primzahl:],[],[$ZZ_p = {0, 1, 2, ..., p-1}, quad ZZ^*_p = {1, 2, 3, ..., p-1}, quad phi(p) = p - 1$],
          [(2)],[$m, n in NN without {0}, op("ggT")(m,n) = 1$:],[],[$phi(n dot m) = phi(n) dot phi(m)$],
          [(3)],[p Primzahl, $n in NN without {0}$:],[],[$phi(p^n) = p^n - p^(n-1) = p^(n-1) (p - 1) = p^n (1 - 1/p)$],
        )
        [*Hinweis:* Die Formeln (1), (2), (3) erlauben das Berechnen von $phi(n)$, wenn die Primfaktorzerlegung von n bekannt ist.]
      }),
 
      // Illustration
      grid.cell(colspan: 2, {
        [*Illustration zu (3):*]
        grid(
          columns: (auto, auto),
          inset: 5pt,
          [$phi(p^n) hat(=) "Anzahl Zahlen" x in ZZ_(p^n) "mit" op("ggT")(x,p^n) = 1$],[],
          [Kandidaten sind $0 lt.eq x lt.eq p^n - 1$, d.h. $p^n$ Zahlen],[],
          [Welche haben $op("ggT")(x,p^n) eq.not 1$?],[],
          [${0, p, 2p, 3p, ..., (p^(n-1) - 1) dot p}$],[d.h. $p^(n-1)$ Zahlen],
        )
      }),
    )
  }
)
 
// Beispiele Satz von Euler
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiele:*])
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // phi(3) und phi(6)
      {
        [*$phi(n)$ abzählen:*]
        grid(
          columns: (auto,auto,auto,auto),
          inset: 5pt,
          [$phi(3) :$],[$ZZ_3 = {0,1,2}$],[$ZZ^*_3 = {1,2}$],[$phi(3) = |{1,2}| = 2$],
          [$phi(6) :$],[$ZZ_6 = {0,1,2,3,4,5}$],[$ZZ^*_6 = {1,5}$],[$phi(6) = 2$],
        )
        [Mit (2): $phi(6) = phi(2 dot 3) = phi(2) dot phi(3) = (2-1) dot (3-1) = 1 dot 2 = 2$]
      },
 
      // phi(24)
      {
        [*$phi(n)$ mit Formeln:*]
        grid(
          columns: (auto, auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$phi(24)$],[$=$],[$phi(8 dot 3) = phi(8) dot phi(3)$],[(2)],
          [],[$=$],[$phi(2^3) dot phi(3)$],[],
          [],[$=$],[$(2^3 - 2^2) dot phi(3)$],[(3)],
          [],[$=$],[$(2^3 - 2^2) dot 2 = (8 - 4) dot 2 = 8$],[(1)],
        )
        [Test: $ZZ^*_24 = {1, 5, 7, 11, 13, 17, 19, 23}$ #h(1em) ✓]
      },
 
      // phi(p^n) mit p = 3, n = 4
      {
        [*Illustration mit $p = 3, n = 4$:*]
        linebreak()
        [$ZZ_(3^4) = ZZ_81 = {0, 1, 2, 3, 4, ..., 80}$]
        linebreak()
        [$op("ggT")(x, 81) eq.not 1$ für ${0, 3, 6, ..., 78}$, d.h. $3^3 = 27$ Zahlen]
        linebreak()
        [$phi(81) = 3^4 - 3^3 = 81 - 27 = 54$]
      },
 
      // Satz von Euler überprüfen
      {
        [*Satz von Euler überprüfen:*]
        linebreak()
        [$n = 10, quad ZZ^*_10 = {1, 3, 7, 9}, quad phi(10) = 4$]
        linebreak()
        [z.B. $z = 9, quad op("ggT")(9, 10) = 1$]
        linebreak()
        [$9^4 mod 10 equiv (9^2)^2 equiv 81^2 equiv 1^2 equiv 1 mod 10$ #h(1em) ✓]
      },
    )
  }
)
 
#pagebreak()
 
// RSA-Verschlüsselung
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[2.9 *RSA-Verschlüsselung* (Rivest, Shamir, Adleman)]
]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Funktionsweise
      {
        [*Funktionsweise*]
        grid(
          columns: (auto, 1fr),
          stroke: none,
          inset: 4pt,
          align: left,
          [(0)],[Wähle zwei Primzahlen p, q],
          [(1)],[$n = p dot q$],
          [(2)],[$phi(n) = phi(p) dot phi(q) = (p-1) dot (q-1)$],
          [(3)],[Wähle a, $0 < a < phi(n)$ mit $op("ggT")(a, phi(n)) = 1$],
          [(4)],[Sei b das multiplikative Inverse von a in $ZZ_(phi(n))$, d.h. $a dot b mod phi(n) = 1$],
          [(5)],[Der öffentliche Schlüssel ist $(n, b)$],
          [(6)],[Der private Schlüssel ist $(n, a)$],
          [(7)],[Codieren: $A arrow.r 1, B arrow.r 2, ..., Z arrow.r 26$],
          [(8)],[Verschlüsseln einer Zahl $c_i in {1, 2, ..., 26}$: #h(1em) $d_i = c_i^b mod n$],
          [(9)],[Entschlüsseln mit: #h(1em) $e_i = d_i^a mod n$],
        )
      },
 
      // Hinweise RSA
      {
        [*Hinweise:*]
        linebreak()
        [• In der Praxis sind p, q sehr gross und die Bedingung $op("ggT")(c_i, n) = 1$ ist erfüllt.]
        linebreak()
        [• Wenn wir z.B. $n = 33$ haben, können Verschlüsselungsoperationen zu Zahlen $0, 1, 2, ..., 32$ führen. Diese sind in unserer einfachen Codier-Tabelle nicht enthalten. Entweder grössere Codier-Tabelle nutzen oder Zahlen übersetzen.]
      },
    )
  }
)
 
// Beispiel RSA
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiel:*])
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Schlüssel erzeugen
      {
        [*Schlüssel erzeugen:*]
        grid(
          columns: (auto, 1fr),
          stroke: none,
          inset: 4pt,
          align: left,
          [(0)],[$p = 3, q = 11$],
          [(1)],[$n = p dot q = 33$],
          [(2)],[$phi(33) = phi(3) dot phi(11) = 2 dot 10 = 20$],
          [(3)],[$a = 7 quad (op("ggT")(7, 20) = 1)$],
          [(4)],[$7 dot b equiv 1 mod 20 arrow.r.double b = 3$],
          [(5)],[öffentlich: $n = 33, b = 3$],
          [(6)],[privat: $n = 33, a = 7$],
        )
      },
 
      // Ver- und Entschlüsseln
      {
        [*Ver- und Entschlüsseln:* $G hat(=) 7, M hat(=) 13$]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [(8) $c_i = 7$:],[$d_i$],[$= 7^3 mod 33$],
          [],[],[$equiv 7 dot 49 equiv 7 dot 16 = 112 equiv 13 mod 33 hat(=) M$],
          [(9)],[$e_i$],[$= 13^7 mod 33$],
          [],[],[$equiv (13^2)^3 dot 13 equiv 169^3 dot 13 equiv 4^3 dot 13$],
          [],[],[$equiv 64 dot 13 equiv (-2) dot 13 = -26 equiv 7 mod 33 hat(=) G$],
        )
      },
    )
  }
)
 
// Beweis RSA
#box(
  width: 100%,
  fill: rgb("#94cef6d2"),
  inset: 4pt,
  {
    grid(
      columns: 1fr,
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Weshalb ist e_i = c_i
      {
        [*Weshalb ist $e_i = c_i mod n$?*]
        grid(
          columns: (auto, auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$e_i$],[$=$],[$d_i^a mod n equiv (c_i^b)^a mod n$],[(Verschlüsselung)],
          [],[$equiv$],[$c_i^(a dot b) mod n$],[(Potenzregel)],
          grid.cell(colspan: 4)[Wir wissen, dass $a dot b mod phi(n) = 1 arrow.r.double a dot b = t dot phi(n) + 1, quad t in ZZ$. Somit:],
          [$e_i$],[$equiv$],[$c_i^(a dot b) mod n equiv c_i^(t dot phi(n) + 1)$],[],
          [],[$equiv$],[$c_i dot (c_i^(phi(n)))^t equiv c_i dot 1^t equiv c_i mod n$],[wenn $op("ggT")(c_i, n) = 1$, dann (Euler) $c_i^(phi(n)) equiv 1 mod n$ #h(1em) $square$],
        )
      },
    )
  }
)
 
#pagebreak()
 
// Lineare Algebra
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[3. *Lineare Algebra*]
]
 
// Lineare Gleichungssysteme
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[3.1 *Lineare Gleichungssysteme (LGS)*]
]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Begriffe LGS
      {
        [*Begriffe*]
        grid(
          columns: (auto, 1fr),
          stroke: none,
          inset: 5pt,
          align: left,
          [*Homogenes LGS*],[$M dot arrow(x) = arrow(0)$],
          [*Inhomogenes LGS*],[$M dot arrow(x) = arrow(b)$],
          [*Kern*],[Lösungsmenge des homogenen LGS: ${arrow(x) in RR^n | M arrow(x) = arrow(0)}$],
        )
      },
 
      // Lösbarkeit
      {
        [*Lösbarkeit* (nach dem Gauss-Verfahren, Stufenform)]
        linebreak()
        [p = Anzahl Pivot-Variablen, n = Anzahl Unbekannte, m = Anzahl Gleichungen]
        grid(
          columns: (auto, 1fr),
          stroke: none,
          inset: 5pt,
          align: left,
          [•],[Wenn $b_(p+1) = ... = b_m = 0$, dann ist das LGS lösbar (homogenes Gleichungssystem), sonst unlösbar.],
          [•],[Wenn $p = n$, dann hat das LGS genau eine Lösung.],
          [•],[Wenn $p < n$, dann hat das LGS unendlich viele Lösungen ($n - p$ freie Parameter).],
        )
      },
 
      // Erweiterte Koeffizientenmatrix
      grid.cell(colspan: 2, {
        [*Erweiterte Koeffizientenmatrix*]
        grid(
          columns: (auto, auto, auto),
          inset: 5pt,
          stroke: none,
          align: left,
          [$A dot arrow(x)$], [$=$], [$arrow(b)$],
          [$(A | arrow(b))$], [$in$], [$RR^(n times (m+1))$],
        )
 
        $(A | arrow(b)) = mat(
          augment: #3,
          a_11, ..., a_(1 m), b_1;
          dots.v, , dots.v, dots.v;
          a_(n 1), ..., a_(n m), b_n;
        )$
      }),
    )
  }
)
 
#let z0 = grid.cell(fill: rgb("#adffc8ac"))[$0$]
#let ct = grid.cell(colspan: 6, align: center)[$arrow.b$]
 
// Beispiele LGS
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiele:*])
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Erweiterte Koeffizientenmatrix
      {
        [*Erweiterte Koeffizientenmatrix*]
        grid(
          columns: (auto, auto, auto),
          inset: 7pt,
          stroke: none,
          align: left,
          [$x_1 + 2 x_2$], [$=$], [$5$],
          [$3 x_1 + 4 x_2$], [$=$], [$6$],
        )
 
        $mat(
          1, 2;
          3, 4;
        ) dot vec(x_1, x_2) = vec(5, 6)
        quad arrow.double quad
        (A | arrow(b)) = mat(
          augment: #2,
          1, 2, 5;
          3, 4, 6;
        )$
      },
 
      // Gauss-Verfahren mit Gleichungen
      {
        [*Gauss-Verfahren mit Gleichungen*]
        grid(
          columns: (auto, auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {left} else if x == 1 {left} else if x == 2 {left} else {left},
          [(I)],[],[$x_1 + x_2 + x_3 = -6$],[],
          [(II)],[],[$x_1 + 2 x_2 + 3 x_3 = -10$],[],
          [(III)],[],[$2 x_1 + 3 x_2 + 6 x_3 = -18$],[],
          grid.cell(colspan: 4)[$arrow.b.double$],
          [(II')],[$= ("II") - ("I")$],[$x_2 + 2 x_3 = -4$],[],
          [(III')],[$= ("III") - 2("I")$],[$x_2 + 4 x_3 = -6$],[],
          grid.cell(colspan: 4)[$arrow.b.double$],
          [(III'')],[$= ("III'") - ("II'")$],[$2 x_3 = -2$],[$arrow.r.double x_3 = -1$],
          [(II'')],[$= ("II'")$],[$x_2 + 2 x_3 = -4$],[$arrow.r.double x_2 = -4 - 2 x_3 = -2$],
          [(I'')],[$= ("I")$],[$x_1 + x_2 + x_3 = -6$],[$arrow.r.double x_1 = -6 - x_2 - x_3 = -3$],
        )
        [Rückwärtssubstitution von unten nach oben: $arrow(x) = vec(x_1, x_2, x_3) = vec(-3, -2, -1)$]
      },
 
      // Gauss-Tableau
      grid.cell(colspan: 2, {
        [*Gauss-Tableau* (gleiches LGS)]
        grid(
          columns: (1fr, 1fr),
          column-gutter: 12pt,
 
          grid(
            columns: (auto, 1fr, 1fr, 1fr, 1fr, auto),
            align: center,
            inset: 4pt,
            stroke: (x, y) => if y == 0 { (bottom: 0.5pt + rgb("#000000")) } else if x == 4 { (left: 0.5pt + rgb("#000000")) } else { none },
            [],[$x_1$],[$x_2$],[$x_3$],[$1$],[],
            [(I)],[1],[1],[1],[-6],[],
            [(II)],[1],[2],[3],[-10],[$-("I")$],
            [(III)],[2],[3],[6],[-18],[$-2("I")$],
            ct,
            [(I')],[1],[1],[1],[-6],[],
            [(II')],z0,[1],[2],[-4],[],
            [(III')],z0,[1],[4],[-6],[$-("II'")$],
            ct,
            [(I'')],[1],[1],[1],[-6],[],
            [(II'')],z0,[1],[2],[-4],[],
            [(III'')],z0,z0,[2],[-2],[$dot 1/2$],
          ),
 
          grid(
            columns: (auto, 1fr, 1fr, 1fr, 1fr, auto),
            align: center,
            inset: 4pt,
            stroke: (x, y) => if y == 0 { (bottom: 0.5pt + rgb("#000000")) } else if x == 4 { (left: 0.5pt + rgb("#000000")) } else { none },
            [],[$x_1$],[$x_2$],[$x_3$],[$1$],[],
            [(I''')],[1],[1],[1],[-6],[$-("III'''")$],
            [(II''')],z0,[1],[2],[-4],[$-2("III'''")$],
            [(III''')],z0,z0,[1],[-1],[],
            ct,
            [(I'''')],[1],[1],z0,[-5],[$-("II''''")$],
            [(II'''')],z0,[1],z0,[-2],[],
            [(III'''')],z0,z0,[1],[-1],[],
            ct,
            [],[1],z0,z0,[-3],[],
            [],z0,[1],z0,[-2],[],
            [],z0,z0,[1],[-1],[],
          ),
        )
        [Nach der Stufenform: Koeffizientenmatrix $A = mat(1, 1, 1; 0, 1, 2; 0, 0, 1)$, Ergebnisvektor $arrow(b) = vec(-6, -4, -1)$, LGS $A dot arrow(x) = arrow(b)$ mit Lösung $arrow(x) = vec(-3, -2, -1)$.]
      }),
    )
  }
)
 
#pagebreak()
 
// Vektoren
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[3.2 *Vektoren*]
]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Begriffe Vektoren
      {
        [*Begriffe*]
        grid(
          columns: (auto, 1fr),
          stroke: none,
          inset: 5pt,
          align: left,
          [*Vektor*],[Liste von Zahlen],
          [*Nullvektor*],[$arrow(0) = vec(0, 0, 0)$],
          [*Ortsvektor*],[$arrow(p)$ vom Nullpunkt $(0, 0, 0)$ zum Punkt P],
          [*Richtungsvektor*],[$arrow(A B) = arrow(b) - arrow(a)$ vom Punkt A zum Punkt B],
          [*Betrag (Länge)*],[$|arrow(a)| = sqrt(a_1^2 + a_2^2 + a_3^2)$],
        )
      },
 
      // Vektorrechnen
      {
        [*Vektorrechnen*]
        grid(
          columns: (auto, 1fr),
          stroke: none,
          inset: 5pt,
          align: left,
          [*Addition:*],[$arrow(v) + arrow(w) = vec(v_1 + w_1, v_2 + w_2, v_3 + w_3)$],
          [*Multiplikation mit Skalar:*],[$lambda dot arrow(v) = vec(lambda dot v_1, lambda dot v_2, lambda dot v_3)$],
          [*Linearkombination:*],[$display(sum_(k=1)^n) lambda_k dot arrow(v_k)$ #h(0.5em) (Vektoren werden jeweils mit einer Zahl multipliziert und summiert)],
        )
      },
 
      // Skalarprodukt
      {
        [*Skalarprodukt*]
        grid(
          columns: (auto, auto, auto),
          inset: 5pt,
          stroke: none,
          align: left,
          [$arrow(x), arrow(y)$], [$in$], [$RR^n$],
          [$arrow(x) dot arrow(y)$], [$in$], [$RR "  (Ergebnis = Skalar)"$],
          [$arrow(x) dot arrow(y)$], [$=$], [$arrow(x)^T dot arrow(y)$],
        )
 
        $vec(x_1, dots.v, x_n) dot vec(y_1, dots.v, y_n) = mat(x_1, ..., x_n) dot vec(y_1, dots.v, y_n) = x_1 y_1 + ... + x_n y_n = display(sum_(i=1)^n) x_i y_i$
        linebreak()
        [Falls die Vektoren senkrecht zueinander stehen, ist das Skalarprodukt gleich 0.]
      },
 
      // Kreuzprodukt
      {
        [*Kreuzprodukt* (nur in $RR^3$, Ergebnis = Vektor)]
        linebreak()
        $vec(a_1, a_2, a_3) times vec(b_1, b_2, b_3) = vec(a_2 b_3 - a_3 b_2, a_3 b_1 - a_1 b_3, a_1 b_2 - a_2 b_1)$
        grid(
          columns: (auto, 1fr),
          stroke: none,
          inset: 4pt,
          align: left,
          [Anti-kommutativ:],[$arrow(a) times arrow(b) = -arrow(b) times arrow(a)$ #h(0.5em) $arrow.r.double arrow(a) times arrow(a) = arrow(0)$],
          [Distributiv:],[$arrow(a) times (arrow(b) + arrow(c)) = arrow(a) times arrow(b) + arrow(a) times arrow(c)$],
          [Gemischt-assoziativ:],[$lambda (arrow(a) times arrow(b)) = (lambda arrow(a)) times arrow(b) = arrow(a) times (lambda arrow(b))$],
          [*Nicht* assoziativ:],[$(arrow(a) times arrow(b)) times arrow(c) eq.not arrow(a) times (arrow(b) times arrow(c))$],
        )
      },
 
      // Geometrische Eigenschaften Kreuzprodukt
      {
        [*Geometrische Eigenschaften Kreuzprodukt*]
        linebreak()
        [• $arrow(a) times arrow(b)$ steht immer senkrecht auf $arrow(a)$ und auf $arrow(b)$.]
        linebreak()
        [• $arrow(a), arrow(b), arrow(a) times arrow(b)$ bilden ein Rechtssystem.]
        linebreak()
        [• $|arrow(a) times arrow(b)|$ = Flächeninhalt des von $arrow(a)$ und $arrow(b)$ aufgespannten Parallelogramms $= |arrow(a)| dot |arrow(b)| dot sin(phi)$]
      },
 
      // Spatprodukt
      {
        [*Spatprodukt (Volumen eines Spats)*]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$V$],[$=$],[$|det mat(arrow.t, arrow.t, arrow.t; arrow(a), arrow(b), arrow(c); arrow.b, arrow.b, arrow.b)| = |arrow(a) dot (arrow(b) times arrow(c))|$],
          [],[$=$],[Grundfläche $dot$ Höhe],
          [],[$=$],[$|arrow(b) times arrow(c)| dot |arrow(a)| dot |cos(phi)|$],
        )
      },
 
      // Lineare Abhängigkeit
      grid.cell(colspan: 2, {
        [*Lineare Abhängigkeiten*]
        linebreak()
        v(1em)
        [Geg.: $arrow(v_1), arrow(v_2), ..., arrow(v_n)$]
        linebreak()
        v(1em)
        [$"Der Ausdruck  " display(sum_(k=1)^n) lambda_k dot arrow(v_k) "  heisst Linearkombination der Vektoren " arrow(v_1), ..., arrow(v_n)$]
        linebreak()
        [$"egal welche Zahlen für " lambda_k " eingesetzt werden."$]
        linebreak()
        v(1em)
        [$"Die Vektoren " arrow(v_1), arrow(v_2), ..., arrow(v_n) " sind linear unabhängig, wenn die Gleichung " display(sum_(k=1)^n) lambda_k dot arrow(v_k) = arrow(0) " nur die Lösung"$]
        linebreak()
        [$lambda_1 = lambda_2 = ... = lambda_n = 0 " hat."$]
        linebreak()
        v(1em)
        [*Multiplikation Matrix mit Vektor*]
        linebreak()
        v(1em)
        $mat(
          dots.v, dots.v, , dots.v;
          arrow(v_1), arrow(v_2), ..., arrow(v_n);
          dots.v, dots.v, , dots.v;
        ) dot
        vec(lambda_1, dots.v, lambda_n)$
 
        $ = lambda_1 dot arrow(v_1) + lambda_2 dot arrow(v_2) + ... + lambda_n dot arrow(v_n) = arrow(0) quad cases("nur Lösung " lambda_1 = lambda_2 = ... = lambda_n = 0 arrow.r.double "linear unabhängig", "sonst" arrow.r.double "linear abhängig")$
        linebreak()
        v(2em)
        $mat(
          augment: #4,
          v_(1 1), v_(2 1), ..., v_(n 1), 0;
          dots.v, dots.v, , dots.v, dots.v;
          v_(1 m), v_(2 m), ..., v_(n m), 0;
        ) arrow.l " Homogenes lineares Gleichungssystem"$
      }),
    )
  }
)
 
// Beispiele Vektoren
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiele:*])
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Richtungsvektor und Betrag
      {
        [*Richtungsvektor und Betrag*]
        linebreak()
        [$A = (1;1), B = (2;3) quad arrow.r.double quad arrow(A B) = vec(2 - 1, 3 - 1) = vec(1, 2)$]
        linebreak()
        linebreak()
        [$arrow(a) = vec(2, -3, 5) quad arrow.r.double quad |arrow(a)| = sqrt(2^2 + (-3)^2 + 5^2) = sqrt(38)$]
      },
 
      // Vektorrechnen
      {
        [*Vektorrechnen*]
        linebreak()
        [Addition: $vec(1, 2, 3) + vec(5, -9, 4) = vec(1+5, 2+(-9), 3+4) = vec(6, -7, 7)$]
        linebreak()
        linebreak()
        [Skalar: $3 dot vec(1, 2, 3) = vec(3 dot 1, 3 dot 2, 3 dot 3) = vec(3, 6, 9)$]
      },
 
      // Diagramm Addition
      {
        [*Addition grafisch:* $arrow(a) = vec(1, 2), arrow(b) = vec(2, 1), arrow(c) = arrow(a) + arrow(b) = vec(3, 3)$]
        lq.diagram(
          width: 100%,
          height: 4cm,
          legend: (position: left + top),
          lq.plot((0, 1), (0, 2), mark: none, label: $arrow(a)$),
          lq.plot((0, 2), (0, 1), mark: none, label: $arrow(b)$),
          lq.plot((0, 3), (0, 3), mark: none, label: $arrow(c)$),
          lq.plot((1, 3), (2, 3), mark: none, stroke: 0.5pt + rgb("#000000")),
          lq.plot((2, 3), (1, 3), mark: none, stroke: 0.5pt + rgb("#000000")),
        )
      },
 
      // Diagramm lineare Abhängigkeit
      {
        [*Linear unabhängig / abhängig grafisch*]
        grid(
          columns: (1fr, 1fr),
          column-gutter: 6pt,
          lq.diagram(
            width: 100%,
            height: 3.5cm,
            title: [unabhängig],
            legend: (position: left + top),
            lq.plot((0, 1), (0, 2), mark: none, label: $vec(1, 2)$),
            lq.plot((0, 2), (0, 1), mark: none, label: $vec(2, 1)$),
          ),
          lq.diagram(
            width: 100%,
            height: 3.5cm,
            title: [abhängig],
            legend: (position: left + top),
            lq.plot((0, 2), (0, 2), mark: none, label: $vec(2, 2)$),
            lq.plot((0, 1), (0, 1), mark: none, label: $vec(1, 1)$),
          ),
        )
      },
 
      // Skalarprodukt
      {
        set par(leading: 1em)
        [*Skalarprodukt*]
        linebreak()
        [$arrow(x), arrow(y) in RR^3 ; quad arrow(x) dot arrow(y) in RR$]
        linebreak()
        $vec(1, 2, 3) dot vec(4, -5, 6) = mat(1, 2, 3) dot vec(4, -5, 6) = 1 dot 4 + 2 dot (-5) + 3 dot 6 = 12$
        linebreak()
        $mat(4, -5, 6) dot vec(1, 2, 3) = 4 dot 1 + (-5) dot 2 + 6 dot 3 = 12 "  (gleiches Ergebnis)"$
        linebreak()
        $vec(1, 2) dot vec(2, -1) = 1 dot 2 + 2 dot (-1) = 0 quad arrow.double quad "orthogonal"$
      },
 
      // Kreuzprodukt
      {
        [*Kreuzprodukt*]
        linebreak()
        $vec(3, 2, 1) times vec(-1, 0, 2) = vec(2 dot 2 - 1 dot 0, 1 dot (-1) - 3 dot 2, 3 dot 0 - 2 dot (-1)) = vec(4, -7, 2)$
        linebreak()
        [Test (senkrecht): $vec(4, -7, 2) dot vec(3, 2, 1) = 12 - 14 + 2 = 0$ #h(1em) ✓]
      },
    )
  }
)
 
#pagebreak()
 
// Vektorräume und lineare Abbildungen
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[3.3 *Vektorräume und lineare Abbildungen*]
]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Vektorraum
      {
        [*Vektorraum*]
        linebreak()
        [Ein Vektorraum ist eine Menge V mit den Rechenoperationen:]
        linebreak()
        [#h(2em) $plus.o: V times V -> V, quad (arrow(v), arrow(w)) |-> arrow(v) plus.o arrow(w)$]
        linebreak()
        [#h(2em) $dot.o: RR times V -> V, quad (lambda, arrow(v)) |-> lambda dot.o arrow(v)$]
        linebreak()
        [mit den Eigenschaften:]
        grid(
          columns: (auto, 1fr),
          stroke: none,
          inset: 3pt,
          align: left,
          grid.cell(colspan: 2)[*Vektoraddition:*],
          [•],[_Assoziativgesetz_: $u plus.o (v plus.o w) = (u plus.o v) plus.o w$],
          [•],[_Neutrales Element_ $0_V in V$ mit $v plus.o 0_V = 0_V plus.o v = v$],
          [•],[_Inverses Element_ $-v in V$ mit $v plus.o (-v) = (-v) plus.o v = 0_V$],
          [•],[_Kommutativgesetz_: $v plus.o u = u plus.o v$],
          grid.cell(colspan: 2)[*Skalarmultiplikation:*],
          [•],[$alpha dot.o (u plus.o v) = (alpha dot.o u) plus.o (alpha dot.o v)$],
          [•],[$(alpha + beta) dot.o v = (alpha dot.o v) plus.o (beta dot.o v)$],
          [•],[$(alpha dot beta) dot.o v = alpha dot.o (beta dot.o v)$],
          [•],[$1 dot.o v = v$ für das _Einselement_ $1 in K$ des _Skalarkörpers_],
        )
      },
 
      // Untervektorraum und Kern
      {
        [*Untervektorraum*]
        linebreak()
        [Eine Teilmenge V eines Vektorraums W heisst *Untervektorraum* von W, wenn V selbst ein Vektorraum ist. Heisst: Summen und Vielfache von Elementen aus V liegen wieder in V (insbesondere $arrow(0) in V$).]
        linebreak()
        [z.B. eine Ebene durch den Ursprung ist ein 2-dimensionaler Untervektorraum von $RR^3$.]
        linebreak()
        linebreak()
        [*Kern*]
        linebreak()
        [$"Kern"(A) = U = {arrow(x) in RR^n | A arrow(x) = arrow(0)}, quad A in RR^(m times n)$]
        linebreak()
        [ist ein Untervektorraum von $RR^n$.]
      },
 
      // Lineare Abbildung
      grid.cell(colspan: 2, {
        [*Lineare Abbildung*]
        linebreak()
        [Eine lineare Abbildung ist eine Funktion $L : cases(RR^n &-> RR^m, arrow(x) &|-> L(arrow(x)))$ mit den Eigenschaften:]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$L(arrow(x) + arrow(y))$],[$=$],[$L(arrow(x)) + L(arrow(y))$],
          [$L(lambda arrow(x))$],[$=$],[$lambda L(arrow(x))$],
        )
        [Für jede lineare Abbildung $L: RR^n -> RR^m$ gibt es eine (Abbildungs-)Matrix $M in RR^(m times n)$ mit $L(arrow(x)) = M arrow(x)$:]
        linebreak()
        [#h(2em) $M = mat(m_(1 1), ..., m_(1 n); dots.v, , dots.v; m_(m 1), ..., m_(m n)), quad m_(i j) = arrow(e)_i dot L(arrow(e)_j)$]
        linebreak()
        [$"Kern"(L) = {arrow(0)} arrow.l.r.double L$ ist injektiv.]
      }),
    )
  }
)
 
// Beispiel lineare Abbildung
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiel:*])
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Abbildung berechnen
      {
        [*Lineare Abbildung* mit $M = mat(-2, 0; 0, -1)$]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$arrow(a) = vec(1, 2)$],[$arrow.bar$],[$arrow(c) = M arrow(a) = vec(-2, -2)$],
          [$arrow(b) = vec(3, 2)$],[$arrow.bar$],[$arrow(d) = M arrow(b) = vec(-6, -2)$],
        )
      },
 
      // Abbildung grafisch
      lq.diagram(
        width: 100%,
        height: 4cm,
        legend: (position: left + top),
        lq.plot((0, 1), (0, 2), mark: none, label: $arrow(a)$),
        lq.plot((0, 3), (0, 2), mark: none, label: $arrow(b)$),
        lq.plot((0, -2), (0, -2), mark: none, label: $arrow(c)$),
        lq.plot((0, -6), (0, -2), mark: none, label: $arrow(d)$),
      ),
    )
  }
)
 
#pagebreak()
 
// Matrizen
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[3.4 *Matrizen*]
]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Definition Matrix
      {
        [*Definition*]
        linebreak()
        [Matrix mit 2 Zeilen und 3 Spalten:]
        linebreak()
        [#h(2em) $A = mat(1, 4, 5; 2, 3, 7) in RR^(2 times 3)$]
        linebreak()
        [Komponenten von A: $a_(i j)$, i: Zeilenindex, j: Spaltenindex. Bsp: $a_(2 3) = 7$]
        linebreak()
        linebreak()
        [Matrix mit 2 Zeilen und 4 Spalten: $mat(
          1,1,1,1;
          1,1,1,1
        ) in RR^(2 times 4)$]
      },
 
      // Matrizen als Vektoren
      {
        [*Matrizen als Vektoren interpretieren*]
        linebreak()
        [$A in RR^(2 times 3)$ ist ein 6-dimensionaler Vektorraum:]
        grid(
          columns: (auto, auto),
          stroke: none,
          inset: 4pt,
          align: left,
          [Variante 1 (zeilenweise):],[$(a_(1 1), a_(1 2), a_(1 3), a_(2 1), a_(2 2), a_(2 3)) = (1, 4, 5, 2, 3, 7)$],
          [Variante 2 (spaltenweise):],[$(a_(1 1), a_(2 1), a_(1 2), a_(2 2), a_(1 3), a_(2 3)) = (1, 2, 4, 3, 5, 7)$],
        )
        [$RR^n$ interpretiere als $cases(RR^(n times 1) -> vec(a_1, dots.v, a_n) "Spaltenvektor", RR^(1 times n) -> mat(a_1, dots, a_n) "Zeilenvektor")$]
      },
 
      // Zeilen- und Spaltenvektoren
      grid.cell(colspan: 2, {
        [*Zeilen- und Spaltenvektoren*]
        grid(
          columns: (1fr, 1fr),
          column-gutter: 12pt,
          [Zu A gehörige Zeilenvektoren: $arrow(a_1) = mat(1, 4, 5), arrow(a_2) = mat(2, 3, 7)$
          $ A = mat(<- arrow(a_1) ->; <- arrow(a_2) ->) = mat(1, 4, 5; 2, 3, 7) $],
          [Zu A gehörige Spaltenvektoren: $arrow(a_1) = vec(1, 2), arrow(a_2) = vec(4, 3), arrow(a_3) = vec(5, 7)$
          $ A = mat(arrow.t, arrow.t, arrow.t; arrow(a_1), arrow(a_2), arrow(a_3); arrow.b, arrow.b, arrow.b) = mat(1, 4, 5; 2, 3, 7) $],
        )
      }),
 
      // Matrixtypen
      grid.cell(colspan: 2, {
        [*Matrixtypen und Begriffe*]
        grid(
          columns: (auto, 1fr),
          stroke: none,
          inset: 4pt,
          align: left,
          [*Spalten-/Zeilenvektoren*],[Spalten bzw. Zeilen der Matrix als Vektoren],
          [*Rang*],[Wie viele Spaltenvektoren einer Matrix linear unabhängig sind],
          [*Nullmatrix*],[$0 = mat(0, dots, 0; dots.v, , dots.v; 0, dots, 0)$],
          [*Quadratische Matrix*],[$M in RR^(n times n)$, gleich viele Zeilen und Spalten],
          [*Diagonalmatrix*],[(immer quadratisch und symmetrisch): $D = mat(d_1, 0, 0; 0, d_2, 0; 0, 0, d_3), quad d_(i j) = 0 "für" i eq.not j$],
          [*Einheitsmatrix*],[(immer diagonal): $E = bb(1) = mat(1, 0, 0; 0, 1, 0; 0, 0, 1)$],
          [*Symmetrische Matrix*],[(immer quadratisch): $A = A^T, quad a_(i j) = a_(j i)$, z.B. $mat(1, 2, 3; 2, 4, 4; 3, 4, 1)$],
          [*Obere Dreiecksmatrix*],[$O = mat(o_1, o_2, o_3; 0, o_4, o_5; 0, 0, o_6), quad o_(i j) = 0 "für" i > j$],
          [*Kovarianzmatrix*],[immer symmetrisch],
          [*Reguläre Matrix*],[Quadratische Matrix mit vollem Rang (Rang = Anzahl Zeilen/Spalten), $det eq.not 0$],
          [*Singuläre Matrix*],[Quadratische Matrix mit kleinerem Rang (Rang < Anzahl Zeilen/Spalten), $det = 0$],
          [*Invertierbare Matrix*],[$A in RR^(n times n)$ heisst invertierbar, wenn es $A^(-1)$ gibt mit $A dot A^(-1) = A^(-1) dot A = E$. Dies ist der Fall, wenn A regulär ist.],
        )
      }),
 
      // Transponieren
      {
        [*Transponieren*]
        linebreak()
        [$A in RR^(m times n) arrow.r.double A^T in RR^(n times m)$]
        linebreak()
        [$A = (a_(i j)), A^T = (a_(j i))$: Rolle von Zeile und Spalte vertauscht.]
      },
 
      // Rechenregeln Matrizen
      {
        [*Rechenregeln*]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 3pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$(A dot B) dot C$],[$=$],[$A dot (B dot C) = A dot B dot C$],
          [$(A + B) dot C$],[$=$],[$A dot C + B dot C$],
          [$C dot (A + B)$],[$=$],[$C dot A + C dot B$],
          [$E dot A$],[$=$],[$A dot E = A "für" A in RR^(n times n)$],
          [$(A^T)^T$],[$=$],[$A$],
          [$(A + B)^T$],[$=$],[$A^T + B^T$],
          [$(lambda A)^T$],[$=$],[$lambda A^T$],
          [$(A dot B)^T$],[$=$],[$B^T dot A^T$],
        )
      },
    )
  }
)
 
// Matrixmultiplikation
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Matrixmultiplikation
      {
        [*3.5 Matrixmultiplikation*]
        grid(
          columns: (auto,auto,auto),
          inset: 5pt,
          stroke: none,
          align: left,
 
          [Matrix],[$dot$],[Matrix],
          [$A in RR^(n times m)$],[;],[$B in RR^(m times l)$],
          grid.cell(colspan: 3)[Spalten des ersten Faktors = Zeilen des zweiten Faktors],
          [$C$],[$=$],[$A dot B in RR^(n times l)$],
          [$c_(i j)$],[$=$],[$display(sum_(k=1)^m) a_(i k) b_(k j)$],
          grid.cell(colspan: 3)[Meistens nicht kommutativ: $A dot B eq.not B dot A$],
        )
      },
 
      // Transponieren Beispiel
      {
        [*Beispiel Transponieren*]
        linebreak()
        $A = mat(1, 0; 0, 2; 3, 1) in RR^(3 times 2), quad A^T = mat(1, 0, 3; 0, 2, 1) in RR^(2 times 3)$
        linebreak()
        $vec(1, 4, 5)^T = mat(1, 4, 5)$
      },
 
      // Matrix mal Vektor
      grid.cell(colspan: 2, {
        [*Matrix mal Vektor*]
        grid(
          columns: (auto, auto, auto, auto, auto, auto, auto),
          inset: 5pt,
          stroke: none,
          align: left,
          [$A$], [$in$], [$RR^(n times m)$], [], [$arrow(x) in RR^m " (x = Spaltenvektor)"$], [$;$], [$arrow(y) in RR^n " (y = Spaltenvektor)"$],
          [$A dot arrow(x)$], [$=$], [$arrow(y)$],
        )
 
        $mat(
          a_11, ..., a_(1 m);
          dots.v, , dots.v;
          a_(n 1), ..., a_(n m);
        ) dot vec(x_1, dots.v, x_m) = vec(a_11 x_1 + ... + a_(1 m) x_m, dots.v, a_(n 1) x_1 + ... + a_(n m) x_m) = vec(y_1, dots.v, y_n)$
 
        grid(
          columns: (auto, auto, auto),
          inset: 5pt,
          stroke: none,
          align: left,
          [$y_i$], [$=$], [$display(sum_(j=1)^m) a_(i j) x_j "  (Zeile i von A mal x)"$],
        )
      }),
 
      // Matrix mal Matrix
      grid.cell(colspan: 2, {
        [*Matrix mal Matrix*]
        grid(
          columns: (auto, auto, auto, auto, auto, auto, auto),
          inset: 5pt,
          stroke: none,
          align: left,
          [$A$], [$in$], [$RR^(n times m)$], [], [$B in RR^(m times p)$], [$;$], [$C in RR^(n times p)$],
          [$A dot B$], [$=$], [$C$],
        )
 
        $mat(
          a_11, ..., a_(1 m);
          dots.v, , dots.v;
          a_(n 1), ..., a_(n m);
        ) dot mat(
          b_11, ..., b_(1 p);
          dots.v, , dots.v;
          b_(m 1), ..., b_(m p);
        ) = mat(
          c_11, ..., c_(1 p);
          dots.v, , dots.v;
          c_(n 1), ..., c_(n p);
        )$
 
        grid(
          columns: (auto, auto, auto),
          inset: 5pt,
          stroke: none,
          align: left,
          [$c_(i j)$], [$=$], [$display(sum_(k=1)^m) a_(i k) b_(k j) "  (Zeile i von A mal Spalte j von B)"$],
          [$A dot B$], [$eq.not$], [$B dot A "  (nicht kommutativ)"$],
        )
      }),
 
      // Dyadisches Produkt
      grid.cell(colspan: 2, {
        [*Dyadisches Produkt*]
        grid(
          columns: (auto, auto, auto, auto, auto, auto, auto),
          inset: 5pt,
          stroke: none,
          align: left,
          [$arrow(x)$], [$in$], [$RR^n$], [], [$arrow(y) in RR^m$], [$;$], [$arrow(x) dot arrow(y)^T in RR^(n times m) "  (Ergebnis = Matrix)"$],
          [$arrow(x) dot arrow(y)^T$], [$=$], [$A$],
        )
 
        $vec(x_1, dots.v, x_n) dot mat(y_1, ..., y_m) = mat(
          x_1 y_1, ..., x_1 y_m;
          dots.v, , dots.v;
          x_n y_1, ..., x_n y_m;
        )$
 
        grid(
          columns: (auto, auto, auto),
          inset: 5pt,
          stroke: none,
          align: left,
          [$a_(i j)$], [$=$], [$x_i dot y_j$],
          [$arrow(x)^T dot arrow(y)$], [$=$], [$"Skalar  (T links)"$],
          [$arrow(x) dot arrow(y)^T$], [$=$], [$"Matrix  (T rechts)"$],
        )
      }),
    )
  }
)
 
// Beispiel Matrixmultiplikation
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiel:*])
    grid(
      columns: 1fr,
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Matrixmultiplikation 2x3 mal 3x2
      {
        $mat(
          2,3,1;
          4,-1,7
        ) dot mat(
          6,4;
          1,0;
          8,9
        )$
        linebreak()
        v(1em)
        $"1. Zeile:" quad mat(2 dot 6 + 3 dot 1 + 1 dot 8, 2 dot 4 + 3 dot 0 + 1 dot 9) = mat(23, 17)$
        linebreak()
        v(1em)
        $"2. Zeile:" quad mat(4 dot 6 + (-1) dot 1 + 7 dot 8, 4 dot 4 + (-1) dot 0 + 7 dot 9) = mat(79, 79)$
        linebreak()
        v(1em)
        $"Zusammengerechnet:" quad mat(
          23, 17;
          79, 79
        )$
      },
    )
  }
)
 
#pagebreak()
 
// Inverse Matrix
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[3.6 *Matrizen invertieren*]
]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: 1fr,
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Vorgehen Inverse
      [*Vorgehen:* Die Matrix A und die Einheitsmatrix E nebeneinander schreiben $(A | E)$ und mit dem Gauss-Verfahren umformen, bis links E steht. Rechts steht dann $A^(-1)$: #h(1em) $(A | E) -> (E | A^(-1))$],
    )
  }
)
 
// Beispiel Inverse
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiel:*])
    grid(
      columns: 1fr,
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Inverse 2x2
      {
        [$A = mat(-1, -2; 3, 1)$]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 5pt,
          align: (x,y) => if x == 0 {center} else {left},
          [],[$mat(augment: #2, -1, -2, 1, 0; 3, 1, 0, 1)$],[$"I" dot (-1)$],
          [$arrow.r$],[$mat(augment: #2, 1, 2, -1, 0; 3, 1, 0, 1)$],[$"II" - 3 dot "I"$],
          [$arrow.r$],[$mat(augment: #2, 1, 2, -1, 0; 0, -5, 3, 1)$],[$"II" dot (-1/5)$],
          [$arrow.r$],[$mat(augment: #2, 1, 2, -1, 0; 0, 1, -3/5, -1/5)$],[$"I" - 2 dot "II"$],
          [$arrow.r$],[$mat(augment: #2, 1, 0, 1/5, 2/5; 0, 1, -3/5, -1/5)$],[],
        )
        [$A^(-1) = mat(1/5, 2/5; -3/5, -1/5) = 1/5 mat(1, 2; -3, -1)$ #h(1em) Test: $A dot A^(-1) = E$ ✓]
      },
    )
  }
)
 
// Determinante
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[3.7 *Determinante*]
]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Berechnung
      grid.cell(colspan: 2, {
        [*Berechnung:* Die Determinante einer quadratischen Matrix ist eine reelle Zahl, $det : cases(RR^(n times n) &-> RR, M &|-> det(M))$]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {left} else if x == 1 {center} else {left},
          [$1 times 1$:],[$det mat(a) =$],[$a$],
          [$2 times 2$:],[$det mat(a, b; c, d) =$],[$a d - c b$],
          [$3 times 3$ (Sarrus):],[$det mat(a_11, a_12, a_13; a_21, a_22, a_23; a_31, a_32, a_33) =$],[$a_11 a_22 a_33 + a_12 a_23 a_31 + a_13 a_21 a_32 - a_31 a_22 a_13 - a_32 a_23 a_11 - a_33 a_21 a_12$],
        )
      }),
 
      // Definition über Eigenschaften
      {
        [*Definition über Eigenschaften:*]
        grid(
          columns: (auto, 1fr),
          stroke: none,
          inset: 4pt,
          align: left,
          [•],[$det(bb(1)) = 1$],
          [•],[Faktor $lambda$ in einer Zeile kann herausgezogen werden: $det(..., lambda arrow(a)_k, ...) = lambda det(..., arrow(a)_k, ...)$],
          [•],[Linear in jeder Zeile: $det(..., arrow(a)_k + arrow(b)_k, ...) = det(..., arrow(a)_k, ...) + det(..., arrow(b)_k, ...)$],
        )
      },
 
      // Weitere Eigenschaften
      {
        [*Weitere Eigenschaften:*]
        grid(
          columns: (auto, 1fr),
          stroke: none,
          inset: 4pt,
          align: left,
          [•],[Beim Vertauschen von zwei Zeilen wechselt die Determinante ihr Vorzeichen.],
          [•],[Zu einer Zeile ein Vielfaches einer anderen Zeile dazuzählen ändert die Determinante nicht.],
          [•],[$det M = 0$, wenn die Zeilen (Spalten) von M linear abhängig sind. Dann sind auch die transformierten Vektoren linear abhängig.],
          [$arrow.r.double$],[$det(M) underbrace(=, "Gauss") (-) det mat(lambda_1, *, *; 0, dots.down, *; 0, 0, lambda_n) = lambda_1 dot ... dot lambda_n$],
        )
      },
 
      // Cramersche Regel
      {
        [*Cramersche Regel* ($2 times 2$)]
        linebreak()
        [$mat(a, b; c, d) vec(x, y) = vec(e, f)$]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$x$],[$=$],[$(det mat(e, b; f, d))/(det mat(a, b; c, d)) = (e d - f b)/(a d - c b)$],
          [$y$],[$=$],[$(det mat(a, e; c, f))/(det mat(a, b; c, d)) = (a f - c e)/(a d - c b)$],
        )
      },
 
      // Geometrische Bedeutung
      {
        [*Geometrische Bedeutung*]
        linebreak()
        [• 2D: Die Determinante sagt aus, um welchen Faktor eine Fläche skaliert wird, wenn sie durch die Matrix transformiert wird.]
        linebreak()
        [• 3D: Volumen eines Spats $= |det mat(arrow.t, arrow.t, arrow.t; arrow(a), arrow(b), arrow(c); arrow.b, arrow.b, arrow.b)| = |arrow(a) dot (arrow(b) times arrow(c))|$]
        linebreak()
        [• Laplace-Entwicklung: Vorzeichen-Schema $mat(+, -, +, dots; -, +, -, dots; +, -, +, dots; dots.v, dots.v, dots.v, dots.down)$]
      },
    )
  }
)
 
// Beispiele Determinante
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiele:*])
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Laplace-Entwicklung
      {
        [*Laplace-Entwicklung* nach der 2. Spalte]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$det mat(0, 2, 1; 1, 0, 1; 3, 4, 2)$],[$=$],[$-2 det mat(1, 1; 3, 2) + 0 det mat(0, 1; 3, 2) - 4 det mat(0, 1; 1, 1)$],
          [],[$=$],[$-2 (2 - 3) + 0 - 4 (0 - 1)$],
          [],[$=$],[$2 + 4 = 6$],
        )
        [Vorgehen: Zeile und Spalte des Elements streichen, Rest-Determinante mit Element und Vorzeichen multiplizieren:]
        linebreak()
        [$mat(0, #text(fill: rgb("#d40000"))[2], 1; 1, 0, 1; 3, 4, 2) -> -2 det mat(1, 1; 3, 2)$]
      },
 
      // Eigenschaften anwenden
      {
        [*Eigenschaften anwenden*]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$det mat(1, 2, 3; 8, 10, 12; 1, 1, 4)$],[$=$],[$2 det mat(1, 2, 3; 4, 5, 6; 1, 1, 4)$],
          [],[$=$],[$det mat(1, 0, 0; 8, 10, 12; 1, 1, 4) + det mat(0, 2, 3; 8, 10, 12; 1, 1, 4)$],
          [],[$=$],[$det mat(1, 0, 0; 8, 10, 12; 1, 1, 4) + 2 det mat(0, 1, 0; 8, 10, 12; 1, 1, 4) + 3 det mat(0, 0, 1; 8, 10, 12; 1, 1, 4)$],
        )
      },
 
      // det = 0
      {
        [*$det = 0$:* $M = mat(1, -2; -2, 4), det(M) = 4 - 4 = 0$]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$arrow(a) = vec(2, 1/2)$],[$arrow.bar$],[$arrow(c) = M arrow(a) = vec(1, -2)$],
          [$arrow(b) = vec(2, -1)$],[$arrow.bar$],[$arrow(d) = M arrow(b) = vec(4, -8)$],
        )
        [$arrow.r.double arrow(c)$ ist linear abhängig zu $arrow(d)$ ($arrow(d) = 4 arrow(c)$).]
      },
 
      // Fläche skalieren
      {
        [*Fläche skalieren:* $det mat(2, 0; 0, 2) = 4$, d.h. die Fläche wird vervierfacht.]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$arrow(a) = vec(1, 1)$],[$arrow.bar$],[$arrow(c) = M arrow(a) = vec(2, 2)$],
          [$arrow(b) = vec(1, -1)$],[$arrow.bar$],[$arrow(d) = M arrow(b) = vec(2, -2)$],
        )
        [Fläche vorher: $|det mat(1, 1; 1, -1)| = 2$, nachher: $|det mat(2, 2; 2, -2)| = 8$]
      },
    )
  }
)
 
#pagebreak()
 
// Eigenwerte
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[3.8 *Eigenwerte und Eigenvektoren*]
]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Definition Eigenwert
      {
        [*Definition*]
        linebreak()
        [Gegeben: Matrix $A in RR^(n times n)$. Ein Vektor $arrow(v) eq.not arrow(0)$ heisst *Eigenvektor* zum *Eigenwert* $lambda$, wenn:]
        linebreak()
        [#h(2em) $A arrow(v) = lambda arrow(v)$]
        grid(
          columns: (auto, auto),
          stroke: none,
          inset: 4pt,
          align: left,
          [],[$A arrow(v) - lambda arrow(v) = arrow(0)$],
          [$arrow.l.r.double$],[$(A - lambda bb(1)) arrow(v) = arrow(0)$],
        )
        [Wenn $lambda$ gegeben ist, ist das ein homogenes LGS in $arrow(v)$. Davon suchen wir nicht-triviale Lösungen ($arrow(v) eq.not arrow(0)$).]
      },
 
      // Charakteristisches Polynom
      {
        [*Charakteristisches Polynom*]
        linebreak()
        [$lambda$ ist Eigenwert von A]
        linebreak()
        [$arrow.l.r.double A - lambda bb(1)$ ist singulär]
        linebreak()
        [$arrow.l.r.double "rang"(A - lambda bb(1)) < n$]
        linebreak()
        [$arrow.l.r.double det(A - lambda bb(1)) = 0$]
        linebreak()
        linebreak()
        [$det(A - lambda bb(1))$ ist ein Polynom vom Grad n (*charakteristisches Polynom*). Die Eigenwerte sind die Nullstellen des charakteristischen Polynoms.]
      },
 
      // Alternative für 2x2
      {
        [*Alternative Berechnung für $2 times 2$*]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [Mean $m$],[$=$],[$1/2 "tr" mat(a, b; c, d) = (a + d)/2 = (lambda_1 + lambda_2)/2$],
          [Product $p$],[$=$],[$det mat(a, b; c, d) = a d - b c = lambda_1 lambda_2$],
          [$lambda_(1,2)$],[$=$],[$m plus.minus sqrt(m^2 - p)$],
        )
      },
 
      // Diagonalisierbar
      {
        [*Diagonalisierbar*]
        linebreak()
        [$A in RR^(n times n)$ heisst *diagonalisierbar*, wenn es eine invertierbare Matrix X gibt, so dass]
        linebreak()
        [#h(2em) $X^(-1) A X = D = mat(lambda_1, 0, 0; 0, dots.down, 0; 0, 0, lambda_n)$]
        linebreak()
        [Dann sind die Spalten von X linear unabhängige Eigenvektoren, also eine Basis von $RR^n$ aus Eigenvektoren von A. Das Umgekehrte gilt auch, das erlaubt uns X zu konstruieren.]
      },
 
      // Herleitung Diagonalisierbar
      grid.cell(colspan: 2, {
        [*Herleitung:*]
        grid(
          columns: (auto, auto),
          stroke: none,
          inset: 4pt,
          align: left,
          [],[$X^(-1) A X = D$],
          [$arrow.l.r.double$],[$A X = X D$],
          [$arrow.l.r.double$],[$A mat(arrow.t, , arrow.t; arrow(v)_1, ..., arrow(v)_n; arrow.b, , arrow.b) = mat(arrow.t, , arrow.t; arrow(v)_1, ..., arrow(v)_n; arrow.b, , arrow.b) mat(lambda_1, 0, 0; 0, dots.down, 0; 0, 0, lambda_n)$],
          [$arrow.l.r.double$],[$mat(arrow.t, , arrow.t; A arrow(v)_1, ..., A arrow(v)_n; arrow.b, , arrow.b) = mat(arrow.t, , arrow.t; lambda_1 arrow(v)_1, ..., lambda_n arrow(v)_n; arrow.b, , arrow.b)$],
          [$arrow.l.r.double$],[$A arrow(v)_1 = lambda_1 arrow(v)_1 and A arrow(v)_2 = lambda_2 arrow(v)_2 and ... and A arrow(v)_n = lambda_n arrow(v)_n$],
        )
      }),
    )
  }
)
 
// Beispiel Eigenwerte
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiel:* $A = mat(1, 1; -2, 4)$])
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Eigenvektoren erkennen
      {
        [*Eigenvektoren erkennen*]
        linebreak()
        [$mat(1, 1; -2, 4) vec(1, 2) = vec(3, 6) = 3 vec(1, 2)$ #h(1em) $arrow.r.double$ Eigenwert 3]
        linebreak()
        [$mat(1, 1; -2, 4) vec(1, 1) = vec(2, 2) = 2 vec(1, 1)$ #h(1em) $arrow.r.double$ Eigenwert 2]
      },
 
      // Charakteristisches Polynom berechnen
      {
        [*Charakteristisches Polynom*]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$det(A - lambda bb(1))$],[$=$],[$det mat(1 - lambda, 1; -2, 4 - lambda)$],
          [],[$=$],[$(1 - lambda)(4 - lambda) - (-2) dot 1$],
          [],[$=$],[$lambda^2 - 5 lambda + 4 + 2 = lambda^2 - 5 lambda + 6$],
          [$lambda^2 - 5 lambda + 6 = 0$],[$arrow.l.r.double$],[$lambda = (5 plus.minus sqrt(25 - 24))/2 = (5 plus.minus 1)/2$],
          [],[$arrow.l.r.double$],[$lambda in {2, 3}$],
        )
        [Alternative: $m = 5/2, p = 6 arrow.r.double lambda = 5/2 plus.minus sqrt(25/4 - 6) = 5/2 plus.minus 1/2$ ✓]
      },
 
      // Eigenwert 2
      {
        [*Eigenwert $lambda = 2$*]
        linebreak()
        [$A - 2 bb(1) = mat(1, 1; -2, 4) - mat(2, 0; 0, 2) = mat(-1, 1; -2, 2)$ #h(0.5em) (Rang 1)]
        linebreak()
        [$(A - 2 bb(1)) arrow(v) = arrow(0)$:]
        grid(
          columns: (auto, auto),
          stroke: none,
          inset: 4pt,
          align: left,
          [],[$-v_1 + v_2 = 0$],
          [$arrow.r.double$],[$v_1 = v_2$],
          [$arrow.r.double$],[$arrow(v) = vec(mu, mu) = mu vec(1, 1), quad mu eq.not 0$],
        )
        [Für alle $mu eq.not 0$ ist $arrow(v)$ ein Eigenvektor zum Eigenwert $lambda = 2$.]
      },
 
      // Eigenwert 3
      {
        [*Eigenwert $lambda = 3$*]
        linebreak()
        [$A - 3 bb(1) = mat(1, 1; -2, 4) - mat(3, 0; 0, 3) = mat(-2, 1; -2, 1)$ #h(0.5em) (Rang 1)]
        linebreak()
        [$(A - 3 bb(1)) arrow(v) = arrow(0)$:]
        grid(
          columns: (auto, auto),
          stroke: none,
          inset: 4pt,
          align: left,
          [],[$-2 v_1 + v_2 = 0$],
          [$arrow.r.double$],[$v_2 = 2 v_1$],
          [$arrow.r.double$],[$arrow(v) = mu vec(1, 2), quad mu eq.not 0$],
        )
        [$arrow(v) = vec(1, 2)$ ist ein Eigenvektor zum Eigenwert $lambda = 3$.]
      },
    )
  }
)
 
== TODO Vorlesung 25.11.
Vektorerzeugung
 
#pagebreak()
 
// Analytische Geometrie
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[4. *Analytische Geometrie*]
]
 
// Geraden
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[4.1 *Geraden*]
]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Parameterform Gerade
      {
        [*Parameterform (Punktrichtungsform)*]
        linebreak()
        [$g : underbrace(arrow(x), vec(x, y)) = underbrace(arrow(p), "Stützvektor") + t dot underbrace(arrow(r), "Richtungsvektor"), quad t in RR$]
        linebreak()
        [Aus Koordinatenform: Der Richtungsvektor steht senkrecht zum Normalenvektor: $arrow(n) = vec(a, b) arrow.r.double arrow(r) = vec(-b, a)$]
      },
 
      // Koordinatenform Gerade
      {
        [*Koordinatenform*]
        linebreak()
        [$g : a x + b y + c = 0$]
        linebreak()
        [Aus Parameterform: x und y einzeln aufschreiben, nach t auflösen und einsetzen.]
      },
 
      // Normalenform Gerade
      {
        [*Normalenform*]
        linebreak()
        [$g : (arrow(x) - underbrace(arrow(p), "Stützvektor")) dot underbrace(arrow(n), "Normalenvektor") = 0$]
        linebreak()
        [Aus Koordinatenform: $a x + b y + c = 0 arrow.r.double arrow(n) = vec(a, b)$ ($arrow(p)$ bleibt gleich)]
      },
 
      // Hessesche Normalform Gerade
      {
        [*Hessesche Normalform*]
        linebreak()
        [$g : arrow(x) dot arrow(n)_0 - b_0 = 0, quad arrow(n)_0 = arrow(n)/(|arrow(n)|), quad b_0 = (arrow(p) dot arrow(n))/(|arrow(n)|)$]
        linebreak()
        [$b_0$ = Abstand der Geraden g vom Ursprung.]
      },
 
      // Abstand Gerade
      grid.cell(colspan: 2, {
        [*Abstand berechnen*]
        linebreak()
        [Abstand a von einem Punkt Q (Ortsvektor $arrow(q)$) zur Geraden $arrow(x) dot arrow(n)_0 - b_0 = 0$: #h(1em) $a = arrow(q) dot arrow(n)_0 - b_0$]
      }),
    )
  }
)
 
#let xs = lq.linspace(-1, 6)
 
// Beispiel Gerade
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiel:*])
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Alle Formen
      {
        grid(
          columns: (auto, auto),
          stroke: none,
          inset: 5pt,
          align: left,
          [Parameterform:],[$g : arrow(x) = vec(4, 2) + t dot vec(-1, 2)$],
          [Koordinatenform:],[$g : 2 x + y - 10 = 0$],
          [Normalenform:],[$g : (arrow(x) - vec(4, 2)) dot vec(2, 1) = 0$],
          [Hessesche Normalform:],[$g : arrow(x) dot 1/sqrt(5) vec(2, 1) - 10/sqrt(5) = 0$],
        )
        [*Parameterform $arrow.r$ Koordinatenform:*]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$x$],[$=$],[$4 - t quad arrow.r.double quad t = 4 - x$],
          [$y$],[$=$],[$2 + 2 t = 2 + 2 (4 - x) = 10 - 2 x$],
          [],[$arrow.l.r.double$],[$2 x + y - 10 = 0$],
        )
        [Test: $vec(-1, 2) dot vec(2, 1) = 0$, Richtungsvektor senkrecht zu $arrow(n)$ ✓]
      },
 
      // Gerade grafisch
      lq.diagram(
        width: 100%,
        height: 6cm,
        legend: (position: right + top),
        xlim: (-1.5, 6),
        ylim: (-0.5, 12),
        lq.plot(xs, xs.map(x => 10 - 2 * x), mark: none, label: $g$),
        lq.plot((0, 4), (0, 2), mark: none, label: $arrow(p)$),
        lq.plot((0, 2), (0, 1), mark: none, label: $arrow(n)$),
        lq.plot((4, 3), (2, 4), mark: none, label: $arrow(r)$),
      ),
    )
  }
)
 
// Ebenen
#block(
  fill: rgb("#4180aa"),
  inset: 4pt,
  width: 100%
)[  #text(fill: white, size: 12pt)[4.2 *Ebenen*]
]
 
#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Parameterform Ebene
      {
        [*Parameterform*]
        linebreak()
        [$E : underbrace(arrow(x), vec(x, y, z)) = underbrace(arrow(p), "Stützvektor") + s dot underbrace(arrow(A B), "Spannvektor") + t dot underbrace(arrow(A C), "Spannvektor"), quad s, t in RR$]
      },
 
      // Normalenform Ebene
      {
        [*Normalenform*]
        linebreak()
        [$E : (arrow(x) - underbrace(arrow(p), "Stützvektor")) dot underbrace(arrow(n), "Normalenvektor") = 0$]
        linebreak()
        [Aus Parameterform ($arrow(p)$ bleibt gleich): $arrow(n) = arrow(A B) times arrow(A C)$]
      },
 
      // Koordinatenform Ebene
      {
        [*Koordinatenform*]
        linebreak()
        [$E : a x + b y + c z + d = 0$]
        linebreak()
        [Aus Normalenform: ausmultiplizieren.]
      },
 
      // Vereinfachte Normalenform Ebene
      {
        [*Vereinfachte Normalenform*]
        linebreak()
        [$E : arrow(x) dot underbrace(arrow(n), "Normalenvektor") - underbrace(b, arrow(p) dot arrow(n)) = 0$]
        linebreak()
        [Aus Koordinatenform: $arrow(n) = vec(a, b, c)$, $b = -d$]
      },
 
      // Hessesche Normalform Ebene
      {
        [*Hessesche Normalform*]
        linebreak()
        [$E : arrow(x) dot underbrace(arrow(n)_0, arrow(n)/(|arrow(n)|)) - underbrace(b_0, b/(|arrow(n)|)) = 0$]
        linebreak()
        [$b_0$ = Abstand der Ebene vom Ursprung.]
      },
 
      // Abstand Ebene
      {
        [*Abstand berechnen*]
        linebreak()
        [Abstand a von einem Punkt Q (Ortsvektor $arrow(q)$) zur Ebene $arrow(x) dot arrow(n)_0 - b_0 = 0$:]
        linebreak()
        [#h(2em) $a = arrow(q) dot arrow(n)_0 - b_0$]
      },
    )
  }
)
 
// Beispiele Ebene
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiele:*])
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Alle Formen Ebene
      grid.cell(colspan: 2, {
        grid(
          columns: (auto, auto),
          stroke: none,
          inset: 5pt,
          align: left,
          [Parameterform:],[$E : arrow(x) = vec(0, 1, 2) + s dot vec(3, 2, 1) + t dot vec(-1, 0, 2)$],
          [Normalenform:],[$E : (arrow(x) - vec(0, 1, 2)) dot vec(4, -7, 2) = 0$],
          [Koordinatenform:],[$E : 4 x - 7 y + 2 z + 3 = 0$],
          [Vereinfachte Normalenform:],[$E : arrow(x) dot vec(4, -7, 2) + 3 = 0$],
          [Hessesche Normalform:],[$E : arrow(x) dot 1/sqrt(69) vec(4, -7, 2) + 3/sqrt(69) = 0$],
        )
      }),
 
      // Umwandlungen
      {
        [*Umwandlungen:*]
        linebreak()
        [Parameter $arrow.r$ Normalenform: $arrow(n) = vec(3, 2, 1) times vec(-1, 0, 2) = vec(4, -7, 2)$]
        linebreak()
        [Normalen $arrow.r$ Koordinatenform: $vec(x - 0, y - 1, z - 2) dot vec(4, -7, 2) = 4 x - 7 y + 7 + 2 z - 4 = 4 x - 7 y + 2 z + 3$]
        linebreak()
        [Hessesche Normalform: $b = arrow(p) dot arrow(n) = -3, quad |arrow(n)| = sqrt(16 + 49 + 4) = sqrt(69)$]
        linebreak()
        [$arrow(n)_0 = 1/sqrt(69) vec(4, -7, 2), quad b_0 = -3/sqrt(69)$]
      },
 
      // Abstand Punkt Ebene
      {
        [*Abstand von $P(2, 8, 2)$ zur Ebene $E : 2 x - y + 4 z = 1$*]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$arrow(n)$],[$=$],[$vec(2, -1, 4), quad |arrow(n)| = sqrt(21)$],
          [$a$],[$=$],[$(2 x - y + 4 z - 1)/sqrt(21)$ mit P eingesetzt],
          [],[$=$],[$(2 dot 2 - 1 dot 8 + 4 dot 2 - 1)/sqrt(21) = 3/sqrt(21)$],
        )
      },
    )
  }
)
 