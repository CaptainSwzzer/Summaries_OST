#set text(font: "Ubuntu Sans", size: 8pt, lang: "de")
#set page(margin: 1.5cm, numbering: "1")
#import "@preview/mannot:0.4.0": *
#import "@preview/lilaq:0.6.0" as lq
 
#let blue = rgb("#4180aa")
 

#set heading(numbering: "1.1")
#show heading.where(level: 1): it => block(
  fill: blue,
  inset: 4pt,
  width: 100%,
  text(fill: white, size: 12pt, weight: "bold")[
    #if it.numbering != none [#counter(heading).display(it.numbering) #h(0.6em)]
    #it.body
  ],
)
#show heading.where(level: 2): it => block(
  fill: blue,
  inset: 4pt,
  width: 100%,
  text(fill: white, size: 10pt, weight: "bold")[
    #if it.numbering != none [#counter(heading).display(it.numbering) #h(0.6em)]
    #it.body
  ],
)
 
// Inhaltsverzeichnis
#heading(numbering: none, outlined: false)[Inhaltsverzeichnis]
#block(
  width: 100%,
  fill: white,
  stroke: 0.5pt + blue,
  inset: (x: 12pt, y: 10pt),
  {
    set text(size: 10pt)
    set outline.entry(fill: box(width: 1fr, repeat(gap: 3pt)[.]))
    show outline.entry.where(level: 1): it => {
      v(0.9em, weak: true)
      text(weight: "bold", fill: blue, it)
    }
    show outline.entry.where(level: 2): it => text(fill: luma(60), it)
    outline(title: none, indent: 1.5em)
  },
)
 
// Dokumentinfos
#heading(numbering: none, outlined: false)[Dokumentinfos]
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
#linebreak()#v(1em)
*Credits to Georgiy Shevoroshkin (https://github.com/omega-800) für Graphen / Diagramme / Veranschaulichungen.*

= Äquivalenzumformungen
 
== Umformungen ohne und mit Bedingung
 
#let g = table.cell.with(fill: rgb("#decf4a"))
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
 
      // Umformung ohne Bedingung
      {
        grid(
          stroke: none,
          columns: (0.5fr, 2fr, 2fr),
          inset: 5pt,
          [$$],[$1/x = 1/(x²)$], [| $+1$],
          [$arrow.r.l.double$],[$1/x + 1 = 1/x² + 1$], [$arrow.r.double$ Lösungs-, def-menge gleich.],
        )
        text[$"Def. Menge" RR backslash{0}$]
      },
 
      // Umformung mit Bedingung
      {
        grid(
          stroke: none,
          columns: (1fr, 2fr, 2fr,),
          fill: (x,y) => if x == 1 and y == 1 or x== 0 and y == 1 or x==1 and y == 3 or x==0 and y==3 {rgb("#decf4a")},
          inset: 5pt,
          [$$],[$1/x = 1/(x²)$], [| $dot x²$],
          [$x² eq.not 0$],[($1² eq.not 0$)],[$$],
          [$arrow.r.l.double$],[$(x²)/x = (x²)/(x²)$], [| Vereinfachen],
          [$x eq.not 0$],[$1 eq.not 0$],[$$],
          [$arrow.r.l.double$],[$x = 1$],[$$],
        )
        text[Checks: 1 in einzelne Schritte setzen und prüfen: $eq.not 0$. Diese sind erfolgreich.]
      },
    )
  }
)
 
== Regeln
 

#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    text[*3 Regeln:*]
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Addition und Subtraktion
      {
        "1)Man darf zur linken und rechten Seite einer Gleichung beliebig addieren oder Subtrahieren"
        grid(
          stroke: (x,y) => if x == 4 { (left: rgb("#000000")) } else { none },
          columns: (1fr, 1fr, 0.1fr, 1.25fr,0.6fr),
          align: (x,y) => if x == 1 {right} else if x == 3 or x == 4{left}else {center},
          inset: 5pt,
          [$$],[$T_1(x)$],[$=$],[$T_2 (x)$],[ $+ S (x)$],
          [$arrow.l.r.double$],[$T_1 (x) + S (x)$],[$=$],[$T_2 (x) + S (x)$],[$$],
          [$$],[$$],[$$],[$$],[$$],
          [$$],[$$],[$$],[$$],[$$],
          [$$],[$T_1(x)$],[$=$],[$T_2 (x)$],[ $- S (x)$],
          [$arrow.l.r.double$],[$T_1 (x) - S (x)$],[$=$],[$T_2 (x) - S (x)$],[$$],
        )
      },
 
      // Multiplikation und Division
      {
        text[2) linken und rechten term beliebig Multiplizieren und Dividieren]
        grid(
          stroke: (x,y) => if x == 4 { (left: rgb("#000000")) } else { none },
          columns: (1fr, 1fr, 0.1fr, 1.25fr,0.6fr),
          align: (x,y) => if x == 1 {right} else if x == 3 or x == 4{left}else {center},
          inset: 5pt,
          [$$],[$T_1(x)$],[$=$],[$T_2 (x)$],[ $dot S (x)$],
          [$arrow.l.r.double S(x) eq.not 0$],[$T_1 (x) dot S (x)$],[$=$],[$T_2 (x) dot S (x)$],[$$],
          [$$],[$$],[$$],[$$],[$$],
          [$$],[$$],[$$],[$$],[$$],
          [$$],[$T_1(x)$],[$=$],[$T_2 (x)$],[ $: S (x)$],
          [$arrow.l.r.double S(x) eq.not 0$],[$(T_1(x))/(S(x))$],[$=$],[$(T_2(x))/(S(x))$],[$$]
        )
      },
 
      // Injektive Funktion
      grid.cell(colspan: 2, {
        text[3) _injektive_ Funktion beidseitig anwenden, wenn beide im Definitionsbereich liegen.]
        grid(
          stroke: (x,y) => if x == 4 { (left: rgb("#000000")) } else { none },
          columns: (1fr, 0.6fr, 0.1fr, 1.25fr,0.6fr),
          align: (x,y) => if x == 1 {right} else if x == 3 or x == 4{left}else {center},
          inset: 5pt,
          [$$],[$T_1(x)$],[$=$],[$T_2 (x)$],[ $f(dot) "injektiv"$],
          [$arrow.l.r.double T_1(x), T_2(x) in DD$],[$f(T_1(x))$],[$=$],[$f(T_2(x))$],[$$],
        )
      }),
 

      {
        [*Ungleichungen*]
        linebreak()
        [Wenn man mit negativen Termen multipliziert oder eine fallende Funktion anwendet, muss das Ungleichheitszeichen umgedreht werden.]
      },
 

      {
        [*Mitternachtsformel*]
        linebreak()
        [$a x^2 + b x + c = 0 quad arrow.r.double quad x_(1,2) = (-b plus.minus sqrt(b^2 - 4 a c))/(2a)$]
      },
    )
  }
)
 
== Beispiele
 
// Beispiele Äquivalenzumformungen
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
 
      // Logarithmus
      {
        grid(
          stroke: none,
          columns: (1fr, 2fr, 2fr,),
          inset: 5pt,
          [$$],[$2ln(x) + 1 = 4$],[$| -1$],
          [$arrow.l.r.double$],[$2ln(x)=3$],[$|:2$],
          [$arrow.r.l.double$],[$ln(x)= 3/2$],[$ exp(dot)$],
          [$arrow.l.r.double$],[$x = e^(3/2)$],[$$],
        )
        text[Check nicht notwendig, da keine Bedingung existiert]
        linebreak()
        text[$LL = {e^(3/2)}$]
      },
 
      // Bruch
      {
        grid(
          stroke: none,
          columns: (1fr, 2fr, 2fr,),
          inset: 5pt,
          [$$],[$(x² -4)/(x+2) = -4$],[| $"Umformen"$],
          [$arrow.l.r.double$],[$((x-2)cancel((x+2)))/cancel((x+2)) = -4$],[| $+2$],
          [$arrow.r.l.double$],[$x = -2$],[$$],
        )
        text[Check: -2 + 2 = 0 (da $"/"(x+2)$). nicht erlaubt, somit keine Lösung]
        linebreak()
        text[Lösung somit $arrow.r.double LL = {cancel(upright(o))} $]
      },
    )
  }
)
== Beispiele zu jeder Umformung
 
#let g = table.cell.with(fill: rgb("#decf4a"))
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Logarithmus beidseitig
      {
        grid(
          stroke: (x,y) => if x == 4 {(left: rgb("#000000"))} else {none},
          columns: (0.2fr, 1fr, 0.1fr, 1.25fr,2fr),
          align: (x,y) => if x == 1 {right} else if x == 3 or x == 4{left}else {center},
          inset: 5pt,
          [$arrow.r.l.double$],[$ln(x² -1)$],[$=$], [$ln(-2x-2)$],[| $exp(dot)$],
          [$arrow.l.r.double$],[$e^(ln(x² -1))$],[$=$], [$e^(ln(-2x-2))$],[| Vereinfachen],
          grid.cell(colspan: 5, align: left,[$x² -1 > 0$]),
          [$arrow.l.r.double$],[$x² -1$],[$=$],[$-2x -2$],[|$+2x +2$],
          [$$],[$x² + 2x + 1$],[$=$],[$0$],[Ausklammern$$],
          [$$],[$(x+1)²$],[$=$],[$0$],[$$],
        )
        text[Check ob "-1" Möglich: nein, denn bei schritt 3 soll term grösser 0 sein]
      },
 
      // Wurzel beidseitig
      {
        grid(
          stroke: (x,y) => if x == 4 { (left: rgb("#000000")) } else { none },
          columns: (0.2fr, 1.5fr, 0.1fr, 1.25fr,2fr),
          align: (x,y) => if x == 1 {right} else if x == 3 or x == 4{left}else {center},
          inset: 5pt,
          [$$],[$sqrt(x² -10)$],[$=$],[$sqrt(x + 2)$],[$dot ²  | RR⁺$],
          grid.cell(colspan: 4, align: left)[Bedingung: $x² -10 gt.eq 0 and x + 2 gt.eq 0$],[],
          [$arrow.r.l.double$],[$x² -10$],[$=$],[$x + 2$],[$-x -2$],
          [$arrow.r.l.double$],[$x² - x -12$],[$=$],[$0$],[ Mitternacht],
          [$arrow.l.r.double$],[$x$],[$=$],[$(1 plus.minus sqrt(1 + 4 dot 12))/2$],[Vereinfachen],
          [$arrow.l.r.double$],[$x$],[$=$],[$(1plus.minus 7)/2$],$cases(x = 4, x = -3)$
        )
        text[x = 4 geht, x = -3 nicht, denn kann nicht negativ sein (Bedingung Schritt 2). somit: $LL = {4}$]
      },
 
      // Wurzel mit Sonderfall
      grid.cell(colspan: 2, {
        grid(
          columns: (0.5fr, 1.2fr, 0.1fr, 1.25fr,2fr),
          align: (x,y) => if x == 1 {right} else if x == 3 or x == 4{left}else {center},
          stroke: (x,y) => if x == 4 { (left: rgb("#000000")) } else { none },
          inset: 5pt,
          [$$],[$sqrt(x³ -10x + 1)$],[$=$],[$x + 1$],[$dot ²  | RR⁺$],
          [$arrow.r.l.double$],[$x³ -10x + 1$],[$=$],[$(x + 1)²$],[$-x² -2x - 1$],
          [$arrow.r.l.double$],[$x³ - x² - 12x$],[$=$],[$0$],[$: x$],
          [$x eq.not 0$],[$"sonst Sonderfall"$],[$$],[$$],[$$],
          [$arrow.r.l.double$],[$x² - x - 12$],[$=$],[$0$],[Mitternacht],
          [$arrow.r.l.double$],[$x$],[$= $],$cases(x = 4, x = -3)$,[ Sonderfall x = 0 ist eine Lösung, eingesetzt in Ursprung stimmt die Formel]
        )
        text[Bedingung Schritt 2: $x³ -10x + 1 gt.eq 0 and x + 1 gt.eq 0$ sonst ungültig]
  
        linebreak()
        text[Check: x + 1 mit -3 ist nicht $gt.eq$ 0, fällt raus]
        linebreak()
        text[Check: 4 besteht alle Bedingungschecks]
        linebreak()
        ($LL = {0,4}$)
      }),
    )
  }
)
 

