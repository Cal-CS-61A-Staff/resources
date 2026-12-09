// =====================================================================
//  Data C88C Final Study Guide — Typst source
// ---------------------------------------------------------------------
//  Iterators from the 61A Midterm 3 guide + SQL from the 61A Final guide.
//  • Pages flow in 3 columns. Each topic is a #sec[Title][...] block.
//  • #py(```...```) Python / REPL, #sq(```...```) SQL.
//    In #sq, lines starting with "sqlite>" get an orange prompt and the other
//    lines of that block print grey (query output).
//    Inside code, ⟦...⟧ draws a dotted blue outline; ⟦yel:...⟧ ⟦red:...⟧
//    ⟦grn:...⟧ ⟦blu:...⟧ highlight.
//  • #s("...") inline SQL code.
//  • #two(a, b) side by side. #note[...] grey callout.
//  • #c("...") prints text literally.
//  • BASE is the one knob for density.
// =====================================================================

#let BASE = 5.5pt
#let MONO = ("Menlo", "DejaVu Sans Mono")
#let SANS = ("Helvetica Neue", "Helvetica", "Arial", "Liberation Sans", "DejaVu Sans")

// ---------- colors ----------
#let ORANGE = rgb("#c65e0a")
#let GREY = rgb("#888888")
#let PH = rgb("#05ad19")
#let PHB = rgb("#007ecf")
#let CFILL = rgb("#dce3ed")
#let CSTROKE = rgb("#6b7079")
#let CTEXT = rgb("#4a4f57")
#let DOT = rgb("#1a86d6")
#let PURPLE = rgb("#a06cd5")
#let YEL = rgb("#fdf6c3")
#let PTR = rgb("#1f5f8b")
#let HEAD = rgb("#e4e6ea")
#let JA = rgb("#2e7d32")  // rows of the first joined table
#let JB = rgb("#2f6fc4")  // rows of the second

// ---------- syntax theme for code ----------
#let THEME = bytes(```
<?xml version="1.0" encoding="UTF-8"?>
<plist version="1.0"><dict><key>settings</key><array>
<dict><key>settings</key><dict><key>foreground</key><string>#000000</string></dict></dict>
<dict><key>scope</key><string>keyword.control, keyword.operator.logical, keyword.operator.word, keyword.other, storage.type, storage.modifier</string><key>settings</key><dict><key>foreground</key><string>#008800</string></dict></dict>
<dict><key>scope</key><string>support.function, support.type, variable.language, constant.language</string><key>settings</key><dict><key>foreground</key><string>#007020</string></dict></dict>
<dict><key>scope</key><string>entity.name.function, support.function.magic, meta.function-call.generic</string><key>settings</key><dict><key>foreground</key><string>#0066bb</string></dict></dict>
<dict><key>scope</key><string>entity.name.class, entity.name.type.class, entity.other.inherited-class</string><key>settings</key><dict><key>foreground</key><string>#bb0066</string></dict></dict>
<dict><key>scope</key><string>constant.numeric</string><key>settings</key><dict><key>foreground</key><string>#0000dd</string></dict></dict>
<dict><key>scope</key><string>string</string><key>settings</key><dict><key>foreground</key><string>#4070a0</string></dict></dict>
<dict><key>scope</key><string>comment</string><key>settings</key><dict><key>foreground</key><string>#888888</string></dict></dict>
</array></dict></plist>
```.text)

#let SQLSYN = bytes(```
%YAML 1.2
---
name: SQL61A
file_extensions: [sql61a]
scope: source.sql61a
contexts:
  main:
    - match: '--.*$'
      scope: comment.line.sql
    - match: '\[[a-z]+\]'  # placeholders such as [table] aren't keywords
    - match: '"'
      push: dq
    - match: "'"
      push: sq
    - match: '(?i)\b(SELECT|FROM|JOIN|ON|WHERE|GROUP|BY|HAVING|ORDER|LIMIT|AS|AND|OR|NOT|UNION|CREATE|TABLE|DROP|IF|EXISTS|INSERT|INTO|VALUES|UPDATE|SET|DELETE|DESC|ASC|LIKE|UNIQUE|DISTINCT|NULL)\b'
      scope: keyword.control.sql
    - match: '(?i)\b(COUNT|SUM|AVG|MAX|MIN|substr|instr|length|abs|round)\b(?=\()'
      scope: support.function.sql
    - match: '\b[0-9]+(\.[0-9]+)?\b'
      scope: constant.numeric.sql
  dq:
    - meta_scope: string.quoted.double.sql
    - match: '"'
      pop: true
  sq:
    - meta_scope: string.quoted.single.sql
    - match: "'"
      pop: true
