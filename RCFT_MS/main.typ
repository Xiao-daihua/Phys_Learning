#import "env/mytemp.typ": *
#import "env/lib.typ": *

#show: notetemp.with(
    title: [Note on RCFTs],
    author: [Yu Liu],
    abstract: [
    ],
)

#pagebreak()
#include "doc/intro.typ"

#pagebreak()
#include "doc/sec1.typ"

#pagebreak()
#include "doc/sec2.typ"

#pagebreak()
#bibliography("references.bib")