= Funktionen
 
== Grundbegriffe
 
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
 
 
      grid.cell(colspan: 2, {
        [*Anatomie einer Funktion*]
        $
          underbrace(f, "Funktionsname") : cases(
            underbrace(RR^+ without {0}, "Definitionsmenge") &&-> underbrace(RR^+, "Zielmenge"), underbrace(x, "Input / Argument") &&|-> underbrace(x+4, "Element des Wertebereichs (Output)"),
          )
        $
        [Schreibweisen:]
        $
          & f : cases(RR^+ without {0} &&-> RR^+, x &&|-> x+4) \
          & f : RR^+ without {0} -> RR^+, x |-> x+4
        $
      }),
 
      grid.cell(colspan: 2, {
        [*Begriffe*]
        grid(
          columns: (auto, 1fr),
          stroke: none,
          inset: 4pt,
          align: left,
          [*Definitionsmenge*],[Mögliche Funktionsinputs. Notation Definitionsmenge der Funktion f: $D_f$],
          [*Zielmenge*],[Mögliche Funktionswerte],
          [*Definitionsbereich*],[Alle Funktionsinputs],
          [*Wertebereich*],[Alle Funktionswerte],
          [*Nullstelle*],[Argument, welches den Funktionswert $0$ hat],
          [*Bild einer Funktion*],[Alle möglichen Funktionswerte einer Funktion],
          [*Graph*],[Menge aller Punkte (Tupel) einer Funktion in der Form (Argument, Funktionswert): $"Graph"_f = {(x,y) | y = f(x)}$],
          [*Polynom*],[$P(x) = a_n x^n + a_(n-1) x^(n-1) + ... + a_1 x + a_0$, Koeffizienten: $a_n, ..., a_0$, Grad des Polynoms: $n$],
        )
      }),
 
      {
        [*Nullstellenform*]
        grid(
          columns: (auto, auto),
          stroke: none,
          inset: 4pt,
          align: left,
          [Quadratisch:],[$f(x) = a x^2 + b x + c$],
          [],[$f(x) = a(x - x_0)(x - x_1)$],
          [Kubisch:],[$f(x) = a x^3 + b x^2 + c x + d$],
          [],[$f(x) = a(x - x_0)(x - x_1)(x - x_2)$],
        )
        [*Scheitelform*]
        linebreak()
        [$f(x) = a(x - x_0)^2 + y_0 quad -> quad x_0$ und $y_0$ sind der Scheitelpunkt]
      },
 
     
      {
        [*Verknüpfung von Funktionen*]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$g(A) = B, f(B) = C$],[$arrow.l.r.double$],[$f(g(A)) = C arrow.l.r.double (f compose g)(A) = C$],
          [$f(g(x))$],[$:=$],[$(f compose g)(x)$],
        )
        [Fast immer ist $(f compose g)(x) eq.not (g compose f)(x)$. Ein Fall, wo $(f compose g)(x) = (g compose f)(x)$ gilt, sind Umkehrfunktionen:]
        linebreak()
        [#h(2em) $(f^(-1) compose f)(x) = (f compose f^(-1))(x) = x$]
      },
    )
  }
)
 
== Funktionseigenschaften

#box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    text[*Funktionseigenschaften*]
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      {
        let xs = lq.linspace(0, 5)
        [*Streng wachsende Funktion*]
        linebreak()
        [$x < tilde(x) arrow.r.double f(x) < f(tilde(x))$]
        linebreak()
        [Bsp: $f(x) = a^x, a > 1$ (Diagramm: $f(x) = 2^x$)]
        linebreak()
        linebreak()
 
        block(
          fill: rgb("#FFFFFF"),
          inset: 3pt,
          width: 100%,
          lq.diagram(
            width: 100%,
            height: 3cm,
            lq.plot(xs, xs.map(x => calc.pow(2, x)), mark: none),
          ),
        )
        
      },
      {
        let xs = lq.linspace(0, 5)
        [*Monoton wachsende Funktion*]
        linebreak()
        [$x < tilde(x) arrow.r.double f(x) lt.eq f(tilde(x))$]
        linebreak()
        [Bsp: $f(x) = cases(x"," &x lt.eq 1, 1"," &1 < x lt.eq 2, (x-2)^2+1"," &x > 2)$]
        block(
          fill: rgb("#FFFFFF"),
          inset: 3pt,
          width: 100%,
          lq.diagram(
            width: 100%,
            height: 3cm,
            lq.plot(
              xs,
              xs.map(x => if x <= 1 { x } else if x <= 2 { 1 } else {
                calc.pow(x - 2, 2) + 1
              }),
              mark: none,
            ),
          ),
        )
      },
 

      {
        let xs = lq.linspace(0.0001, 5, num: 150)
        [*Streng fallende Funktion*]
        linebreak()
        [$x < tilde(x) arrow.r.double f(x) > f(tilde(x))$]
        linebreak()
        [Bsp: $f: RR^+ -> RR, x |-> 1/x$]
        linebreak()
        linebreak()
        block(
          fill: rgb("#FFFFFF"),
          inset: 3pt,
          width: 100%,
          lq.diagram(
            width: 100%,
            height: 3cm,
            ylim: (-0.5, 12),
            lq.plot(xs, xs.map(x => 1 / x), mark: none),
          ),
        )
      },
 

      {
        let xs = lq.linspace(0, 5)
        [*Monoton fallende Funktion*]
        linebreak()
        [$x < tilde(x) arrow.r.double f(x) gt.eq f(tilde(x))$]
        linebreak()
        [Bsp: $f(x) = cases(-2x + 2"," &x lt.eq 2, -2"," &2 < x lt.eq 4, -x/2"," &x > 4)$]
        block(
          fill: rgb("#FFFFFF"),
          inset: 3pt,
          width: 100%,
          lq.diagram(
            width: 100%,
            height: 3cm,
            lq.plot(
              xs,
              xs.map(x => if x <= 2 { x * -2 + 2 } else if x <= 4 { -2 } else {
                -x / 2
              }),
              mark: none,
            ),
          ),
        )
      },
 
      {
        let xs = lq.linspace(0, 4 * calc.pi)
        [*Periodische Funktion*]
        linebreak()
        [$forall x in D_f : f(x+p) = f(x)$, mit der Periode p.]
        linebreak()
        [Die kleinste positive Periode heisst _primitive Periode_.]
        linebreak()
        [Bsp: $f(x) = sin(x), p = 2pi$]
        block(
          fill: rgb("#FFFFFF"),
          inset: 3pt,
          width: 100%,
          lq.diagram(
            width: 100%,
            height: 3cm,
            lq.plot(xs, xs.map(calc.sin), mark: none),
          ),
        )
      },
 
 
      {
        let xs = lq.linspace(0, 5)
        [*Glatte Funktion*]
        linebreak()
        [Funktion, die unendlich oft differenzierbar ist.]
        linebreak()
        [Bsp: $f(x) = e^x$]
        linebreak()
        linebreak()
        block(
          fill: rgb("#FFFFFF"),
          inset: 3pt,
          width: 100%,
          lq.diagram(
            width: 100%,
            height: 3cm,
            lq.plot(xs, xs.map(calc.exp), mark: none),
          ),
        )
      },
 

      grid.cell(colspan: 2, {
        [*Gerade Funktion* (achsensymmetrisch zur y-Achse): #h(1em) $forall x in D_f : f(-x) = f(x)$]
        grid(
          columns: (1fr, 1fr, 1fr),
          column-gutter: 6pt,
          {
            let xs = lq.linspace(-10, 10)
            block(
              fill: rgb("#FFFFFF"),
              inset: 3pt,
              width: 100%,
              lq.diagram(
                width: 100%,
                height: 3cm,
                title: [$f(x) = x^n$, n gerade (hier $x^2$)],
                lq.plot(xs, xs.map(x => calc.pow(x, 2)), mark: none),
              ),
            )
          },
          {
            let xs = lq.linspace(-10, 10)
            block(
              fill: rgb("#FFFFFF"),
              inset: 3pt,
              width: 100%,
              lq.diagram(
                width: 100%,
                height: 3cm,
                title: $f(x) = |x|$,
                lq.plot(xs, xs.map(calc.abs), mark: none),
              ),
            )
          },
          {
            let xs = lq.linspace(-2 * calc.pi, 2 * calc.pi)
            block(
              fill: rgb("#FFFFFF"),
              inset: 3pt,
              width: 100%,
              lq.diagram(
                width: 100%,
                height: 3cm,
                title: $f(x) = cos(x)$,
                lq.plot(xs, xs.map(calc.cos), mark: none),
              ),
            )
          },
        )
      }),
    )})
 
  #pagebreak()
  #box(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 4pt,
  {
    text[*Funktionseigenschaften*]
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
 

      {
        [*Ungerade Funktion* (punktsymmetrisch zum Ursprung):]
        linebreak()
        [$forall x in D_f : f(-x) = -f(x)$]
        grid(
          columns: (1fr, 1fr),
          column-gutter: 6pt,
          {
            let xs = lq.linspace(-5, 5)
            block(
              fill: rgb("#FFFFFF"),
              inset: 3pt,
              width: 100%,
              lq.diagram(
                width: 100%,
                height: 3cm,
                title: [$x^n$, n ungerade (hier $x^3$)],
                lq.plot(xs, xs.map(x => calc.pow(x, 3)), mark: none),
              ),
            )
          },
          {
            let xs = lq.linspace(-2 * calc.pi, 2 * calc.pi)
            block(
              fill: rgb("#FFFFFF"),
              inset: 3pt,
              width: 100%,
              lq.diagram(
                width: 100%,
                height: 3cm,
                title: $f(x) = sin(x)$,
                lq.plot(xs, xs.map(calc.sin), mark: none),
              ),
            )
          },
        )
      },
      

      {
        [*Umkehrfunktion*]
        linebreak()
        [$f(x) = y arrow.l.r.double f^(-1)(y) = x$]
        grid(
          columns: (1fr, 1fr),
          column-gutter: 6pt,
          {
            let xs = lq.linspace(0, 10)
            block(
              fill: rgb("#FFFFFF"),
              inset: 3pt,
              width: 100%,
              lq.diagram(
                width: 100%,
                height: 3cm,
                title: [$f(x) = x^2$ (für $x gt.eq 0$)],
                lq.plot(xs, xs.map(x => calc.pow(x, 2)), mark: none),
              ),
            )
          },
          {
            let xs = lq.linspace(0, 10, num: 200)
            block(
              fill: rgb("#FFFFFF"),
              inset: 3pt,
              width: 100%,
              lq.diagram(
                width: 100%,
                height: 3cm,
                title: $f^(-1)(x) = sqrt(x)$,
                lq.plot(xs, xs.map(x => calc.sqrt(x)), mark: none),
              ),
            )
          },
        )
      },
    )
  }
)
 
== Beispiel Verknüpfung
 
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
 

      {
        [*Verknüpfung*]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$g(x)$],[$=$],[$x^2 + 1$],
          [$f(x)$],[$=$],[$sqrt(x)$],
          [$f(g(4))$],[$=$],[$sqrt(4^2 + 1) = sqrt(17)$],
          [$g(f(4))$],[$=$],[$sqrt(4)^2 + 1 = 5$],
        )
      },
    )
  }
)

= Logarithmen
 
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

      {
        [*Logarithmusregeln*]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: (x,y) => if x == 0 {right} else if x == 1 {center} else {left},
          [$a^(log_a (x))$],[$=$],[$x$],
          [$log_a (1)$],[$=$],[$0$ #h(1em) weil $a^0 = 1$],
          [$log_a (a)$],[$=$],[$1$],
          [$log_a (x/y)$],[$=$],[$log_a (x) - log_a (y)$],
          [$log_a (x dot y)$],[$=$],[$log_a (x) + log_a (y)$],
          [$log_a (x^p)$],[$=$],[$p dot log_a (x)$ #h(1em) (für p gerade: $p dot log_a (|x|)$)],
          [$log_a (root(n, x))$],[$=$],[$log_a (x^(1/n)) = 1/n log_a (x)$],
          [$ln$],[$=$],[$log_e$],
        )
      },
 

      {
        let xs = lq.linspace(0.1, 10, num: 200)
        [*Graph* $f(x) = ln(x)$]
        block(
          fill: rgb("#FFFFFF"),
          inset: 3pt,
          width: 100%,
          lq.diagram(
            width: 100%,
            height: 4.5cm,
            lq.plot(xs, xs.map(calc.ln), mark: none),
          ),
        )
      },
    )
  }
)
 
