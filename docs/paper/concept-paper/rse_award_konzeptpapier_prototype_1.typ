//  Template with Chicago Author-Date Style

#import "@preview/fletcher:0.5.8": diagram, node, edge
#import "@preview/timeliney:0.4.0"

#set document(
  title: [RSE Award Konzeptpapier Prototype 1],
  author: "Fabian Lochner",
  date: auto,
)

// Page setup - Word-like margins
#set page(
  paper: "a4",
  margin: 2.5cm,  // all around
  numbering: "1",
  number-align: center,
  footer: context {
  grid(
    columns: (1fr, auto, 1fr),
    column-gutter: 1cm,
    align: (right + horizon, center + horizon, left + horizon),
    image("images/gi-logo.png", width: 3cm),
    counter(page).display(),
    grid(
      columns: 2,
      column-gutter: 0.4cm,
      align: horizon,
      image("images/de-rse-logo.png", width: 3.3cm),
      image("images/kts-logo.png", width: 2.6cm),
    ),
  )
  },
  header: context {
    if here().page() > 1 {
      align(right, move(dx: 1cm, image("images/rse-award-logo.png", width: 3.3cm)))
    }
  },
)

// Text formatting
#set text(
  font: "New Computer Modern",
  size: 12pt,
  lang: "de",
)

// Paragraph formatting
#set par(
  justify: true,
  leading: 0.65em,
  spacing: 1.5em,  // 1.5 line spacing
  first-line-indent: 0.2in,
)

// Heading styles
// #set heading(numbering: (..nums) => {
//   if nums.pos().len() == 1 {
//     numbering("1.", ..nums)
//   } else {
//     numbering("1.1", ..nums)
//   }
// })



#set heading(numbering: "1.")

#show heading.where(level: 1): set block(above: 24pt, below: 14pt)
#show heading.where(level: 2): set block(above: 18pt, below: 14pt)
#show heading.where(level: 3): set block(above: 14pt, below: 14pt)
#show heading.where(level: 4): it => block(
  above: 14pt,
  below:12pt,
  inset: (left: 1em),
  text(weight: "medium", emph(it.body))
)



#set table(
  stroke: 0.7pt + black,
  inset: (top: 4pt, bottom: 4pt, left: 6pt, right: 6pt),
  align: left
)
#show table.cell.where(y: 0): strong

#show link: it => text(fill: blue, it)

#set figure(placement: none)

#show figure.caption: set text(size: 10pt)

#set math.equation(numbering: "(1)")

// ============================================================
// TITLE
// ============================================================

#align(center)[
  #pad(top: -1.5cm, bottom: -1.5cm)[
    #image("images/rse-award-logo.png", width: 40%)
  ]
  #text(size: 18pt, weight: "bold")[
    Konzeptpapier für den 1. Prototypen des DACH-weiten Research Software Engineering Awards
  ]
  
  // #text(size: 14pt)[
  //   Categories, evaluation criteria and indicators
  // ]

  // #v(0.5cm)
  // #text(size: 11pt)[Fabian Lochner]
  // #v(0.01cm)
  // #text(size: 11pt, style: "oblique")[fabian.lochner\@gi.de]
  // #v(0.01cm)
  // #text(size: 11pt, style: "italic")[Gesellschaft für Informatik e.V.]
  // #v(0.01cm)
  #text(size: 11pt)[#datetime.today().display()]
]

#v(1cm)

// ============================================================
// ABSTRACT
// ============================================================

#v(0.5cm)
#block(
  width: 100%,
  above: 1em,
  below: 1.5em,
)[
  #line(length: 100%, stroke: 0.5pt + black)
  #v(6pt)
  #text(size: 11pt, weight: "bold")[Abstract]
  #v(4pt)
  #par(first-line-indent: 0pt)[
    #text(size: 10pt)[ test abstract
    ]
  ]
  #v(6pt)
#par(first-line-indent: 0pt)[
  #text(size: 10pt)[#emph[Keywords:] RSE Award; Evaluation von Forschungssoftware]
]
  #line(length: 100%, stroke: 0.5pt + black)
]

// ============================================================
// ABBREVIATIONS
// ============================================================

#v(15pt)
#text(size: 11pt, weight: "bold")[Abkürzungen]
#v(4pt)
#text(size: 10pt)[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 4em,
    row-gutter: 3pt,
    [*ALLEA*], [All European Academies],
    [*COI*], [Conflict of Interest],
    [*DACH*], [Deutschland, Österreich, Schweiz],
    [*DFG*], [Deutsche Forschungsgemeinschaft],
    [*FAIR*], [Findable, Accessible, Interoperable, Reusable],
    [*GI*], [Gesellschaft für Informatik],
    [*RSD*], [Research Software Directory],
    [*RSE*], [Research Software Engineering],
    [*RSEs*], [Research Software Engineers]


    // [*BTW*], [Datenbanksysteme für Business, Technologie und Web],
    // [*deRSE*], [Annual German Conference for Research Software Engineering],
  )
]

#v(0.5cm)

#pagebreak()


// ============================================================
// TABLE OF CONTENTS
// ============================================================

#outline()

#pagebreak()


// ============================================================
// CONTENT
// ============================================================

= Zielsetzung, RSE Award-Kategorien und Preisgelder <kap-einleitung>


Moderne Forschung basiert zunehmend auf softwaregestützten Methoden, doch deren Reproduzierbarkeit und Nachhaltigkeit sind oft unzureichend. Um die Bedeutung qualitativ hochwertiger Forschungssoftware zu betonen, initiieren die Gesellschaft für Informatik e.V. (GI) und die de-RSE e.V. – Gesellschaft für Forschungssoftware, gefördert von der Klaus Tschira Stiftung, einen DACH-weiten #link("https://rse.gi.de/rse-award")[*Research Software Engineering Award*] in mehreren Kategorien.

Mit dem RSE Award soll herausragende Forschungssoftware und die dahinterstehende Arbeit von Research Software Engineers (RSEs) gewürdigt werden. Ziel ist es, Best Practices sichtbar zu machen, Awareness zu schaffen und Anreize für exzellente Softwareentwicklung in der Wissenschaft zu bieten. Insbesondere junge Forschende sollen ermutigt werden, Softwarekompetenz als zentrale wissenschaftliche Fähigkeit zu begreifen. Der Award berücksichtigt sowohl die wissenschaftliche Bedeutung und Wirkung von Forschungssoftware als auch deren Software- und Engineering-Qualitäten. 

Für die Eingrenzung von relevanten Forschungssoftware-Projekten orientiert sich der Award an der etablierten Definition von Forschungssoftware durch #cite(<gruenpeter2021defining>, form: "prose"):  

#emph[Forschungssoftware umfasst Quellcode-Dateien, Algorithmen, Skripte, Rechenabläufe und ausführbare Dateien, die während des Forschungsprozesses oder zu Forschungszwecken entwickelt wurden. Softwarekomponenten (z.B. Betriebssysteme, Bibliotheken, Dependencies, Packages, Skripte etc.) werden als Software in der Forschung und nicht als Forschungssoftware betrachtet.]

Das Auswahlverfahren soll unterschiedliche Formen exzellenter Forschungssoftware berücksichtigen: etablierte Forschungssoftware mit hoher wissenschaftlicher Wirkung sowie innovative Projekte von Nachwuchskräften mit begrenzten Ressourcen. Der Award wird demnach in zwei Kategorien vergeben: 

1. *Scientific Excellence* in den Unterkategorien: 

- Geites- und Sozialwissenschaften
- Lebenswissenschaften
- Natur- und Ingenieurwissenschaften
- Informatik und Beiträge mit einem Software-Artefakte Badge einer wissenschaftlichen Konferenz
- Interdisziplinäre Forschungssoftware

2. *Newcomer*

Damit werden insgesamt *sechs Auszeichnungen* vergeben: fünf Awards für Scientific Excellence und einen Award in der Kategorie Newcomer.





