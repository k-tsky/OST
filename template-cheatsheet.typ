// Compact A4 cheat-sheet template.
// Import with:
// #import "../template-cheatsheet.typ": *
// #show: cheatsheet.with(title: "Course", orientation: "landscape")
//
// The import only makes the template available. The #show line is what applies
// the page size, columns, fonts, and heading/table formatting.

#let cheat_pink = rgb("#efc4e6")
#let cheat_teal = rgb("#176b86")
#let cheat_teal_light = rgb("#2f9bc2")
#let cheat_line = black
#let cheat_soft = rgb("#f5f5f5")

#let section(title, fill: cheat_pink, body: none) = {
  block(
    width: 100%,
    above: 1pt,
    below: 1.2pt,
  )[
    #block(
      width: 100%,
      inset: (x: 2pt, y: 1pt),
      fill: fill,
      stroke: none,
    )[
      #text(size: 8pt, weight: 700, title)
    ]
    #if body != none [
      #v(0.8pt)
      #body
    ]
  ]
}

#let cheatsheet(
  title: none,
  gutter: 5pt,
  margin: 5mm,
  orientation: "landscape",
  lang: "en",
  region: "US",
  body,
) = {
  if title != none and title != "" {
    set document(title: title)
  }

  set page(
    paper: "a4",
    flipped: orientation == "landscape",
    margin: margin,
  )

  set text(
    font: ("Carlito", "Calibri"),
    size: 5pt,
    lang: lang,
    region: region,
    fill: black,
  )
  set par(
    leading: 0.35em,
    spacing: 0.25em,
    justify: false,
  )
  set list(
    marker: [•],
    indent: 2pt,
    body-indent: 1.5pt,
    spacing: 1.8pt,
    tight: true,
  )
  set enum(
    indent: 5pt,
    body-indent: 2.5pt,
    spacing: 0pt,
    tight: true,
  )
  set terms(
    indent: 0pt,
    hanging-indent: 0pt,
    spacing: 0pt,
  )
  set table(
    inset: 1.4pt,
    stroke: 0.25pt + cheat_line,
    align: horizon + center,
  )
  set table.cell(inset: 1.4pt)

  show heading: it => {
    if it.level == 1 {
      section(it.body)
    } else if it.level == 2 {
      block(above: 1pt, below: 1.2pt, width: 100%, inset: (x: 2pt, y: 1pt), fill: rgb("#f8e4f3"))[
        #text(size: 7pt, weight: 700, it.body)
      ]
    } else {
      block(above: 1pt, below: 1.2pt)[
        #text(size: 6pt, weight: 700, it.body)
      ]
    }
  }
  show strong: it => text(size: 5.5pt, weight: 700, it.body)
  show table.cell.where(y: 0): it => {
    set text(size: 5pt, weight: 700, fill: white)
    set table.cell(fill: cheat_teal)
    it
  }
  show figure.caption: it => {
    set text(size: 4.5pt)
    align(center, it)
  }
  show link: set text(fill: black)
  show raw: set text(font: ("Carlito", "Calibri"), size: 4.8pt)

  columns(6, gutter: gutter)[
    #body
  ]
}

#let subhead(title) = {
  text(size: 6pt, weight: 700, title)
}

#let keyword(term, body: none) = {
  text(size: 5.5pt, weight: 700, term)
  if body != none [: #body]
}

#let tiny(body) = {
  text(size: 4.5pt, body)
}

#let box(title: none, fill: none, stroke: 0.25pt + cheat_line, body) = {
  block(
    width: 100%,
    inset: 2pt,
    stroke: stroke,
    fill: fill,
    above: 1.5pt,
    below: 1.5pt,
  )[
    #if title != none [
      #subhead(title)
      #v(0.8pt)
    ]
    #body
  ]
}

#let note(title: none, body) = box(title: title, fill: cheat_soft, body)

#let cheat-table(columns: auto, header-fill: cheat_teal, body) = {
  show table.cell.where(y: 0): it => {
    set text(size: 5pt, weight: 700, fill: white)
    set table.cell(fill: header-fill)
    it
  }
  table(
    columns: columns,
    inset: 1.4pt,
    stroke: 0.25pt + cheat_line,
    align: horizon + center,
    body,
  )
}

#let image-block(path, width: 100%, caption: none) = {
  figure(
    image(path, width: width),
    caption: caption,
  )
}

#let divider() = {
  line(length: 100%, stroke: 0.35pt + cheat_line)
}

#let break-column() = {
  columnbreak()
}
