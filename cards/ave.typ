// Ave María — Typst prototype of cards/ave.tex.
// Build: typst compile --root . cards/ave.typ
#import "/laudate.typ": *

#show: card

#icon("/icons/salus_populi_romani.jpg")

#poem-title[Ave María]

#let widest = [Et ne nos indúcas in tentatiónem]

#verse(
  width-from: widest,
  [#lettrine[A][ve María],],
  vin[grátia plena,],
  vin[Dóminus tecum:],
  [benedícta tu in muliéribus,],
  [et benedíctus fructus ventris tui,],
  [Iesus.],
)

#verse(
  width-from: widest,
  [Sancta María,],
  [Mater Dei,],
  [ora pro nobis peccatóribus,],
  [nunc et in hora mortis nostræ.],
  [Amen.],
)

#v(1fr)
#attrib[II]
