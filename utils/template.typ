// Minimal template for an assignment for a math course
// in university.
#let uni-assignment-template(
  title: [Title],
  author: [Author],
  module-name: [Course Name],
  sheet-number: [Sheet Number],
  problem-number: [Problem Number],
  body
) = {

  // Setup custom counter to run parallel to the page counter
  // caution: ugly code 
  let pagecounter = counter("pagecounter")
  // Page specifications
  set page(
    height: 297mm,
    width: 210mm,
    margin: 1in,
    header: locate(loc => {
      set text(10pt)
      /*
      let elems = query(
        selector(heading.where(level: 1)).after(loc),
        loc,
      )
      if elems != () {
        if counter(page).at(elems.first().location()) == counter(page).at(loc) {
          //No header on first page
          return
        }
      }
      let elems = query(
        selector(heading.where(level: 1)).before(loc),
        loc,
      )
      if elems != () {
       smallcaps[#title #problem-number] + h(1fr) + smallcaps[#author]
        }
        */
        
        if 1 == counter(page).at(loc).at(0) {
          //No header on first page
          return
        } else {
          smallcaps[#title #problem-number] + h(1fr) + h(1fr) + smallcaps[#author]
        }
      }
    ),
    footer: locate(loc => {
      set text(10pt)
      set align(center)
      
      let elems = query(
        selector(heading.where(level: 1)).before(loc),
        loc,
      )
      
        smallcaps[#module-name] + h(1fr) + str(counter(page).at(loc).at(0)) + h(1fr) + smallcaps[Blatt ] + smallcaps[#sheet-number] + smallcaps[, Aufgabe ] + smallcaps[ #problem-number]
      }
    ),
  ) 
  
  // Text specifications 
  set text(
    size: 12pt,
    font: "CMU Serif Roman",
  )
  // Change the line spacing
  set par(
    leading: 0.65em, // 1em = font size
    justify: true,
  )

  // Heading specifications 
  set heading(numbering: "1.")
  show heading: it => {
    set text(font: "CMU Serif Roman", weight: "regular")
    if it.level == 1 {
      // Heading for chapters 
      set align(left)
      text(size: 20pt)[
        #pad(top: 1mm, bottom: 1mm, it)
      ]
    } else if it.level == 2 {
      text(size: 16pt)[
        #pad(top: 3mm, bottom: 1mm, it)
      ]
    } else if it.level == 3 {
      text(size: 14pt)[
        #pad(top: 3mm, bottom: 1mm, it)
      ]
    } else if it.level == 4 {
      text(size: 12pt)[
        #pad(top: 3mm, bottom: 1mm, it)
      ]
    } else if it.level == 5 {
      text(size: 10pt)[
        #pad(top: 3mm, bottom: 1mm, it)
      ]
    }
  }
  

  // Title page 
  [
    #set align(center )
    #text(size: 26pt)[
      #pad(top: 1em, bottom: -5mm, [#title #problem-number])
    ]
    #text(size: 14pt)[
      #pad(top: 0em, bottom: 0em, author)
    ]
    #v(0mm)
  ]

  // Display the documents content
  body
}