#figure(
    table(
      columns: (1.5fr, 2fr, 0.9fr, 3.6fr),
      align: (left + horizon, left + horizon, left + horizon, left + horizon),
      inset: 7pt,
      stroke: 0.8pt + black,

      table.header[*Kategorie*][*Sub-Kategorie*][*Format*][*Teilnahmevoraussetzungen*],

      [*Scientific Excellence*],
      table.cell(inset: 0pt)[
        #grid(
          columns: 1fr,
          inset: (x: 7pt, y: 6pt),
          [1.1 Geistes- und Sozialwissenschaften],
          grid.hline(stroke: 0.8pt),
          [1.2 Lebenswissenschaften],
          grid.hline(stroke: 0.8pt),
          [1.3 Natur- und Ingenieurwissenschaften],
          grid.hline(stroke: 0.8pt),
          [1.4 Informatik und Beiträge mit Software-Artefakt Badge],
          grid.hline(stroke: 0.8pt),
          [1.5 Interdisziplinäre Forschungssoftware]
        )
      ],
      [Open Call],
      [
        1. Wissenschaftliche Publiktion der Forschungssoftware (z.B. Konferenzpaper, Journal Artikel, ArXiv preprint)
        #v(0.25em)
        2. Mindestens ein*e Forscher*in/Entwickler*in des Teams muss an einer Universität oder Forschungsinstitution im DACH-Raum angestellt sein
        #v(0.25em)
        3.  Nur bei 1.4: Die Forschungssoftware muss einen Software-Artefakt Badge einer wissenschaftlichen Konferenz haben
      ],

      [*Newcomer*],
      [],
      [Open Call],
      [
        1. PhD- und Masterstudierende einer DACH-Universität/Forschungsinstitution
        #v(0.25em)
        2. Einreichung eines Motivationsschreibens und Lebenslaufs
      ],
    ),
    caption: [RSE Award Kategorien, Format und Teilnahmevoraussetzungen],
  ) <rse-award-kategorien>


@rse-award-kategorien fasst die zwei Kategorien, die Sub-Kategorien, das Format und die Teilnahmevoraussetzungen pro Kategorie zusammen. Die Preisgelder des RSE-Awards pro (Sub-)Kategorie sind in @rse-award-preisgelder aufgelistet.


#figure(
  table(
    columns: (1.5fr, 3.6fr, 1.2fr),
    align: left + horizon,
    inset: 7pt,
    stroke: 0.8pt + black,

    table.header[*Kategorie*][*Sub-Kategorie*][*Preisgeld*],

    table.cell(rowspan: 5)[*Scientific \ Excellence*],
    [1.1 Geistes- und Sozialwissenschaften], [3.000 €],
    [1.2 Lebenswissenschaften], [3.000 €],
    [1.3 Natur- und Ingenieurwissenschaften], [3.000 €],
    [1.4 Informatik und Beiträge mit Software-Artefakt Badges einer wissenschaftlichen Konferenz], [3.000 €],
    [1.5 Interdisziplinäre Forschungssoftware/Software Paper], [3.000 €],

    [*Newcomer*], [], [5.000 €],
  ),
  caption: [Preisgelder pro (Sub-)Kategorie im RSE Award (1. Prototyp)],
) <rse-award-preisgelder>



// #figure(
//   table(
//     columns: (auto, auto, auto, auto),
//     rows: auto,
//     align: horizon,
//     fill: (x, y) => {
//       if y == 0 { none }
//       else if y == 1 { rgb("#90EE90") }
//       else { rgb("#FFB5E5") }
//     },
//     table.header[Category][Sub-Category][Format][Eligibility],

//     [(1) Scientific Excellence],
//     grid(
//       columns: 1,
//       row-gutter: 0pt,
//       inset: (x: 5pt, y: 8pt),
//       [(1.1) Humanities and Social Sciences],
//       grid.hline(),
//       [(1.2) Life Sciences],
//       grid.hline(),
//       [(1.3) Natural Sciences and Engineering],
//       grid.hline(),
//       [(1.4) Computer Science and Contributions with Artefacts],
//     ),
//     [Open call],
//     [
//       + RS must be clearly associated with scientific peer-reviewed journal publications (substantial part of research)

//       + Researchers must be affiliated with a German or DACH university/research institution

//       + Only for (1.4) sub-category: RS must have an artefact badge from a German or DACH conference
//     ],

//     [(2) Newcomer],
//     [-],
//     [Open call],
//     [+ PhD (and master) students from a German or DACH university/research institution

//     + Submission of motivation letter],
//   ),
//   caption: [Award categories, format and eligibility criteria. RS = Research software],
// )


= Ablauf des Auswahlverfahrens <kap-ablauf>

== Timeline <kap-timeline>

#v(2em)

#let accent = rgb("#862A70")                // same purple as the purply theme
#let text-color = rgb("#2b1a27")            // dark text with a slight purple tint

// Steps je Kategorie: (number, heading above, detail below)
#let steps-excellence = (
  ("1", "Open Call", ""),
  ("2", "Fachgesellschaften", "Evaluation: \n Wissenschaftliche Relevanz"),
  ("3", "Jury", "Finale Evaluation"),
  ("4", "Award Event", ""),
)

// Newcomer: ohne den Filtering-Schritt
#let steps-newcomer = (
  ("1", "Open Call", ""),
  ("2", "Jury", "Finale Evaluation"),
  ("3", "Award Event", ""),
)

// Zeichnet eine Timeline für eine beliebige Liste von Steps
#let process-timeline(
  steps,
  light: accent.lighten(88%),             // pale fill for all bubbles except the last
) = {
  let n = steps.len()
  diagram(
    spacing: (0.7em, 2.5em),              // narrower columns so 4 steps fit on A4
    node-inset: 0pt,
    // connecting line (drawn first, so bubbles sit on top)
    ..range(n - 1).map(i => edge((i, 0), (i + 1, 0), "-|>", stroke: 2pt + accent.lighten(35%), mark-scale: 80%)),
    // bubbles with step number
    ..steps.enumerate().map(((i, s)) => node(
      (i, 0), shape: circle, inset: 0pt, width: 3.2em, height: 3.2em,
      fill: if i == n - 1 { accent } else { light },
      stroke: 2pt + accent,
      text(fill: if i == n - 1 { white } else { accent }, weight: "bold", size: 1.3em, s.at(0)),
    )),
    // headings above
    ..steps.enumerate().map(((i, s)) => node(
      (i, -1), stroke: none,
      align(center, box(width: 9em, text(weight: "bold", fill: text-color, size: 0.95em, s.at(1)))),
    )),
    // details below
    ..steps.enumerate().filter(((i, s)) => s.at(2) != "").map(((i, s)) => node(
      (i, 1), stroke: none,
      align(center, box(width: 9em, text(style: "italic", fill: text-color.lighten(25%), size: 0.85em, s.at(2)))),
    )),
  )
}

// Kategoriename links, Timeline rechts, als referenzierbare Abbildung
#figure(
  {
    set text(size: 10pt)                  // scales all em-based sizes above
    set par(justify: false)

    grid(
      columns: (auto, auto),
      column-gutter: 1em,
      row-gutter: 1em,
      align: (left + horizon, left + horizon),

      text(weight: "bold", fill: accent, size: 1.1em)[Scientific \ Excellence],
      process-timeline(steps-excellence),

      grid.cell(colspan: 2, inset: (y: 0.8em), line(length: 100%, stroke: 1pt + accent.lighten(60%))),

      text(weight: "bold", fill: accent, size: 1.1em)[Newcomer],
      process-timeline(steps-newcomer),
    )
  },
  kind: image,                            // numbered as "Abbildung"
  gap: 2em,
  caption: [Ablauf des Auswahlverfahrens pro Kategorie],
) <auswahlverfahren-timeline>

#v(1em)

@auswahlverfahren-timeline zeigt den generellen Ablauf des Auswahlverfahrens für beide Kategorien. Sie starten jeweils mit einem Open Call. In der Kategorie *Scientific Excellence* bewerten die teilnehmenden wissenschaftlichen Fachgesellschaften die #emph[wissenschaftliche Relevanz (Scientific Impact)] der Einreichungen ihres jeweiligen Fachbereiches. #emph[Scientific Impact] ist eines unter mehreren Bewertungskriterien (siehe @kap-jury-bewertungskriterien-scientific-excellence) und wird in @kap-evaluation-fg-scientific-excellence definiert und genauer ausgeführt. Für beide Award-Kategorien wird die finale Evaluation der Einreichungen durch eine Jury vorgenommen. Für die Kategorie *Scientific Excellence* werden dabei die Evaluationsergebnisse der Fachgesellschaften berücksichtigt und die Bewertungskriterien und -indikatoren aus @kap-jury-bewertungskriterien-scientific-excellence zugrunde gelegt, während für die Kategorie *Newcomer* die Bewertungskriterien und -indikatoren aus @kap-jury-bewertungskriterien-newcomer benutzt werden. 