= Splines
 
== Definition und Interpolation
 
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

      grid.cell(colspan: 2, {
        [*Definition*]
        linebreak()
        [• Spline 1. Grades = lineare Splines]
        linebreak()
        [• Spline n-ten Grades = Spline aus Polynomen maximal n-ten Grades (stückweise zwischen den Datenpunkten)]
      }),

      {
        [*Lineare Interpolation*]
        linebreak()
        [$P_i (x) = a_i x + b_i$ für $x in [x_i, x_(i+1)]$:]
        linebreak()
        [#h(2em) $P_i (x) = y_i + (y_(i+1) - y_i)/(x_(i+1) - x_i) (x - x_i)$]
      },

      {
        [*Quadratische Interpolation*]
        linebreak()
        [$P_i (x) = a_i x^2 + b_i x + c_i$ für $x in [x_i, x_(i+1)]$:]
        linebreak()
        [#h(2em) $S_i (x) = y_i + z_i (x - x_i) + (z_(i+1) - z_i)/(2(x_(i+1) - x_i)) (x - x_i)^2$]
        linebreak()
        [#h(2em) $z_(i+1) = -z_i + 2 (y_(i+1) - y_i)/(x_(i+1) - x_i)$]
        linebreak()
        [$z_i$ = Steigung bei $x_i$. Startwert hier: erstes Stück linear ($a_1 = 0$, d.h. $z_1 = z_0$).]
      },
    )
  }
)
 
#let spline-xs = range(10)
#let spline-ys = (4, 2, 3, 0, 5, 8, 4, 6, 4, 5)
#let spline-quadratic(xs, ys) = {
  let z = ((ys.at(1) - ys.at(0)) / (xs.at(1) - xs.at(0)),)
  for i in range(xs.len() - 1) {
    z.push(-z.at(i) + 2 * (ys.at(i + 1) - ys.at(i)) / (xs.at(i + 1) - xs.at(i)))
  }
  x => {
    let i = 0
    while i < xs.len() - 2 and x > xs.at(i + 1) { i += 1 }
    let dx = x - xs.at(i)
    ys.at(i) + z.at(i) * dx + (z.at(i + 1) - z.at(i)) / (2 * (xs.at(i + 1) - xs.at(i))) * dx * dx
  }
}
 
== Beispiel Splines
 
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiel:*])
    grid(
      columns: (1fr, 1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 

      lq.diagram(
        width: 100%,
        height: 3.5cm,
        title: [Datenpunkte],
        fill: rgb("#FFFFFF"),
        lq.plot(spline-xs, spline-ys, stroke: none, mark: "o"),
      ),
 
      lq.diagram(
        fill: rgb("#FFFFFF"),
        width: 100%,
        height: 3.5cm,
        title: [Linear: $P_i (x) = a_i x + b_i$],
        lq.plot(spline-xs, spline-ys, stroke: none, mark: "o"),
        lq.plot(spline-xs, spline-ys, mark: none),
      ),
 
      {
        let xs2 = lq.linspace(0, 9, num: 200)
        let interp-fn = spline-quadratic(spline-xs, spline-ys)
        lq.diagram(        
          fill: rgb("#FFFFFF"),
          width: 100%,
          height: 3.5cm,
          title: [Quadratisch: $P_i (x) = a_i x^2 + b_i x + c_i$],
          lq.plot(spline-xs, spline-ys, stroke: none, mark: "o"),
          lq.plot(xs2, xs2.map(interp-fn), mark: none),
        )
      },
    )
  }
)

= Trigonometrie
 
== Werte und Einheitskreis
 
#let lq-circle(s: 1, x: 0, y: 0, f: 0, n: 100) = {
  let p = i => i * 2 * calc.pi / n
  range(0, n).map(i => (calc.sin(p(i + f)) * s + x, calc.cos(p(i + f)) * s + y))
}
 
#let lq-cut(points, (x1, y1), (x2, y2)) = {
  points.filter(((x, y)) => {
    x >= x1 and x <= x2 and y >= y1 and y <= y2
  })
}
#block(
  width:100%,
  fill: rgb("#6bae5b91"),
  inset: 7pt,
grid(
  columns: (auto, auto),
  gutter: 6pt,
  align: top,
  stroke: 0.5pt + rgb("#000000"),
  fill: rgb("#FFFFFF"),
  inset: 5pt,
 
  // Werte und Formeln
  [
    #table(
      columns: (auto, auto, auto, auto, auto, auto),
      align: center + horizon,
      table.header(
        $ x $,
        $ 0 $,
        $ 30 degree =pi/6 $,
        $ 45 degree = pi/4 $,
        $ 60 degree =pi/3 $,
        $ 90 degree = pi/2 $,
      ),
 
      emph[ $ sin(x) $ ], $ 0 $, $ 1/2 $, $ sqrt(2)/2 $, $ sqrt(3)/2 $, $ 1 $,
      emph[ $ cos(x) $ ], $ 1 $, $ sqrt(3)/2 $, $ sqrt(2)/2 $, $ 1/2 $, $ 0 $,
      emph[ $ tan(x) $ ], $ 0 $, $ 1/sqrt(3) $, $ 1 $, $ sqrt(3) $, $$,
    )
    $
      & tan(x) = sin(x)/cos(x) \
      & sin(2x) = 2 sin(x)cos(x) \
      & underbrace(sin^2(x) + cos^2(x) = 1, "Trigonometrischer Satz des Pythagoras")
    $
  ],
 
  // Einheitskreis
  {
    lq.diagram(
      width: 8cm,
      height: 8cm,
      legend: (position: left + top),
 
      lq.path(
        ..lq-circle(),
        closed: true,
      ),
 
      lq.plot(
        (0, calc.cos(calc.pi / 4)),
        (0, calc.sin(calc.pi / 4)),
        label: $1$,
        mark: none,
        stroke: 3pt,
      ),
 
      lq.plot(
        (calc.cos(calc.pi / 4), calc.cos(calc.pi / 4)),
        (calc.sin(calc.pi / 4), 0),
        label: $sin(alpha)$,
        mark: none,
        stroke: 3pt,
      ),
 
      lq.plot(
        (calc.cos(calc.pi / 4), 0),
        (0, 0),
        label: $cos(alpha)$,
        mark: none,
        stroke: 3pt,
      ),
 
      lq.path(
        // eh hardcoded is fine for now
        ..lq-cut(lq-circle(s: 1 / 4), (0, 0), (1, 0.18)),
      ),
      lq.path(
        // don't wanna waste more time here
        ..lq-cut(
          lq-circle(s: 1 / 8, x: calc.cos(1) + 0.17),
          (0, 0),
          (calc.cos(calc.pi / 4), 1),
        ),
        stroke: red,
      ),
      lq.plot(
        (calc.cos(calc.pi / 4) - 0.05,),
        (0.05,),
        stroke: red,
      ),
      lq.plot(
        (0.12,),
        (0.11,),
        mark: mark => $alpha$,
      ),
    )
  },
)
)
 
#show math.equation.where(block: true): set align(left)
 
== Umkehrfunktionen (Arkusfunktionen)
 
#block(
  width:100%,
  fill: rgb("#6bae5b91"),
  inset: 7pt,
text[*Umkehrfunktionen*]
+
grid(
  columns: 1fr,
  stroke: 0.5pt + rgb("#000000"),
  inset: 5pt,
 
$
  &arccos: cases([-1;1]&&->[0;pi], x&&|->"Lösung" y in [0;pi] "der Gleichung" cos(y)=x) \
  &arcsin: cases([-1;1]&&->[-pi/2;pi/2], x&&|->"Lösung" y in [-pi/2;pi/2] "der Gleichung" sin(y)=x) \
  &arctan: cases(RR&&->(-pi/2;pi/2), x&&|->"Lösung" y in (-pi/2;pi/2) "der Gleichung" tan(y)=x)
$
)
)
 
 
// Graphen 
#let xs = lq.linspace(-1, 1, num: 200)
 
#block(
  width: 100%,
  fill: rgb("#6bae5b91"),
  inset: 7pt,
 
  grid(
    columns: (1fr, 1fr),
    gutter: 6pt,
    align: top,
    stroke: 0.5pt + rgb("#000000"),
    fill: rgb("#FFFFFF"),
    inset: 5pt,
 
    // Kosinus
    lq.diagram(
      title: $cos$,
      lq.plot(xs, xs.map(x => calc.cos(x)), mark: none, label: $cos$),
      lq.plot(xs, xs.map(x => calc.acos(x).rad()), mark: none, label: $arccos$),
    ),
 
    // Arkuskosinus
    lq.diagram(
      title: $arccos$,
      lq.plot(xs, xs.map(x => calc.acos(x).rad()), mark: none),
    ),
 
    // Sinus
    lq.diagram(
      legend: (position: left + top),
      title: $sin$,
      lq.plot(xs, xs.map(x => calc.sin(x)), mark: none, label: $sin$),
      lq.plot(xs, xs.map(x => calc.asin(x).rad()), mark: none, label: $arcsin$),
    ),
 
    // Arkussinus
    lq.diagram(
      title: $arcsin$,
      lq.plot(xs, xs.map(x => calc.asin(x).rad()), mark: none),
    ),
 
    // Tangens
    lq.diagram(
      legend: (position: left + top),
      title: $tan$,
      lq.plot(xs, xs.map(x => calc.tan(x)), mark: none, label: $tan$),
      lq.plot(xs, xs.map(x => calc.atan(x).rad()), mark: none, label: $arctan$),
    ),
 
    // Arkustangens
    {
      let xs-tan = lq.linspace(-5, 5, num: 200)
      lq.diagram(
        title: $arctan$,
        lq.plot(xs-tan, xs-tan.map(x => calc.atan(x).rad()), mark: none),
      )
    },
  )
)
 
== Trigonometrische Beziehungen

#box(
  width: 100%,
  fill: rgb("6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,

      {
        [*Fundamentalbeziehungen:*]
        linebreak()
        v(1em)
        "1.   "  + [$tan(x) = (sin(x)) / (cos(x))$]
        linebreak()
        v(1em)
        "2.   "  + [$sin²(x) + cos²(x) = 1$]
      },

      {
        [*Quadrantenbeziehungen:*]
        linebreak()
        v(1em)
        "1.   "  + [$sin(-phi) = -sin(phi)$]
        linebreak()
        v(1em)
        "2.   "  + [$cos(-phi) = cos(phi)$]
      },
 

      grid.cell(colspan: 2, {
        [*Veranschaulichung Einheitskreis durch Gleichungen*]
        grid(
          columns: (0.5fr, 1.2fr, 0.1fr, 1.25fr,2fr),
          align: (x,y) => if x == 1 {right} else if x == 3 or x == 4{left}else {center},
          stroke: (x,y) => if x == 4 { (left: rgb("#000000")) } else { none },
          inset: 5pt,
 
          [$$],[$tan(x) dot sin(x)$],[$=$],[$cos(x)$],[$$],
          [$arrow.l.r.double$],[$(sin(x))/(cos(x)) dot sin(x)$],[$=$],[$cos(x)$],[$dot cos(x)$],
          grid.cell(colspan: 5, align: left,[$cos(x) eq.not 0" , s.u."$]),
          [$arrow.r.l.double$],[$sin²(x)$],[$=$],[$cos²(x)$],[$sin²(x) + cos²(x) = 1$],
          [$arrow.r.l.double$],[$1 - cos²(x)$],[$=$],[$cos²(x)$],[$+cos²(x)$],
          [$arrow.r.l.double$],[$1$],[$=$],[$2cos²(x)$],[$: 2$],
          grid.cell(colspan: 5, align: left,[$"Substitution: " u = cos(x)$]),
          [$arrow.r.l.double$],[$u²$],[$=$],[$1/2$],[],
          
          [$arrow.r.l.double$],[$u$],[$=$],[$sqrt(1/2) or u = -sqrt(1/2)$],[],
          grid.cell(colspan: 5, align: left,[$"Rücksubstitution"$]),
          [$arrow.r.l.double$],[$cos(x)$],[$=$],[$sqrt(1/2) or cos(x) = -sqrt(1/2)$],[],
          [$arrow.r.l.double$],[$x$],[$=$],[$plus.minus pi/4 + 2pi dot k or x = plus.minus (3pi)/4 + 2pi dot k, k in ZZ$],[],
 
          grid.cell(colspan: 5, align: left,[$2 pi k"   Ist wichtig, Denn: cos ist periodisch, " 2 pi "ist die Periode, k ist anzahl Perioden"$]),
        )
      }),
)})
 
