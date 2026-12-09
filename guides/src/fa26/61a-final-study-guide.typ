// =====================================================================
//  CS 61A Final Study Guide — Typst source (preamble)
// ---------------------------------------------------------------------
//  Same conventions as the Midterm 2/3 guide:
//  • Pages flow in 3 columns. Each topic is a #sec[Title][...] block.
//  • #py(```...```) Python / REPL, #gl(```...```) Gleam, #sq(```...```) SQL.
//    In #sq, lines starting with "sqlite>" get an orange prompt and the other
//    lines of that block print grey (query output).
//    Inside code, ⟦...⟧ draws a dotted blue outline; ⟦yel:...⟧ ⟦red:...⟧
//    ⟦grn:...⟧ ⟦blu:...⟧ highlight.
//  • #g("...") / #s("...") inline Gleam / SQL code.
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

// Gleam: keywords green, Types/Variants magenta, calls blue.
#let GLEAM = bytes(```
%YAML 1.2
---
name: Gleam
file_extensions: [gleam]
scope: source.gleam
contexts:
  main:
    - match: '//.*$'
      scope: comment.line.gleam
    - match: '"'
      push: str
    - match: '\b(fn)\s+([a-z_][a-z0-9_]*)'
      captures:
        1: keyword.control.gleam
        2: entity.name.function.gleam
    - match: '\b(case|let|fn|pub|type|import|use|if|as|assert|echo|todo|panic|const|opaque)\b'
      scope: keyword.control.gleam
    - match: '\b(True|False|Nil)\b'
      scope: constant.language.gleam
    - match: '\b[A-Z][A-Za-z0-9_]*\b'
      scope: entity.name.class.gleam
    - match: '\b[0-9][0-9_]*(\.[0-9]+)?\b'
      scope: constant.numeric.gleam
    - match: '\b[a-z_][a-z0-9_]*(?=\()'
      scope: meta.function-call.generic.gleam
  str:
    - meta_scope: string.quoted.gleam
    - match: '\\.'
    - match: '"'
      pop: true
```.text)

#let PYSYN = bytes(```
%YAML 1.2
---
name: Py61A
file_extensions: [py61a]
scope: source.py61a
contexts:
  main:
    - match: '#.*$'
      scope: comment.line.python
    - match: '"'
      push: dq
    - match: "'"
      push: sq
    - match: '\b(def)\s+([A-Za-z_][A-Za-z0-9_]*)'
      captures:
        1: keyword.control.python
        2: entity.name.function.python
    - match: '\b(import|from|def|return|if|elif|else|for|while|in|not|and|or|is|class|lambda|yield|try|except|raise|with|as|assert|pass|break|continue)\b'
      scope: keyword.control.python
    - match: '\b(True|False|None)\b'
      scope: constant.language.python
    - match: '\b[0-9]+(\.[0-9]+)?\b'
      scope: constant.numeric.python
    - match: '\b[A-Za-z_][A-Za-z0-9_]*(?=\()'
      scope: meta.function-call.generic.python
  dq:
    - meta_scope: string.quoted.double.python
    - match: '\\.'
    - match: '"'
      pop: true
  sq:
    - meta_scope: string.quoted.single.python
    - match: '\\.'
    - match: "'"
      pop: true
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
      [CS 61A Final Study Guide]))
    for x in (205.5pt, 406.5pt) { place(top + left, line(start: (x, 30pt), end: (x, 783pt), stroke: 0.4pt)) }
  })
#set columns(gutter: 9pt)
#set text(font: MONO, size: BASE, top-edge: 0.92em, bottom-edge: -0.27em, hyphenate: false)
#set par(leading: 0pt, spacing: 3pt, justify: false)
#set block(spacing: 3pt)
#set smartquote(enabled: false)
#set raw(theme: THEME, syntaxes: (GLEAM, SQLSYN, PYSYN))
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
#let g(s) = raw(s, lang: "gleam")          // inline Gleam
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
// Part title (e.g., Gleam, SQL): same shaded style as a key section title.
#let part(title) = block(sticky: true, below: 4pt,
  box(fill: CFILL, outset: (x: 1.5pt, y: 1.2pt), radius: 1.5pt, text(weight: "bold", title)))
