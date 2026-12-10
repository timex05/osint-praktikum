#let osint_doc(title: "", body) = {
  set document(title: title, author: "HSZG – IT-Sicherheit und Datenschutz")
  set page(
    paper: "a4",
    margin: (top: 22mm, bottom: 20mm, left: 18mm, right: 18mm),
    header: context {
      if counter(page).get().first() > 1 {
        set text(size: 8.5pt, fill: rgb("#64748b"))
        grid(
          columns: (1fr, auto),
          [HSZG · IT-Sicherheit und Datenschutz (WS 2026/27)],
          [#title],
        )
        v(-4pt)
        line(length: 100%, stroke: 0.4pt + rgb("#cbd5e1"))
      }
    },
    footer: context {
      set text(size: 8.5pt, fill: rgb("#64748b"))
      line(length: 100%, stroke: 0.4pt + rgb("#cbd5e1"))
      v(-4pt)
      grid(
        columns: (1fr, auto),
        [OSINT-Praktikum],
        [Seite #counter(page).display("1 / 1", both: true)],
      )
    },
  )

  set text(
    font: "Liberation Sans",
    size: 10pt,
    fill: rgb("#0f172a"),
    lang: "de",
  )
  set par(leading: 0.62em, justify: false)

  show heading.where(level: 1): it => {
    set text(size: 17pt, weight: "bold", fill: rgb("#0f172a"))
    block(above: 0pt, below: 10pt, sticky: true)[
      #it.body
      #v(-4pt)
      #line(length: 100%, stroke: 1.5pt + rgb("#0f172a"))
    ]
  }

  show heading.where(level: 2): it => {
    set text(size: 12.5pt, weight: "bold", fill: rgb("#0f172a"))
    block(above: 14pt, below: 6pt, sticky: true)[
      #it.body
      #v(-4pt)
      #line(length: 100%, stroke: 0.6pt + rgb("#cbd5e1"))
    ]
  }

  show heading.where(level: 3): it => {
    set text(size: 10.8pt, weight: "bold", fill: rgb("#1e3a8a"))
    block(above: 12pt, below: 5pt, sticky: true, it.body)
  }

  show raw.where(block: true): it => {
    block(
      width: 100%,
      fill: rgb("#f8fafc"),
      stroke: 0.6pt + rgb("#cbd5e1"),
      inset: 8pt,
      radius: 4pt,
      breakable: false,
      text(size: 8.5pt, font: "DejaVu Sans Mono", it),
    )
  }

  show raw.where(block: false): it => {
    box(
      fill: rgb("#f1f5f9"),
      inset: (x: 3pt, y: 1pt),
      outset: (y: 1.5pt),
      radius: 2pt,
      text(size: 8.8pt, font: "DejaVu Sans Mono", it),
    )
  }

  set table(
    stroke: 0.5pt + rgb("#94a3b8"),
    inset: (x: 7pt, y: 6pt),
    fill: (_, y) => if y == 0 { rgb("#f1f5f9") } else { none },
  )

  body
}

#let answer_line() = {
  v(4pt)
  line(length: 100%, stroke: 0.6pt + rgb("#64748b"))
  v(4pt)
}

#let pdf_field(name, height: 20pt, multiline: false) = {
  layout(size => {
    let w = size.width.pt()
    let h = height.pt()
    block(
      width: 100%,
      height: height,
      inset: 0pt,
      outset: 0pt,
      fill: rgb("#f8fafc"),
      stroke: 0.5pt + rgb("#cbd5e1"),
      radius: 2pt,
      context {
        let pos = here().position()
        [#metadata((
          name: name,
          page: pos.page,
          x: pos.x.pt(),
          y: pos.y.pt(),
          w: w,
          h: h,
          multiline: multiline,
        )) <pdf-field>]
      },
    )
  })
}

#let answer_field(name, height: 22pt, multiline: false) = {
  v(3pt)
  pdf_field(name, height: height, multiline: multiline)
  v(3pt)
}

#let inline_field(label_text, name, height: 18pt) = {
  v(2pt)
  grid(
    columns: (auto, 1fr),
    column-gutter: 6pt,
    align: horizon,
    [#label_text],
    pdf_field(name, height: height, multiline: false),
  )
  v(2pt)
}

#let cell_field(name, height: 18pt, multiline: false) = {
  table.cell(inset: 2.5pt)[#pdf_field(name, height: height, multiline: multiline)]
}

#let callout(body) = {
  block(
    width: 100%,
    fill: rgb("#fef2f2"),
    stroke: (left: 3pt + rgb("#dc2626"), rest: 0.4pt + rgb("#fecaca")),
    inset: 9pt,
    radius: (right: 4pt),
    body,
  )
}
