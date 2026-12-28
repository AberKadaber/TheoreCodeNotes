// Библиотека стилей для конспекта по теории кодирования

// --- Счетчики ---
#let thm-cnt = counter("theorem")
#let lem-cnt = counter("lemma")
#let def-cnt = counter("definition")
#let ex-cnt = counter("example")
#let alg-cnt = counter("algorithm")
#let prop-cnt = counter("proposition")

// --- Оформленные блоки ---
#let _box(body, color) = block(
  width: 100%,
  inset: (x: 12pt, y: 8pt),
  radius: 3pt,
  stroke: (left: 2pt + color),
  fill: color.lighten(94%),
  breakable: true,
  body,
)

#let _head(label, cnt, name, color) = {
  let prefix = text(fill: color)[*#label #context cnt.get().first()*]
  let tail = if name != none {
    text(fill: color)[ (#name). ]
  } else {
    [. ]
  }
  prefix + tail
}

#let thm(body, name: none) = {
  thm-cnt.step()
  _box(_head("Теорема", thm-cnt, name, rgb("#1a4d80")) + body, rgb("#1a4d80"))
}

#let lem(body, name: none) = {
  lem-cnt.step()
  _box(_head("Лемма", lem-cnt, name, rgb("#1a4d80")) + body, rgb("#1a4d80"))
}

#let prop(body, name: none) = {
  prop-cnt.step()
  _box(_head("Утверждение", prop-cnt, name, rgb("#1a4d80")) + body, rgb("#1a4d80"))
}

#let defn(body, name: none) = {
  def-cnt.step()
  _box(_head("Определение", def-cnt, name, rgb("#833810")) + body, rgb("#833810"))
}

#let ex(body, name: none) = {
  ex-cnt.step()
  _box(_head("Пример", ex-cnt, name, rgb("#2d6a2d")) + body, rgb("#2d6a2d"))
}

#let alg(body, name: none) = {
  alg-cnt.step()
  _box(_head("Алгоритм", alg-cnt, name, rgb("#5b2d80")) + body, rgb("#5b2d80"))
}

#let rem(body) = _box(text(fill: rgb("#555555"))[*Замечание.* ] + body, rgb("#888888"))

#let proof(body) = block(
  width: 100%,
  inset: (x: 12pt, y: 6pt),
  breakable: true,
)[
  #text(fill: rgb("#555555"))[*Доказательство.* ] #body #h(1fr) $square$
]

#let consp(body) = _box([*Итог.* #body], rgb("#c98a00"))

// --- Математические операторы ---
#let argmin = math.op("arg min", limits: true)
#let argmax = math.op("arg max", limits: true)
#let rank = math.op("rank")
#let wt = math.op("wt")
#let GF = math.op("GF")
#let erfc = math.op("erfc")
#let ord = math.op("ord")
#let Tr = math.op("Tr")
#let ev = math.op("ev")
#let supp = math.op("supp")
#let Loc = math.op("Loc")
#let Span = math.op("Span")
#let RM = math.op("RM")

// --- Оформление издания ---
#let ink = rgb("#172f49")
#let teal = rgb("#00716c")
#let muted = rgb("#50657a")
#let rule = rgb("#b9cdd5")

// Ненулевые позиции тензорной степени двоичного ядра.
#let kernel(m, pitch) = {
  let n = calc.pow(2, m)
  block(width: n * pitch, height: n * pitch)[
    #for i in range(n) {
      for j in range(i + 1) {
        if i.bit-and(j) == j {
          place(top + left, dx: j * pitch, dy: i * pitch,
            rect(width: pitch * 0.88, height: pitch * 0.88,
              fill: if i == j { ink } else if j < n / 2 { teal } else { rgb("#479899") }))
        }
      }
    }
  ]
}

#let doc-init(body) = {
  set document(title: "Теория кодирования. Конспект курса")
  set text(font: "Libertinus Serif", size: 10.5pt, lang: "ru", fill: rgb("#182434"))
  set page(paper: "a4", margin: (x: 22mm, y: 21mm))
  set par(leading: 0.64em, justify: true, spacing: 0.96em)
  set enum(indent: 1em)
  set list(indent: 1em, tight: false, spacing: 0.65em, marker: text(fill: teal)[•])

  // Титульная страница
  line(length: 100%, stroke: 1.4pt + teal)
  v(5pt)
  text(size: 10pt, tracking: 1.2pt, fill: teal, weight: "bold")[КОНСПЕКТ КУРСА]
  v(1.2fr)
  text(size: 37pt, weight: "bold", fill: ink)[Теория кодирования]
  v(6pt)
  text(size: 14pt, fill: muted)[По лекциям П. В. Трифонова в Университете ИТМО]
  v(1fr)
  align(right, kernel(5, 3.8mm))
  v(1fr)
  line(length: 100%, stroke: 0.6pt + rule)
  text(size: 10pt, fill: muted)[Полярное преобразование · Ненулевые элементы матрицы $A_5$]
  pagebreak()

  set page(
    header: context {
      // Заголовок текущей главы находится ниже колонтитула в порядке документа.
      let heads = query(heading.where(level: 1))
      let current = heads.filter(it => it.location().page() <= here().page()).last(default: none)
      if current != none and current.location().page() != here().page() {
        set text(size: 9pt, fill: muted)
        current.body
        h(1fr)
        text(fill: teal)[Теория кодирования]
        v(2pt)
        line(length: 100%, stroke: 0.45pt + rule)
      }
    },
    footer: context {
      set text(size: 9pt, fill: muted)
      line(length: 100%, stroke: 0.45pt + rule)
      v(2pt)
      link(<contents>)[Содержание]
      h(1fr)
      text(fill: ink, weight: "bold", size: 10pt, counter(page).display("1"))
    },
  )
  set heading(numbering: "1.1")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    set par(justify: false)
    block(width: 100%, above: 0pt, below: 12pt, sticky: true)[
      #text(fill: ink, size: 18pt, it)
      #v(3pt)
      #line(length: 100%, stroke: 1pt + teal)
    ]
  }
  show heading.where(level: 2): set block(above: 13pt, below: 6pt)
  show heading.where(level: 2): set text(fill: ink, size: 13.5pt)
  show heading.where(level: 3): set text(fill: teal, size: 11pt)
  show outline.entry.where(level: 1): set text(fill: ink, weight: "bold")
  show outline.entry.where(level: 1): set block(above: 10pt, below: 4pt, sticky: true)
  [
    #set par(leading: 0.51em)
    #set text(size: 10pt)
    #outline(title: [Содержание], depth: 2) <contents>
  ]
  pagebreak()
  body
}
