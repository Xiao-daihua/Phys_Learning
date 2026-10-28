#import "@preview/thmbox:0.3.0": *

#let YLcolor = rgb(10%, 0%, 100%)
#let YL(content) = text(fill: YLcolor)[YL: [#content]]


#let ket(x) = $|#x chevron.r$
#let bra(x) = $chevron.l #x|$
#let braket(x, y) = $chevron.l #x|#y chevron.r$

#let exercise(number, title, body) = block(
  width: 100%,
  inset: 9pt,
  radius: 4pt,
  fill: rgb("#f3f6fb"),
  stroke: rgb("#b8c7dc") + 0.7pt,
  [
    *Exercise #number — #title*
    #body
  ],
)

#let solution(body) = block(
  width: 100%,
  inset: (
    left: 10pt,
    right: 10pt,
    top: 7pt,
    bottom: 8pt,
  ),
  fill: rgb("#fbfbfb"),
  stroke: (
    left: rgb("#527aa5") + 2pt,
  ),
  [
    *Solution.*
    #body
  ],
)

#import "@preview/cetz:0.5.2"
#import cetz.draw: *

#let rcft-blue = rgb("#0878c9")
#let rcft-red = rgb("#9d2135")
#let rcft-ink = rgb("#171717")

#let _stroke(color, width: 1.15pt, dashed: false) = if dashed {
  (paint: color, thickness: width, dash: "dashed")
} else {
  color + width
}

// A three-holed sphere with its dual trivalent graph.
#let pants-vertex(
  labels: ($j$, $k$, $i$),
  scale: 0.72,
  graph: true,
) = box(
  baseline: 43%,
  cetz.canvas(length: 1cm * scale, {
    let s = _stroke(rcft-ink)
    let r = _stroke(rcft-red, width: 1.25pt)
    let rear = _stroke(rcft-ink, dashed: true)

    // Boundary circles.
    circle((-1.55, 0.72), radius: (0.18, 0.36), stroke: s)
    circle((-1.55,-0.72), radius: (0.18, 0.36), stroke: s)

    bezier(
      (1.55,-0.36), (1.55,0.36),
      (1.80,-0.36), (1.80,0.36),
      stroke: s,
    )
    bezier(
      (1.55,0.36), (1.55,-0.36),
      (1.30,0.36), (1.30,-0.36),
      stroke: rear,
    )

    // Surface silhouette.
    bezier(
      (-1.55,1.08), (1.55,0.36),
      (-0.65,1.08), (0.40,0.62),
      stroke: s,
    )
    bezier(
      (-1.55,-1.08), (1.55,-0.36),
      (-0.65,-1.08), (0.40,-0.62),
      stroke: s,
    )
    bezier(
      (-1.55,0.36), (-1.55,-0.36),
      (-0.65,0.32), (-0.65,-0.32),
      stroke: s,
    )

    if graph {
      bezier(
        (-1.38,0.72), (-0.20,0),
        (-0.82,0.62), (-0.55,0.16),
        stroke: r,
      )
      bezier(
        (-1.38,-0.72), (-0.20,0),
        (-0.82,-0.62), (-0.55,-0.16),
        stroke: r,
      )
      bezier(
        (-0.20,0), (1.55,0),
        (0.35,0), (0.95,0),
        stroke: r,
      )
      circle(
        (-0.20,0),
        radius: 0.055,
        fill: rcft-red,
        stroke: none,
      )
    }

    content((-1.95,0.72), labels.at(0))
    content((-1.95,-0.72), labels.at(1))
    content((1.98,0), labels.at(2))
  }),
)

