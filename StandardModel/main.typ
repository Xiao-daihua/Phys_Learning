#import "env/mytemp.typ": *
#import "env/lib.typ": *

#show: notetemp.with(
    title: [The Standard Model],
    author: [Yu Liu],
    abstract: [],
)

#include "doc/sec1.typ"

#pagebreak()
#include "doc/sec2.typ"

#pagebreak()
#include "doc/sec3.typ"

#pagebreak()
#include "doc/sec4.typ"

#pagebreak()
#include "doc/sec5.typ"

#pagebreak()
#include "doc/sec6.typ"

#pagebreak()
#include "doc/sec7.typ"

#pagebreak()
#include "doc/sec8.typ"

#pagebreak()
#bibliography("references.bib")