#let two(a, b, cols: (1fr, 1fr), gap: 5pt) = grid(columns: cols, column-gutter: gap, a, b)
// A section spanning columns 1 and 2 at the bottom of the page. Use it in
// column 2: it is placed over the bottom of columns 1 and 2 (covering the
// column rule between them), then the flow moves on to column 3. The columns
// above it must leave room for it. `raise` lifts it off the page bottom.
#let span2(title, body, raise: 0pt) = {
  place(bottom + left, dx: -201pt, dy: -raise, block(width: 393pt, fill: white, outset: (bottom: raise), {
    set align(top + left)  // place(bottom) would otherwise bottom-align grid cells
    block(above: 0pt, below: 3.5pt, line(length: 100%, stroke: 0.4pt))
    block(below: 4pt, text(weight: "bold", title))
    body
  }))
  colbreak()
}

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
#let gl(src, bold: false, size: 1em) = codeblock(src, lang: "gleam", bold: bold, size: size)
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
// A Gleam type with an example to the left of each variant: rows are (example, variant)
// pairs, and the type's name is bold. Positions are (column, row), counting characters and
// lines (each `pitch` tall) from 0. `extra` takes functions to place content and draw dotted lines at positions.
#let typefig(title, name, rows, height: auto, pitch: 1.3em, size: 0.9em, ..extra) = {
  set text(size: size)
  show regex("\b" + name + "\b"): set text(weight: "bold")
  let tcol = 22  // column where the type starts
  let at(col, row) = (col * 0.602em, row * pitch)
  let put(col, row, body) = place(top + left, dx: at(col, row).at(0), dy: at(col, row).at(1), body)
  let join(..pts) = context pline(..pts.pos().map(p => at(..p).map(v => v.to-absolute() / 1pt)),
    stroke: (paint: DOT, thickness: 0.5pt, dash: (0.8pt, 0.8pt)))
  let example(body) = box(width: tcol * 0.602em, align(right, body))
  let n = rows.len()
  block(width: 100%, height: (if height == auto { n + 1.9 } else { height }) * pitch, {
    put(-1, 0, example(sub(title)))
    put(tcol, 0, gl("pub type " + name + " {"))
    for (i, (e, v)) in rows.enumerate() {
      put(-1, i + 1, example(gl(e)))
      put(tcol + 2, i + 1, gl(v))
    }
    put(tcol, n + 1, gl("}"))
    for f in extra.pos() { f(put, join) }
  })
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
//                     PART 1 — GLEAM & INTERPRETERS
// #####################################################################

