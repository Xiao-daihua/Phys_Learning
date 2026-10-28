#import "env/mytemp.typ": *
#import "env/lib.typ": *

#show: notetemp.with(
    title: [Core Concepts in\ Quantum Field Theory],
    author: [Yu Liu],
    abstract: [
        This is a note on pieces of knowledge in QFT.
    ],
)
#chapter[Fundamental Ideas]
#include "doc/fundamental.typ"


#chapter[Renormalization]
#include "doc/renormalization.typ"


#pagebreak()
#bibliography("references.bib")