// A four-holed sphere.
// channel may be "s", "t", or "u".
// Blue: pants cut.
// Red: dual trivalent graph specifying the conformal-block channel.
#let four-block(
  channel: "s",
  labels: ($3$, $2$, $4$, $1$),
  internal: $p$,
  scale: 0.62,
  graph: true,
  seam: true,
) = box(
  baseline: 44%,
  cetz.canvas(length: 1cm * scale, {
    let s = _stroke(rcft-ink)
    let rear = _stroke(rcft-ink, dashed: true)
    let b = _stroke(rcft-blue, width: 1.25pt)
    let b-rear = _stroke(
      rcft-blue,
      width: 1.25pt,
      dashed: true,
    )
    let r = _stroke(rcft-red, width: 1.25pt)

    // Four boundary circles.
    circle((-2,1.2), radius: (0.20,0.50), stroke: s)
    circle((-2,-1.2), radius: (0.20,0.50), stroke: s)

    bezier(
      (2,0.70), (2,1.70),
      (2.27,0.70), (2.27,1.70),
      stroke: s,
    )
    bezier(
      (2,1.70), (2,0.70),
      (1.73,1.70), (1.73,0.70),
      stroke: rear,
    )
    bezier(
      (2,-1.70), (2,-0.70),
      (2.27,-1.70), (2.27,-0.70),
      stroke: s,
    )
    bezier(
      (2,-0.70), (2,-1.70),
      (1.73,-0.70), (1.73,-1.70),
      stroke: rear,
    )

    // Surface silhouette.
    bezier(
      (-2,1.70), (0,0.90),
      (-1.10,1.70), (-0.75,0.90),
      stroke: s,
    )
    bezier(
      (0,0.90), (2,1.70),
      (0.75,0.90), (1.10,1.70),
      stroke: s,
    )
    bezier(
      (-2,-1.70), (0,-0.90),
      (-1.10,-1.70), (-0.75,-0.90),
      stroke: s,
    )
    bezier(
      (0,-0.90), (2,-1.70),
      (0.75,-0.90), (1.10,-1.70),
      stroke: s,
    )
    bezier(
      (-2,-0.70), (-2,0.70),
      (-0.65,-0.65), (-0.65,0.65),
      stroke: s,
    )
    bezier(
      (2,-0.70), (2,0.70),
      (0.65,-0.65), (0.65,0.65),
      stroke: s,
    )

    // Pants-decomposition curve.
    if seam {
      if channel == "s" {
        bezier(
          (0,-0.90), (0,0.90),
          (0.36,-0.90), (0.36,0.90),
          stroke: b,
        )
        bezier(
          (0,0.90), (0,-0.90),
          (-0.36,0.90), (-0.36,-0.90),
          stroke: b-rear,
        )
      } else if channel == "t" {
        bezier(
          (-0.98,0), (0.98,0),
          (-0.98,0.32), (0.98,0.32),
          stroke: b,
        )
        bezier(
          (0.98,0), (-0.98,0),
          (0.98,-0.32), (-0.98,-0.32),
          stroke: b-rear,
        )
      } else {
        bezier(
          (-0.70,0.92), (0.70,-0.92),
          (-0.25,0.25), (0.25,-0.25),
          stroke: b,
        )
        bezier(
          (0.70,-0.92), (-0.70,0.92),
          (0.18,-0.18), (-0.18,0.18),
          stroke: b-rear,
        )
      }
    }

    // Dual trivalent graph.
    if graph {
      if channel == "s" {
        bezier(
          (-1.80,1.20), (-0.60,0),
          (-1.25,1.08), (-0.85,0.30),
          stroke: r,
        )
        bezier(
          (-1.80,-1.20), (-0.60,0),
          (-1.25,-1.08), (-0.85,-0.30),
          stroke: r,
        )
        bezier(
          (2.00,1.20), (0.60,0),
          (1.35,1.08), (0.90,0.30),
          stroke: r,
        )
        bezier(
          (2.00,-1.20), (0.60,0),
          (1.35,-1.08), (0.90,-0.30),
          stroke: r,
        )
        line((-0.60,0), (0.60,0), stroke: r)

        circle(
          (-0.60,0),
          radius: 0.055,
          fill: rcft-red,
          stroke: none,
        )
        circle(
          (0.60,0),
          radius: 0.055,
          fill: rcft-red,
          stroke: none,
        )
        content((0,0.28), internal)
      } else if channel == "t" {
        bezier(
          (-1.80,1.20), (0,0.60),
          (-1.20,1.10), (-0.45,0.70),
          stroke: r,
        )
        bezier(
          (2.00,1.20), (0,0.60),
          (1.25,1.10), (0.45,0.70),
          stroke: r,
        )
        bezier(
          (-1.80,-1.20), (0,-0.60),
          (-1.20,-1.10), (-0.45,-0.70),
          stroke: r,
        )
        bezier(
          (2.00,-1.20), (0,-0.60),
          (1.25,-1.10), (0.45,-0.70),
          stroke: r,
        )
        line((0,-0.60), (0,0.60), stroke: r)

        circle(
          (0,0.60),
          radius: 0.055,
          fill: rcft-red,
          stroke: none,
        )
        circle(
          (0,-0.60),
          radius: 0.055,
          fill: rcft-red,
          stroke: none,
        )
        content((0.30,0), internal)
      } else {
        bezier(
          (-1.80,1.20), (-0.38,0.45),
          (-1.18,1.05), (-0.65,0.62),
          stroke: r,
        )
        bezier(
          (2.00,-1.20), (-0.38,0.45),
          (1.20,-1.05), (0.10,0.18),
          stroke: r,
        )
        bezier(
          (2.00,1.20), (0.38,-0.45),
          (1.18,1.05), (0.65,-0.18),
          stroke: r,
        )
        bezier(
          (-1.80,-1.20), (0.38,-0.45),
          (-1.18,-1.05), (-0.10,-0.62),
          stroke: r,
        )
        line((-0.38,0.45), (0.38,-0.45), stroke: r)

        circle(
          (-0.38,0.45),
          radius: 0.055,
          fill: rcft-red,
          stroke: none,
        )
        circle(
          (0.38,-0.45),
          radius: 0.055,
          fill: rcft-red,
          stroke: none,
        )
        content((0.28,0.25), internal)
      }
    }

    content((-2.40,1.20), labels.at(0))
    content((2.42,1.20), labels.at(1))
    content((-2.40,-1.20), labels.at(2))
    content((2.42,-1.20), labels.at(3))
  }),
)