Der Zeitplan des 1. Prototypen des RSE Awards mit den konkreten Phasen und Daten ist in @zeitplan-gantt und @zeitplan-tabelle abgebildet.



// Zeitplan Prototype 1: Gantt-Abbildung und Terminübersicht
// Einbinden im Hauptdokument mit:  #include "zeitplan.typ"
// Abbildung und Tabelle werden beide aus der Liste `phases` erzeugt.

#import "@preview/timeliney:0.4.0"

// ---------- Farben ----------
#let logo-yellow = rgb("#FAB902")   // Gelb aus dem RSE-Award-Logo
#let logo-purple = rgb("#993270")   // Violett aus dem RSE-Award-Logo
#let milestone-color = rgb("#B23A48")

// (Schlüssel, Beschriftung, Farbe)
#let lanes = (
  ("proto",  [Award Prototype 1], logo-yellow),
  ("se14",   [Scientific Excellence \ (Kat. 1.4, Informatik)], rgb("#7a00ff")),
  ("serest", [Scientific Excellence \ (restliche Kategorien)], logo-purple),
  ("new",    [Newcomer Kategorie], rgb("#3A6DC0")),
)

// ---------- Daten (Enddaten inklusive) ----------
#let phases = (
  (lane: "proto", title: "Award Prototype 1", tab: "Alle Phasen", start: "2027-02-23", end: "2028-02-23", dauer: "12 Monate"),
  (lane: "proto", title: "Bewerbungsphase (6 Wochen)", tab: "Bewerbungsphase", start: "2027-02-23", end: "2027-04-04"),
  (lane: "se14", title: "Evaluation Fachgesellschaften", start: "2027-04-05", end: "2027-06-13"),
  (lane: "se14", title: "Konzept & Outreach Jury", start: "2027-02-23", end: "2027-06-13"),
  (lane: "se14", title: "Evaluation Jury", start: "2027-06-14", end: "2027-09-08"),
  (lane: "se14", title: "Feedback einholen", start: "2027-10-01", end: "2028-01-31"),
  (lane: "serest", title: "Evaluation Fachgesellschaften", start: "2027-04-05", end: "2027-09-19"),
  (lane: "serest", title: "Outreach Jury", start: "2027-04-05", end: "2027-09-19"),
  (lane: "serest", title: "Evaluation Jury", start: "2027-09-27", end: "2027-12-31"),
  (lane: "new", title: "Outreach Jury", start: "2027-04-05", end: "2027-09-19"),
  (lane: "new", title: "Evaluation Jury", start: "2027-09-27", end: "2027-12-31"),
)

#let events = (
  (date: "2027-02-23", title: "deRSE27", sub: [Start \ Bewerbung]),
  (date: "2027-09-21", title: "INFORMATIK 27", sub: [Vergabe \ Kat. 1.4]),
  (date: "2028-02-23", title: "deRSE28", sub: [Vergabe \ restl. Kat.], dx: -0.6cm),
)

// ---------- Zeitachse: Feb 2027 bis Feb 2028 ----------
#let axis-start = (year: 2027, month: 2)
#let n-months = 13
#let months = ("Jan", "Feb", "Mär", "Apr", "Mai", "Jun", "Jul", "Aug", "Sep", "Okt", "Nov", "Dez")

#let to-date(s) = {
  let (y, m, d) = s.split("-").map(int)
  datetime(year: y, month: m, day: d)
}

// Datum -> Position in Monaten ab axis-start (Tage anteilig)
#let pos(s, end: false) = {
  let date = to-date(s)
  let y = date.year()
  let m = date.month()
  let first = datetime(year: y, month: m, day: 1)
  let next = if m == 12 { datetime(year: y + 1, month: 1, day: 1) } else { datetime(year: y, month: m + 1, day: 1) }
  let day = if end { date.day() } else { date.day() - 1 }
  (y - axis-start.year) * 12 + (m - axis-start.month) + day / (next - first).days()
}

#let fmt(s) = to-date(s).display("[day].[month].[year]")

#let weeks(p) = {
  let days = (to-date(p.end) - to-date(p.start)).days() + 1
  str(int(calc.round(days / 7))) + " Wochen"
}

// ---------- Abbildung: Gantt-Diagramm ----------
#figure(
  {
    set text(size: 8pt)
    set par(justify: false, first-line-indent: 0pt, leading: 0.5em, spacing: 0.5em)
    set table(stroke: none)

    timeliney.timeline(
      show-grid: true,
      spacing: 3pt,
      grid-style: (stroke: (dash: "dotted", thickness: .4pt, paint: rgb("#c4c9d0"))),
      cell-line-style: (stroke: .6pt + rgb("#9aa3ad")),
      milestone-line-style: (stroke: (paint: milestone-color, thickness: 1pt, dash: "dashed")),
      {
        import timeliney: *

        headerline(
          group(([*2027*], 11)),
          group(([*2028*], 2)),
        )
        headerline(
          group(..range(n-months).map(i => text(7pt, months.at(calc.rem(axis-start.month - 1 + i, 12))))),
        )

        for (key, label, color) in lanes {
          taskgroup(
            title: text(color.darken(if key == "proto" { 40% } else { 15% }), weight: "bold", label),
            style: (stroke: 2.5pt + color.lighten(55%)),
            {
              for p in phases.filter(p => p.lane == key) {
                task(
                  p.title,
                  (from: pos(p.start), to: pos(p.end, end: true)),
                  style: (stroke: (paint: color, thickness: 7pt, cap: "butt")),
                )
              }
            },
          )
        }

        for e in events {
          milestone(
            at: pos(e.date),
            move(dx: e.at("dx", default: 0cm), box(fill: white, inset: 2pt, align(center)[
              #text(7.5pt, fill: milestone-color, weight: "bold")[#e.title] \
              #text(7pt, e.sub) \
              #text(6.5pt, fill: rgb("#6b7280"), fmt(e.date))
            ])),
          )
        }
      },
    )
  },
  kind: image,
  gap: 2em,
  caption: [Zeitplan des Prototype 1 von Februar 2027 bis Februar 2028],
) <zeitplan-gantt>

#v(2em)

// ---------- Tabelle: Termine und Dauer ----------
#figure(
  {
    set text(size: 9.5pt)
    set par(justify: false, first-line-indent: 0pt)

    table(
      columns: (1.5fr, 1.8fr, auto, auto, auto),
      align: left + horizon,
      inset: 5pt,
      stroke: 0.8pt + black,

      table.header[*Kategorie*][*Phase*][*Start*][*Ende*][*Dauer*],

      ..for (key, label, color) in lanes {
        let rows = phases.filter(p => p.lane == key)
        (table.cell(rowspan: rows.len(), strong(label)),)
        for p in rows {
          (
            p.at("tab", default: p.title),
            fmt(p.start),
            fmt(p.end),
            if "dauer" in p { p.dauer } else { weeks(p) },
          )
        }
      },
    )
  },
  caption: [Start- und Enddatum sowie Dauer der Phasen pro Award-(Sub-)Kategorie],
  gap: 2em,
) <zeitplan-tabelle>

== Bewerbungsprozess <kap-bewerbungsprozess>

Nach Veröffentlichung des Open Calls können sich Einzelpersonen und Teams mit einem Forschungssoftware-Projekt bewerben. @bewerbungsprozess-1 und @bewerbungsprozess-2 illustrieren den Bewerbungsprozess für die beiden Award-Kategorien.



// ============================================================
// AUSSCHREIBUNG UND BEWERBUNG
// Zwei separate Abbildungen mit funktionierenden Links
// ============================================================


// ---------- FARBEN ----------

#let award-purple = rgb("#B64B88")
#let award-purple-light = rgb("#F5EAF1")

#let award-blue = rgb("#4D83BD")
#let award-blue-light = rgb("#EAF1F8")

#let award-green = rgb("#27866F")
#let award-green-light = rgb("#E9F3EF")

#let award-yellow = rgb("#D99B16")
#let award-yellow-light = rgb("#FBF3DE")

#let neutral-dark = rgb("#46515A")
#let neutral-light = rgb("#F1F3F5")

#let arrow-color = rgb("#929DA8")


// ---------- HILFSFUNKTIONEN ----------

// Prozessbox