== Trigonometrische Gleichungen
 
#box(
  width: 100%,
  fill: rgb("6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      grid.cell(colspan: 2, {
        text[$sin(x) = 1/4$] + linebreak() + v(0.5em)
        text[$arcsin(1/4)$ ist die Lösung der Gleichung ] + linebreak()+ v(0.5em)
        text[$sin(x)$ die im Intervall $[-pi/2, pi/2]$ liegt.] + linebreak()+ v(0.5em)
        text[Weitere Lösungen findet man durch hinzuzählen von ganzzahligem Vielfachen von $2pi$] + linebreak() + v(0.5em)
        text[noch weitere Lösungen durch $pi - arcsin(1/4)$]
 
        grid(
          columns: (0.5fr, 0.5fr, 0.5fr, 2fr),
          align: (x,y) => if x == 1 {right} else if x == 3 or x == 4{left}else {center},
          stroke: (x,y) => if x == 4 { (left: rgb("#000000")) } else { none },
          inset: 5pt,
 
          [$$],[$sin(x)$],[$=$],[$1/4$],
          [$arrow.l.r.double$],[$x$],[$=$],[$arcsin(1/4) + 2pi k$],
          [$or$],[$x$],[$=$],[$pi - arcsin(1/4) + 2 pi k, quad k in ZZ$]
        )
      }),

      grid.cell(colspan: 2, {
        grid(
          columns: (auto,auto),
          align: (x,y) => if x == 0 {right} else if x == 1 or x == 4{left}else {left},
          stroke: (x,y) => if x == 4 { (left: rgb("#000000")) } else { none },
          inset: 5pt,
 
          [$cos(x):$],[$cases(RR " " arrow.r " "  [-1,1] "    Ist surjektiv / nicht injektiv",x " " |-> " " cos(x))$],
          [$cos|_([0;pi]):$],[$cases([0;pi] " " arrow.r " " [-1,1] "    aber " cos|_([0,pi])" ist bijektiv, somit umkehrbar", x " " |-> " "  cos(x))$]
        )
      }),
    )
  }
)
== Additionstheoreme

#box(
  width: 100%,
  fill: rgb("6bae5b91"),
  inset: 4pt,
  {
    text[*Additionstheoreme*]
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // Summe und Differenz
      grid(
        columns: (auto,auto,auto),
        align: (x,y) => if x == 0 {right} else if x == 1 or x == 4{left}else {left},
        stroke: (x,y) => if x == 4 { (left: rgb("#000000")) } else { none },
        inset: 5pt,
        [$cos(x plus.minus y)$],[$=$],[$cos(x)cos(y) minus.plus sin(x)sin(y)$],
        [$sin(x plus.minus y)$],[$=$],[$sin(x)cos(y) plus.minus cos(x)sin(y)$],
      ),
 
      // Doppelter Winkel
      grid(
        columns: (auto,auto,auto),
        align: (x,y) => if x == 0 {right} else if x == 1 or x == 4{left}else {left},
        stroke: (x,y) => if x == 4 { (left: rgb("#000000")) } else { none },
        inset: 5pt,
        [$cos(2x)$],[$=$],[$cos²(x) - sin²(x)$],
        [$sin(2x)$],[$=$],[$2sin(x)cos(x)$],
        [$1$],[$=$],[$cos²(x) + sin²(x)$]
      ),
    )
  }
)
 
 
 
#pagebreak()
#let xs = lq.linspace(0, 4)
#show: lq.set-diagram(width: 90%, height: 3.5cm)
 
== Funktionsgraphen Ableitungen
 
#let deriv-plot(title, f, df, f-label, df-label, xs: lq.linspace(0, 4), legend: left + top, ..args) = lq.diagram(
  title: title,
  legend: (position: legend),
  ..args,
  lq.plot(xs, xs.map(f), mark: none, label: f-label),
  lq.plot(xs, xs.map(df), mark: none, label: df-label),
)
 
#let deriv-box(title, ..diagrams) = box(
  width: 100%,
  fill: rgb("6bae5b91"),
  inset: 5pt,
  {
    title
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      stroke: 0.5pt + rgb("#000000"),
      fill: rgb("#FFFFFF"),
      align: (x, y) => if x == 0 { left } else { right },
      inset: 3pt,
      ..diagrams,
    )
  },
)
 