// A one-holed torus.
// channel "a" and "b" are exchanged by the modular S move.
#let torus-block(
  channel: "a",
  external: $j$,
  internal: $i$,
  scale: 0.70,
) = box(
  baseline: 43%,
  cetz.canvas(length: 1cm * scale, {
    let s = _stroke(rcft-ink)
    let b = _stroke(rcft-blue, width: 1.25pt)
    let b-rear = _stroke(
      rcft-blue,
      width: 1.25pt,
      dashed: true,
    )
    let r = _stroke(rcft-red, width: 1.25pt)

    // Surface.
    circle((-1.55,0), radius: (0.18,0.42), stroke: s)

    bezier(
      (-1.55,0.42), (0.85,1.00),
      (-0.75,0.42), (0.10,1.25),
      stroke: s,
    )
    bezier(
      (0.85,1.00), (0.85,-1.00),
      (1.75,0.80), (1.75,-0.80),
      stroke: s,
    )
    bezier(
      (0.85,-1.00), (-1.55,-0.42),
      (0.10,-1.25), (-0.75,-0.42),
      stroke: s,
    )

    // Handle.
    circle(
      (0.42,0),
      radius: (0.48,0.25),
      stroke: s,
    )

    // Two basic sewing cycles.
    if channel == "a" {
      bezier(
        (-0.20,-0.72), (-0.20,0.72),
        (0.18,-0.72), (0.18,0.72),
        stroke: b,
      )
      bezier(
        (-0.20,0.72), (-0.20,-0.72),
        (-0.58,0.72), (-0.58,-0.72),
        stroke: b-rear,
      )
    } else {
      bezier(
        (-0.10,0), (1.00,0),
        (-0.05,0.32), (0.95,0.32),
        stroke: b,
      )
      bezier(
        (1.00,0), (-0.10,0),
        (0.95,-0.32), (-0.05,-0.32),
        stroke: b-rear,
      )
    }

    // Dual graph.
    bezier(
      (-1.38,0), (-0.28,0),
      (-1.00,0), (-0.62,0),
      stroke: r,
    )
    bezier(
      (-0.28,0), (0.72,0),
      (-0.05,0.48), (0.95,0.48),
      stroke: r,
    )
    bezier(
      (0.72,0), (-0.28,0),
      (0.95,-0.48), (-0.05,-0.48),
      stroke: r,
    )
    circle(
      (-0.28,0),
      radius: 0.055,
      fill: rcft-red,
      stroke: none,
    )

    content((-1.95,0), external)
    content((-0.28,0.66), internal)
  }),
)