#let process-box(
  title,
  body,
  color: neutral-dark,
  background: neutral-light,
  width: 100%,
) = block(
  width: width,
  fill: background,
  stroke: 1pt + color.lighten(45%),
  radius: 7pt,
  inset: 7pt,
  above: 6pt, 
  below: 6pt,
)[
  #align(center)[
    #text(size: 10.5pt, weight: "bold", fill: color)[#title]
    #v(3pt)
    #set text(size: 9pt, fill: neutral-dark)
    #set par(
      justify: false,
      leading: 0.5em,
      spacing: 3pt,
      first-line-indent: 0pt,
    )
    #body
  ]
]

// Funktionierende Hyperlinks

#let process-link(url, label) = link(url)[
  #text(fill: blue, weight: "medium")[#label]
]

// Sichtbare Prozesspfeile

#let process-arrow() = align(center)[
  #text(
    size: 22pt,
    weight: "bold",
    fill: arrow-color,
  )[↓]
]



// ============================================================
// ABBILDUNG 1
// AUSSCHREIBUNG UND EINREICHUNG
// ============================================================

#figure(
  {
    set text(size: 9pt)
    set par(
      justify: false,
      first-line-indent: 0pt,
      leading: 0.5em,
    )

    // 1. OPEN CALL

    process-box(
      [1) Veröffentlichung des Open Calls],
      [
        Veröffentlichung der Ausschreibung auf der deutsch- und englischsprachigen RSE-Award-Website.

        Informationen zu Kategorien, Teilnahmebedingungen, Bewertungskriterien und Bewerbungsfristen.

        #process-link("https://rse.gi.de/rse-award", [RSE Award – Deutsch]) \
        #process-link("https://rse.gi.de/en/rse-award", [RSE Award – English])

        Bewerbung über den dort verlinkten Einreichungsdienst.
      ],
      color: award-purple,
      background: award-purple-light,
    )

    process-arrow()

    // 2. FORSCHUNGSSOFTWARE BEREITSTELLEN

    process-box(
      [2) Forschungssoftware bereitstellen und referenzieren],
      [
        Die Bewerber*innen stellen sicher, dass ihre Forschungssoftware dauerhaft referenzierbar und der Quellcode zugänglich gemacht wird.

        #v(1em)

        *Beispielhafte Angaben:* Software-DOI, URL zum Quellcode-Repository (z. B. GitHub, GitLab), Softwareversion (nach Möglichkeit)
      ],
      color: neutral-dark,
      background: neutral-light,
    )

    v(5pt)

    // DREI MÖGLICHKEITEN ZUR BEREITSTELLUNG

    grid(
      columns: (1fr, 1fr, 1fr),
      column-gutter: 7pt,
      align: top,

      process-box(
        [Option A: eScience #process-link("https://research-software-directory.org", [RSD])],
        [
          Eintrag im Research Software Directory mit Softwarebeschreibung, DOI und Repository-Link.
        ],
        color: award-green,
        background: award-green-light,
      ),

      process-box(
        [Option B: #process-link("https://zenodo.org", [Zenodo])],
        [
          Archivierung einer Softwareversion mit DOI und Verknüpfung zum Quellcode-Repository.

          
        ],
        color: award-blue,
        background: award-blue-light,
      ),

      process-box(
        [Option C: #process-link("https://www.softwareheritage.org", [Software Heritage])],
        [
          Archivierung des Quellcodes mit persistentem SWHID.

          Zusätzlich ist ein DOI erforderlich, beispielsweise über Zenodo.

          
        ],
        color: award-yellow,
        background: award-yellow-light,
      ),
    )

    v(7pt)

    // RSD ZUGANG

    process-box(
      [Hinweis zum Zugang zum eScience RSD (Option A)],
      [
        Für die Nutzung des RSD ist eine vorherige Freischaltung des persönlichen Zugangs erforderlich. Dies kann z.B. über #process-link("https://orcid.org/", [ORCID]) erfolgen. Weitere Informationen sind hierzu verfügbar auf der Dokumentationsseite des eScience RSDs:

        #process-link("https://research-software-directory.org/documentation/users/getting-access/", [Zugang beantragen]) \
        #process-link("https://research-software-directory.org/documentation/users/adding-software/", [Softwareeintrag anlegen])
      ],
      color: award-green,
      background: award-green-light,
    )

    process-arrow()

    // 3. EINREICHUNGSTOOL

    process-box(
      [3) Bewerbung über das digitale Einreichungstool],
      [
        Die Bewerber*innen wählen die entsprechende Award-Kategorie und übermitteln ihre Angaben über ein Online-Formular.

        *Technische Umsetzung noch offen:*
      ],
      color: award-purple,
      background: award-purple-light,
    )

    v(5pt)

    // CONDTOOL ODER LIMESURVEY

    grid(
      columns: (1fr, 1fr),
      column-gutter: 9pt,

      process-box(
        [Option A: ConfTool],
        [
        ],
        color: award-blue,
        background: award-blue-light,
      ),

      process-box(
        [Option B: LimeSurvey],
        [
        ],
        color: award-blue,
        background: award-blue-light,
      ),
    )

    v(7pt)

    // GEMEINSAME PFLICHTANGABEN

    process-box(
      [Verpflichtende Projektangaben für beide Kategorien],
      [
        Soweit Informationen nicht bereits über einen RSD-Eintrag oder die Metadaten des Software-DOIs verfügbar sind, werden folgende Angaben erhoben:

        #v(1em)

        - Name der Forschungssoftware und Kontaktdaten der Hauptkontaktperson
        - Nennung aller Autor*innen und beteiligten Forschungsinstitutionen
        - Bestätigung der DACH-Affiliation mindestens eines Entwicklers
        - Registrierung in einem RSD, Zenodo oder Software Heritage
        - Beschreibung der Forschungssoftware
        - Software-DOI und URL zum Quellcode-Repository
        - Erklärung zum Forschungsbezug der Software und Erfüllung der FAIR-Kriterien
             ],
      color: neutral-dark,
      background: neutral-light,
    )

    //process-arrow()


  },
  kind: image,
  gap: 1em,
  caption: [
    Bewerbungsprozess Teil 1: Ausschreibung, Bereitstellung und Einreichung der Forschungssoftware
  ],
) <bewerbungsprozess-1>


// ============================================================
// SEITENUMBRUCH
// ============================================================

#pagebreak()


// ============================================================
// ABBILDUNG 2
// FORMALE PRÜFUNG, EVALUATION UND AWARDVERGABE
// ============================================================

#figure({

    //process-arrow()

    // 4A UND 4B: KATEGORIEN

    grid(
      columns: (1fr, 1fr),
      column-gutter: 9pt,
      align: top,

      process-box(
        [3a) Scientific Excellence],
        [
          *Zusätzliche Projektangaben:*
          #v(1em)
          - Nachweis einer wissenschaftlichen Publikation zur Forschungssoftware (z. B. Journal- oder Konferenzbeitrag bzw. Preprint).
          #v(1em)
          - Auswahl der passenden wissenschaftlichen Subkategorie.
          #v(1em)
          - Nachweis eines Software-Artefakt Badges einer wissenschaftlichen Konferenz (Kategorie 1.4)
        ],
        color: award-purple,
        background: award-purple-light,
      ),

      process-box(
        [3b) Newcomer],
        [
          *Zusätzliche Projektangaben:*
          #v(1em)
          - Upload eines Motivationsschreibens.
          #v(1em)
          - Upload eines aktuellen Lebenslaufs.
          #v(1em)
          Die Dokumente werden vertraulich über das zugangsbeschränkte Einreichungstool übermittelt und nicht im öffentlichen Forschungssoftware-Verzeichnis hinterlegt.
        ],
        color: award-blue,
        background: award-blue-light,
      ),  
    )

    
   process-arrow()


  {
    set text(size: 9pt)
    set par(
      justify: false,
      first-line-indent: 0pt,
      leading: 0.5em,
    )


    // 5. FORMALE PRÜFUNG

    process-box(
      [4) Formale Prüfung der Bewerbungen],
      [
        Prüfung durch das Award-Organisationsteam nach Ablauf der Bewerbungsfrist.
        #v(1em)
        *Beispielhafte Prüfungspunkte:*

        - Vollständigkeit der Bewerbungsunterlagen
        - Einhaltung der Teilnahmebedingungen
        - Forschugnsbezug der Software
        - Nachweis der DACH-Affiliation
        - Vorhandensein eines Software-DOIs und eines zugänglichen Quellcode-Repositories
        - Erfüllung der kategoriespezifischen Voraussetzungen
        #v(1em)
        Bei fehlenden oder unklaren Angaben kann gegebenenfalls eine Rückfrage an die Bewerber*innen erfolgen.
      ],
      color: neutral-dark,
      background: neutral-light,
    )

    // ABSCHLIESSENDER HINWEIS

    // block(
    //   width: 100%,
    //   fill: neutral-light,
    //   radius: 5pt,
    //   inset: 8pt,
    // )[
    //   #align(center)[
    //     #text(size: 8.5pt, fill: neutral-dark)[
    //       *Hinweis:* Die konkrete technische Ausgestaltung des Einreichungsprozesses (ConfTool oder LimeSurvey) muss noch abschließend festgelegt werden.
    //     ]
    //   ]
    // ]
  }},
  kind: image,
  gap: 1em,
  caption: [
    Bewerbungsprozess Teil 2: Kategoriespezifische Projektangaben und Formale Prüfung der Bewerbungen
  ],
) <bewerbungsprozess-2>