#deriv-box(
  [*Ableitungsfunktionen*],
 
  deriv-plot([Konstante Funktion], x => 1, x => 0,
    $f(x) = 1$, $f'(x) = 0$, legend: right + horizon),
 
  deriv-plot([Identität], x => x, x => 1,
    $f(x) = x$, $f'(x) = 1$),
 
  deriv-plot([Quadratfunktion], x => calc.pow(x, 2), x => 2 * x,
    $f(x) = x^2$, $f'(x) = 2x$),
 
  deriv-plot([Kubische Funktion], x => calc.pow(x, 3), x => 3 * calc.pow(x, 2),
    $f(x) = x^3$, $f'(x) = 3x^2$),
 
  deriv-plot([Kehrwertfunktion], x => 1 / x, x => -1 / calc.pow(x, 2),
    $f(x) = 1/x$, $f'(x) = -1/x^2$,
    xs: lq.linspace(0.3, 4), legend: right + bottom, xlim: (-0.2, 4)),
 
  deriv-plot([Wurzelfunktion], calc.sqrt, x => 1 / (2 * calc.sqrt(x)),
    $f(x) = sqrt(x)$, $f'(x) = 1/(2 sqrt(x))$,
    xs: lq.linspace(0.01, 4), ylim: (-0.1, 2)),
 
  deriv-plot([Exponentialfunktion], calc.exp, calc.exp,
    $f(x) = e^x$, $f'(x) = e^x$),
 
  deriv-plot([Negative Exponentialfunktion], x => calc.exp(-x), x => -calc.exp(-x),
    $f(x) = e^(-x)$, $f'(x) = -e^(-x)$, legend: right + top),
)
 
#pagebreak()
 
#deriv-box(
  [*Ableitungsfunktionen*],
 
  deriv-plot([Logarithmusfunktion], calc.ln, x => 1 / x,
    $f(x) = ln(x)$, $f'(x) = 1/x$,
    xs: lq.linspace(0.3, 4), legend: right + top, xlim: (-0.2, 4)),
 
  deriv-plot([Exponentialfunktion zur Basis 2], x => calc.pow(2, x), x => calc.ln(2) * calc.pow(2, x),
    $f(x) = 2^x$, $f'(x) = ln(2) dot 2^x$),
 
  deriv-plot([Sinus], calc.sin, calc.cos,
    $f(x) = sin(x)$, $f'(x) = cos(x)$, legend: left + bottom),
 
  deriv-plot([Kosinus], calc.cos, x => -calc.sin(x),
    $f(x) = cos(x)$, $f'(x) = -sin(x)$, legend: center + top),
)
 
= Stetige Funktionen
 
== Stetigkeit und stetige Fortsetzung
#box(
  width: 100%,
  fill: rgb("6bae5b91"),
  inset: 5pt,
 
  grid(
    columns: 1fr,
    gutter: 6pt,
    align: top,
    stroke: 0.5pt + rgb("#000000"),
    inset: 5pt,
 
    "Eine Funktion ist stetig, wenn sie innerhalb ihres Definitionsbereich ohne Sprung ist." + linebreak()+
    $->$ +" Merksatz Wenn man innerhalb des Definitionsbereiches den Stift nicht absetzen muss." +linebreak()+
    $->$ +" Somit ist die Tangensfunktion stetig" + linebreak() +
    $->$ +" Signumfunktion ist Stetig, ausser bei x = 0, denn dort springt die Funktion." +linebreak()+
    v(1em)+
    $op("sig"): cases(RR  quad ->  quad RR, x quad  |-> quad   cases(-1 " für " x<0, 0 " für " x = 0,1 " für " x > 0))$
    +linebreak() +v(1em)+
    $(e^(op("sig")(x)) + cos(x))/(tan(x²) dot 3 dot ln(x))$  +   $"  ist stetig"$,
 
    [*Stetige Funktionen fortsetzen*]
    +linebreak() +v(1em)+
    $"Option 1: Durch Wertetabelle und Zeichnen"$
    +linebreak()+v(1em)+
    $"Option 2: Rechnerischer Weg:"$
    +linebreak()+v(1em)+
    $f: cases(RR  without  {0}  quad arrow.r  quad RR, x  quad |->  quad  x²/x) -> " Vereinfachen: " x²/x = x " Somit ist x auf RR stetig, denn nun bei 0 definiert."$ +linebreak()
    +
    $"Die stetige funktion" g(x) " heisst somit: " g: cases(RR -> RR, x |-> x)$
    +$"Eine unstetige Funktion hat an einer hebbaren Definitionslücke eine stetige Fortsetzung."$,
  )
)
 
== Beispiele stetige Fortsetzung
 

#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiele:*])
    grid(
      columns: 1fr,
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      [*Beispiel 1:  *]+linebreak()+
      $a(x) = (x² -1)/(x-1) = ((x+1)(x-1))/(x-1) = (x+1) "   x+1 ist an x = 1 definiert"$ + linebreak() + v(1em) +
      $" Stetige Fortsetzung somit: " hat(a): cases(RR  quad -> quad  RR, x  quad |->  quad x + 1)$,
 
      [*Beispiel 2:  *]+linebreak()+
      $b(x) = (x² -1)/(x+2) = " bei x = -2 " 3/0 " lässt sich nicht fortsetzen."$ + linebreak() + $"Wenn sich der faktor, der den Nenner 0 macht nicht rauskürzen lässt,"$ + linebreak() +$"ist die funktion nicht stetig fortsetzbar." $,
 
      [*Beispiel 3:  *]+linebreak()+
      $c(x) = (x-1)/(x²-1) = (x-1)/((x-1)(x+1)) = 1/(x+1). "Geht bei x = 1, aber nicht bei" x = (-1)$+ linebreak() +
      $"Stetige Fortsetzung somit: " g(x) = 1/(1+x)$ + linebreak() + v(1em) +
      $g: cases(RR without {-1}  quad -> quad  RR, x  quad |->  quad 1/(1 + x))$,
 
      [*Beispiel 4:  *]+linebreak()+
      $d(h) = ((2+h)² - 2²)/(h) = (4h +h²) / h = 4 + h$ + linebreak() + v(1em)+
      $" Stetige Fortsetzung somit: " g: cases(RR quad -> quad RR, h quad |-> quad 4 + h)
      $,
    )
  }
)
 
#let b = grid.cell.with(stroke: (bottom: black))
 
== Differenzialquotient und Tangente

#box(
  width: 100%,
  fill: rgb("6bae5b91"),
  inset: 4pt,
 
  grid(
    columns: 1fr,
    gutter: 6pt,
    align: top,
    stroke: 0.5pt + rgb("#000000"),
    inset: 5pt,

    [*Differenzialquotient*] + linebreak() +v(1em)+
 
    "Dies ist der Wert der stet. Fortsetz. des Differenzenquotienten." +linebreak()+v(1em)
    +$"Differenzenquotient: " (Delta f)/(Delta x) = (f(x) - f(x_0))/(x - x_0)$ +linebreak()+v(1em)
    +$"Differenzialquotient: " "df"/"dx"|_(x = x_0) = lim_(x -> x_0) (f(x) - f(x_0))/(x - x_0)$ +linebreak()+v(1em)
    +"Beispiel mit " + $h(x) = (x - 3/2)² + 1/2$ + " bei:"+ $x_1 = x_0 (x_1 = 1)$ + linebreak()
    +linebreak()+
    $m_t = "dh"/"dx"|_(x_0=1) "  "= (Delta h)/(Delta x)|_(x_1 = x_0 = 1) "  "=  (x_1 -2)|_(x_1 = x_0 = 1) "  "= 1 - 2 = -1$
    +linebreak()
    +linebreak()
 
    +grid(
      columns: (auto,auto,auto),
      align: (x,y) => if x == 2 {left} else {center},
      stroke: none,
      inset: 5pt,
      [$t(x)$],[$=$],[$m_t dot (x - x_0) + h(x_0)$],
      [$$],[$=$],[$-1(x-1) + (1 - 3/2)² + 1/2$],
      [$$],[$=$],[$-(x-1) + 3/4$],
    ),
    [*An einem Beispiel:*] + linebreak() +v(1em)+
    grid(
      columns: (auto, auto, auto, auto),
      stroke: none,
      inset: 5pt,
      align: (x, y) => if x == 0 { right } else if x == 3 { left } else { center },
 
      b(colspan: 4, align: left)[$r(x) = 1/x, "  Tangente " t(x) " bei " x = 3, " " t(x) = -1/9 (x-3) + 1/3$],
      [], [], [], [],
      grid.cell(colspan: 4, align: left)[$"Differenzenquotient:"$],
      [$(1/x - 1/3)/(x-3)$], [$=$], [$((1/x - 1/3) dot 3x)/((x-3) dot 3x)$], [$|" Erweitern um Zähler zu streichen"$],
      [], [$=$], [$(3 - x)/((x-3) dot 3x)$], [$|" Zähler ausmultiplizieren"$],
      [], [$=$], [$(-(x-3))/((x-3) dot 3x)$], [$|" "-1" ausklammern"$],
      [], [$=$], [$-1/(3x)$], [$|" "(x-3)" kürzen"$],
      [], [], [], [], [], [], [], [],
      grid.cell(colspan: 4, align: left)[$"Tangente an " r(x) = 1/x " bei " x = 3 " lautet " t(x) = -1/9 (x-3) + 1/3$],
      grid.cell(colspan: 4, align: left)[$"Die Linearisierung von " r(x) = 1/x " bei " x = 3 " lautet " r(x) approx -1/9 (x-3) + 1/3$],
    ),
  ))
  #pagebreak()
    // Ableitungsfunktion
  #box(
  width: 100%,
  fill: rgb("6bae5b91"),
  inset: 4pt,
 
  grid(
    columns: 1fr,
    gutter: 6pt,
    align: top,
    stroke: 0.5pt + rgb("#000000"),
    inset: 5pt,
 
 
    grid(
      columns: (auto, auto),
      stroke: none,
      inset: 7pt,
      align: (x, y) => if x == 0 { right } else if x == 1 { left } else { center },
 
      grid.cell(colspan: 2, align: left)[$"Ges: " f: D -> RR ", die überall glatt ist."$],
      grid.cell(colspan: 2, align: left)[$"Die Funktion:"$],
      [$f':$],[$cases(D->RR, x |-> "Steigung Tangente, die " f " bei " (x, f(x)) " berührt.")$],
      [$"Heisst ableitung " f'$],[$$],
      grid.cell(colspan: 2, align: left)[$"Alternativ:"$],
      [$f':$],[$cases(D->RR, x_0 |-> "df"/"dx"|_(x=x_0))$],
      [$f':$],[$cases(D->RR, x_0 |-> "Steigung von " f " an Stelle " x_0)$],
      grid.cell(colspan: 2, align: left)[$"Es gilt:"$],
 
      [$("df"/"dx")_(x = x_0)$],[$= f' (x_0)$],
      grid.cell(colspan: 2, align: left)[$"Formel für Linearisierung (=Tangente)"$],
 
      [$f(x) approx "df"/"dx"|_(x=x_0)$],[$dot (x-x_0) + f(x_0) " für " x approx x_0$],
      [$f(x) approx f'(x_0) $],[$dot (x-x_0) + f(x_0) " für " x approx x_0$],
    )
    +"Wichtig: Ableitung " + $eq.not$ + " tangente. Ableitung = TOOL um Tangenten zu konstruieren",
  )
)
 
== Beispiele Differenzenquotient
 
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiel*])
    grid(
      columns: 1fr,
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      grid(
        columns: (auto, auto,auto),
        stroke: (x,y) => if y == 4 {(bottom: 0.5pt + rgb("#000000"))} else {none},
        inset: 7pt,
        align: (x, y) => if x == 0 { right } else if x == 2 { left } else { center },
 
        grid.cell(colspan: 3, align: left)[$"Geg: " f(x) = x² ; " Ges: " f'(x_0)$],
        [$"Differenzenquot: "$],[$$],[$$],
        [$(Delta f)/(Delta x)$],[$=$],[$(f(x) -f(x_0))/(x-x_0)$],
 
        [$$],[$=$],[$((x²-x_0²))/(x-x_0)$],
        [$$],[$=$],[$(cancel(x-x_0)(x+x_0))/cancel(x-x_0) = x+x_0$],
        grid.cell(colspan: 3, align: left)[$f'(x_0) = "df"/"dx"|_(x = x_0) "  "= (Delta f)/(Delta x)|_(x = x_0) "  "= (x + x_0)|_(x = x_0) "  "= x_0 + x_0 = 2x_0$],
      ),
 
      grid(
        columns: (auto, auto,auto,auto),
        stroke: (x,y) => if y == 3 {(bottom: 0.5pt + rgb("#000000"))} else {none},
        inset: 7pt,
        align: (x, y) => if x == 0 { right } else if x == 3 { left } else { center },
 
        [$f(x) = 1/x$], [$;$], [$f'(x) = ?$], [],
        [$(1/x - 1/x_0)/(x - x_0)$], [$=$], [$((1/x - 1/x_0) dot x dot x_0)/((x - x_0) dot x dot x_0)$], [$|" Erweitern mit "x dot x_0$],
        [], [$=$], [$(x_0 - x)/((x - x_0) dot x dot x_0)$], [$|" Zähler ausmultiplizieren"$],
        [], [$=$], [$(-cancel((x - x_0)))/(cancel((x - x_0)) dot x dot x_0) =-1/(x dot x_0)$], [],
 
        grid.cell(colspan: 4, align: left)[$f'(x_0) = -1/(x dot x_0)|_(x = x_0) "  "= -1/(x_0²)$],
      ),
 

      grid(
        columns: (3fr, 4fr),
        column-gutter: 12pt,
        {
          [*Tangente berechnen:* $t(x) = underbrace(f'(x_0), "Steigung") dot underbrace((x - x_0), "Abstand") + underbrace(f(x_0), "Funktionswert")$]
          grid(
            columns: (auto, 1fr),
            stroke: none,
            inset: 4pt,
            align: left,
            [Gegeben:],[$f(x) = 2x^2 - 6x + 4, quad x_0 = 3$],
            [Funktionswert:],[$y = f(3) = 4 arrow.r.double P = (3;4)$],
            [Ableitung:],[$f'(x) = 4x - 6$],
            [Steigung:],[$m = f'(3) = 6$],
            [Tangentenformel:],[$t_3 (x) = 6 dot (x - 3) + 4 = 6x - 14$],
          )
        },
        {
          let xs = lq.linspace(0, 6)
          lq.diagram(
            legend: (position: top + center),
            height: 4.5cm,
            width: 100%,
            ylim: (-1, 20),
            fill: rgb("#FFFFFF"),
            lq.plot(xs, xs.map(x => 2 * calc.pow(x, 2) - 6 * x + 4), mark: none, label: $f(x)$),
            lq.plot(xs, xs.map(x => 4 * x - 6), mark: none, label: $f'(x)$),
            lq.plot(xs, xs.map(x => 6 * x - 14), mark: none, label: $t_3 (x)$),
            lq.plot((3,), (4,), mark: "o", label: $P$),
          )
        },
      ),
    )
  }
)
 
 
#pagebreak()
 
= Ableitung
#let rule-body(inner: 5pt, ..cells) = grid(
  columns: (auto, auto, 1fr),
  stroke: none,
  inset: inner,
  align: (x,y) => if x == 0 {left} else if x==2 {left} else {center},
  ..cells
)
 
 
#let rule(height: auto, inner: 5pt, ..cells) = block(
  width: 100%,
  height: height,
  breakable: false,
  stroke: 0.5pt + black,
  inset: 5pt,
  rule-body(inner: inner, ..cells)
)
 
#let wide-rule(..halves) = grid.cell(
  colspan: 2,
  block(
    width: 100%,
    breakable: false,
    stroke: 0.5pt + black,
    inset: 5pt,
    grid(
      columns: (1fr, 1fr),
      gutter: 12pt,
      align: top,
      ..halves
    )
  )
)
 
 
#let box-height = 11.5cm

 
#let rule-body(inner: 5pt, ..cells) = grid(
  columns: (auto, auto, 1fr),
  stroke: none,
  inset: inner,
  align: (x,y) => if x == 0 {left} else if x==2 {left} else {center},
  ..cells
)
 
#let rule(height: auto, inner: 5pt, ..cells) = block(
  width: 100%,
  height: height,
  breakable: false,
  stroke: 0.5pt + black,
  inset: 5pt,
  rule-body(inner: inner, ..cells)
)
 
#let wide-rule(..halves) = grid.cell(
  colspan: 2,
  block(
    width: 100%,
    breakable: false,
    stroke: 0.5pt + black,
    inset: 5pt,
    grid(
      columns: (1fr, 1fr),
      gutter: 12pt,
      align: top,
      ..halves
    )
  )
)
 
#let box-height = 48%
 
== Ableitungsregeln
 
#box(
  width: 100%,
  fill: rgb("6bae5b91"),
  inset: 4pt,
 
 {
text[*Ableitungsregeln*]
      grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: (x, y) => if x == 1 and y == 6 { none } else { 0.5pt + rgb("#000000") },
      inset: 5pt,

      rule-body(
        grid.cell(colspan: 3, [*Kettenregel*]),
        [$h(x)$],[$=$],[$f(g(x))$],
        [$h'(x)$],[$=$],[$f'(g(x)) dot g'(x)$],
      ),

      rule-body(
        grid.cell(colspan: 3, [*Konstantenregel*]),
        [$f(x)$],[$=$],[$c, quad c in RR$],
        [$f'(x)$],[$=$],[$0$],
      ),
 

      rule-body(
        grid.cell(colspan: 3, [*Potenzregel*]),
        [$f(x)$],[$=$],[$x^n, quad n in RR$],
        [$f'(x)$],[$=$],[$n dot x^(n-1)$],
        grid.cell(colspan: 3, [Spezialfälle:]),
        [$sqrt(x)$],[$->$],[$1/(2 sqrt(x))$],
        [$1/x$],[$->$],[$-1/x^2$],
      ),
 
      rule-body(
        grid.cell(colspan: 3, [*Faktorregel*]),
        [$g(x)$],[$=$],[$c dot f(x)$],
        [$g'(x)$],[$=$],[$c dot f'(x)$],
      ),
 
      rule-body(
        grid.cell(colspan: 3, [*Summenregel*]),
        [$h(x)$],[$=$],[$f(x) plus.minus g(x)$],
        [$h'(x)$],[$=$],[$f'(x) plus.minus g'(x)$],
      ),
 
      rule-body(
        grid.cell(colspan: 3, [*Produktregel*]),
        [$h(x)$],[$=$],[$f(x) dot g(x)$],
        [$h'(x)$],[$=$],[$f'(x) dot g(x) + f(x) dot g'(x)$],
        grid.cell(colspan: 3, [Mit 3 Faktoren:]),
        [$(f dot g dot h)'$],[$=$],[$f' dot g dot h + f dot g' dot h + f dot g dot h'$],
      ),
 
      rule-body(
        grid.cell(colspan: 3, [*Quotientenregel*]),
        [$h(x)$],[$=$],[$(f(x))/(g(x))$],
        [$h'(x)$],[$=$],[$(f'(x) dot g(x) - f(x) dot g'(x))/((g(x))^2)$],
        grid.cell(colspan: 3, [*Wichtig: Teils ist Produktregel besser.*]),
        grid.cell(colspan: 3, [*Vor allem bei "vereinfachen Sie"*])
      ),
 
      rule-body(
        grid.cell(colspan: 3, [*Exponentialfunktion*]),
        [$f(x) = e^x$],[$->$],[$f'(x) = e^x$],
        [$f(x) = a^x$],[$->$],[$f'(x) = a^x dot ln(a)$],
        [$f(x) = e^(-x)$],[$->$],[$f'(x) = -e^(-x)$],
      ),
 
      rule-body(
        grid.cell(colspan: 3, [*Logarithmusfunktion*]),
        [$f(x) = ln(x)$],[$->$],[$f'(x) = 1/x$],
        [$f(x) = log_a (x)$],[$->$],[$f'(x) = 1/(x dot ln(a))$],
        [$f(x) = ln(y dot x)$],[$->$],[$f'(x) = 1/x$ #h(0.5em) (y > 0 konstant)],
      ),
 
      rule-body(
        grid.cell(colspan: 3, [*Trigonometrische Funktionen*]),
        [$f(x) = sin(x)$],[$->$],[$f'(x) = cos(x)$],
        [$f(x) = cos(x)$],[$->$],[$f'(x) = -sin(x)$],
        [$f(x) = tan(x)$],[$->$],[$f'(x) = 1/(cos²(x)) = 1 + tan²(x)$],
        [$f(x) = sin(2x)$],[$->$],[$f'(x) = 2 cos(2x)$],
        [$f(x) = cos(a x)$],[$->$],[$f'(x) = -a sin(a x)$],
      ),
 
      rule-body(
        grid.cell(colspan: 3, [*Arkusfunktionen*]),
        [$f(x) = arcsin(x)$],[$->$],[$f'(x) = 1/sqrt(1 - x^2)$],
        [$f(x) = arccos(x)$],[$->$],[$f'(x) = -1/sqrt(1 - x^2)$],
        [$f(x) = arctan(x)$],[$->$],[$f'(x) = 1/(1 + x^2)$],
      ),
 
      rule-body(
        grid.cell(colspan: 3, [*Umkehrfunktion*]),
        [$f(x)$],[$=$],[umkehrbar, mit Umkehrfunktion $f^(-1)$],
        [$(f^(-1))'(x)$],[$=$],[$1/(f'(f^(-1)(x)))$],
      ),
 

      rule-body(
        grid.cell(colspan: 3, [*Logarithmisches Ableiten* (Variable in Basis und Exponent)]),
        [$h(x)$],[$=$],[$f(x)^(g(x)) = e^(g(x) dot ln(f(x)))$],
        [$h'(x)$],[$=$],[$f(x)^(g(x)) dot (g'(x) dot ln(f(x)) + g(x) dot (f'(x))/(f(x)))$],
      ),
)}
)
 
== Beispiele: Ableitungsregeln
 
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
{
    underline([*Beispiele zu jeder Ableitungsregel*])
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
 
    wide-rule(
        rule-body(inner: 7pt,
          grid.cell(colspan: 3, [*Kettenregel:*]),
          grid.cell(colspan: 3, [$h(x) = f(g(x)) quad -> quad h'(x) = f'(g(x)) dot g'(x)$]),
          grid.cell(colspan: 3,[*Beispiel 1:* $h(x) = ln(tan((x+1)²))$]),
          grid.cell(colspan: 3, [*Nummerieren* (von aussen nach innen, □ = Inneres):]),
          [$1. quad ln(□)$],[$->$],[$1/(tan((x+1)²))$],
          [$2. quad tan(□)$],[$->$],[$1/(cos²((x+1)²))$],
          [$3. quad □²$],[$->$],[$2(x+1)$],
          [$4. quad x+1$],[$->$],[$1$],
          grid.cell(colspan: 3, [Alle Ableitungen multiplizieren:]),
          [$h'(x)$],[$=$],[$1/(tan((x+1)²)) dot 1/(cos²((x+1)²)) dot 2(x+1) dot 1$],
 
          grid.cell(colspan: 3, [*Beispiel 2:* $h(x) = sin(cos(x))$]),
          [$1. quad sin(□)$],[$->$],[$cos(cos(x))$],
          [$2. quad cos(x)$],[$->$],[$-sin(x)$],
          [$h'(x)$],[$=$],[$cos(cos(x)) dot (-1) dot sin(x)$],
 
          grid.cell(colspan: 3, [*Beispiel 3:* $h(x) = 1/(cos(x)) = (cos(x))^(-1)$]),
          [$1. quad □^(-1)$],[$->$],[$-1 dot (cos(x))^(-2) = -1/((cos(x))²)$],
          [$2. quad cos(x)$],[$->$],[$-sin(x)$],
          [$h'(x)$],[$=$],[$-1/((cos(x))²) dot (-sin(x)) = (sin(x))/(cos²(x))$],
        ),
 
        rule-body(inner: 7pt,
          grid.cell(colspan: 3, [*Beispiel 4:* $h(x) = cos²(e^x) = (cos(e^x))²$]),
          [$1. quad □²$],[$->$],[$2 dot cos(e^x)$],
          [$2. quad cos(□)$],[$->$],[$-sin(e^x)$],
          [$3. quad e^x$],[$->$],[$e^x$],
          [$h'(x)$],[$=$],[$2 dot cos(e^x) dot (-1) dot (sin(e^x)) dot e^x$],
 
          grid.cell(colspan: 3, [*Beispiel 5:* $h(x) = sin²(e^(ln(x²))) = (sin(e^(ln(x²))))²$]),
          [$1. quad □²$],[$->$],[$2 dot sin(e^(ln(x²)))$],
          [$2. quad sin(□)$],[$->$],[$cos(e^(ln(x²)))$],
          [$3. quad e^□$],[$->$],[$e^(ln(x²))$],
          [$4. quad ln(□)$],[$->$],[$1/(x²)$],
          [$5. quad x²$],[$->$],[$2x$],
          [$h'(x)$],[$=$],[$2 dot sin(e^(ln(x²))) dot cos(e^(ln(x²))) dot e^(ln(x²)) dot 1/(x²) dot 2x$],
          grid.cell(colspan: 3, [Vereinfacht mit $e^(ln(x²)) = x²$:]),
          [$$],[$=$],[$4x dot sin(x²) dot cos(x²)$],
        ),
      ),

      rule(inner: 7pt, height: 35%,
        grid.cell(colspan: 3, [*Konstantenregel*]),
        grid.cell(colspan: 3, [$f(x) = c quad -> quad f'(x) = 0$]),
        grid.cell(colspan: 3, [*Beispiel 1:* $f(x) = 7$]),
        grid.cell(colspan: 3, [Kein $x$ enthalten $->$ $f$ ist konstant]),
        [$f'(x)$],[$=$],[$0$],
 
        grid.cell(colspan: 3, [*Beispiel 2:* $f(x) = ln(e^(sin²(pi) + 3))$]),
        grid.cell(colspan: 3, [Prüfen, ob $x$ vorkommt: nein. Ausrechnen zur Kontrolle:]),
        [$sin(pi)$],[$=$],[$0 quad => quad sin²(pi) = 0$],
        [$ln(e^(0 + 3))$],[$=$],[$ln(e^3) = 3 quad ("eine Zahl")$],
        [$f'(x)$],[$=$],[$0$],
      ),

      rule(inner: 7pt, height: 35%,
        grid.cell(colspan: 3, [*Potenzregel*]),
        grid.cell(colspan: 3, [$f(x) = x^n quad -> quad f'(x) = n dot x^(n-1)$]),
        grid.cell(colspan: 3, [*Beispiel 1:* $f(x) = 1/x^3$]),
        grid.cell(colspan: 3, [Als Potenz schreiben, dann $n$ ablesen:]),
        [$1/x^3$],[$=$],[$x^(-3) quad => quad n = -3$],
        [$f'(x)$],[$=$],[$-3 dot x^(-3-1) = -3 dot x^(-4) = -3/x^4$],
 
        grid.cell(colspan: 3, [*Beispiel 2:* $f(x) = sqrt(ln(x^3 + 1)) = (ln(x^3 + 1))^(1/2)$]),
        [$1. quad □^(1/2)$],[$->$],[$1/2 (ln(x^3+1))^(-1/2) = 1/(2 sqrt(ln(x^3 + 1)))$],
        [$2. quad ln(□)$],[$->$],[$1/(x^3 + 1)$],
        [$3. quad x^3 + 1$],[$->$],[$3x^2$],
        [$f'(x)$],[$=$],[$1/(2 sqrt(ln(x^3 + 1))) dot 1/(x^3 + 1) dot 3x^2 = (3x^2)/(2(x^3+1) sqrt(ln(x^3+1)))$],
      ),
    )})
 
#pagebreak()
 
#block(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
{
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,

      rule(height: 40%, inner: 7pt,
        grid.cell(colspan: 3, [*Faktorregel*]),
        grid.cell(colspan: 3, [$g(x) = c dot f(x) quad -> quad g'(x) = c dot f'(x)$]),
        grid.cell(colspan: 3, [*Beispiel 1:* $g(x) = 5 x^3$]),
        [$c = 5$],[$,$],[$f(x) = x^3 quad -> quad f'(x) = 3x^2$],
        [$g'(x)$],[$=$],[$5 dot 3 x^2 = 15 x^2$],
 
        grid.cell(colspan: 3, [*Beispiel 2:* $g(x) = 4 sin²(e^(3x))$]),
        [$c = 4$],[$,$],[$f(x) = (sin(e^(3x)))²$],
        grid.cell(colspan: 3, [$f'(x)$ mit Kettenregel:]),
        [$1. quad □²$],[$->$],[$2 dot sin(e^(3x))$],
        [$2. quad sin(□)$],[$->$],[$cos(e^(3x))$],
        [$3. quad e^□$],[$->$],[$e^(3x)$],
        [$4. quad 3x$],[$->$],[$3$],
        [$g'(x)$],[$=$],[$4 dot 2 dot sin(e^(3x)) dot cos(e^(3x)) dot e^(3x) dot 3$],
        [$$],[$=$],[$24 dot e^(3x) dot sin(e^(3x)) dot cos(e^(3x))$],
      ),
 

      rule(height: 40%, inner: 7pt,
        grid.cell(colspan: 3, [*Summenregel*]),
        grid.cell(colspan: 3, [$h(x) = f(x) plus.minus g(x) quad -> quad h'(x) = f'(x) plus.minus g'(x)$]),
        grid.cell(colspan: 3, [*Beispiel 1:* $h(x) = x^2 + sin(x)$]),
        [$f(x) = x^2$],[$->$],[$f'(x) = 2x$],
        [$g(x) = sin(x)$],[$->$],[$g'(x) = cos(x)$],
        [$h'(x)$],[$=$],[$2x + cos(x)$],
 
        grid.cell(colspan: 3, [*Beispiel 2:* $h(x) = ln(cos(x^2)) - e^(sin(x))$]),
        grid.cell(colspan: 3, [Jeden Summanden einzeln ableiten (je mit Kettenregel):]),
        [$f(x) = ln(cos(x^2))$],[$->$],[$f'(x) = 1/(cos(x^2)) dot (-sin(x^2)) dot 2x$],
        [$g(x) = e^(sin(x))$],[$->$],[$g'(x) = e^(sin(x)) dot cos(x)$],
        [$h'(x)$],[$=$],[$f'(x) - g'(x)$],
        [$$],[$=$],[$1/(cos(x^2)) dot (-sin(x^2)) dot 2x - e^(sin(x)) dot cos(x)$],
        [$$],[$=$],[$-2x dot tan(x^2) - e^(sin(x)) dot cos(x)$],
      ),
 

      rule(height: box-height, inner: 7pt,
        grid.cell(colspan: 3, [*Produktregel*]),
        grid.cell(colspan: 3, [$h(x) = f(x) dot g(x) quad -> quad h'(x) = f'(x) dot g(x) + f(x) dot g'(x)$]),
        grid.cell(colspan: 3, [*Beispiel 1:* $h(x) = x^2 dot sin(x)$]),
        [$f(x) = x^2$],[$->$],[$f'(x) = 2x$],
        [$g(x) = sin(x)$],[$->$],[$g'(x) = cos(x)$],
        [$h'(x)$],[$=$],[$f' dot g + f dot g' = 2x dot sin(x) + x^2 dot cos(x)$],
 
        grid.cell(colspan: 3, [*Beispiel 2:* $h(x) = x^3 dot cos²(ln(x))$]),
        [$f(x) = x^3$],[$->$],[$f'(x) = 3x^2$],
        [$g(x) = (cos(ln(x)))²$],[$->$],[$g'(x)$ mit Kettenregel:],
        [$quad 1. quad □²$],[$->$],[$2 dot cos(ln(x))$],
        [$quad 2. quad cos(□)$],[$->$],[$-sin(ln(x))$],
        [$quad 3. quad ln(x)$],[$->$],[$1/x$],
        [$g'(x)$],[$=$],[$2 dot cos(ln(x)) dot (-1) dot sin(ln(x)) dot 1/x$],
        [$h'(x)$],[$=$],[$f' dot g + f dot g'$],
        [$$],[$=$],[$3x^2 dot cos²(ln(x)) + x^3 dot 2 dot cos(ln(x)) dot (-1) dot sin(ln(x)) dot 1/x$],
        [$$],[$=$],[$3x^2 dot cos²(ln(x)) - 2x^2 dot cos(ln(x)) dot sin(ln(x))$],
      ),
 
      rule(height: box-height, inner: 7pt,
        grid.cell(colspan: 3, [*Quotientenregel*]),
        grid.cell(colspan: 3, [$h(x) = (f(x))/(g(x)) quad -> quad h'(x) = (f'(x) dot g(x) - f(x) dot g'(x))/((g(x))^2)$]),
        grid.cell(colspan: 3, [*Beispiel 1:* $h(x) = (x^2)/(x+1)$]),
        [$f(x) = x^2$],[$->$],[$f'(x) = 2x$],
        [$g(x) = x + 1$],[$->$],[$g'(x) = 1$],
        [$h'(x)$],[$=$],[$(f' dot g - f dot g')/(g^2) = (2x dot (x+1) - x^2 dot 1)/((x+1)^2)$],
        [$$],[$=$],[$(2x^2 + 2x - x^2)/((x+1)^2) = (x^2 + 2x)/((x+1)^2)$],
 
        grid.cell(colspan: 3, [*Beispiel 2:* $h(x) = (sin(x^2))/(e^(cos(x)))$]),
        [$f(x) = sin(x^2)$],[$->$],[$f'(x) = cos(x^2) dot 2x$ #h(1fr) (Kettenregel)],
        [$g(x) = e^(cos(x))$],[$->$],[$g'(x) = e^(cos(x)) dot (-sin(x))$ #h(1fr) (Kettenregel)],
        [$h'(x)$],[$=$],[$(f' dot g - f dot g')/(g^2)$],
        [$$],[$=$],[$(cos(x^2) dot 2x dot e^(cos(x)) - sin(x^2) dot e^(cos(x)) dot (-sin(x)))/((e^(cos(x)))^2)$],
        grid.cell(colspan: 3, [$e^(cos(x))$ ausklammern und kürzen:]),
        [$$],[$=$],[$(2x dot cos(x^2) + sin(x^2) dot sin(x))/(e^(cos(x)))$],
      ),
    )
})
 
#pagebreak()
 
#block(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
{
 
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,

      rule(height: 45%, inner: 7pt,
        grid.cell(colspan: 3, [*Exponentialfunktion*]),
        grid.cell(colspan: 3, [$e^x -> e^x, quad a^x -> a^x dot ln(a)$]),
        grid.cell(colspan: 3, [*Beispiel 1:* $f(x) = e^(3x)$]),
        [$1. quad e^□$],[$->$],[$e^(3x)$ #h(1fr) ($e$-Funktion bleibt gleich)],
        [$2. quad 3x$],[$->$],[$3$],
        [$f'(x)$],[$=$],[$e^(3x) dot 3 = 3 e^(3x)$],
 
        grid.cell(colspan: 3, [*Beispiel 2:* $f(x) = 2^(sin(x^2))$]),
        [$1. quad 2^□$],[$->$],[$2^(sin(x^2)) dot ln(2)$ #h(1fr) ($a^x$-Regel mit $a = 2$)],
        [$2. quad sin(□)$],[$->$],[$cos(x^2)$],
        [$3. quad x^2$],[$->$],[$2x$],
        [$f'(x)$],[$=$],[$2^(sin(x^2)) dot ln(2) dot cos(x^2) dot 2x$],
      ),
 
      rule(height: 45%, inner: 7pt,
        grid.cell(colspan: 3, [*Logarithmusfunktion*]),
        grid.cell(colspan: 3, [$ln(x) -> 1/x, quad log_a (x) -> 1/(x dot ln(a))$]),
        grid.cell(colspan: 3, [*Beispiel 1:* $f(x) = ln(5x)$]),
        [$1. quad ln(□)$],[$->$],[$1/(5x)$],
        [$2. quad 5x$],[$->$],[$5$],
        [$f'(x)$],[$=$],[$1/(5x) dot 5 = 1/x$],
        grid.cell(colspan: 3, [Kontrolle: $ln(5x) = ln(5) + ln(x)$, und $ln(5)$ ist konstant $->$ $1/x$ ✓]),
 
        grid.cell(colspan: 3, [*Beispiel 2:* $f(x) = log_3 (cos²(e^x))$]),
        [$1. quad log_3 (□)$],[$->$],[$1/(cos²(e^x) dot ln(3))$],
        [$2. quad □²$],[$->$],[$2 dot cos(e^x)$],
        [$3. quad cos(□)$],[$->$],[$-sin(e^x)$],
        [$4. quad e^x$],[$->$],[$e^x$],
        [$f'(x)$],[$=$],[$1/(cos²(e^x) dot ln(3)) dot 2 dot cos(e^x) dot (-sin(e^x)) dot e^x$],
        grid.cell(colspan: 3, [Ein $cos(e^x)$ kürzen, $(sin)/(cos) = tan$:]),
        [$$],[$=$],[$-(2 e^x dot tan(e^x))/(ln(3))$],
      ),

      rule(height: 40%, inner: 7pt,
        grid.cell(colspan: 3, [*Trigonometrische Funktionen*]),
        grid.cell(colspan: 3, [$sin(x) -> cos(x), quad cos(x) -> -sin(x), quad tan(x) -> 1/(cos²(x))$]),
        grid.cell(colspan: 3, [*Beispiel 1:* $f(x) = sin(4x)$]),
        [$1. quad sin(□)$],[$->$],[$cos(4x)$],
        [$2. quad 4x$],[$->$],[$4$],
        [$f'(x)$],[$=$],[$cos(4x) dot 4 = 4 cos(4x)$],
 
        grid.cell(colspan: 3, [*Beispiel 2:* $f(x) = tan(cos(e^(x^2)))$]),
        [$1. quad tan(□)$],[$->$],[$1/(cos²(cos(e^(x^2))))$],
        [$2. quad cos(□)$],[$->$],[$-sin(e^(x^2))$],
        [$3. quad e^□$],[$->$],[$e^(x^2)$],
        [$4. quad x^2$],[$->$],[$2x$],
        [$f'(x)$],[$=$],[$1/(cos²(cos(e^(x^2)))) dot (-sin(e^(x^2))) dot e^(x^2) dot 2x$],
      ),
 
      rule(height: 40%, inner: 7pt,
        grid.cell(colspan: 3, [*Arkusfunktionen*]),
        grid.cell(colspan: 3, [$arcsin(x) -> 1/sqrt(1 - x^2), quad arccos(x) -> -1/sqrt(1 - x^2), quad arctan(x) -> 1/(1 + x^2)$]),
        grid.cell(colspan: 3, [*Beispiel 1:* $f(x) = arctan(2x)$]),
        [$1. quad arctan(□)$],[$->$],[$1/(1 + (2x)^2)$],
        [$2. quad 2x$],[$->$],[$2$],
        [$f'(x)$],[$=$],[$1/(1 + (2x)^2) dot 2 = 2/(1 + 4x^2)$],
 
        grid.cell(colspan: 3, [*Beispiel 2:* $f(x) = arcsin(ln(cos(x)))$]),
        [$1. quad arcsin(□)$],[$->$],[$1/sqrt(1 - (ln(cos(x)))^2)$],
        [$2. quad ln(□)$],[$->$],[$1/(cos(x))$],
        [$3. quad cos(x)$],[$->$],[$-sin(x)$],
        [$f'(x)$],[$=$],[$1/sqrt(1 - (ln(cos(x)))^2) dot 1/(cos(x)) dot (-sin(x))$],
        [$$],[$=$],[$-(tan(x))/sqrt(1 - (ln(cos(x)))^2)$],
      ),
    )
})
 
#pagebreak()
 
== Beispiele: Umkehrfunktion und logarithmisches Ableiten
 
#block(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
{
 
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
 
      rule(height: box-height, inner: 7pt,
        grid.cell(colspan: 3, [*Umkehrfunktion*]),
        grid.cell(colspan: 3, [$(f^(-1))'(x) = 1/(f'(f^(-1)(x)))$]),
        grid.cell(colspan: 3, [*Beispiel 1:* Ableitung von $ln(x)$ über $f(x) = e^x$]),
        [$f(x) = e^x$],[$->$],[$f'(x) = e^x$],
        [$f^(-1)(x)$],[$=$],[$ln(x)$],
        [$(f^(-1))'(x)$],[$=$],[$1/(f'(f^(-1)(x))) = 1/(e^(ln(x))) = 1/x$],
 
        grid.cell(colspan: 3, [*Beispiel 2:* $f(x) = x^3 + x$, gesucht $(f^(-1))'(2)$]),
        grid.cell(colspan: 3, [1. $f^(-1)(2)$ finden: welches $x$ ergibt $f(x) = 2$?]),
        [$f(1)$],[$=$],[$1^3 + 1 = 2 quad => quad f^(-1)(2) = 1$],
        grid.cell(colspan: 3, [2. $f$ ableiten und an dieser Stelle einsetzen:]),
        [$f'(x)$],[$=$],[$3x^2 + 1 quad => quad f'(1) = 4$],
        grid.cell(colspan: 3, [3. In die Formel einsetzen:]),
        [$(f^(-1))'(2)$],[$=$],[$1/(f'(f^(-1)(2))) = 1/(f'(1)) = 1/4$],
      ),

      rule(height: box-height, inner: 7pt,
        grid.cell(colspan: 3, [*Logarithmisches Ableiten*]),
        grid.cell(colspan: 3, [$h(x) = f(x)^(g(x)) quad -> quad h'(x) = f(x)^(g(x)) dot (g'(x) dot ln(f(x)) + g(x) dot (f'(x))/(f(x)))$]),
        grid.cell(colspan: 3, [*Beispiel 1:* $h(x) = x^x$]),
        [$f(x) = x$],[$->$],[$f'(x) = 1$ #h(1fr) (Basis)],
        [$g(x) = x$],[$->$],[$g'(x) = 1$ #h(1fr) (Exponent)],
        [$h'(x)$],[$=$],[$f^g dot (g' dot ln(f) + g dot (f')/f)$],
        [$$],[$=$],[$x^x dot (1 dot ln(x) + x dot 1/x) = x^x dot (ln(x) + 1)$],
 
        grid.cell(colspan: 3, [*Beispiel 2:* $h(x) = (sin(x))^(x^2)$]),
        [$f(x) = sin(x)$],[$->$],[$f'(x) = cos(x)$ #h(1fr) (Basis)],
        [$g(x) = x^2$],[$->$],[$g'(x) = 2x$ #h(1fr) (Exponent)],
        [$h'(x)$],[$=$],[$f^g dot (g' dot ln(f) + g dot (f')/f)$],
        [$$],[$=$],[$(sin(x))^(x^2) dot (2x dot ln(sin(x)) + x^2 dot (cos(x))/(sin(x)))$],
      ),
    )
})
 

= Kurvendiskussion
 
== Bedeutung der Ableitungen
 
#box(
  width: 100%,
  fill: rgb("6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: 1fr,
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      // 1. Abl.
      {
        [*$f'$: Steigung*]
        grid(
          columns: (auto, 1fr),
          stroke: none,
          inset: 4pt,
          align: left,
          [$f'(x) > 0$],[Funktion steigt],
          [$f'(x) < 0$],[Funktion fällt],
          [$f'(x) = 0$],[Mögliche Extremstelle],
        )
      },
      //2. Abl.

      {
        [*$f''$: Form der Parabel*]
        grid(
          columns: (auto, 1fr),
          stroke: none,
          inset: 4pt,
          align: left,
          [$f''(x) > 0$],[Nach oben geöffnet],
          [$f''(x) < 0$],[Nach unten geöffnet],
          [$f'(x) = 0 and f''(x) > 0$],[*Lokales Minimum*],
          [$f'(x) = 0 and f''(x) < 0$],[*Lokales Maximum*],
          [$f'(x) = 0 and f''(x) = 0 and f'''(x) eq.not 0$],[*Lokaler Sattelpunkt*],
        )
      },
 
      // 3. Abl
      {
        [*$f'''$: Wendepunkt-Richtung bei $f''(x) = 0$*]
        grid(
          columns: (auto, 1fr),
          stroke: none,
          inset: 4pt,
          align: left,
          [$f''(x) = 0 and f'''(x) > 0$],[*Wendepunkt*: Wechsel von "nach unten geöffnet" zu "nach oben geöffnet"],
          [$f''(x) = 0 and f'''(x) < 0$],[*Wendepunkt*: Wechsel von "nach oben geöffnet" zu "nach unten geöffnet"],
        )
      },
    )
  }
)
 
#let marker = (m, ..b) => lq.plot(
  ..b,
  mark: mark => place(
    center + horizon,
    circle(fill: white, inset: 0.25pt, m),
  ),
  mark-color: black,
  z-index: 99,
)
 
== Beispiele Kurvendiskussion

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
      
      {
        [*Lokales Minimum*]
        linebreak()
        [$f(x) = x^2, quad f'(x) = 2x, quad f''(x) = 2, quad f'''(x) = 0$]
        grid(
          columns: (auto, auto, auto),
          stroke: none,
          inset: 4pt,
          align: left,
          
          [1)],[$f'(3) = 6$],[$arrow.r.double$ Steigend],
          [2)],[$f'(-3) = -6$],[$arrow.r.double$ Fallend],
          [3)],[$f''(3) = 2$],[$arrow.r.double$ Nach oben geöffnet],
          [4)],[$f'(0) = 0$],[$arrow.r.double$ Mögliche Extremstelle],
          [5)],[$f'(0) = 0 and f''(0) = 2$],[$arrow.r.double$ Lokales Minimum],
        )
      linebreak()
      linebreak()
        {
          let xs = lq.linspace(-4, 4)
          lq.diagram(
            legend: (position: left + top),
            height: 4.5cm,
            width: 100%,
            fill: rgb("#FFFFFF"),
            lq.plot(xs, xs.map(x => calc.pow(x, 2)), mark: none, label: $f$),
            lq.plot(xs, xs.map(x => 2 * x), mark: none, label: $f'$),
            lq.plot(xs, xs.map(_ => 2), mark: none, label: $f''$),
            lq.plot(xs, xs.map(_ => 0), mark: none, label: $f'''$),
            marker([1], (3,), (6,)),
            marker([2], (-3,), (-6,)),
            marker([3], (3,), (2,)),
            marker([5], (0,), (0,)),
          )
        }
      },

      {
        [*Lokaler Sattelpunkt*]
        linebreak()
        [$f(x) = 1/2 x^3 + 10, quad f'(x) = 3/2 x^2, quad f''(x) = 3x, quad f'''(x) = 3$]
        grid(
          columns: (0.075fr, 1.1fr, 0.8fr),
          stroke: none,
          inset: 4pt,
          align: left,
          [1)],[$f'(2) = 6$],[$arrow.r.double$ Steigend],
          [2)],[$f'(-2) = 6$],[$arrow.r.double$ Steigend],
          [3)],[$f''(2) = 6$],[$arrow.r.double$ Nach oben geöffnet],
          [4)],[$f''(-2) = -6$],[$arrow.r.double$ Nach unten geöffnet],
          [5)],[$f'(0) = 0$],[$arrow.r.double$ Mögliche Extremstelle],
          [6)],[$f'(0) = 0 and f''(0) = 0 and f'''(0) = 3$],[$arrow.r.double$ Lokaler Sattelpunkt],
        )
        {
          let xs = lq.linspace(-3, 3)
          lq.diagram(
            legend: (position: left + top),
            height: 4.5cm,
            width: 100%,
            fill: rgb("#FFFFFF"),
            lq.plot(xs, xs.map(x => 1 / 2 * calc.pow(x, 3) + 10), mark: none, label: $f$),
            lq.plot(xs, xs.map(x => 3 / 2 * x * x), mark: none, label: $f'$),
            lq.plot(xs, xs.map(x => 3 * x), mark: none, label: $f''$),
            lq.plot(xs, xs.map(_ => 3), mark: none, label: $f'''$),
            marker([1], (2,), (6,)),
            marker([2], (-2,), (6,)),
            marker([5], (0,), (0,)),
            marker([6], (0,), (10,)),
          )
        }
      },
 
      grid.cell(colspan: 2, {
        [*Extremstellen und Wendepunkt auf einem Intervall*]
        grid(
          columns: (1fr, 1fr),
          column-gutter: 12pt,
          {
            grid(
              columns: (auto, auto, auto),
              stroke: none,
              inset: 4pt,
              align: left,
              [$f$:],[$cases([-4;8] &-> RR, x &|-> 1/2 x^3 - 5 x^2 + 30)$],[],
              [$f'$:],[$cases([-4;8] &-> RR, x &|-> 3/2 x^2 - 10x)$],[],
              [$f''$:],[$cases([-4;8] &-> RR, x &|-> 3 x - 10)$],[],
              [$f'''$:],[$cases([-4;8] &-> RR, x &|-> 3)$],[],
            )
            grid(
              columns: (auto, auto, auto),
              stroke: none,
              inset: 4pt,
              align: left,
              [1)],[$f'(20/3) = 0 and f''(20/3) = 10$],[$arrow.r.double$ Lokales Minimum],
              [2)],[$f'(0) = 0 and f''(0) = -10$],[$arrow.r.double$ Lokales & globales Maximum],
              [3)],[$f(-4) = -82$],[$arrow.r.double$ Globales Minimum (Rand)],
              [4)],[$f(8) = -34$, $f'(8) = 16 > 0$],[$arrow.r.double$ Lokales Maximum (Rand)],
              [5)],[$f''(10/3) = 0 and f'''(10/3) = 3$],[$arrow.r.double$ Wendepunkt (von "nach unten" zu "nach oben geöffnet")],
            )
          },
          {
            let xs = lq.linspace(-4, 8)
            lq.diagram(
              legend: (position: center + bottom),
              height: 6cm,
              width: 100%,
              xlim: (-5, 9),
              fill: rgb("#FFFFFF"),
              lq.plot(xs, xs.map(x => calc.pow(x, 3) / 2 - 5 * calc.pow(x, 2) + 30), mark: none, label: $f$),
              lq.plot(xs, xs.map(x => 3 / 2 * x * x - 10 * x), mark: none, label: $f'$),
              lq.plot(xs, xs.map(x => 3 * x - 10), mark: none, label: $f''$),
              lq.plot(xs, xs.map(_ => 3), mark: none, label: $f'''$),
              marker([1], (20 / 3,), (-1190 / 27,)),
              marker([2], (0,), (30,)),
              marker([3], (-4,), (-82,)),
              marker([4], (8,), (-34,)),
              marker([5], (10 / 3,), (-190 / 27,)),
            )
          },
        )
      }),
    )
  }
)
 
#pagebreak()
 
= Approximation durch Linearisierung (Newtonverfahren)
 
== Verfahren
 
#box(
  width: 100%,
  fill: rgb("6bae5b91"),
  inset: 4pt,
  {
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
      

      {
        [*Newtonverfahren*]
        linebreak()
        [Die Nullstelle der Tangente (Linearisierung) bei $x_n$ ist die nächste Annäherung an die Nullstelle von f:]
        linebreak()
        [#h(2em) $x_(n+1) = x_n - (f(x_n))/(f'(x_n))$]
      },
 

      {
        [*Python*]
        ```python
for i in range(1, max_iter):
  x_neu = x_alt - f(x_alt) / f_prime(x_alt)
  x_alt = x_neu
        ```
      },
    )
  }
)
 
== Beispiele Newtonverfahren
 
#box(
  width: 100%,
  fill: rgb("#c9c9c991"),
  inset: 5pt,
  {
    underline([*Beispiele: Nullstelle finden*])
    grid(
      columns: (1fr, 1fr),
      gutter: 6pt,
      align: top,
      stroke: 0.5pt + rgb("#000000"),
      inset: 5pt,
 
      {
        grid(
          columns: (auto, 1fr),
          stroke: none,
          inset: 4pt,
          align: left,
          [Gegeben:],[$f(x) = x^3 + 4x - 4, quad x_0 = 1/2$],
          [Ableitung:],[$f'(x) = 3x^2 + 4$],
          [Annäherung:],[$f(1/2) = (1/2)^3 + 4(1/2) - 4 = -15/8$],
          [],[$f'(1/2) = 3(1/2)^2 + 4 = 19/4$],
          [],[$x_1 = 1/2 - (-15/8)/(19/4) = 17/19$],
        )
        linebreak()
        {
          let xs = lq.linspace(0, 1.5)
          lq.diagram(
            legend: (position: top + center),
            height: 4cm,
            width: 100%,
            fill: rgb("#FFFFFF"),
            lq.plot(xs, xs.map(x => calc.pow(x, 3) + 4 * x - 4), mark: none, label: $f(x)$),
            lq.plot((1 / 2,), (-15 / 8,), mark: "o", label: $P_0$),
            lq.plot((17 / 19,), (calc.pow(17 / 19, 3) + 4 * (17 / 19) - 4,), mark: "o", label: $P_1$),
          )
        }
      },
 
      {
        grid(
          columns: (auto, 1fr),
          stroke: none,
          inset: 4pt,
          align: left,
          [Gegeben:],[$e^x = ln(x) + 3, quad x > 0, quad x_0 approx 1$],
          [Als Funktion:],[$f(x) = e^x - ln(x) - 3$],
          [Ableitung:],[$f'(x) = e^x - 1/x$],
          [Linearisierung:],[$t_1 (x) = f'(1)(x - 1) + f(1) = (e - 1)(x - 1) + e - 3 = e x - x - 2$],
          [Nullstelle:],[$e x - x - 2 = 0 arrow.l.r.double x_1 = 2/(e - 1) approx 1.164$],
        )
        {
          let xs = lq.linspace(0.00001, 2.5, num: 500)
          lq.diagram(
            legend: (position: top + center),
            height: 4cm,
            width: 100%,
            ylim: (-2, 8),
            fill: rgb("#FFFFFF"),
            lq.plot(xs, xs.map(x => calc.exp(x) - calc.ln(x) - 3), mark: none, label: $f(x)$),
            lq.plot(xs, xs.map(x => calc.e * x - x - 2), mark: none, label: $t_1 (x)$),
            lq.plot((1,), (calc.e - 3,), mark: "o", label: $P_0$),
            lq.plot((2 / (calc.e - 1),), (calc.exp(2 / (calc.e - 1)) - calc.ln(2 / (calc.e - 1)) - 3,), mark: "o", label: $P_1$),
          )
        }
      },
    )
  }
)
 