// ============================ GLEAM BASICS ==========================
#part[Gleam]
#sec(rule: false)[][
  #sub[Functional programming:] programs are data definitions and pure functions that generate data.

  The bodies of Gleam functions are all #sub[expressions].

  Types of expression:
    - #box(width: 70pt)[Literal expressions:] #g("2")#h(8pt)#g("3.3")#h(8pt)#g("True")#h(8pt)#g("\"Hello\"")
    - #box(width: 70pt)[Call expressions:] #g("f(2, 3)")
    - #box(width: 70pt)[Let expressions:] #g("let x = 4")
    - #box(width: 70pt)[Echo expressions:] #g("echo x")
    - Case expressions:
      #two(cols: (auto, 1fr), gap: 12pt)[
        #gl(```
        case x > 3 {
          True -> "big"
          False -> "not big"
        }
        ```)
      ][
        #gl(```
        case x {
          3 -> "three"
          4 -> "four"
          _ -> "not three or four"
        }
        ```)
      ]

  #sub[No #kg("return") in Gleam.] Instead of multiple #kg("return") statements, Gleam returns the value of a #g("case"):
  #two(cols: (auto, 1fr), gap: 18pt)[
    #sub[Python]
    #py(size: 0.94em, ```
    def fib(n):
        if n == 0:
            return 0
        elif n == 1:
            return 1
        else:
            return fib(n-2) + fib(n-1)
    ```)
  ][
    #sub[Gleam]
    #gl(size: 0.94em, ```
    fn fib(n) {
      case n {
        0 -> 0
        1 -> 1
        _ -> fib(n-2)
             + fib(n-1)
      }
    }
    ```)
  ]
  All Gleam values are #sub[immutable]. There are #sub[no] #kg("for")/#kg("while") statements, so recursion is required to iterate:
  // Matching lines of the two versions are side by side, joined by dashed lines. In `at`,
  // columns and rows count characters and lines of the code, from 0.
  #{
    set text(size: 0.92em)
    let at(col, row) = (col * 0.602em, row * 1.19em)
    let gcol = 36.5  // column where the Gleam code starts
    let dash(row, from, to) = place(top + left, line(start: at(from, row + 0.55), end: at(to, row + 0.55),
      stroke: (paint: DOT, thickness: 0.4pt, dash: (1pt, 1pt))))
    let down(from, to) = context {
      let (a, b) = (at(gcol + from, 2.05), at(gcol + to, 3.0)).map(p => p.map(v => v.to-absolute() / 1pt))
      arrow(a, b, color: DOT, width: 0.4)
    }
    block(sub[Python] + h((gcol - 6) * 0.602em) + sub[Gleam])
    block(width: 100%, {
      place(top + left, dy: 1.19em, py(```
      def sum_first(n):
          k = 1
          total = 0
          while k <= n:
              k, total = k + 1, total + k

          return total
      ```))
      dash(4, 17.5, gcol + 1.5)
      dash(5, 35.5, gcol + 3.5)
      dash(7, 16.5, gcol + 3.5)
      down(14.5, 15.5)
      down(17.5, 20)
      pad(left: gcol * 0.602em, gl(```
      fn sum_first(n) {
        sum_from(n, 1, 0)
      }
      fn sum_from(n, k, total) {
        case k <= n {
          True -> sum_from(n,
              k + 1, total + k)
          False -> total
        }
      }
      ```))
    })
  }

  Types are #sub[Capitalized]: #g("Int"), #g("Float"), #g("Bool"), #g("String"), #g("List(Int)"). The compiler checks types before running (unlike Python's type hints): a mismatch won't compile.
  #gl(```
  pub fn sum_squares(x: Int, y: Int) -> Int {
    x * x + y * y
  }
  pub fn main() {
    echo sum_squares(3, 4)  // 25
  }
  ```)

  #g("echo") displays a value. It also evaluates to that value.

  Built-in operators are used for specific types, except for #g("==") and #g("!="), which can be used to compare any two values that have the same type for equality.

  #text(size: 0.94em, grid(columns: (auto, auto, 1fr), column-gutter: 5pt, row-gutter: 1.5pt,
    [Int], [#g("+ - * / %  < <= > >=")], gr[e.g., #g("7 / 2 == 3")],
    [Float], [#g("+. -. *. /.  <. <=. >. >=.")], gr[e.g., #g("7.0 /. 2.0 == 3.5")],
    [Any type], [#g("== !=")], gr[compare for equality],
    [Bool], [#g("&&") #g("||") #g("!")], gr[and, or, not],
    [String], [#g("<>")], gr[concatenate strings],
  ))

  *Arithmetic*: #g("1 + 1.0") is a #sub[compile error]: Int and Float don't mix. #g("1 + float.round(1.0)") evaluates to 2.

  *Division*: Int #g("/") truncates toward zero (Python's #c("-7 // 2") is #c("-4"), but Gleam's #c("-7 / 2") is #c("-3")); #g("1 / 0") is #g("0").

  *Logic*: Only #g("Bool") values #g("True") and #g("False") can be used with #g("&&"), #g("||"), #g("!"), and #g("if") guards in #g("case") expressions.  #g("&&") and #g("||") short-circuit and always return a #g("Bool").
]

#sec[Higher Order Functions][
  - An #sub[anonymous function] can be created with #g("fn"): #box[#g("fn(x, y) { x + y }")#ind(3)or#ind(3)#g("fn() { 5 }")]
  - A #sub[function type] can be declared with #g("fn"): #box(g("fn(Int, Int) -> Int"))
  // The callout is centered above the outlined type, which is centered 32 characters in.
  #block(below: 5pt, box(width: 64 * 0.602em, align(center,
    note(tail: bottom)[A function type for a one-\ argument function of integers])))
  #gl(```
  fn make_adder(n: Int) -> ⟦fn(Int) -> Int⟧ {
    fn(k) { n + k }
  }
  ```)
  Calling #g("make_adder") returns a function, which can be called to add 3 and 4: #g("make_adder(3)(4)") evaluates to 7.
]

#sec[Let & Blocks][
  #g("let") #ph("<name>") #c("=") #ph("<expr>") binds a name for the lines after it. Each #g("let") introduces a #sub[new scope] (equivalent to a new local frame).

  // Each rounded box on the left is the same scope as the matching one on the right. The
  // square boxes mark a let's name and value.
  #fig(192, 64, {
    set text(size: 5.2pt)
    let cw = 5.2 * 0.602  // width of a character
    let code(x, y, t) = att(x, y, g(t))
    let scope(x0, y0, x1, y1) = rect-at(x0, y0, x1, y1, radius: 2.5pt, stroke: 0.4pt + DOT)
    let mark(x, y, from, n) = rect-at(x + from * cw - 0.6, y - 5, x + (from + n) * cw + 0.6, y + 1.7, stroke: 0.4pt + DOT)
    // left: let
    scope(4.5, 9.2, 59, 38.9)
    scope(6.3, 18.5, 57.2, 37.3)
    scope(8, 27.6, 45, 35.8)
    code(0, 5.5, "fn sum_squares(x, y) {")
    code(9.5, 15.5, "let x2 = x * x")
    mark(9.5, 15.5, 4, 10)
    code(9.5, 24.5, "let y2 = y * y")
    mark(9.5, 24.5, 4, 10)
    code(9.5, 33.5, "x2 + y2")
    code(0, 45, "}")
    // middle
    place(top + left, curve(fill: CFILL, stroke: 0.5pt + CSTROKE, curve.move(P(66, 17)), curve.line(P(108, 17)),
      curve.line(P(116, 25.5)), curve.line(P(108, 34)), curve.line(P(66, 34)), curve.close()))
    ctext(66, 111, 24, text(fill: CTEXT)[is equivalent])
    ctext(66, 111, 30.5, text(fill: CTEXT)[to])
    // right: nested function calls
    let X = 122
    scope(X + 4.5, 9.2, X + 46, 54.4)
    scope(X + 12.5, 18.5, X + 43.5, 45.2)
    scope(X + 18, 27.6, X + 41.5, 35.8)
    code(X, 5.5, "fn sum_squares(x, y) {")
    code(X + 7, 15.5, "fn(x2) {")
    mark(X + 7, 15.5, 3, 2)
    code(X + 14.5, 24.5, "fn(y2) {")
    mark(X + 14.5, 24.5, 3, 2)
    code(X + 19, 33.5, "x2 + y2")
    code(X + 14.5, 42.5, "}(y * y)")
    mark(X + 14.5, 42.5, 2, 5)
    code(X + 7, 51.5, "}(x * x)")
    mark(X + 7, 51.5, 2, 5)
    code(X, 61, "}")
  })

  A #g("let") does not affect a function defined before it.

  #two(cols: (58pt, 1fr), gap: 5pt)[
    #sub[Python:]
    #py(```
    >>> x = 3
    >>> f = lambda: x
    >>> x = 4
    >>> f()
    4
    ```)
  ][
    #sub[Gleam:]
    #gl(```
    pub fn main() {
      let x = 3
      let f = fn() { x }
      ⟦let x = 4⟧
      echo f()  // 3
    }
    ```)
    // Compiler warning, level with let x = 4 (the fourth line).
    #let y = 4.5 * 1.19 * BASE + 3pt  // + the "Gleam:" label line and block spacing
    #place(top + left, line(start: (11.4 * 0.602 * BASE, y), end: (66pt, y), stroke: (paint: DOT, thickness: 0.5pt, dash: (0.8pt, 0.8pt))))
    #place(top + left, dx: 70pt, dy: y - 11pt, box(height: 22pt, align(horizon,
      note(tail: left, size: 0.92em)[#sub[Compiler warning:]\ This variable is\ never used])))
  ]
  A #sub[block] #c("{ ... }") evaluates to its #sub[last expression]. A #g("let") inside a block isn't visible outside it. Blocks also group arithmetic: Gleam uses #c("{ }"), not #c("( )") for this.
  #gl(```
  pub fn quadratic(x: Int, a: Int, b: Int, c: Int) -> Int {
    let ax2 = {
      let x2 = x * x
      a * x2
    }
    ax2 + b * x + c  // ax2 is in scope here, x2 is not
  }
  let celsius = { fahrenheit - 32 } * 5 / 9
  ```)
]

// ============================== CASE ===============================
#sec[Case Expressions][
  Evaluates to the body of the #sub[first arm whose pattern matches] the subject. The compiler requires the arms to cover #sub[every possible value] of the expression after #g("case").
  #two(cols: (1fr, 1fr), gap: 4pt)[
    #gl(```
    case n {
      _ if n < 0 -> "Negative"
      0 -> "None"
      1 -> "One"
      2 | 3 | 4 -> "Few"
      _ -> "Many"
    }
    ```)
  ][
    - #g("_") matches anything
    - a lowercase name matches anything
    - #g("if") adds a #sub[guard]: the arm is used only if its pattern matches #sub[and] the guard is #g("True")
    - #g("p1 | p2") matches either pattern
  ]
  A case expression can have #sub[multiple subjects]:
  #block(width: 100%, {
    gl(```
    case ⟦x, y⟧ {
      0, 0 -> "Both are zero"
      0, _ -> "First is zero"
      _, 0 -> "Second is zero"
      _, _ -> "Neither is zero"
    }
    ```)
    // Callout for the outlined subjects, to the right of the arms.
    let y = 0.5 * 1.19 * BASE / 1pt
    pline((11.6 * 0.602 * BASE / 1pt, y), (138, y), (138, 8), stroke: (paint: DOT, thickness: 0.5pt, dash: (0.8pt, 0.8pt)))
    place(top + left, dx: 98pt, dy: 12pt, box(width: 80pt, align(center,
      note(tail: top, size: 0.92em)[Patterns match\ combinations of a value\ for x and a value for y])))
  })
]

// ============================== LISTS ==============================
#sec[Lists][
  Gleam lists are #sub[linked lists] (like Python's #c("Link")): #g("[first, ..rest]") is like #c("Link(first, rest)") and #g("[]") is like #c("()"). All items in a list must have the #sub[same type].
  - #g("[]") is empty.
  - #g("[1, 3, ..s]") puts #c("1, 3") in front of list #c("s").
  - #sub[No] #c(".first"), #c(".rest"), or indexing: use #sub[list patterns].
  #gl(```
  case s {
    [] -> "Empty"
    [1] -> "Just 1"
    [4, ..] -> "Starts with 4"
    [a, b] if a < b -> "Two, increasing"
    [_, _] -> "Two elements"
    [first, ..rest] -> "first is an item, rest is a list"
  }
  ```)
  #sub[Useful functions] (#g("import gleam/list") and #g("gleam/int")):
  #grid(columns: (auto, 1fr), column-gutter: 5pt, row-gutter: 1.2pt,
    [#g("list.map(xs, f)")], [apply #c("f") to each value],
    [#g("list.filter(xs, keep)")], [values where #c("keep") is #g("True")],
    [#g("list.append(xs, ys)")], [join two lists],
    [#g("list.length(xs)")], [length of list],
    [#g("list.zip(xs, ys)")], [list of #g("#(x, y)") pairs],
    [#g("int.sum(xs)")], [add up a list of #g("Int")s],
    [#g("int.absolute_value(n)")], [#c("|n|")],
    [#g("int.to_string(n)")], [#c("String") of an #c("Int")],
  )
]

#span2(raise: 2 * 1.19 * BASE)[List Examples][
  #two(cols: (192pt, 192pt), gap: 9pt, gl(```
  /// Add up the numbers in s
  fn sum_list(s: List(Int)) -> Int {
    case s {
      [] -> 0
      [first, ..rest] -> first + sum_list(rest)
    }
  }
  sum_list([2, 4, 6])  // 12

  /// Double each odd number in s; drop the evens
  fn double_all_odds(s: List(Int)) -> List(Int) {
    let odds = list.filter(s, fn(x) { x % 2 != 0 })
    list.map(odds, fn(x) { 2 * x })
  }
  double_all_odds([1, 2, 3, 4, 5])  // [2, 6, 10]
  ```), gl(```
  /// s and t are equal, or one is a prefix of the other
  fn matches(s: List(a), t: List(a)) -> Bool {
    case s, t {
      [x, ..s_rest], [y, ..t_rest] ->
        x == y && matches(s_rest, t_rest)
      _, _ -> True
    }
  }
  matches([1, 2], [1, 2, 3])  // True
  matches([1, 2], [1, 3])     // False

  /// Remove up to the first n items of s
  fn drop(s: List(a), n: Int) -> List(a) {
    case n, s {
      0, _ -> s
      _, [] -> []
      _, [_, ..rest] -> drop(rest, n - 1)
    }
  }
  drop([5, 6, 7], 2)  // [7]
  ```))
]

// ============================== RESULTS =============================
#sec[Results][
  #sub[Value-based error handling:] instead of raising errors, a function returns a #g("Result(value, error)"): #linebreak()
  #g("Ok(value)") for success or #g("Error(error)") for failure.

  To process a result, write:
  #gl(```
  case some_expression_that_evaluates_to_a_result {
    Ok(...) -> ...
    Error(...) -> ...
  }
  ```)
  #g("Nil") is a value that holds no information.
  #gl(```
  fn nth(s: List(a), n: Int) -> Result(a, Nil) {
    case s, n {
      [], _ -> Error(Nil)
      _, _ if n < 0 -> Error(Nil)
      [x, ..], 0 -> Ok(x)
      [_, ..rest], _ -> nth(rest, n - 1)
    }
  }
  ```)
]

// =============================== DICTS ==============================
#sec[Dicts][
  #g("Dict")s (#g("import gleam/dict.{type Dict}")) are #sub[immutable].
  #grid(columns: (auto, 1fr), column-gutter: 5pt, row-gutter: 1.2pt,
    [#g("dict.new()")], [empty dict],
    [#g("dict.insert(d, k, v)")], [a #sub[new] dict: #c("d") plus #c("k") → #c("v")],
    [#g("dict.get(d, k)")], [#g("Ok(v)") or #g("Error(Nil)")],
    [#g("dict.from_list(pairs)")], [dict from #g("#(k, v)") pairs],
  )
]

// ======================== ALGEBRAIC DATA TYPES =====================
#sec[Algebraic Data Types][
  A type (such as #g("Contact")) has a name and a list of variants. Each variant (such as #g("EmailOnly")) has a list of fields that must have types and optionally have names.
  #gl(```
  pub type Contact {
    EmailOnly(email: String)
    PhoneOnly(phone: Int)
    Both(email: String, phone: Int)
  }
  pub type User {
    User(name: String, contact: Contact)
  }
  ```)

  A value of a type is called a #sub[record], and is created using a variant: #g("EmailOnly(\"oski@berkeley.edu\")").

  A #sub[record update] #g("Both(..c, phone: 5551234)") for an existing #g("Both") record #g("c") creates a new #g("Both") record with the same fields as #c("c"), except that #c("phone") is updated to 5551234.

  A #kg("case") pattern gives local names (such as #g("e") below) to the fields of each variant:
  #gl(```
  pub fn contact(user: User) -> String {
    case user.contact {
      EmailOnly(e) | Both(e, _) -> "mailto:" <> e
      PhoneOnly(n) -> "tel:" <> int.to_string(n)
    }
  }
  contact(User("Oski", EmailOnly("oski@berkeley.edu")))
  // "mailto:oski@berkeley.edu"
  ```)
  - #g("EmailOnly(..) as c -> \"mailto:\" <> c.email") names the whole record #c("c"), so its attributes can be accessed through dot expressions. The #c("..") matches any fields.
  - #g("user.contact.email") is #sub[not allowed] because #c("user.contact") may not have an #c("email") field; #g("PhoneOnly") doesn't have one.

  Lowercase names in type definitions are type variables.
]

#sec[Type Example: Nested Lists][
  A nested list of integers is a list containing integers and nested lists of integers.
  #gl(```
  pub type NestedList(a) = List(Nested(a))
  pub type Nested(a) {
    Sublist(NestedList(a))
    Item(a)
  }
  pub fn sum_nested(s: NestedList(Int)) -> Int {
    int.sum(list.map(s, fn(x) {
      case x {
        Sublist(t) -> sum_nested(t)
        Item(a) -> a
      }
    }))
  }
  ```)
]

// ============================ RECURSION ============================
#sec[Tail Recursion][
  A call is in a #sub[tail context] if its value is #sub[returned directly] with no work left: the body of a function (after any #g("let")s), or the result of a #g("case") arm if the case itself is in a tail context.

  Below, the calls in #g("fib(n - 2) + fib(n - 1)") are #sub[not] tail calls (because their values must be combined by #c("+")). #g("fib_iter(...)") is a tail call.

  A #sub[tail-recursive] language runs tail calls in constant space, as efficiently as a #kg("while") loop. (Gleam compiled to JavaScript turns tail calls into #kg("while") loops.) #sub[Recipe:] add #sub[accumulator] parameters in a top-level helper.
  #grid(columns: (84pt, 1fr), column-gutter: 2pt,
    gl(```
    fn fib(n) {
      case n {
        0 | 1 -> n
        _ -> fib(n - 2)
               + fib(n - 1)
      }
    }
    ```),
    gl(```
    fn fib(n) { fib_iter(1, 0, n) }
    fn fib_iter(prev, curr, k) {
      case k {
        0 -> curr
        _ -> fib_iter(curr,
               prev + curr, k - 1)
      }
    }
    ```),
  )
]

// ============================= TUPLES ===============================
#sec[Tuples][
  A #sub[tuple] such as #g("#(3, \"three\")") (type #g("#(Int, String)")) holds a fixed number of values. Get items with #g("t.0") or #g("t.1") or a #sub[tuple pattern].
  #two(gl(```
  let t = #(3, "three")
  t.0              // 3
  let #(n, s) = t  // n is 3
  ```), gl(```
  case t {
    #(0, _) -> "zero"
    #(_, s) -> s
  }
  ```))
]

// =========================== TYPE ALIASES ===========================
#sec[Type Aliases][
  #g("type Name = ...") gives another name to an existing type. (#g("type Name { ... }") creates a new type.)
  #gl(```
  pub type Point = #(Int, Int)
  pub type Cache = Dict(Int, Int)
  ```)
]

// ========================= INTERPRETERS ============================
#sec[Interpreters][
  An #sub[interpreter] is a program that runs programs: it #sub[parses] source text into a syntax tree, then #sub[evaluates] that tree. (A #sub[compiler] instead translates a program into another language: Gleam compiles to JavaScript, which a browser interprets.)
  #sub[Eval and apply are mutually recursive:]
  #two(cols: (1fr, 1fr), gap: 6pt)[
    #g("eval(expr, env)") → value
    - #sub[Base cases:] literals (#g("3"), #g("True")) and names (look up in #c("env"))
    - #sub[Recursive:] eval sub-expressions. A call evaluates its operator and operands, then calls #sub[apply].
  ][
    #g("apply(f, args)") → value
    - #sub[Base case:] a built-in function runs directly
    - #sub[Recursive:] a user-defined function's body is #sub[eval]'d in a new frame that binds its parameters to the args
  ]
]

// ======================= BROWSERS & APPLICATIONS ====================
#sec[Browsers & Web Applications][
  A #sub[web browser] is an #sub[interpreter] for three languages:
  - #sub[HTML] describes a page as a #sub[tree of elements]. Parsing it creates the #sub[DOM] (Document Object Model).
  - #sub[CSS] describes how elements look (size, color, font, position).
  - #sub[JavaScript] describes behavior: it can change the DOM, changing the page. #sub[Gleam compiles to JavaScript.]
  #sub[Event-driven:] code runs in response to #sub[events] (clicks, timers, new data). The browser calls an element's #sub[event handler], which can change the DOM.

  #sub[Model–View–Update] (from Elm, used by #sub[Lustre] in Gleam):
  - #sub[model]: a type describing the app's #sub[entire logical state]
  - #g("view(model)"): returns the tree of elements to display on the page, each annotated with the #sub[message] it sends when the user interacts with it
  - #g("update(model, msg)"): returns an updated model (plus any #sub[effects], which can send more messages). Then the framework calls #g("view") and #sub[edits the DOM efficiently].
]

// ========================= ANIMATOR EVALUATOR ======================
#sec(key: true)[Animator Project: the Evaluator][
  An interpreter for a subset of Gleam, written in Gleam (so it runs in the browser and can limit steps and recursion depth).
  #{
    let val(body) = box(fill: CFILL, stroke: 0.5pt + CSTROKE, radius: 2pt, inset: (x: 3pt, y: 2pt), outset: (y: 0.5pt), body)
    let step(f) = box($attach(stretch(->, size: #3.6em), t: display(#text(fill: rgb("#0066bb"), raw(f))))$)
    align(center)[#val[source code] #step("parse") #val[#g("Expr") (a syntax tree)] #step("eval") #val[#g("Value")]]
  }
  Implementation details:
  - Operators are #sub[names of built-in functions]: #g("x > 5") is a #g("Call").
  - A name like #g("list.length") is #sub[one] #g("Var"), not a field access.
]

#sec[Expressions][
  An expression is represented by an #sub(g("Expr")) value.

  #typefig("Example expressions:", "Expr", (
    ("x", "Var(String)"),
    ("True", "LiteralBool(Bool)"),
    ("61", "LiteralInt(Int)"),
    ("[1, 2] or [1, 2, ..s]", "LiteralList(elems: List(Expr),"),
    ("", "            rest: Option(Expr))"),
    ("f(5)", "Call(fn_expr: Expr, operands: List(Expr))"),
    ("fn (x) {x > 5}", "Lambda(params: List(String), body: Expr)"),
    ("case x {⟦0 -> False⟧", "Case(subject: Expr, arms: List(Arm))"),
    ("⟦_ -> True⟧}", ""),
    ("let x = 5", "Let(name: String, value: Expr, ⟦body: Expr⟧)"),
    ("point.x", "FieldAccess(record: Expr, field: String)"),
  ), height: 14.1, pitch: 1.52em, size: 0.85em, (put, join) => {
    join((10.6, 9.4), (8.2, 9.4), (8.2, 11.75))
    put(0.4, 12.15, note(tail: top, size: 0.95em)[An "arm" of a\ case expression])
    join((66.3, 10.4), (67.4, 10.4), (67.4, 13.16), (66.4, 13.16))
    put(41.2, 12.15, note(tail: right, size: 0.95em)[The expression on the\ line after the #sub[let] line])
  })
  #text(size: 0.95em, table(columns: (auto, 1fr), inset: (x: 2pt, y: 0.6pt), fill: (x, y) => if y == 0 { HEAD },
    [*Gleam*], [*Expr*],
    g("x"), g("Var(\"x\")"),
    g("f(5)"), g("Call(Var(\"f\"), [LiteralInt(5)])"),
    g("fn(x) { x }"), g("Lambda([\"x\"], Var(\"x\"))"),
    g("[1, ..s]"), g("LiteralList([LiteralInt(1)], Some(Var(\"s\")))"),
    [#g("let y = 3") \ #g("y + 1")], g("Let(\"y\", LiteralInt(3), Call(Var(\"+\"), [Var(\"y\"), LiteralInt(1)]))"),
  ))
  #block(below: 1pt, text(size: 0.9em, h(22 * 0.602em) + g("pub type Arm = #(Pattern, Expr)")))
  #typefig("Example patterns:", "Pattern", (
    ("True", "PBool(Bool)"),
    ("0", "PInt(Int)"),
    ("_", "PWildcard"),
    ("x", "PVar(String)"),
    ("[a, ..rest]", "PList(elems: List(Pattern),"),
    ("", "      rest: Option(String))"),
  ))
  Patterns are #sub[matched], never evaluated.

  #g("pub type Option(a) { Some(a) None }") (from #c("gleam/option")) marks a value that may be #sub[absent]. A list pattern's #c("rest") is #g("Some(..)") only if it has a #g("..rest"):
  #text(size: 0.95em, table(columns: (auto, 1fr), inset: (x: 2pt, y: 0.6pt), fill: (x, y) => if y == 0 { HEAD },
    [*Gleam*], [*Pattern*],
    g("[a, 2]"), g("PList([PVar(\"a\"), PInt(2)], None)"),
    g("[a, 2, ..t]"), g("PList([PVar(\"a\"), PInt(2)], Some(\"t\"))"),
  ))
]

#sec[Values][
  Evaluating an expression in an environment produces a #g("Value") (or an #g("EvalError")).
  #typefig("Example values:", "Value", (
    ("True", "VBool(Bool)"),
    ("61", "VInt(Int)"),
    ("[1, 2]", "VList(List(Value))"),
    ("Point(5, 10)", "VData(tag: String, fields: List(Value))"),
    ("fn (x) {x > 5}", "VFunc(Callable)"),
  ))
  #text(size: 0.95em, table(columns: (auto, 1fr), inset: (x: 2pt, y: 0.6pt), fill: (x, y) => if y == 0 { HEAD },
    [*Gleam*], [*Value*],
    g("[1, 2]"), g("VList([VInt(1), VInt(2)])"),
    g("[1 + 1]"), g("VList([VInt(2)])"),
    g("[1, ..[2, 3]]"), g("VList([VInt(1), VInt(2), VInt(3)])"),
    g("Point(5, 10)"), g("VData(\"Point\", [VInt(5), VInt(10)])"),
  ))
  #gl(```
  pub type Callable {
    Builtin(name: String, num_args: Int,
      run: fn(List(Value)) -> Result(Value, EvalError))
    UserFn(name: String, params: List(String),
      body: Expr, env: Env)
  }
  ```)
  - A record is a #g("VData"): #c("tag") is its constructor's name and #c("fields") are its values #sub[in order].
  - A #g("Builtin") calls some existing Gleam function (#c("run")). A #g("UserFn") has a #c("body") #g("Expr") that is evaluated, and the #c("env") in which it was #sub[defined].
]

#sec[Environments: Env, Bindings, GlobalFrame][
  #gl(```
  pub type Bindings = Dict(String, Value)
  pub type GlobalFrame = MutableDict(String, Value)
  pub type Env {
    Local(bindings: Bindings, parent: Env)
    Global(bindings: GlobalFrame)
  }
  ```)
  An environment is a #sub[sequence of frames], like an environment diagram: #g("Local(bindings, parent)") is a frame whose #c("parent") is the next frame in the sequence (like #c("f1 [parent=Global]")).
  - #g("lookup(env, name)"): #g("Ok(value)") for the #sub[first] frame with the name, or an #g("Error").
  - #g("extend(env, [#(name, value)])"): an environment that also binds the name.
]

#sec[eval & apply][
  // Comments are placed at (column, row), counting characters and lines of the code from 0.
  #{
    set text(size: 0.9em)
    show regex("\b(Expr|Value)\b"): set text(weight: "bold")
    let com(col, row, body) = place(top + left, dx: col * 0.602em, dy: row * 1.19em, text(fill: CTEXT, body))
    let fun(name) = underline(sub(name))
    block(width: 100%, {
      com(34, 6)[\// Evaluate & combine the\ \// #sub[elems] and #sub[rest]]
      com(34, 8)[\// Evaluate the #sub[fn_expr] &\ \// #sub[operands], then call #fun[apply]]
      com(34, 10)[\// Make UserFn("lambda", \.\.\.)]
      com(34, 11)[\// Evaluate #sub[s], then match its\ \// value to one of the #sub[arms]]
      com(34, 13)[\// Evaluate #sub[v], bind it to #sub[x],\ \// and then evaluate #sub[body]]
      com(34, 15)[\// Evaluate #sub[record], which must\ \// be a #sub[VData], and get a #sub[field]]
      com(6, 23)[\// Call #sub[run] (a Gleam function) on #sub[args]]
      com(6, 25)[\// Make a Local frame e, then #fun[eval]\(body, e)]
      gl(```
      fn eval(expr: Expr, env: Env)
        -> Result(Value, EvalError) {
        case expr {
          Var(name) -> lookup(env, name)
          LiteralBool(b) -> Ok(VBool(b))
          LiteralInt(n) -> Ok(VInt(n))
          LiteralList(elems, rest) ->

          Call(fn_expr, operands) ->

          Lambda(params, body) ->
          Case(s, arms) ->

          Let(x, v, body) ->

          FieldAccess(record, field) ->

        }
      }
      pub fn apply(f: Value, args: List(Value))
        -> Result(Value, EvalError) {
        case f {
          VFunc(Builtin(name, num_args, run)) ->

          VFunc(UserFn(name, params, body, parent)) ->

        }
      }
      ```)
    })
  }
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
  - A table (#sub[relation]) holds rows, like records of #sub[one variant].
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