// ============================================================
// ERLÄUTERNDER TEXT
// ============================================================

Die Ausschreibung wird über die #link("https://rse.gi.de/rse-award")[deutsch]- und #link("https://rse.gi.de/en/rse-award")[englischsprachige] RSE-Award-Website veröffentlicht. Von dort gelangen Interessierte zum digitalen Einreichungstool. 
Voraussetzung für eine Bewerbung ist, dass die Teilnahmevoraussetzungen der jeweiligen Award-Kategorien aus @rse-award-kategorien erfüllt werden. Zudem müssen die Bewerber*innen sicherstellen, dass ihre Forschungssoftware dauerhaft referenzierbar gemacht und der Quellcode zugänglich gemacht wird. Hierfür können die Bewerber*innen entweder einen Eintrag im #link("https://research-software-directory.org/")[Research Software Directory] (RSD) des Netherlands eScience Center anlegen oder ihre Software über #link("https://zenodo.org/")[Zenodo] bzw. #link("https://www.softwareheritage.org/")[Software Heritage] archivieren. Für die Nutzung des eScience RSD ist eine vorherige Freischaltung des Zugangs erforderlich. Forschende können hierfür einen Zugang über ihre #link("https://orcid.org/")[ORCID] beantragen. Weitere Informationen dazu finden sich auf der #link("https://research-software-directory.org/documentation/users/getting-access/")[Dokumentationsseite] des RSD.

Im Einreichungstool werden die für die Teilnahme und spätere Evaluation erforderlichen Informationen erhoben. Bereits im RSD oder in den Software-Metadaten vorhandene Angaben sollen vom Einreichungstool automatisch übernommen werden. Die Bewerber*innen bestätigen insbesondere die Erfüllung der Mindestteilnahmebedingungen und machen Angaben zur institutionellen Affiliationen, zur Forschungssoftware und zum wissenschaftlichen Anwendungsbereich.

Für die Kategorie *Scientific Excellence* sind zusätzlich der Nachweis einer wissenschaftlichen Publikation der Forschungssoftware einzureichen und die passende wissenschaftliche Subkategorie auszuwählen. Für die Kategorie 1.4 ist zudem ein Nachweis für ein Software-Artefakte Badge einer wissenschaftlichen Konferenz hochzuladen.

Für die Kategorie *Newcomer* sind zusätzlich ein Motivationsschreiben und ein Lebenslauf einzureichen. Diese personenbezogenen Unterlagen werden ausschließlich über das zugangsbeschränkte Einreichungstool übermittelt und sollen nicht im einem öffentlichen RSD hinterlegt sein.

Nach Ablauf der Bewerbungsfrist erfolgt zunächst eine formale Prüfung der Teilnahmebedingungen und der Vollständigkeit der Einreichungen. Anschließend werden die Bewerbungen entsprechend der jeweiligen Kategorie durch die Fachgesellschaften und/oder die zuständige Jury evaluiert.

== Juryzusammensetzung <kap-jury>

Die Juryzusammensetzung steht zum jetzigen Zeitpunkt noch nicht fest. Für die Kategorie *Scientific Excellence* ist es sowohl möglich jeweils eine Jury pro Sub-Kategorie als auch eine Jury für alle Sub-Kategorien zu besetzen. Für die Kategorie *Newcomer* kann die Jury sich entweder aus bereits bestehenden Jurymitgliedern der *Scientific Excellence* Jury(ies) zusammensetzen, oder auch eine separate Jury genutzt werden. In jeden Fall müssen die Jurymitglieder unabhängig sein und dürfen in keinem Conflict of Interest mit den eingereichten Forschungssoftwareprojekten und Bewerber*Innen stehen (siehe hierzu @kap-governance).

Idealerweise besitzen die Jurymitglieder*innen sowohl relevantes Domain-Knowledge für die jeweiligen Wissenschaftsbereiche als auch technische Software-Engineering Expertise und Erfahrung in der Entwicklung von Forschungssoftware. Hierzu werden sowohl die teilnehmenden Fachgesellschaften nach interessierten Mitgliedern befragt, als auch in der deutschsprachigen RSE-Community nach Interessierten gesucht, wie zum Beispiel in den Matrix-Gruppen, den Organisationsteams vergangener und zukünftiger deRSE Konferenzen oder der GI RSE-Fachgruppe. Wie in @zeitplan-gantt dargestellt, erstreckt sich diese Phase auf die Quartale 1 und 2 im Jahr 2027. Zudem können auch Kontakte aus der internationalen Community genutzt werden, zum Beispiel das #link("https://www.esciencecenter.nl/")[eScience Center] in den Niederlanden oder das #link("https://www.software.ac.uk/")[Institute for Research Software] und unsere #link("https://personalhel.github.io/RSE-hackathon/")[RSE Hackathon] Kontakte aus der UK. 

#pagebreak()


= Award-Kategorie: Scientific Excellence <kap-scientific-excellence>

Die Award-Kategorie *Scientific Excellence* richtet sich an etablierte Forschungssoftware mit hoher wissenschaftlicher Wirkung.  

== Evaluation durch die finale(n) Jury(ies): Bewertungskriterien und -indikatoren <kap-jury-bewertungskriterien-scientific-excellence>


#figure(
  {
    set text(size: 10pt)
    set par(justify: false, first-line-indent: 0pt, leading: 0.55em)

    table(
      columns: (1.4fr, 1.7fr, 2.4fr),
      align: left + horizon,
      inset: 7pt,
      stroke: 0.8pt + black,

      table.header([*Kriterium*], [*Definition*], [*Indikatoren*]),

      [*Software\ Engineering Level*],
      [Dieses Kriterium bewertet die Einhaltung der Best Practices im Bereich des Software Engineerings],
      [Bewährte SE-Verfahren (z. B. Modularität, Lesbarkeit); Software verfügt über Tests (Unit-, Integrations-, Systemtests); Software-Testabdeckung (Code, Branch, Schwellenwert, Vollständigkeit); Anforderungen an die manuelle Codeüberprüfung (Pull-Requests)],

      [*Research\ Impact*],
      [Dieses Kriterium bewertet die wissenschaftliche Relevanz],
      [Bewertung durch die wissenschaftlichen Fachgesellschaften],

      [*Community\ Engagement*],
      [Dieses Kriterium bewertet den Grad der Community-Einbindung in der Entwicklung der Forschungssoftware],
      [Statistiken zu Repo-Beiträgen (Richtlinien, Mitwirkende, Pull-Anfragen, Commit-Häufigkeit, Issues); Statistiken zur Repo-Beliebtheit (Stars, Forks, Downloads); Aktive Kommunikationskanäle und Dokumentationsseiten],

      [*FAIRness*],
      [Dieses Kriterium bewertet die Einhaltung der FAIR4RS-Prinzipien],
      [CodeMeta- oder CFF Vollständigkeit; beschreibende Metadaten; Lizenz; permanenter Identifikator; archiviert in Software Heritage bzw. RSD; verwendet Zitierangaben; Versionsverwaltungsstandards; containerisiert],

      [*Maintainability\ & Sustainability*],
      [Dieses Kriterium bewertet die langfristige Stabilität und Wartbarkeit der Forschungssoftware],
      [Repo ist aktiv; verfügt über Veröffentlichungen; aktuelle Metadaten; verfügt über eine Lösung zur Abhängigkeitsverwaltung; nutzt ein Issue-Tracking-System; aktuelle Phase im Software Development Life Cycle],

      [*Quellen*],
      table.cell(colspan: 2)[
        RSE Award Projektantrag;
        #cite(<everse_indicators>, form: "prose");;
        #cite(<helmholtz_award_criteria>, form: "prose");;
        #cite(<barker2022fair4rs>, form: "prose")
      ],
    )
  },
  kind: table,
  gap: 1em,
  caption: [
    Bewertungskriterien und -indikatoren für die Kategorie *Scientific Excellence*.
  ],
) <tabelle-bewertungskriterien-scientific-excellence>


