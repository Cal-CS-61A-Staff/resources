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

#let BASE = 5.2pt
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
#let YEL = rgb("#fdf6c3")
#let PTR = rgb("#1f5f8b")
#let HEAD = rgb("#e4e6ea")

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
#let gr(t) = text(fill: GREY, t)

// ---------- layout helpers ----------
// A section: a rule above it (skipped at the top of a column, so no rule is
// ever left at the bottom of a column), then a bold title and the body.
// `last` is kept for compatibility and no longer does anything.
#let sec(title, body, key: false, last: false, rule: true) = {
  if rule { context if here().position().y > 40pt {
    block(sticky: true, above: 0pt, below: 3.5pt, line(length: 100%, stroke: 0.4pt))
  } }
  block(width: 100%, breakable: true, below: 3.5pt, {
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
#let rtab(head, ..rows, size: 0.92em, cols: auto, inset-y: 1.3pt) = text(size: size, table(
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
//                     PART 1 — GLEAM & INTERPRETERS
// #####################################################################

// ============================ GLEAM BASICS ==========================
#part[Gleam]
#sec(rule: false)[][
  #sub[Functional programming:] programs are data definitions and #sub[pure functions] that generate data.
  - A function body is an #sub[expression]. A call's value is the value of its body (#sub[no] #kg("return")).
  - All values are #sub[immutable]. There are #sub[no] #kg("for")/#kg("while") loops: iterate with recursion.
  - Types are #sub[Capitalized] (#g("Int"), #g("Float"), #g("Bool"), #g("String"), #g("List(Int)")). The #sub[compiler checks types] before the program runs (unlike Python's type hints, MT2): a mismatch is a compile error.
  #gl(```
  pub fn sum_squares(x: Int, y: Int) -> Int {
    x * x + y * y
  }
  pub fn main() {
    echo sum_squares(3, 4)  // 25
  }
  ```)
  - #g("pub fn main") runs the program.
  - #g("echo") displays a value (like #kg("print")).
  - #g("assert") #ph("<bool>") fails if it's #g("False") (used in tests).
  #grid(columns: (auto, auto, 1fr), column-gutter: 5pt, row-gutter: 1.5pt,
    [Int], [#g("+ - * / %  < <= > >=")], gr[#g("7 / 2 == 3"), #g("-7 / 2 == -3")],
    [Float], [#g("+. -. *. /.  <. <=. >. >=.")], gr[#g("7.0 /. 2.0 == 3.5")],
    [Any type], [#g("== !=")], gr[by value (no #kg("is"))],
    [Bool], [#g("&&") #gr[(and)] #g("||") #gr[(or)] #g("!") #gr[(not)]], [],
    [String], [#g("<>") #gr[(concatenation)]], [],
  )
  - Int #g("/") #sub[truncates] toward zero (Python's #c("-7 // 2") is #c("-4")), and #g("1 / 0") is #g("0"). #g("1 + 1.0") is a #sub[compile error]: Int and Float don't mix.
  - #sub[No truthy/falsy:] #g("&&"), #g("||"), #g("!") and #g("if") guards need a #g("Bool") (#g("0") and #g("[]") aren't #g("False")). #g("&&") and #g("||") short-circuit and always return a #g("Bool").
]

#sec[Let & Blocks][
  #g("let") #ph("<name>") #c("=") #ph("<expr>") binds a name for the lines after it. Each #g("let") introduces a #sub[new scope] (equivalent to a new local frame), so a later #g("let x") #sub[shadows] the earlier #c("x"):
  #two(cols: (1fr, 1.1fr), gap: 4pt)[
    #py(```
    >>> x = 3
    >>> f = lambda: x
    >>> x = 4
    >>> f()
    4
    ```)
  ][
    #gl(```
    let x = 3
    let f = fn() { x }
    let x = 4
    echo f()  // 3
    ```)
  ]
  A #sub[block] #c("{ ... }") evaluates to its #sub[last expression]. A #g("let") inside a block isn't visible outside it. Blocks also group arithmetic (Gleam uses #c("{ }"), not #c("( )")).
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
  Gleam's only conditional. Evaluates to the body of the #sub[first arm whose pattern matches] the subject. The compiler requires the arms to cover #sub[every possible value].
  #two(cols: (1fr, 1fr), gap: 4pt)[
    #gl(```
    case n {
      _ if n < 0 -> "Negative"
      0 -> "None"
      1 -> "One"
      2 | 3 | 4 -> "Few"
      _ -> "Many"
    }
    case x > 3 {
      True -> "big"
      False -> "not big"
    }
    ```)
  ][
    - #g("_") matches anything (binds nothing)
    - a lowercase name matches anything and #sub[binds] it
    - #g("if") adds a #sub[guard]: the arm is used only if its pattern matches #sub[and] the guard is #g("True")
    - #g("p1 | p2") matches either pattern
  ]
  #sub[Multiple subjects:] #g("case x, y") is the same as matching the tuple #g("#(x, y)").
]

// ============================ FUNCTIONS ============================
#sec[Functions & Function Types][
  #gl(```
  fn make_adder(n: Int) -> fn(Int) -> Int {
    fn(k) { n + k }        // an anonymous function
  }                          // make_adder(3)(4) → 7
  fn combine(x: Int, y: Int, z: Int,
             f: fn(Int, Int) -> Int) -> Int {
    f(f(x, y), z)
  }                // combine(2, 3, 4, fn(x, y) { x * y }) → 24
  ```)
  #sub[Generic functions:] a #sub[lowercase type name] (#c("a"), #c("t")) is a #sub[type variable]: a placeholder for whatever type is used in a call. The same name means the same type.
  #gl(```
  fn twice(f: fn(a) -> a, x: a) -> a {
    f(f(x))
  }
  twice(fn(x) { x + 1 }, 10)       // 12
  twice(fn(s) { s <> "!" }, "Hi")  // "Hi!!"
  ```)
  Type annotations are optional and can be inferred from uses. Define recursive helpers at the #sub[top level].
]

// ============================ RECURSION ============================
#sec[Recursion & Evaluation by Substitution][
  #grid(columns: (auto, 1fr), column-gutter: 8pt, row-gutter: 3pt,
    gl(```
    fn sum_first(n) {
      case n {
        0 -> 0
        _ -> n + sum_first(n-1)
      }
    }
    ```),
    [With no loops or mutation, evaluate a call by #sub[substitution]: evaluate the body with each parameter replaced by its argument.],
    gl(size: 0.92em, ```
    sum_first(2)
    2 + sum_first(1)
    2 + 1 + sum_first(0)
    2 + 1 + 0
    ```),
    align(horizon, note(tail: left)[The process #sub[grows]: each #c("n +") waits for the recursive call]),
  )
]

#sec[Tail Recursion][
  A call is in a #sub[tail context] if its value is #sub[returned directly] with no work left: the body of a function (after any #g("let")s), or the result of a #g("case") arm that is itself in a tail context.

  #g("n + sum_first(n-1)") is #sub[not] a tail call (the #c("+") still waits)#[;] #g("fib_iter(...)") below is.

  A #sub[tail-recursive] language runs tail calls in constant space, as efficiently as a #kg("while") loop. (Gleam compiled to JavaScript turns tail calls into #kg("while") loops.) #sub[Recipe:] add #sub[accumulator] parameters in a top-level helper.
  #grid(columns: (88pt, 1fr), column-gutter: 2pt,
    gl(```
    fn fib(n) {
      case n {
        0 | 1 -> n
        _ -> fib(n-2) + fib(n-1)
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

// ============================== LISTS ==============================
#sec[Lists][
  Gleam lists are #sub[linked lists] (like MT2's #c("Link")): #g("[first, ..rest]") is like #c("Link(first, rest)") and #g("[]") is like #c("()"). All items have the #sub[same type].
  - #g("[]") is empty. #g("[1, 3, ..s]") puts #c("1, 3") in front of list #c("s"), #sub[sharing memory] with #c("s"). #g("..") appears only once, only at the end, only before a list.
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
  #sub[Useful functions] (#g("import gleam/list and gleam/int")):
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

#sec[List Examples][
  #gl(```
  /// s and t are equal, or one is a prefix of the other
  fn matches(s: List(a), t: List(a)) -> Bool {
    case s, t {
      [x, ..s_rest], [y, ..t_rest] ->
        x == y && matches(s_rest, t_rest)
      _, _ -> True
    }
  }
  /// Remove up to the first n items of s
  fn drop(s: List(a), n: Int) -> List(a) {
    case n, s {
      0, _ -> s
      _, [] -> []
      _, [_, ..rest] -> drop(rest, n - 1)
    }
  }
  ```)
]

// ======================== ALGEBRAIC DATA TYPES =====================
#sec[Algebraic Data Types][
  A type lists its #sub[variants]. Call a variant (a #sub[constructor]) to make a #sub[record].
  #two(cols: (1fr, 1fr), gap: 4pt)[
    #gl(```
    pub type Shape {
      Circle(name: String,
             radius: Int)
      Square(name: String,
             side: Int)
    }
    ```)
  ][
    #gl(```
    pub type Box(a) {
      Box(label: String,
          item: a)
    }
    // Box("n", 7): Box(Int)
    ```)
  ]
  - #sub[Product type]: built by #sub[combining] (#c("Circle"): #c("name") #sub[and] #c("radius")).
  - #sub[Sum type]: built by #sub[choosing] (#c("Shape"): #c("Circle") #sub[or] #c("Square")).
  - #g("Square(\"tile\", 2)") or #g("Square(name: \"tile\", side: 2)")
  - #g("shape.name") works because #sub[every] variant has #c("name") in the same position with the same type. For other fields, use #g("case"):
  #gl(```
  case shape {
    Circle(_, r) -> 2 * r       // _ ignores one field
    Square(..) as sq -> sq.side // .. ignores the rest
  }
  ```)
  - #g("p as name") binds the whole matched value to #c("name").
  - #g("Box(..b, item: 8)") is a #sub[record update]: a new #c("Box") like #c("b") but with #c("item") 8. #c("b") is unchanged.
  - The same syntax #sub[builds] and #sub[takes apart] data: #g("Box(\"n\", 7)") builds. The pattern #g("Box(_, x)") matches.
  - Tuples: #g("#(1, \"a\")") has type #g("#(Int, String)"). #g("t.0") is #g("1").
]

#sec[Recursive Types][
  A type can contain itself. #g("pub type A = B") makes #c("A") another name (alias) for type #c("B").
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

#sec[Immutable Data: Shared Subtrees][
  A "changed" value is a #sub[new] value that #sub[shares] its unchanged parts: #c("rest") is #sub[never copied].
  #gl(```
  pub fn remove_leaf(tree: Tree(a)) -> Tree(a) {
    case tree {
      Tree(label, [Tree(_, []), ..rest]) -> Tree(label, rest)
      Tree(label, [first, ..rest]) ->
        Tree(label, [remove_leaf(first), ..rest])
      Tree(_, []) -> tree
    }
  }
  ```)
]

// ============================== RESULTS =============================
#sec[Results, Options & Dicts][
  #sub[Value-based error handling:] instead of raising errors, a function returns a #g("Result(value, error)"): #linebreak()
  #g("Ok(value)") for success or #g("Error(error)") for failure. The compiler requires both to be handled. #linebreak()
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
  #g("list.try_map(xs, f)"): #c("f") returns a #g("Result"). It returns #g("Ok") of all the values, or the #sub[first] #g("Error").
  #gl(```
  // int.parse(string: String) -> Result(Int, Nil)
  list.try_map(["1", "2", "3"], int.parse)   // Ok([1, 2, 3])
  list.try_map(["1", "two", "3"], int.parse) // Error(Nil)
  ```)
  #g("Option(a)") (#g("gleam/option")): #g("Some(x)") or #g("None").#linebreak()
  #sub[Dicts] (#g("import gleam/dict.{type Dict}")): #g("Dicts") are #sub[immutable].
  #grid(columns: (auto, 1fr), column-gutter: 5pt, row-gutter: 1.2pt,
    [#g("dict.new()")], [empty dict],
    [#g("dict.insert(d, k, v)")], [a #sub[new] dict: #c("d") plus #c("k") → #c("v")],
    [#g("dict.get(d, k)")], [#g("Ok(v)") or #g("Error(Nil)")],
    [#g("dict.from_list(pairs)")], [dict from #g("#(k, v)") pairs],
  )
  #g("result.try(r, f)") (#g("gleam/result")): calls #c("f") on #c("v") if #c("r") is #g("Ok(v)"), otherwise returns the #g("Error"). #g("use v <- result.try(r)") runs the #sub[rest of the block] as #c("f"):
  #gl(```
  use n <- result.try(int.parse(s))  // stops at an Error
  Ok(n * 2)
  ```)
  #sub[External functions:] Gleam compiles to JavaScript, which allows mutation. #g("@external(javascript, ...)") calls a JavaScript function, so a #sub[mutable] Gleam object is possible (e.g., a #g("Cache") for memoization).

]

// ========================= INTERPRETERS ============================
#sec[Interpreters][
  An #sub[interpreter] is a program that runs programs: it #sub[parses] source text into a syntax tree, then #sub[evaluates] that tree. (A #sub[compiler] instead translates a program into another language: Gleam compiles to JavaScript, which a browser interprets.)
  #sub[Eval and apply are mutually recursive:]
  #two(cols: (1fr, 1fr), gap: 6pt)[
    #g("eval(expr, env)") → value
    - #sub[Base cases:] literals (#g("3"), #g("True")), and names (look up in #c("env"))
    - #sub[Recursive:] eval sub-expressions. A call evaluates its operator and operands, then calls #sub[apply].
  ][
    #g("apply(f, args)") → value
    - #sub[Base case:] a built-in function runs directly
    - #sub[Recursive:] a user-defined function's body is #sub[eval]'d in a new frame that binds its parameters to the args
  ]
]

#sec[Tracing Evaluation][
  To see what happens during evaluation, a trace can:
  - print each expression #sub[as its evaluation begins] (#g("eval ...")),
  - print each function being #sub[applied] and its arguments (#g("apply ...")),
  - print again each time a function #sub[returns] a value.
  Evaluation order is the same as for Python call expressions (MT1): the operator, then the operands left to right, then apply. #g("2 * x") is a call of the built-in #g("*"). A #g("case") evaluates its subject and then only the matching arm's body: #sub[patterns are not evaluated].
]

// ======================= BROWSERS & APPLICATIONS ====================
#sec[Browsers & Web Applications][
  A #sub[web browser] is an #sub[interpreter] for three languages:
  - #sub[HTML] describes a page as a #sub[tree of elements]. Parsing it creates the #sub[DOM] (Document Object Model).
  - #sub[CSS] describes how each element is displayed (size, color, font, position).
  - #sub[JavaScript] describes behavior: it can change the DOM, changing the page. #sub[Gleam compiles to JavaScript.]
  #sub[Event-driven:] code runs in response to #sub[events] (clicks, timers, new data). The browser calls an element's #sub[event handler], which can change the DOM.

  #sub[Model–View–Update] (from Elm, used by #sub[Lustre] in Gleam):
  - #sub[model]: a Gleam type describing the app's #sub[entire logical state]
  - #g("view(model)"): the tree of elements to display, each annotated with the #sub[message] it sends when the user interacts
  - #g("update(model, msg)"): returns an updated model (plus any #sub[effects], which can send more messages). Then the framework calls #g("view") and #sub[edits the DOM efficiently].
]

#sec[Applications: Software Design][
  - #sub[Decomposition:] split a program into parts that can be #sub[tested separately]. Each part has types for its data and functions for its behavior.
  - #sub[Encapsulation:] each part hides its implementation behind a set of functions, limiting what parts assume about each other.
  - #sub[Single source of truth:] store each aspect of the state in #sub[one place]. Store what happened, not what follows from it (caching can come later).
  - #sub[Avoid invalid data:] types should only represent #sub[valid states]#[;] create and update data through a small set of functions.
]

// ========================= ANIMATOR EVALUATOR ======================
#sec(key: true)[Animator Project: the Evaluator][
  An interpreter for a subset of Gleam, written in Gleam (so it runs in the browser and can limit steps and recursion depth).
  #align(center)[source #sym.arrow.r #sub[parse] #sym.arrow.r #g("Expr") (a syntax tree) #sym.arrow.r #sub[eval] #sym.arrow.r #g("Value")]
  - Operators are #sub[names of built-in functions]: #g("x > 5") is a #g("Call").
  - A name with a dot like #g("list.length") is #sub[one] #g("Var"), not a field access.
]

#sec[Expressions: Expr][
  The #sub[abstract syntax tree] for an expression is an #g("Expr"). Comments show example Gleam.
  #gl(```
  pub type Expr {
    Var(String)           // x
    LiteralBool(Bool)     // True
    LiteralInt(Int)       // 61
    LiteralList(          // [1, 2] or [1, 2, ..s]
      elems: List(Expr), rest: Option(Expr))
    Call(                 // f(5)
      fn_expr: Expr, operands: List(Expr))
    Lambda(               // fn(x) { x > 5 }
      params: List(String), body: Expr)
    Case(                 // case x { 0 -> False _ -> True }
      subject: Expr, arms: List(Arm))
    Let(                  // let x = 5
      name: String, value: Expr, body: Expr)
    FieldAccess(          // point.x
      record: Expr, field: String)
  }
  ```)
  #text(size: 0.95em, table(columns: (auto, 1fr), inset: (x: 2pt, y: 1.2pt), fill: (x, y) => if y == 0 { HEAD },
    [*Gleam*], [*Expr*],
    g("x"), g("Var(\"x\")"),
    g("f(5)"), g("Call(Var(\"f\"), [LiteralInt(5)])"),
    g("fn(x) { x }"), g("Lambda([\"x\"], Var(\"x\"))"),
    g("[1, ..s]"), g("LiteralList([LiteralInt(1)], Some(Var(\"s\")))"),
    [#g("let y = 3") \ #g("y")], g("Let(\"y\", LiteralInt(3), Var(\"y\"))"),
  ))
  - A #g("Let")'s #c("body") is the expression on the line #sub[after] the #g("let") line.
  - Each #g("Arm") is one #sub[arm] of a #g("case") (e.g., #g("0 -> False")).
]

#sec[Values: Value & Callable][
  Evaluating an expression in an environment produces a #g("Value") (or an #g("EvalError")).
  #gl(```
  pub type Value {
    VBool(Bool)           // True
    VInt(Int)             // 61
    VList(List(Value))    // [1, 2]
    VData(                // Position(5, 10)
      tag: String, fields: List(Value))
    VFunc(Callable)       // fn(x) { x > 5 }
  }
  ```)
  #gl(```
  pub type Callable {
    Builtin(name: String, num_args: Int,
      run: fn(List(Value)) -> Result(Value, EvalError))
    UserFn(name: String, params: List(String),
      body: Expr, env: Env)
  }
  ```)
  - A record is a #g("VData"): #c("tag") is its type's name and #c("fields") are its values #sub[in order], so #g("Pair(1, 2)") evaluates to #g("VData(\"Pair\", [VInt(1), VInt(2)])").
  - A #g("Builtin") calls some existing Gleam function (#c("run")). A #g("UserFn") has a #c("body") #g("Expr") that is evaluated, and the #c("env") in which it was #sub[defined].
]

#sec[Environments: Env, Bindings, GlobalFrame][
  #gl(```
  pub type Bindings = Dict(String, Value)
  /// The global frame is mutable, so it can contain cycles:
  /// each top-level function's env is the global frame.
  pub type GlobalFrame = MutableDict(String, Value)
  pub type Env {
    Local(bindings: Bindings, parent: Env)
    Global(bindings: GlobalFrame)
  }
  ```)
  An environment is a #sub[chain of frames], like an environment diagram: #g("Local(bindings, parent)") is a frame whose #c("parent") is the next frame in the chain (like #c("f1 [parent=Global]")).
  - #g("lookup(env, name)"): #g("Ok(value)") for the #sub[first] frame with the name, or an #g("Error").
  - #g("extend(env, [#(name, value)])"): an environment that also binds the name.
]

#sec[eval & apply][
  #gl(```
  fn eval(expr: Expr, env: Env) -> Result(Value, EvalError)
  fn apply(f: Value, args: List(Value))
      -> Result(Value, EvalError)
  ```)
  - #sub[Var:] look up the name.
  - #sub[Literal:] make its #g("Value") (list: evaluate & combine #c("elems") and #c("rest")).
  - #sub[Lambda:] construct a #g("UserFn(\"lambda\", ...)") with the #sub[current env].
  - #sub[Call:] evaluate the #c("fn_expr") & #c("operands"), then call #g("apply").
  - #sub[Case:] evaluate the subject, then match its value to one of the arms.
  - #sub[Let:] evaluate the value, bind it to the name, then evaluate the body.
  - #sub[FieldAccess:] evaluate the record, make sure it's a #g("VData"), get the field.
  - #sub[apply a Builtin:] call #c("run") on the args.
  - #sub[apply a UserFn:] make a #g("Local") frame, then #g("eval") the body in it.
]

#sec(last: true)[Patterns & Case Arms][
  #gl(```
  pub type Arm = #(Pattern, Expr)
  pub type Pattern {
    PBool(Bool)           // True
    PInt(Int)             // 0
    PWildcard             // _
    PVar(String)          // x
    PList(                // [a, ..rest]
      elems: List(Pattern), rest: Option(String))
  }
  ```)
  Patterns are #sub[matched], never evaluated.
]



// #####################################################################
//                            PART 2 — SQL
// #####################################################################

// ============================== TABLES =============================
#sec[#box(fill: CFILL, outset: (x: 1.5pt, y: 1.2pt), radius: 1.5pt)[SQL] #h(3pt) Tables & Databases][
  #align(center, fig(192, 52, {
    let w = (36, 38, 50)
    dtable(2, 13, w, ("Latitude", "Longitude", "Name"),
      (("38", "122", "Berkeley"), ("42", "71", "Cambridge"), ("45", "93", "Minneapolis")), rh: 8.5, sz: 4.8)
    let dot = (paint: DOT, thickness: 0.5pt, dash: (0.8pt, 0.8pt))
    rect-at(0.5, 29.5, 127.5, 39, stroke: dot, radius: 2pt)
    rect-at(76, 11.5, 127, 48.5, stroke: (paint: rgb("#c9a227"), thickness: 0.5pt, dash: (0.8pt, 0.8pt)), radius: 2pt)
    att(2, 8, [A #sub[table] has columns and rows])
    place(top + left, dx: 135pt, dy: 3pt, box(width: 56pt, note(tail: left)[A #sub[column] has a name and a type]))
    place(top + left, dx: 135pt, dy: 26.5pt, box(width: 56pt, note(tail: left)[A #sub[row] has a value for each column]))
  }))
  - A table (#sub[relation]) holds rows, like records of #sub[one variant].
  - Databases are a #sub[single source of truth] that keep data #sub[valid]: Atomicity, Consistency, Isolation, Durability.
  - SQL is #sub[declarative]: a query describes the #sub[result]. The database decides #sub[how] to compute it (e.g., using an #sub[index]).
]

// ============================== SELECT =============================
#sec[Structure of a Query][
  #grid(columns: (1.15fr, 1fr), column-gutter: 4pt,
    sq(```
    SELECT [columns]          -- 5
      FROM [table]            -- 1
      JOIN [table] ON [cond]
      WHERE [condition]       -- 2
      GROUP BY [columns]      -- 3
      HAVING [condition]      -- 4
      ORDER BY [columns]      -- 6
      LIMIT [number];         -- 7
    ```),
    [
      Only #s("SELECT") is required. Clauses must appear #sub[in this order]. The numbers show the order they're #sub[evaluated]. Every statement ends with #c(";").
      #v(2pt)
      #note[#s("SELECT") picks the #sub[columns]. #s("WHERE") picks the #sub[rows].]
    ],
  )
  #sq(```
  SELECT [expression] AS [name], [expression] AS [name], ...;
  ```)
  #s("SELECT *") selects every column.
]

#sec[Creating Tables][
  #s("SELECT") without #s("FROM") makes a #sub[one-row] table.
  #sq(```
  [select] UNION [select]           -- same # of columns
  CREATE TABLE [name] AS [select];  -- name the result
  ```)
  #grid(columns: (auto, 1fr), column-gutter: 8pt)[
    #sq(```
    CREATE TABLE dogs AS
      SELECT "abe" AS name, 7 AS age UNION
      SELECT "fox"        , 2        UNION
      SELECT "eve"        , 2        UNION
      SELECT "ace"        , 10;
    ```)
][
    #rtab(size: 0.8em, inset-y: 0.6pt, ("name", "age"), ("abe", "7"), ("ace", "10"), ("eve", "2"), ("fox", "2"))
  ]
  #s("UNION") combines rows of both (no duplicates). Column names come from the #sub[first] #s("SELECT").
]

#sec[Expressions, Sorting & Limiting][
  - #s("SELECT age * 7 AS dog_years") names a column. The name can be used in #s("WHERE"), #s("ORDER BY"), #s("HAVING").
  - Operators: #s("+ - * / %") #s("= (==) != (<>) < <= > >=") #s("AND OR NOT") #s("||")
  - #sub[Integer division truncates]: #s("7 / 2") is #c("3"), but #s("7.0 / 2") is #c("3.5").
  - Strings use #c("'") or #c("\""). #sub[Unquoted names are columns.]
  - #s("ORDER BY age") increasing (#s("ASC"), the default). #s("ORDER BY age DESC") decreasing. #s("ORDER BY a, b") breaks ties in #c("a") using #c("b").
  - #s("SELECT DISTINCT [columns]") removes duplicate rows.
  - #s("LIMIT n") keeps the first #c("n") rows (usually with #s("ORDER BY")).
  #sq(```
  sqlite> SELECT name, age * 7 AS dog_years FROM dogs
     ...>   WHERE age < 5 ORDER BY name DESC;
  fox|14
  eve|14
  ```)
  #sq(```
  -- a new table with the 5 oldest movie titles and years
  CREATE TABLE oldest AS
    SELECT title, year FROM titles ORDER BY year LIMIT 5;
  -- runtime in hours of the 20 longest movies
  SELECT title, runtime / 60.0 FROM titles
    ORDER BY runtime DESC LIMIT 20;
  -- ages of living people with known birth years
  SELECT name, 2026 - birth FROM names
    WHERE death = '\N' AND birth != '\N';
  ```)
]

#sec[Strings][
  #sq(```
  sqlite> SELECT "hello," || " world";
  hello, world
  sqlite> SELECT title FROM titles WHERE title LIKE "%dog%";
  Reservoir Dogs
  Isle of Dogs
  ```)
  #s("[expression] LIKE [pattern]") (#sub[case-insensitive]): #c("%") matches any number of characters, #c("_") exactly one.
  #sq(```
  sqlite> CREATE TABLE phrase AS SELECT "hello, world" AS s;
  sqlite> SELECT substr(s, 4, 2) ||
     ...>   substr(s, instr(s, " ") + 1, 1) FROM phrase;
  low
  ```)
  #text(fill: GREY)[#s("substr(s, start, len)") counts from #sub[1]. #s("instr(s, t)") finds #c("t").]
]

// =============================== JOINS =============================
#sec[Joining Tables][
  #sq(```
  SELECT [columns] FROM [table] JOIN [table] ON [condition];
  ```)
  #s("JOIN") pairs every row of one table with every row of the other. #s("ON") keeps only the pairs where #s("[condition]") is true.
  #grid(columns: (1.5fr, 1fr), column-gutter: 4pt,
    [#sub[titles] #rtab(size: 0.8em, ("tconst", "title", "year"), ("tt583", "Mary Poppins", "1964"), ("tt142", "KPop Demon Hunters", "2025"), ("tt581", "Goldfinger", "1964"))],
    [#sub[ratings] #rtab(size: 0.8em, ("tconst", "avgRating"), ("tt583", "7.8"), ("tt142", "7.6"))],
  )
  #sq(```
  SELECT * FROM titles JOIN ratings
    ON titles.tconst = ratings.tconst;
  ```)
  #rtab(size: 0.8em, ("tconst", "title", "year", "tconst", "avgRating"),
    ("tt583", "Mary Poppins", "1964", "tt583", "7.8"),
    ("tt142", "KPop Demon Hunters", "2025", "tt142", "7.6"))
  With no #s("ON"), it would give all 3 × 2 = 6 pairs (a #sub[cross join]).
  - Use #s("table.column") when a column name appears in more than one table. Otherwise, the table name is optional.
  - Add another #s("JOIN ... ON") for each additional table. 
  - Combine several conditions into one with #s("AND") and #s("OR").
  #sq(```
  -- each James Bond film and the actor who played Bond
  SELECT title, name
    FROM titles JOIN principals
                  ON titles.tconst = principals.tconst
                JOIN names
                  ON principals.nconst = names.nconst
    WHERE character = "James Bond";
  ```)
  #grid(columns: (auto, auto, auto), column-gutter: 4pt,
    [#sub[principals] #rtab(size: 0.74em, inset-y: 0.9pt, ("tconst", "nconst", "character"), ("tt581", "nm125", "James Bond"), ("tt583", "nm267", "Mary Poppins"))],
    [#sub[names] #rtab(size: 0.74em, inset-y: 0.9pt, ("nconst", "name"), ("nm125", "Sean Connery"), ("nm267", "Julie Andrews"))],
    [#sub[result] #rtab(size: 0.74em, inset-y: 0.9pt, ("title", "name"), ("Goldfinger", "Sean Connery"))],
  )
  #note[#s("FROM a, b WHERE c") means the same as #s("FROM a JOIN b ON c")]
]

#sec[Self-Joins][
  To compare one row to another row of the same table, give each copy a name with #s("AS") (#sub[required]): #s("FROM [table] AS [name] JOIN [table] AS [name] ON [condition]").
  #sq(```
  -- remakes: two movies with the same title
  SELECT old.title, old.year AS first, new.year AS second
    FROM titles AS old JOIN titles AS new
      ON old.title = new.title AND old.year < new.year;
  ```)
  #rtab(size: 0.85em, ("title", "first", "second"), ("How to Train Your Dragon", "2010", "2025"), ("The Girl with the Dragon Tattoo", "2009", "2011"))
  #sq(```
  SELECT p.name, c.name   -- p is older than c
    FROM dogs AS p JOIN dogs AS c ON p.age > c.age;
  ```)
]

// ============================ AGGREGATION ===========================
#sec[Aggregate Functions][
  An #sub[aggregate function] combines many rows into one value: #s("COUNT(*)") (number of rows), #s("SUM(x)"), #s("AVG(x)"), #s("MAX(x)"), #s("MIN(x)").
  - Without #s("GROUP BY"), an aggregate combines #sub[all rows into one]. #s("AVG") gives a decimal even for integer columns.
  #grid(columns: (auto, 1fr), column-gutter: 8pt)[
    #sq(```
    SELECT MAX(age), COUNT(*) FROM dogs;
    ```)
  ][
    #rtab(size: 0.85em, ("MAX(age)", "COUNT(*)"), ("10", "4"))
  ]
  - #s("COUNT(col)") counts rows where #c("col") is #sub[not] #s("NULL") (same as #s("COUNT(*)") if #c("col") has no #s("NULL")s). It does #sub[not] count unique values: #s("COUNT(DISTINCT col)") does.
  - With 2+ args, #s("MAX") and #s("MIN") #sub[aren't] aggregates: #s("MAX(3, 8)") is 8 for each row, like Python's #kg("max").
  - #sub[Bare columns:] selected but not aggregated or grouped. With exactly one #s("MAX(x)") or #s("MIN(x)"), SQLite takes them from the max/min row (per group).
  #sq(```
  SELECT name, MAX(age) FROM dogs;  -- ace|10 (oldest dog)
  ```)
]

#sec[Groups: GROUP BY & HAVING][
  #s("GROUP BY [expression] HAVING [condition]"): one output row per #sub[distinct value] of the expression. Aggregates combine each group's rows. #s("HAVING") filters #sub[groups].
  #sq(```
  SELECT weight/legs, COUNT(*) FROM animals
    GROUP BY weight/legs HAVING COUNT(*) > 1;
  ```)
  #align(center, fig(192, 64, {
    let BL = rgb("#3a7bbf"); let GN = rgb("#2e8b2e"); let RD = rgb("#b0302a"); let PU = rgb("#6b3fa0")
    let rows = (("dog", "4", "20"), ("cat", "4", "10"), ("ferret", "4", "10"),
                ("parrot", "2", "6"), ("penguin", "2", "10"), ("t-rex", "2", "12000"))
    let cols = (BL, GN, GN, RD, BL, PU)
    let labs = ("5", "2", "2", "3", "5", "6000")
    dtable(114, 5, (28, 20, 28), ("kind", "legs", "weight"), rows, rh: 8, sz: 4.6)
    for (i, l) in labs.enumerate() {
      let y = 5 + 8 * (i + 2) - 2.4
      rtext(112, y, text(font: SANS, size: 4.6pt, weight: "bold", fill: cols.at(i))[weight/legs=#l])
    }
    dtable(0, 16, (30, 22), ("weight/legs", "COUNT(*)"), (("2", "2"), ("5", "2")), rh: 9, sz: 4.6)
    let d = (1.2pt, 1.2pt)
    // arrows from the left edge of each label (row i's center is y = 17 + 8i)
    // to the output row for its group: 2 -> y 29.5, 5 -> y 38.5
    for (i, ty) in ((0, 38.5), (4, 38.5)) { arrow((80, 17 + 8 * i), (53, ty), color: BL, width: 0.6, dash: d) }
    for (i, ty) in ((1, 29.5), (2, 29.5)) { arrow((80, 17 + 8 * i), (53, ty), color: GN, width: 0.6, dash: d) }
    att(0, 54, text(font: SANS, size: 4.4pt, fill: RD)[3 and 6000: only one row each,])
    att(0, 60, text(font: SANS, size: 4.4pt, fill: RD)[so HAVING removes those groups])
  }))
  #box(width: 100%, fill: CFILL, stroke: 0.5pt + CSTROKE, inset: 3pt, radius: 2.5pt)[
    #s("WHERE") filters #sub[rows] #sub[before] grouping and #sub[can't] use aggregates. #s("HAVING") filters #sub[groups] #sub[after] grouping and #sub[can].
  ]
  #sq(```
  SELECT age, COUNT(*) FROM dogs
    WHERE name != "abe"     -- drop rows
    GROUP BY age
    HAVING COUNT(*) > 1;    -- drop groups      → 2|2
  ```)
  #sub[Writing a query:] (1) which input rows? #s("FROM") / #s("JOIN") / #s("WHERE") (2) which output rows? #s("GROUP BY") / #s("HAVING") (3) what does each output row contain? #s("SELECT")
]

#sec[Grouping Example][
  #sub[Sp23 Final:] #c("finals") has a row per hall each course uses. #c("sizes") has one row per room. Total seats per course with 2+ rooms:
  #grid(columns: (auto, auto, auto), column-gutter: 8pt,
    [#sub[finals] #rtab(size: 0.85em, ("hall", "course"), ("RSF", "61A"), ("Wheeler", "61A"), ("RSF", "61B"))],
    [#sub[sizes] #rtab(size: 0.85em, ("room", "seats"), ("RSF", "900"), ("Wheeler", "700"), ("310 Soda", "40"))],
    [#sub[result] #rtab(size: 0.85em, ("course", "seats"), ("61A", "1600"))],
  )
  #sq(```
  SELECT course, SUM(seats) AS seats
    FROM finals, sizes WHERE hall = room
    GROUP BY course HAVING COUNT(*) > 1;
  ```)
  - #s("FROM finals, sizes WHERE hall = room") gives rows #box[(61A, RSF, 900)], #box[(61A, Wheeler, 700)], #box[(61B, RSF, 900)]. #box[310 Soda matches no hall.]
  - #s("GROUP BY course"): groups 61A (2 rows) and 61B (1 row).
  - #s("HAVING COUNT(*) > 1") drops the 61B group.
  - #s("SUM(seats)") for 61A: 900 + 700 = 1600.
]

// ============================ MODIFYING ============================
#sec[Modifying Tables][
  #sq(```
  CREATE TABLE [name] ([column], [column], ...);
  DROP TABLE [name];        -- or DROP TABLE IF EXISTS [name];
  INSERT INTO [table] VALUES ([value], [value], ...), ...;
  UPDATE [table] SET [column] = [expression] WHERE [condition];
  DELETE FROM [table] WHERE [condition];
  ```)
  #s("UNIQUE") after a column: no repeated values. #s("UPDATE")/#s("DELETE") with no #s("WHERE") change #sub[every] row.
  #line(length: 100%, stroke: (paint: GREY, thickness: 0.3pt, dash: (1pt, 1pt)))
  #sq(```
  DROP TABLE IF EXISTS users;
  CREATE TABLE users (id UNIQUE, first, last, email, role);
  INSERT INTO users VALUES
    (0, "Kay", "Ousterhout", "kayo@berkeley.edu", "Instructor");
  UPDATE users SET role = "TA" WHERE id = 3;
  DELETE FROM users WHERE role = "Student";
  ```)
]

#sec(last: true)[Python & SQL][
  #codeblock(lang: "py61a", ```
  import sqlite3
  db = sqlite3.Connection('users.db')
  db.execute('CREATE TABLE IF NOT EXISTS users (id, name);')
  users = db.execute("SELECT * FROM users").fetchall()
  for user in users:
      print(user)
  ```)
  #sub[SQL injection:] building a command by #sub[concatenating strings] lets input become code:
  #codeblock(lang: "py61a", ```
  name = "Robert'); DROP TABLE Students; --"
  cmd = "INSERT INTO Students VALUES ('" + name + "');"
  db.executescript(cmd)  # also runs DROP TABLE!
  ```)
  #sub[Fix:] pass values separately with #c("?") (never as code):
  #codeblock(lang: "py61a", ```
  db.execute("INSERT INTO Students VALUES (?)", [name])
  ```)
]