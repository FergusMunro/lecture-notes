#set text(font: "New Computer Modern")

#let over = math.frac.with(style: "skewed")

#let color-green-line = rgb("#009a55")
#let color-green-text = rgb("#37835e")
#let color-green-bg = rgb("#eff7f2")

#let color-blue-line = rgb("#006eb8")
#let color-blue-text = rgb("#436a99")
#let color-blue-bg = rgb("#eff3fa")

#let color-red-line = rgb("#964007")
#let color-red-text = rgb("#7a4725")
#let color-red-bg = rgb("#f8f0e9")

#let color-no-bg = rgb("FEFEFE")


#let thm-box(
  title: "",
  name: none,
  stroke-color: black,
  title-color: black,
  bg-color: none,
  qed-symbol: none,
  body,
) = block(
  width: 100%,
  stroke: (left: 2pt + stroke-color),
  fill: bg-color,
  inset: (left: 1.2em, y: 0.8em),
  above: 1.2em,
  below: 1.2em,
  breakable: true,
  [
    #text(weight: "bold", fill: title-color)[#title]
    #if name != none [
      #text(weight: "bold", fill: title-color)[(#name)]
    ]
    #h(0.4em)
    #body #if qed-symbol != none [ #h(1fr) #qed-symbol]
  ],
)


#let def(name: none, body) = thm-box(
  title: "Definition",
  name: name,
  stroke-color: color-green-line,
  title-color: color-green-text,
  bg-color: color-green-bg,
  body,
)

#let example(name: none, body) = thm-box(
  title: "Example",
  name: name,
  stroke-color: color-blue-line,
  title-color: color-blue-text,
  bg-color: color-blue-bg,
  body,
)

#let remark(name: none, body) = thm-box(
  title: "Remark",
  name: name,
  stroke-color: color-blue-line,
  title-color: color-blue-text,
  bg-color: none,
  body,
)
#let note(name: none, body) = thm-box(
  title: "Note",
  name: name,
  stroke-color: color-blue-line,
  title-color: color-blue-text,
  bg-color: none,
  body,
)

#let prop(name: none, body) = thm-box(
  title: "Proposition",
  name: name,
  stroke-color: color-red-line,
  title-color: color-red-text,
  bg-color: color-red-bg,
  body,
)
#let theorem(name: none, body) = thm-box(
  title: "Theorem",
  name: name,
  stroke-color: color-red-line,
  title-color: color-red-text,
  bg-color: color-red-bg,
  body,
)
#let claim(name: none, body) = thm-box(
  title: "Claim",
  name: name,
  stroke-color: color-red-line,
  title-color: color-red-text,
  bg-color: color-red-bg,
  body,
)

#let lemma(name: none, body) = thm-box(
  title: "Lemma",
  name: name,
  stroke-color: color-red-line,
  title-color: color-red-text,
  bg-color: color-red-bg,
  body,
)
#let corollary(name: none, body) = thm-box(
  title: "Corollary",
  name: name,
  stroke-color: color-red-line,
  title-color: color-red-text,
  bg-color: color-red-bg,
  body,
)

#let proof(name: none, body) = {
  v(-1.2em)
  thm-box(
    title: "Proof",
    name: name,
    stroke-color: color-red-line,
    title-color: color-red-text,
    bg-color: color-no-bg,
    qed-symbol: $square$,
    body,
  )
}

#let explanation(name: none, body) = {
  v(-1.2em)
  thm-box(
    title: "Proof",
    name: name,
    stroke-color: color-blue-line,
    title-color: color-blue-text,
    bg-color: color-no-bg,
    qed-symbol: $square$,
    body,
  )
}

#let preamble(title, body) = {
  set text(font: "New Computer Modern")
  align(center)[
    #text(size: 2.5em, weight: "bold")[#title]
    #v(0.1em)
    #text(size: 1.4em, fill: black)[Fergus Munro]
    #v(3em)

  ]


  show outline.entry.where(level: 1): it => {
    v(12pt, weak: true)
    strong(it)
  }

  outline(indent: 1.5em)
  pagebreak()

  body
}