@tabelle-bewertungskriterien-scientific-excellence gibt einen Überblick über die Bewertungskriterien und -indikatoren für die Kategorie *Scientific Excellence*. Diese Kriterien werden von der Jury zur finalen Evaluation der Einreichungen zugrunde gelegt. Das Kriterium #emph[Research Impact] wird von den teilnehmenden wissenschaftlichen Fachgesellschaften bewertet. Die Jury bewertet jedes Kriterium auf einer Odrinalskala von 1 (minimal) bis 5 (hervorragend). In jeder der fünf Sub-Kategorien der *Scientific Excellence* erhält das Projekt mit der höchsten Gesamtpunktzahl den *Scientific Excellence Award*. 

== Evaluation durch die Fachgesellschaften: wissenschaftliche Relevanz <kap-evaluation-fg-scientific-excellence>

Der Grundgedanke hinter der Einbindung wissenschaftlicher Fachgesellschaften besteht darin, eine qualitativ hochwertige Evaluation der #emph[wissenschaftlichen Relevanz] eingereichter Forschungssoftware durch Fachexpert*innen zu erhalten. Damit wird qualitativer Evaluation gegenüber quantitativen Indikatoren der Vorzug gegeben. 

Ein Überblick über alle 25 wissenschaftlichen Fachgesellschaften und Dachverbände, die wir im Rahmen des RSE-Awards kontaktiert haben, findet sich in unserem #link("https://github.com/FabiLochner/rse-award-research/blob/main/scientific-societies/results/scientific_societies_dachverb%C3%A4nde_fachgesellschaften_outreach.md")[Github Repository]. Für die Recherche und Einteilung der Fachgesellschaften und Dachverbände haben wir uns an der #link("https://www.dfg.de/de/foerderung/antrag-foerderprozess/interdisziplinaritaet/faecherstruktur")[Fächerstruktur] der Deutschen Forschungsgemeinschaft (DFG) orientiert. 

Für die Definition und Messung von #emph[wissenschaftlicher Relevanz] haben wir uns an der Definition des 
Helmholtz Software Awards orientiert: 

#emph["Dieses Kriterium bewertet die wissenschaftliche Wirkung der Software. Forschungssoftware gilt als wirkungsvoll, wenn sie nachweislich einen wesentlichen Mehrwert für die wissenschaftliche Forschung liefert. Eine Software hat wissenschaftliche Wirkung, wenn sie z. B. die analytischen Fähigkeiten der Forschung verbessert, Effizienzsteigerungen bei Forschungsprojekten erreicht oder
die Bearbeitung neuer Forschungsfragen ermöglicht. Dies zeigt sich durch Zitate
in hochrangigen Publikationen oder durch Auszeichnungen."] #cite(<helmholtz_award_criteria>, supplement: [S. 2]) (eigene Übersetzung)

Dabei werden von Helmholtz die folgenden Indikatoren zur Messung genutzt: #emph[Beschreibungen zur Erklärung der wissenschaftlichen Relevanz], #emph[Anzahl und Qualität der Zitationen], #emph[Awards]. (eigene Übersetzung)

Für die qualitative Beurteilung der #emph[wissenschaftlichen Relevanz] einer Forschungssoftware stellen wir den Fachgesellschaften und Dachverbände die folgenden Fragen zur Verfügung: 

1. *Löst die Forschungssoftware ein wichtiges wissenschaftliches Problem des Fachgebiets, das bisher noch nicht gelöst wurde, oder löst sie das Problem auf eine neue, innovative Weise?* 

2. *Hilft die Forschungssoftware den bestehenden Wissensstand innerhalb eines Forschungs-/Fachgebiets zu erweitern?*

3. *Ermöglicht die Forschungssoftware die Auseinandersetzung und das Erforschen neuer Forschungsfragen?*

4. *Wie hoch ist das Wiederverwendungs-Potenzial und die Interoperabilität der Forschungssoftware für andere Forscher, um in Zukunft wertvolle Beiträge zum Forschungs-/Fachgebiet zu leisten?*

Jede Frage wird auf einer Ordinalskala von 1 (minimal) bis 5 (hervorragend) bewertet. Die wissenschaftliche Fachgesellschaft liefert eine kurz Begründung für die Bewertung jeder Frage und eine Gesamtbwertung für jede bewertete Forschungssoftware in Form eines Freitextes. 

In Ergänzung zur qualitativ-geprägten Einschätzung der Fachgesellschaften werden durch das Award-Organisationsteam die folgenden quantitativen Indikatoren erhoben:

- Anzahl der Zitierungen der wissenschaftlichen Publikation der Software (z.B. im peer-reviewed Journal, Conference Proceedings)

- Anzahl der Zitierungen der Software selbst 

- Anzahl der Downloads der Software bei Zenodo oder einem anderen Repository mit Vergabe von Persistent Identifier (PID)

In jedem Fall muss das Datum der erfassten Indikatoren für jede eingereichte Forschungssoftware identisch sein, z.B. der Beginn oder Abschluss des Bewerbungszeitraums für den 1. Prototypen des RSE Awards. So werden zu einem Stichtag die erforderlichen Statistiken erfasst.

Diese Indikatoren sollten als allgemeine Hinweise verstanden werden, um das Gesamtbild der Fachgesellschaften für die finale Juryevaluation zu ergänzen. Die qualitativen wie quantitativen Indikatoren werden offen publiziert. 



// #let science-stages = (
//   (label: "Conference/Public Call", dates: ([deRSE27 Poster\(2027-03)], [])),
//   (label: "Filtering", dates: ([Scientific societies \ (Research impact)],)),
//   (label: "Short-list", dates: ([],)),
//   (label: "Jury", dates: ([],)),
//   (label: "Award Event", dates: ([INFORMATIK 27 (2027-09)],)),
// )

// #figure(
//   timeline-diagram(science-stages, fill-color: rgb("#90EE90")),
//   caption: [Process timeline for the Scientific Excellence category],
// )

// #v(1cm)

#pagebreak()

= Award-Kategorie: Newcomer <kap-newcomer>

Die Award-Kategorie *Newcomer* richtet sich an PhD- und Masterstudierende an einer DACH-Universität bzw. Forschungseinrichtung. Sie soll junge Forschende ermutigen, Softwarekompetenz als eine zentrale wissenschaftliche Kompetenz zu verstehen. 



== Evaluation durch die finale Jury: Bewertungskriterien und -indikatoren <kap-jury-bewertungskriterien-newcomer>

#figure(
  {
    set text(size: 10pt)
    set par(justify: false, first-line-indent: 0pt, leading: 0.55em)

    table(
      columns: (1.4fr, 1.7fr, 2.4fr),
      align: left + horizon,
      inset: 7pt,
      stroke: 0.8pt + black,

      table.header([*Kriterium*], [*Definition*], [*Indikatoren*]),

      [*Software\ Engineering Level*],
      [Dieses Kriterium bewertet die Einhaltung der Best Practices im Bereich des Software Engineerings],
      [Bewährte SE-Verfahren (z. B. Modularität, Lesbarkeit); Software verfügt über Tests (Unit-, Integrations-, Systemtests); Software-Testabdeckung (Code, Branch, Schwellenwert, Vollständigkeit); Anforderungen an die manuelle Codeüberprüfung (Pull-Requests)],


      [*Community\ Engagement*],
      [Dieses Kriterium bewertet den Grad der Community-Einbindung in der Entwicklung der Forschungssoftware],
      [Statistiken zu Repo-Beiträgen (Richtlinien, Mitwirkende, Pull-Anfragen, Commit-Häufigkeit, Issues); Statistiken zur Repo-Beliebtheit (Stars, Forks, Downloads); Aktive Kommunikationskanäle und Dokumentationsseiten],

      [*FAIRness*],
      [Dieses Kriterium bewertet die Einhaltung der FAIR4RS-Prinzipien],
      [CodeMeta- oder CFF Vollständigkeit; beschreibende Metadaten; Lizenz; permanenter Identifikator; archiviert in Software Heritage bzw. RSD; verwendet Zitierangaben; Versionsverwaltungsstandards; containerisiert],


      [*Quellen*],
      table.cell(colspan: 2)[
        RSE Award Projektantrag;
        #cite(<everse_indicators>, form: "prose");;
        #cite(<helmholtz_award_criteria>, form: "prose");;
        #cite(<barker2022fair4rs>, form: "prose")
      ],
    )
  },
  kind: table,
  gap: 1em,
  caption: [
    Bewertungskriterien und -indikatoren für die Kategorie *Newcomer*.
  ],
) <tabelle-bewertungskriterien-newcomer>