```.text)

// ---------- page ----------
// Column edges (pt): 9–201 | 210–402 | 411–603. Rules sit in the gutters.
#set page(paper: "us-letter", margin: (x: 9pt, top: 31pt, bottom: 9pt), columns: 3,
  background: context {
    place(top + left, dx: 9pt, dy: 16.5pt, text(font: MONO, size: 6.3pt, weight: "bold",
      [Data C88C Final Study Guide]))
    for x in (205.5pt, 406.5pt) { place(top + left, line(start: (x, 30pt), end: (x, 783pt), stroke: 0.4pt)) }
  })
#set columns(gutter: 9pt)
#set text(font: MONO, size: BASE, top-edge: 0.92em, bottom-edge: -0.27em, hyphenate: false)
#set par(leading: 0pt, spacing: 3pt, justify: false)
#set block(spacing: 3pt)
#set smartquote(enabled: false)
#set raw(theme: THEME, syntaxes: (SQLSYN,))
#show raw: set text(font: MONO, size: 1.25em)
#set list(indent: 0pt, body-indent: 3pt, marker: [•], spacing: 0pt)
#set enum(indent: 0pt, body-indent: 3pt, spacing: 0pt)
#set table(stroke: 0.3pt + GREY)

// ---------- text helpers ----------
#let c(s, fill: black) = text(fill: fill, s)
#let ph(s) = text(fill: PH, s)
#let phb(s) = text(fill: PHB, s)
#let kg(s) = text(fill: rgb("#00882b"), s)
#let kgb(s) = text(fill: rgb("#00882b"), weight: "bold", s)
#let hl(color, body) = box(fill: color, outset: (y: 1.1pt), body)
#let ind(n) = h(n * 0.602em)
#let sub(t) = text(weight: "bold", t)
#let s(t) = raw(t, lang: "sql61a")         // inline SQL
#let fn(t) = text(fill: rgb("#007020"), t) // an aggregate function's name without parentheses
#let gr(t) = text(fill: GREY, t)

// ---------- layout helpers ----------
// A section: a rule above it (skipped at the top of a column, so no rule is
// ever left at the bottom of a column), then a bold title and the body.
// A section never splits across columns: if it doesn't fit, it moves to the next.
// `last` is kept for compatibility and no longer does anything.
#let sec(title, body, key: false, last: false, rule: true) = {
  if rule { context if here().position().y > 40pt {
    block(sticky: true, above: 0pt, below: 3.5pt, line(length: 100%, stroke: 0.4pt))
  } }
  block(width: 100%, breakable: false, below: 3.5pt, {
    if title != [] { block(sticky: true, below: 4pt,
      if key { box(fill: CFILL, outset: (x: 1.5pt, y: 1.2pt), radius: 1.5pt, text(weight: "bold", title)) }
      else { text(weight: "bold", title) }) }
    body
  })
}
#let two(a, b, cols: (1fr, 1fr), gap: 5pt) = grid(columns: cols, column-gutter: gap, a, b)

#let note(tail: none, size: 1em, body) = box(fill: CFILL, stroke: 0.5pt + CSTROKE, radius: 2.5pt,
  inset: (x: 2.5pt, top: 2pt, bottom: 1.6pt), {
    let t = 3.4pt
    let w = 2.1pt
    let tip(pts) = curve(fill: CFILL, stroke: 0.5pt + CSTROKE, ..pts)
    if tail == left {
      place(left + horizon, dx: -2.5pt - t, tip((curve.move((t + 0.3pt, 0pt)), curve.line((0pt, w)), curve.line((t + 0.3pt, 2 * w)))))
      place(left + horizon, dx: -2.75pt, rect(width: 0.7pt, height: 2 * w - 0.9pt, fill: CFILL, stroke: none))
    } else if tail == right {
      place(right + horizon, dx: 2.5pt + t, tip((curve.move((0pt, 0pt)), curve.line((t + 0.3pt, w)), curve.line((0pt, 2 * w)))))
      place(right + horizon, dx: 2.75pt, rect(width: 0.7pt, height: 2 * w - 0.9pt, fill: CFILL, stroke: none))
    } else if tail == top {
      place(top + center, dy: -2pt - t, tip((curve.move((0pt, t + 0.3pt)), curve.line((w, 0pt)), curve.line((2 * w, t + 0.3pt)))))
      place(top + center, dy: -2.25pt, rect(width: 2 * w - 0.9pt, height: 0.7pt, fill: CFILL, stroke: none))
    } else if tail == bottom {
      place(bottom + center, dy: 1.6pt + t, tip((curve.move((0pt, 0pt)), curve.line((w, t + 0.3pt)), curve.line((2 * w, 0pt)))))
      place(bottom + center, dy: 1.85pt, rect(width: 2 * w - 0.9pt, height: 0.7pt, fill: CFILL, stroke: none))
    }
    set text(fill: CTEXT, size: size)
    align(center, body)
  })

// ---------- code rendering ----------
#let MARKS = (
  dot: b => box(stroke: (paint: DOT, thickness: 0.5pt, dash: (0.8pt, 0.8pt)), radius: 1.5pt, outset: (x: 0.6pt, top: 0.7pt, bottom: 0.5pt), b),
  pur: b => box(stroke: (paint: PURPLE, thickness: 0.5pt, dash: (0.8pt, 0.8pt)), radius: 1.5pt, outset: (x: 0.6pt, top: 0.7pt, bottom: 0.5pt), b),
  red: b => hl(rgb("#ffbab8"), b),
  yel: b => hl(rgb("#fdeb3b"), b),
  grn: b => hl(rgb("#eefac9"), b),
  blu: b => hl(CFILL, b),
)
#let segs(l, piece) = {
  let parts = l.split("⟦")
  let lead(t) = if t != "" and t.trim() == "" { h(t.len() * 0.602em) } else { piece(t) }
  let out = (lead(parts.at(0)),)
  for p in parts.slice(1) {
    let q = p.split("⟧")
    let inner = q.at(0)
    let style = "dot"
    for k in MARKS.keys() {
      if inner.starts-with(k + ":") { style = k; inner = inner.slice(k.len() + 1); break }
    }
    out.push((MARKS.at(style))(piece(inner)))
    if q.len() > 1 { out.push(piece(q.slice(1).join("⟧"))) }
  }
  out.join()
}
// Generic code block. `prompts`: line prefixes that start an input line (REPL mode);
// in REPL mode, other non-continuation lines print grey.
#let codeblock(src, lang: "python", prompts: (), cont: (), bold: false, size: 1em) = {
  let s = if type(src) == str { src } else { src.text }
  let lines = s.split("\n")
  let first = lines.find(l => l.trim() != "")
  let repl = first != none and prompts.any(p => first.starts-with(p))
  let wt = if bold { "bold" } else { "regular" }
  let code(t) = text(weight: wt, raw(t, lang: lang))
  let render(l) = {
    let p = prompts.find(p => l.starts-with(p))
    let k = cont.find(p => l.starts-with(p))
    if repl and p != none {
      text(fill: ORANGE, weight: wt, p) + segs(l.slice(p.len()), code)
    } else if repl and k != none {
      text(fill: ORANGE, weight: wt, k) + segs(l.slice(k.len()), code)
    } else if repl {
      segs(l, t => text(fill: GREY, weight: wt, t))
    } else { segs(l, code) }
  }
  block(text(size: size, lines.map(render).join(linebreak())))
}
#let py(src, bold: false, size: 1em) = codeblock(src, lang: "python", prompts: (">>>",), cont: ("...",), bold: bold, size: size)
#let sq(src, bold: false, size: 1em) = codeblock(src, lang: "sql61a", prompts: ("sqlite>",), cont: ("   ...>",), bold: bold, size: size)

// A small result table: #rtab(("a", "b"), ("1", "2"), ("3", "4"))
#let rtab(head, ..rows, size: 0.92em, cols: auto, inset-y: 1pt) = text(size: size, table(
  columns: if cols == auto { head.len() } else { cols },
  inset: (x: 2pt, y: inset-y), fill: (x, y) => if y == 0 { HEAD },
  ..head.map(h => text(weight: "bold", h)),
  ..rows.pos().flatten().map(v => if type(v) == str { [#v] } else { v })))

// ---------- drawing helpers (coordinates in pt, inside a #fig box) ----------
#let fig(w, h, body) = box(width: w * 1pt, height: h * 1pt, body)
#let P(x, y) = (x * 1pt, y * 1pt)
#let pline(..pts, stroke: 0.5pt) = place(top + left, curve(stroke: stroke,
  ..pts.pos().enumerate().map(((i, p)) => if i == 0 { curve.move(P(..p)) } else { curve.line(P(..p)) })))
#let rect-at(x0, y0, x1, y1, ..args) = place(top + left, dx: x0 * 1pt, dy: y0 * 1pt,
  rect(width: (x1 - x0) * 1pt, height: (y1 - y0) * 1pt, ..args))
#let att(x, y, body) = place(top + left, dx: x * 1pt, dy: y * 1pt,
  box(text(top-edge: "baseline", bottom-edge: "baseline", body)))
#let rtext(x, y, body) = place(top + left, dx: (x - 100) * 1pt, dy: y * 1pt,
  box(width: 100pt, align(right, text(top-edge: "baseline", bottom-edge: "baseline", body)))) // right-aligned, ends at x
#let ctext(x0, x1, y, body) = place(top + left, dx: x0 * 1pt, dy: y * 1pt, box(width: (x1 - x0) * 1pt,
  align(center, text(top-edge: "baseline", bottom-edge: "baseline", body))))
#let dotp(x, y, color: PTR, r: 1.2) = place(top + left, dx: (x - r) * 1pt, dy: (y - r) * 1pt,
  circle(radius: r * 1pt, fill: color, stroke: none))
#let arrow(a, b, color: PTR, width: 0.7, dash: none) = {
  let ang = calc.atan2(b.at(0) - a.at(0), b.at(1) - a.at(1))
  let (cx, cy) = (calc.cos(ang), calc.sin(ang))
  let (len, wid) = (3.0, 1.3)
  let (bx, by) = (b.at(0) - len * cx, b.at(1) - len * cy)
  pline(a, (b.at(0) - (len - 0.5) * cx, b.at(1) - (len - 0.5) * cy),
    stroke: (paint: color, thickness: width * 1pt, dash: dash))
  place(top + left, curve(fill: color, stroke: none, curve.move(P(..b)),
    curve.line(P(bx - wid * cy, by + wid * cx)), curve.line(P(bx + wid * cy, by - wid * cx)), curve.close()))
}
// A drawn table with top-left (x, y); widths in pt; rh = row height.
// colors: optional per-row text colors (excluding header).
#let dtable(x, y, widths, head, rows, rh: 7.5, sz: 4.6, colors: none) = {
  let W = widths.sum()
  let n = rows.len()
  rect-at(x, y, x + W, y + rh, fill: HEAD, stroke: none)
  rect-at(x, y, x + W, y + rh * (n + 1), stroke: 0.4pt + rgb("#777777"))
  for i in range(1, n + 1) { pline((x, y + i * rh), (x + W, y + i * rh), stroke: 0.3pt + GREY) }
  let cx = x
  for (j, w) in widths.enumerate() {
    if j > 0 { pline((cx, y), (cx, y + rh * (n + 1)), stroke: 0.3pt + GREY) }
    ctext(cx, cx + w, y + rh - 2.2, text(font: SANS, size: sz * 1pt, weight: "bold", head.at(j)))
    for (i, r) in rows.enumerate() {
      let col = if colors == none { black } else { colors.at(i) }
      ctext(cx, cx + w, y + rh * (i + 2) - 2.2, text(font: SANS, size: sz * 1pt, fill: col, r.at(j)))
    }
    cx += w
  }
}

// #####################################################################
//                        PART 1 — ITERATORS
// #####################################################################

// ============================ ITERATORS ============================
#sec[Iterators & Iterables][
  An #sub[iterable] value is one that #sub[for] can iterate over (list, tuple, range, dict, str). An #sub[iterator] provides the items of an iterable one at a time, tracking its position through the iterable. Iterators are also iterables.
  #grid(columns: (auto, 1fr), column-gutter: 5pt,
    [#kg("iter")#c("(iterable)")], [make an iterator over the iterable's items],
    [#kg("next")#c("(iterator)")], [return the next item in the iterator],
  )
  #grid(columns: (1fr, auto, auto), column-gutter: 4pt,
    py(size: 0.95em, ```
    >>> s = [3, 4, 5]
    >>> t = iter(s)
    >>> next(t)
    3
    >>> next(t)
    4
    ```),
    py(size: 0.95em, ```
    >>> d = {'one': 1,
    ...      'two': 2}
    >>> k = iter(d)
    >>> next(k)
    'one'
    >>> next(k)
    'two'
    ```),
    py(size: 0.95em, ```
    >>> v = iter(
    ...   d.values())
    >>> next(v)
    1
    >>> next(v)
    2
    ```),
  )
  Each item of an iterator is provided only once. Calling #kg("list") or #kg("sum") on an iterator provides all of its remaining items, and they aren't available again. Once an iterator reaches the end, calling #kg("next") on it causes an error (#kg("StopIteration")). A list can be iterated over many times: calling #kg("iter") again on it makes a new, separate iterator.
  #two(cols: (auto, 1fr), gap: 12pt)[
    #py(```
    >>> s = [3, 4, 5]
    >>> t = iter(s)
    >>> next(t)
    3
    >>> u = iter(s)
    >>> next(u)
    3
    >>> list(t)
    [4, 5]
    ```)
  ][
    #py(```
    >>> list(t)  # used up
    []
    >>> next(t)
    StopIteration
    >>> next(u)  # separate
    4
    >>> list(s)  # unchanged
    [3, 4, 5]
    ```)
  ]
  - A #sub[#c("for")] statement calls #kg("iter"), then #kg("next") until #c("StopIteration").
  - #kg("iter") of an iterator returns itself.
  - Adding a dict key while iterating over it: #kg("RuntimeError").
]

#sec[Lazy Evaluation][
  These functions return iterators whose evaluation is lazy:
  #grid(columns: (auto, 1fr), column-gutter: 5pt,
    [#kg("map")#c("(func, iterable)")], [#c("func(x)") for #c("x") in iterable],
    [#kg("filter")#c("(func, iterable)")], [#c("x") in iterable if #c("func(x)")],
    [#kg("zip")#c("(first, second)")], [co-indexed #c("(x, y)") pairs],
    [#kg("reversed")#c("(sequence)")], [#c("x") in reverse order],
  )
  To view the contents of an iterator, place the items into a #sub[container] with #kg("list"), #kg("tuple"), or #kg("sorted").
  #py(```
  def double(x):
      print('***', x, '=>', 2*x, '***')
      return 2*x
  ```)
  #two(cols: (auto, 1fr), gap: 8pt)[
    #py(```
    >>> s = [3, 4, 5]
    >>> doubled = map(double, s)
    >>> next(doubled)
    *** 3 => 6 ***
    6
    ```)
  ][
    #py(```
    >>> list(doubled)
    *** 4 => 8 ***
    *** 5 => 10 ***
    [8, 10]
    ```)
  ]
  A function that iterates over its argument more than once does not work on an iterator, such as a #kg("map") object:
  #py(```
  def average(s):
      return sum(s) / len(list(s))
  ```)
  #py(```
  >>> average([3, 4, 5, 6])
  4.5
  >>> average(map(lambda x: x * x, [3, 4, 5, 6]))
  ZeroDivisionError
  ```)

  When the #c("average") function above is called on a #c("map") object, #kg("sum(s)") takes every item, so #kg("len(list(s))") is 0.
]

#sec[The all & any Functions Stop Early][
  #grid(columns: (auto, 1fr), column-gutter: 5pt,
    [#kg("all")#c("(iterable)")], [#c("True") if every value is a true value#[;] returns as soon as it reaches a #sub[false] value],
    [#kg("any")#c("(iterable)")], [#c("True") if some value is a true value#[;] returns as soon as it reaches a #sub[true] value],
  )
  #grid(columns: (auto, 1fr), column-gutter: 6pt, align: horizon,
    py(```
    >>> x = all(map(print, range(-3, 3)))
    -3
    >>> x
    False
    ```),
    note(tail: left)[Only #c("-3") is printed],
  )
  - #kg("print(-3)") displays #c("-3") and returns #c("None").
  - #c("None") is a false value, so #kg("all") returns #c("False") without checking any more values.
  - The #kg("map") iterator is lazy, so it never calls #kg("print") on #c("-2").
]

// #####################################################################
//                            PART 2 — SQL
// #####################################################################

// ============================== TABLES =============================
#sec[#box(fill: CFILL, outset: (x: 1.5pt, y: 1.2pt), radius: 1.5pt)[SQL] #h(3pt) Tables & Databases][
  #align(center, fig(192, 50, {
    let w = (36, 38, 50)
    dtable(2, 9, w, ("Latitude", "Longitude", "Name"),
      (("38", "122", "Berkeley"), ("42", "71", "Cambridge"), ("45", "93", "Minneapolis")), rh: 9.2, sz: 6)
    let dot = (paint: DOT, thickness: 0.5pt, dash: (0.8pt, 0.8pt))
    rect-at(0.5, 26.9, 127.5, 37.1, stroke: dot, radius: 2pt)
    rect-at(76, 7.5, 127, 47.3, stroke: (paint: rgb("#c9a227"), thickness: 0.5pt, dash: (0.8pt, 0.8pt)), radius: 2pt)
    att(2, 5, [A #sub[table] has columns and rows])
    place(top + left, dx: 135pt, dy: 0pt, box(width: 56pt, note(tail: left)[A #sub[column] has a name and a type]))
    place(top + left, dx: 135pt, dy: 21pt, box(width: 56pt, note(tail: left)[A #sub[row] has a value for each column]))
  }))
  - A table (#sub[relation]) holds rows.
  - Databases are a #sub[single source of truth] that keep data #sub[valid]: Atomicity, Consistency, Isolation, Durability.
  - SQL is #sub[declarative]: a query describes the #sub[result]. The database decides #sub[how] to compute it (e.g., using an #sub[index]).
]

// ============================= WRITING =============================
#sec[Writing SELECT Statements][
  Describe the output table:
  #enum(numbering: "1)",
    [Determine which existing rows are needed to express the result (#s("FROM") & #s("WHERE"))],
    [Form groups and determine which groups should appear as output rows (#s("GROUP BY") & #s("HAVING"))],
    [Format the output rows (#s("SELECT"))])
  #block(text(fill: rgb("#6b3fa0"))[
    #sub[SELECT:] Values each output row contains (and column labels) \
    #ind(2)#sub[FROM:] Source of input rows \
    #ind(2)#sub[WHERE:] Which input rows \
    #ind(2)#sub[GROUP BY:] Form output rows \
    #ind(2)#sub[HAVING:] Which output rows
  ])
]

// ============================== SELECT =============================
#sec[SELECT & JOIN][
  // The dotted outline and its tail show that [columns] can be any list of expressions.
  #block(width: 100%, below: 3pt, {
    set text(size: 0.88em)
    let x(col) = col * 0.602 * 0.88 * BASE / 1pt
    sq("       ⟦[expression] AS [name], [expression] AS [name], ...⟧")
    sq("SELECT [columns] FROM [table] WHERE [condition] ORDER BY [order];")
    pline((x(10.5), 6.3), (x(11.5), 8.5), (x(12.5), 6.3), stroke: 0.5pt + DOT)
  })
  Tables #text(weight: "bold", fill: JA)[A] & #text(weight: "bold", fill: JB)[B] are #emph[joined] by #sub(s("JOIN")) (or a comma) to form a new table that pairs every combination of #text(fill: JA)[an #sub[A] row] & #text(fill: JB)[a #sub[B] row]. #s("ON") keeps only pairs where #s("[condition]") is true.

  A join often has some conditions for matching up the rows of two (or more) tables.
  #grid(columns: (auto, auto), column-gutter: 5pt,
    [#sub[titles] #rtab(size: 1.05em, ("tconst", "title", "year"), ("tt583", "Mary Poppins", "1964"), ("tt142", "KPop Demon Hunters", "2025"), ("tt581", "Goldfinger", "1964"))],
    [#sub[ratings] #rtab(size: 1.05em, ("tconst", "averageRating"), ("tt583", "7.8"), ("tt142", "7.6"))],
  )
  #sq(```
  SELECT * FROM titles JOIN ratings
    ON titles.tconst = ratings.tconst;
  ```)
  #rtab(size: 1.05em, ("tconst", "title", "year", "tconst", "averageRating"),
    ("tt583", "Mary Poppins", "1964", "tt583", "7.8"),
    ("tt142", "KPop Demon Hunters", "2025", "tt142", "7.6"))
]
// The rest of SELECT & JOIN is a separate block so that it can start the next column.
#sec(rule: false)[][
  #sub[Explicit join syntax:] Use #s("FROM [table] JOIN [table] ON [condition]")
  #sq(```
    SELECT title, averageRating FROM titles JOIN ratings
      ON titles.tconst=ratings.tconst LIMIT 3;
  ```)
  #sub[Implicit join syntax:] Use a comma (or just #s("JOIN")) and put all conditions in the #s("WHERE") clause
  #sq(```
    SELECT title, averageRating FROM titles, ratings
      WHERE titles.tconst=ratings.tconst LIMIT 3;
  ```)
  Leaving out the #s("ON") or #s("WHERE") clause is allowed and creates all pairs of rows.

  A table can be joined by itself to compare one row to another row. Aliases are required.

  E.g., create a table of remakes: two movies that have the same title
  #sq(```
    SELECT old.title, old.year AS first, new.year AS second
      FROM titles AS old JOIN titles AS new
        ON old.title=new.title AND old.year < new.year;
  ```)
]

#sec[Arithmetic, ORDER BY, and LIMIT][
  - Operators: #s("+ - * / %") #s("= (==) != (<>) < <= > >=") #box[#s("AND OR NOT") #s("||")]
  - #sub[Integer division truncates]: #s("7 / 2") is #c("3"), but #box[#s("7.0 / 2") is #c("3.5").]
  - #s("LIMIT n") keeps the first #c("n") rows (usually with #s("ORDER BY")).
  #sq(```
  -- a new table with the 5 oldest movie titles and years
  CREATE TABLE oldest AS
    SELECT title, year FROM titles ORDER BY year LIMIT 5;
  -- runtime in hours of the 20 longest movies
  SELECT title, runtime / 60.0 FROM titles
    ORDER BY runtime DESC LIMIT 20;
  ```)
]

#sec[Strings][
  #sq(size: 0.97em, ```
  sqlite> SELECT "hello," || " world";
  hello, world
  sqlite> SELECT title FROM titles WHERE title LIKE "%dog%";
  Reservoir Dogs
  Isle of Dogs
  ```)
  #s("[expression] LIKE [pattern]") (#sub[case-insensitive]): #c("%") matches any number of characters.
]

// ============================ AGGREGATION ===========================
#sec[Groups: GROUP BY & HAVING][
  Rows in a table can be grouped, and aggregation is performed on each group
  #sq("SELECT [columns] FROM [table]")
  #v(-1.5pt)
  #sq("  ⟦GROUP BY [expression]⟧ ⟦pur:HAVING [expression]⟧;")
  #v(1.5pt)
  #grid(columns: (auto, auto), column-gutter: 4pt,
    note(tail: top, size: 0.92em)[One output row for each \ unique value of #sub[expression]],
    note(tail: top, size: 0.92em)[Only keep groups for \ which #sub[expression] is true])
  An #sub[aggregate function] in the #s("[columns]") clause computes a value from a group of rows (or all rows, if there are no groups):
  - #s("COUNT(*)"): number of rows in a group
  - #s("MAX([expression])"): largest value of #s("[expression]") for any row in a group (also #fn("MIN"), #fn("SUM"), & #fn("AVG"))
  - #fn("AVG") gives a decimal even for integer columns.
  #sq(```
  SELECT category, COUNT(*) AS total
    FROM principals GROUP BY category;
  ```)
  #sub[principals]
  #align(center, fig(192, 53, {
    dtable(0, 0.5, (37, 31, 37), ("nconst", "category", "character"),
      (("nm0701012", "actor", "The Woman"), ("nm0001067", "actor", "The Child"), ("nm0375609", "actor", "Maria"),
       ("nm0000122", "director", "\\N"), ("nm0003638", "director", "\\N")), rh: 8.6, sz: 6, colors: (JA, JA, JA, JB, JB))
    dtable(142.5, 14, (31, 18), ("category", "total"), (("actor", "3"), ("director", "2")), rh: 8.6, sz: 6, colors: (JA, JB))
    // A bracket beside each group's rows (from y0 to y1), with an arrow to its output row.
    for (y0, y1, ty, color) in ((10, 34, 26.9, JA), (36, 51.2, 35.5, JB)) {
      pline((107, y0), (109.5, y0), (109.5, y1), (107, y1), stroke: 0.6pt + color)
      arrow((109.5, (y0 + y1) / 2), (141, ty), color: color, width: 0.6, dash: (1.2pt, 1.2pt))
    }
  }))
  #sq(```
  -- actors who played more than 15 roles
  SELECT nconst, COUNT(*) FROM principals
    WHERE category = "actor"    -- drop rows
    GROUP BY nconst
    HAVING COUNT(*) > 15;       -- drop groups
  ```)
]


#sec[Example: JOIN & GROUP BY][
  The #s("finals") table has a row for each #s("hall") where a #s("course") holds its final. The #s("sizes") table has a row for each #s("room") with its number of #s("seats"). For each course with a final in at least two rooms, give its total number of seats. #gr[(Spring 2023 Final, Lecture 25)]
  #grid(columns: (auto, auto, 1fr), column-gutter: 5pt,
    [#sub[finals] #rtab(("hall", "course"), ("RSF", "C88C"), ("Wheeler", "C88C"), ("RSF", "C8"), ("Wheeler", "C8"), ("Morgan", "C8"), ("RSF", "C104"), ([...], [...]))],
    [#sub[sizes] #rtab(("room", "seats"), ("RSF", "900"), ("Wheeler", "700"), ("Morgan", "100"), ([...], [...]))],
    [],
  )
  #sq(```
  SELECT course, SUM(seats) AS seats
    FROM finals, sizes WHERE hall=room -- join
    GROUP BY course                    -- groups
    HAVING COUNT(*) > 1;               -- 2+ rooms
  ```)
  #grid(columns: (auto, 1fr), column-gutter: 6pt, align: horizon,
    rtab(("course", "seats"), ("C100", "1240"), ("C8", "1700"), ("C88C", "2700")),
    [Each joined row pairs a final's hall with that room's size. #s("COUNT(*)") is the number of rooms for the course#[;] #c("C104") uses only RSF, so its group is dropped.],
  )
]

// #####################################################################
//                  PART 3 — RECURSION & MUTATION EXAMPLES
// #####################################################################

// ======================= TREES: TRACK ANCESTORS =====================
#sec[Tree Example: Pass Information Down a Tree][
  To answer a question about a node that depends on its #sub[ancestors], create a helper function with an extra argument that holds the information needed lower down the tree. For example, #kg("bigs") counts the nodes whose labels are larger than all of their ancestors' labels#[;] #kg("x") is the largest label among #kg("a")'s ancestors.
  #py(size: 0.86em, ```
  def bigs(t: Tree[int]) -> int:
      def f(a: Tree[int], x: int) -> int:
          if a.label > x:
              return 1 + sum(
                  [f(b, a.label) for b in a.branches])
          else:
              return sum([f(b, x) for b in a.branches])
      return f(t, t.label - 1)  # the root always counts
  ```)
  #py(```
  >>> a = Tree(1, [Tree(4, [Tree(4), Tree(5)]),
  ...              Tree(3, [Tree(0, [Tree(2)])])])
  >>> bigs(a)
  4
  ```)
  #grid(columns: (auto, 1fr), column-gutter: 8pt, align: horizon,
    fig(54, 48, {
      let N = (r: (27, 5), a: (13, 17), b: (41, 17), a1: (5, 29), a2: (21, 29), b1: (41, 29), b11: (41, 41))
      for (p, q) in (("r","a"),("r","b"),("a","a1"),("a","a2"),("b","b1"),("b1","b11")) { pline(N.at(p), N.at(q), stroke: 0.4pt) }
      for (k, v, big) in (("r","1",true),("a","4",true),("b","3",true),("a1","4",false),("a2","5",true),("b1","0",false),("b11","2",false)) {
        let (x, y) = N.at(k)
        place(top + left, dx: (x - 5) * 1pt, dy: (y - 5) * 1pt, circle(radius: 5pt,
          fill: if big { CFILL } else { white }, stroke: 0.4pt,
          align(center + horizon, text(size: 5pt, top-edge: "cap-height", bottom-edge: "baseline", v))))
      }
    }),
    text(fill: GREY)[Highlighted: the 4 nodes larger than all of their ancestors.],
  )
]

// ======================= MUTATION: NESTED LISTS ======================
#sec[List Example: Mutate a Nested List][
  #kg("deep_map") replaces every non-list item #kg("x") of a nested list with #kg("f(x)"). It assigns to #kg("s[i]"), does not create any lists, and returns #c("None").
  #py(```
  def deep_map(f, s: list) -> None:
      for i in range(len(s)):
          if type(s[i]) == list:
              deep_map(f, s[i])
          else:
              s[i] = f(s[i])
  ```)
  #py(```
  >>> six = [1, 2, [3, [4], 5], 6]
  >>> inner = six[2]
  >>> deep_map(lambda x: x * x, six)
  >>> six
  [1, 4, [9, [16], 25], 36]
  >>> inner is six[2]  # not a new list
  True
  ```)
]
