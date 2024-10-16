#let bold(content) = {
  text(font: "CMU Serif Bold", weight: "bold")[#content]
}

#let italic(content) = {
  text(font: "CMU Serif Italic", weight: "regular")[#content]
  }

#let bolditalic(content) = {
  text(size: 50pt, fill: red)[AHHH]
  }

#let definition(number, name, content) = {
  box(
    width: 100%, 
    height: auto,
    fill: rgb(225, 225, 225),
    radius: 10pt,
    inset: 0.5cm,
    [
      #bold[Definition #number: #name] \
      #v(5pt)
      #set text(size: 11pt)
      #box(inset: (top: -3mm), content)
    ]
  )
}

#let boxedlist(..content) = {
  box(
    width: 100%,
    inset: (
      right: 0.5cm,
      left: 0.5cm,
    ),
    list(
      ..content
    )
  )
} 

#let corres = $op(hat(#h(1pt) = #h(1pt)))$
#let isomorph = $op(tilde(#h(1pt) = #h(1pt)))$

#let endproof = [
  #set text(size: 0.75em)
  #align(right, $ballot$)
]

#let italic(content) = [
  #text(style: "italic", weight: "medium")[#content]
]

#let sspace = [
  #h(100cm)
]

#let circ = $op(circle.small)$
#let oplus = $op(plus.circle)$
#let otimes = $op(times.circle)$
#let odot = $op(dot.circle)$

#let rg(content) = $"rg"(content)$ 

#let sect_delim = align(right, line(length: 5%, stroke: 0.5pt))

#let sgn = $"sgn"$
#let char = $"char"$
#let Eig = $"Eig"$

#let staudihaufen = $#h(8pt) #move(dy: -0.3em, scale(200%, $. #h(-1.414pt) dot #h(-1.414pt) .$)) #h(8pt)$

#let subhead(content) = bold(text(size: 14pt)[#content])

#let ip(arg1, arg2) = $angle.l arg1, arg2 angle.r$

#let zwischproof(content) = align(center, box(
  width: 110%,
  stroke: 0.5pt,
  radius: 5pt,
  inset: 0.25cm,
  [
    #set text(size: 11pt)
    #set align(left)
    #italic[Zwischenüberlegung] \
    #content
  ]
))

#let circf = $op(circle.filled.small)$

#let smar(content) = context {
    let content = box($content$)
    if measure(content).width > measure($->$).width [
      $limits(content)^#[#context line(stroke: 0.048em, length: measure(content).width - measure($->$).width) #h(-0.055em) $->$]$
    ] else [
      $limits(content)^->$
    ]
}

#let startproof = text(style: "italic")[Beweis:]
#let symdif = $op(#scale(80%, $triangle.t$))$