@tabelle-bewertungskriterien-newcomer gibt einen Überblick über die Bewertungskriterien und -indikatoren für die Kategorie *Newcomer*. Diese Kriterien werden von der Jury zur finalen Evaluation der Einreichungen zugrunde gelegt. Wie in der Kategorie *Scientific Excellence* auch, bewertet die Jury jedes Kriterium auf einer Ordinalskala von 1 (minimal) bis 5 (hervorragend). Das Projekt mit der höchsten Gesamtpunktzahl erhält den *Newcomer Award*. 


// #let newcomer-stages = (
//   (label: "Conference/Public Call", dates: ([deRSE27 Poster\(2027-03)], [])),
//   (label: "Filtering", dates: ([Motivation letter \ CV \ Repo statistics],)),
//   (label: "Short-list", dates: ([],)),
//   (label: "Jury", dates: ([],)),
//   (label: "Award Event", dates: ([INFORMATIK 27 (2027-09)],)),
// )

// #figure(
//   timeline-diagram(newcomer-stages, fill-color: rgb("#FFB5E5")),
//   caption: [Process timeline for the Newcomer category],
// )
// 

#pagebreak()

= Governance und Qualitätssicherung <kap-governance>

Für die Glaubwürdigkeit und Akzeptanz des Awards ist ein transparentes und nachvollziehbares Auswahlverfahren entscheidend. Für alle Jurymitglieder gelten klare *Conflict of Interest (COI) Regeln*. COI treten auf, wenn sekundäre Interessen (persönlich, beruflich, finanziell etc.) die unvoreingenommene Bewertung einer Einreichung beeinträchtigen können. 

Für unsere COI Methodik und Regeln orientieren wir uns an den Leitlinien der DFG und All European Academies (ALLEA) zur Sicherstellung guter wissenschaftlicher Praxis @dfg2025 @dfg-befangenheit @allea2023. 

#figure(
  {
    set text(size: 10pt)
    set par(justify: false, first-line-indent: 0pt, leading: 0.55em)

    table(
      columns: (2fr, 3fr),
      align: left + horizon,
      inset: 7pt,
      stroke: 0.8pt + black,

      table.header([*Kategorie*], [*Beispiele*]),

      [*Persönliche Beziehung*],
      [Verwandtschaft ersten Grades, Ehe, Lebenspartnerschaft, eheähnliche Gemeinschaft],


      [*Betreuungsverhältnis*],
      [(Ehemalige) Betreuung: Doktorvater/-mutter, Postdoc-Betreuung, Habilitationsbetreuung],

      [*Wissenschaftliche Beziehung*],
      [Ko-Autorenschaft (Paper, Software-Paper, Preprints), gemeinsame Forschungsprojekte/Anträge,
      gemeinsame (Forschungs)Software-Entwicklung, gemeinsame Software-Artefakt-Evaluation],

      [*Institutionelle Beziehung*],
      [Aktuelle oder bevorstehende gemeinsame Einrichtung (z.B. innerhalb derselben Fakultät einer Universität oder zum selben außeruniversitären Forschungsinstitut)],

      [*Konkurrenzbeziehung*],
      [Eigene Einreichung in derselben Award-(Sub)Kategorie]
    )
  },
  kind: table,
  gap: 1em,
  caption: [
    COI Kategorien und Beispiele.
  ],
) <tabelle-coi-kategorien>


@tabelle-coi-kategorien gibt einen Überblick über die relevanten COI Kategorien, die wir für unseren Award zugrunde legen, sowie einige illustrative Beispiele pro Kategorie. 

Ein *automatischer COI* liegt vor, wenn ein Jurymitglied in Bezug auf eine eingereichte Forschungssoftware bzw. deren Team oder Person:

1. *Autor*in, Entwickler*in oder anderweitig direkt beteiligt* an der Software ist (inkl. Artifact-Evaluator*in bei Kategorie 1.4)

2. in den *letzten 5 Jahren* mit einer Person des Bewerberteams *ko-publiziert* hat (z.B. Paper, Software-Paper, Preprint, Buchkapitel)

3. in den *letzten 5 Jahren gemeinsam Code entwickelt* hat (z.B. gemeinsames Repository, Co-Commits, PR-Reviews/Merges, gemeinsame Organisation) – unabhängig davon, ob publiziert wurde

4.  *Betreuer*in* (Doktorvater/-mutter, Postdoc-Betreuung, Habilitation) einer Person des Teams war oder ist – oder umgekehrt – *lebenslang*

5. *aktuell oder bevorstehend derselben Fakultät* einer Universität oder *außeruniversitären Forschungseinrichtung* angehört

6. *in enger persönlicher Beziehung* steht (Verwandtschaft ersten Grades, Ehe, Lebenspartnerschaft, eheähnliche Gemeinschaft)

7. in *direkter Konkurrenz* steht: eigene Einreichung in derselben Award-(Sub)-Kategorie


Für die Umsetzung der COI-Regeln wird ein mehrstufiges COI-Verfahren umgesetzt:

1. COI-Selbstdeklaration bei der Jury-Rekrutierung: Jedes potenzielle Jurymitglied füllt vor der Berufung ein Formular aus mit Informationen zu: ORCID, aktuelle und frühere Institutionen, betreute und betreunde Personen (PhD, Postdoc, Habil), GitHub Handle. 

2. Automatisierte COI-Vorerkennung pro Einreichung: Das Award-Organisationsteam erstellt eine COI-Matrix: Bewerber*innen geben im Einreichungstool die ORCIDs und Github/Gitlab/Codeberg-Handles aller Teammitglieder an. Ein Tool macht automatisiert gegen ORCID/OpenAlex/Google Scholar (Ko-Autorenschaft), Institutionszugehörigkeit und Code-Kollaborationen der Jurymitglieder und erzeugt Flags.

3. Individuelle Deklaration vor Zuweisung: Jedes Jurymitglied erhält die Liste der Einreichungen ihrer Kategorie (Titel, Team, Institutionen – ohne Bewertungsunterlagen) und deklariert pro Einreichung: „COI" / „Graue Zone (bitte prüfen)" / „kein COI".

4. COI-sichere Zuweisung: Das Organisationsteam weist Einreichungen nur solchen Jurymitgliedern zu, die keinen COI deklariert haben und bei denen die Automatik keinen COI flaggt

5. Meldepflicht Dritter: Jede Person (andere Jurymitglieder, Fachgesellschaften, Organisationsteam, Bewerber*innen) kann einen vermuteten COI vertraulich an den Juryvorsitz oder das Award-Organisationsteam melden. 

Die Templates für die Deklarationen werden vom Organisationsteam entwickelt. 


#pagebreak()
// Bibliography with Chicago Author-Date style
#bibliography("references.bib", title: "6. Literaturverzeichnis", style: "chicago-author-date")


// #figure(
//   table(
//     columns: (auto, auto, auto),
//     rows: auto,
//     align: horizon,
//     fill: (x, y) => {
//       if y == 0 { none }
//       else if y >= 1 and y <= 2 { rgb("#90EE90") }
//       else { rgb("#FFB5E5") }
//     },
//     table.header[Category][Filter Criteria][Filter Indicators],

//     table.cell(rowspan: 2)[Scientific Excellence],
//     [Scientific societies assessment],
//     [Score (1-5) for each of the 5 example questions (see 3.1) + free-text justification and overall assessment per RS],
//     [Quantitative research impact indicators],
//     [Number of citations, ranking of the journal, number of paper downloads],

//     table.cell(rowspan: 5)[Newcomer],
//     table.cell(rowspan: 2)[Motivation letter],
//     [Relevance of RS for community],
//     [CV],
//     table.cell(rowspan: 3)[Community Engagement,\ Repo statistics],
//     [Stars, Forks, Watch], [Contributor growth, Pull requests], [ Issues, Commit frequency],
//     ),
//   caption: [Filter system],
// )

// *Open question*: For the "Scientific Excellence" category, it is currently unclear whether the quantitative research impact indicators would be provided to the scientific societies upfront (alongside qualitative assessment), and how these indicators would be weighted against the scientific societies' assessment.

// == Scientific societies 


// The general idea for involving scientific societies is to get a high quality evaluation of the _research impact_ criterion by domain experts and to filter down the RS submissions. 

// The #link("https://os.helmholtz.de/assets/open_science/user_upload/Software-Award-Criteria-2026.pdf")[Helmholtz Software Award (p. 2)] defines _scientific impact_ as: 

// #quote[
//   This criterion evaluates the scientific impact of the software. Research software is regarded
// as high-impact if it demonstrably contributes substantial value to scientific research. A
// software has scientific impact if it e. g. enhances the analytic capabilities of research, or
// makes possible efficiency gains of research projects, or makes possible tackling new research
// questions. This is demonstrated by citations in in high quality publications or awards.
// ]

// And it uses the following indicators: _Narratives explaining impact, quality and number of citations demonstrating impact, awards._

// #pagebreak()

// #underline[Example questions we could address to the scientific societies to measure the _research impact_ of a RS:]

// - *Does the RS solve an important problem that has not been solved before or it solves the problem in a new, innovative way?* 

// - *Does the RS increase the existing knowledge within the research field?*

// - *Does the RS make it possible to tackle new research questions?*

// - *How high is the re-use potential of the RS for other researchers to make valuable contributions to the research field in the future?*

// - *Does the RS make efficiency gains of research projects possible?*

// Each question would be answered on an ordinal scale, eg from 1 (minimum) to 5 (outstanding). 

// The scientific society gives a brief justification for each questions' score and an overall assessment for each evaluated RS in the form of a free text.

// On top, the following quantitative indicators are also collected to measure the _research impact_:

// -  _number of citations_
// - _ranking of the journal_ 
// - _number of paper downloads_

// For each submitted RS the date of the collected indicators must be the same, eg the start of the awards' application period. These indicators could be provided (or not) to the scientific societies for the evaluation. 


// #pagebreak()

// = Jury composition & award ceremony

// == Jury composition

// - "Scientific Excellence" category: Probably 1 jury for each sub-category (4 in total) -> domain knowledge important 

// - "Newcomer" category: a sample of the jury people from "Scientific Excellence" category

// - How many people? Decision rules?

// - Using evaluation system provided by us (see below)

// #v(1cm)

// #underline[List of relevant people for jury:]
// - #link("https://fg-rse.gi.de/fachgruppe/leitungsgremium")[GI RSE Fachgruppe Leitungsgremium]

// - deRSE conference orga team; see #link("https://events.hifis.net/event/2945/page/854-organizers")[deRSE26]

// - #link("https://www.sub.uni-goettingen.de/en/research/projects/project-details/corses")[CORSES — Collaborative RSE Services project]

// - #link("https://find-software.org/#acknowledgements")[find.software project]

// - #link("https://dl.acm.org/profile/81387591102")[Ben Hermann], mentioned in a previous AK meeting

// #v(1cm)

// == Award ceremony 

// - idea: INFORMATIK 27 (2027-09)
// - invite someone from DFG; see #link("https://www.dfg.de/de/foerderung/foerdermoeglichkeiten/programme/infrastruktur/lis/lis-foerderangebote/forschungssoftwareinfrastrukturen")[DFG Förderprogramm "Forschungssoftwareinfrastrukturen"]

// #pagebreak()

// = Evaluation criteria and indicators

// == Scientific Excellence

// #[
// #show figure: set block(breakable: true)
// #set text(size: 11pt)
// #figure(
//   table(
//     columns: (auto, auto, auto, auto, auto, auto),
//     rows: (auto, auto, auto),
//     fill: (x, y) => if y == 0 { none } else { rgb("#90EE90") },
//     table.header([], [Software\ Engineering Level], [Research\ Impact], [Community\ Engagement], [FAIRness\ &\ (Reproducability)], [Maintainability\ &\ Sustainability]),
//     [Definition], [This criterion evaluates the adherence to best practices of coding and software engineering principles.], [This criterion evaluates the scientific impact of the research software.], [This criterion evaluates the degree of community engagement to the research software.], [This criterion evalues the adherence to the #link("https://www.nature.com/articles/s41597-022-01710-x")[FAIR4RS] principles, which are part of the Open Science concept.], [This criterion evaluates the long-term stability and maintainability of the research software.], 
//     [Indicators],
//     [#text(font: "New Computer Modern", style: "italic")[
//       Best SE practices (e.g., modularity, readability, efficiency); Software has tests (unit, integration, system tests); Software test coverage (code, branch, threshold, completeness);\ Human code review\ requirement (pull requests)
//     ]],
//     [#text(font: "New Computer Modern", style: "italic")[
//       Number of citations; Ranking of the journal;\ Number of paper downloads
//     ]],
//     [#text(font: "New Computer Modern", style: "italic")[
//       Repo contribution stats (guidelines, contributors, pull requests, commit frequency, issues);\ Repo popularity stats (stars, watch, forks, downloads); \ Active communication channels and documentation pages
//     ]],
//     [#text(font: "New Computer Modern", style: "italic")[
//       CodeMeta completeness; descriptive metadata; license; persistent identifier; archived in Software Heritage/scholarly repo; uses citation; versioning standards; containerized
//     ]],
//     [#text(font: "New Computer Modern", style: "italic")[
//       Repo is active; has releases; up-to-date metadata; has dependency management solution; uses issue tracking system; current phase in the Software Development Life Cycle 
//     ]],
//     [Sources],
//     table.cell(colspan: 5)[Projektantrag, #link("https://everse.software/indicators/website/indicators.html")[EVERSE indicators], #link("https://os.helmholtz.de/assets/open_science/user_upload/Software-Award-Criteria-2026.pdf")[Helmholtz Software Award]],
//   ),
//   caption: [Evaluation criteria and indicators for the Scientific Excellence category],
// )
// ]

// Each criterion is rated on an ordinal scale, from 1 (minimum) to 5 (outstanding).

// #v(1cm)

// == Newcomer

// #[
// #show figure: set block(breakable: true)
// #set text(size: 11pt)
// #figure(
//   table(
//     columns: (auto, auto, auto, auto),
//     rows: (auto, auto, auto),
//     fill: (x, y) => if y == 0 { none } else { rgb("#FFB5E5") },
//     table.header([], [Software\ Engineering Level], [Community\ Engagement], [FAIRness\ &\ (Reproducability)]),
//     [Definition], [This criterion evaluates the adherence to best practices of coding and software engineering principles.], [This criterion evaluates the degree of community engagement to the research software.], [This criterion evalues the adherence to the #link("https://www.nature.com/articles/s41597-022-01710-x")[FAIR4RS] principles, which are part of the Open Science concept.],
//     [Indicators],
//     [#text(font: "New Computer Modern", style: "italic")[
//       Best SE practices (e.g., modularity, readability, efficiency); Software has tests (unit, integration, system tests); Software test coverage (code, branch, threshold, completeness);\ Human code review\ requirement (pull requests)
//     ]],
//     [#text(font: "New Computer Modern", style: "italic")[
//       Repo contribution stats (guidelines, contributors, pull requests, commit frequency, issues);\ Repo popularity stats (stars, watch, forks, downloads); \ Active communication channels and documentation pages
//     ]],
//     [#text(font: "New Computer Modern", style: "italic")[
//       CodeMeta completeness; descriptive metadata; license; persistent identifier; archived in Software Heritage/scholarly repo; uses citation; versioning standards; containerized
//     ]],
//     [Sources],
//     table.cell(colspan: 3)[Projektantrag, #link("https://everse.software/indicators/website/indicators.html")[EVERSE indicators], #link("https://os.helmholtz.de/assets/open_science/user_upload/Software-Award-Criteria-2026.pdf")[Helmholtz Software Award]],
//   ),
//   caption: [Evaluation criteria and indicators for the Newcomer category],
// )
// ]

// Each criterion is rated on an ordinal scale, from 1 (minimum) to 5 (outstanding). 










// Bibliography with Chicago Author-Date style
// #bibliography("references_adsl_v2.bib", title: "References", style: "chicago-author-date")



//Appendix

// #heading(numbering: none)[Appendix]
// #set heading(numbering: "A.1.")
// #counter(heading).update(0)

