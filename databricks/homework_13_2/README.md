# Medallion arhitektura - BrzaKorpa

## Raw (Bronze)

Sadrzi sirove podatke ucitane iz CSV i JSON fajlova.

- Podaci o dostavama.
- Podaci o kurirskim sluzbama.
- Podaci o zonama dostave.

Podaci se cuvaju u izvornom obliku, bez ciscenja.

## Refined (Silver)

Sadrzi ociscene i transformisane podatke iz Raw sloja.

- Dostave bez duplikata i neispravnih vrednosti.
- Standardizovani tipovi podataka.
- Izracunato trajanje dostave.
- Objedinjeni podaci o zonama dostave.

Podaci su pripremljeni za dalju analizu.

## Modeled (Gold)

Sadrzi agregirane podatke iz Refined sloja.

- Broj dostava i ukupna vrednost porudzbina po danu.
- Broj dostava i procenat kasnjenja po regionu i kurirskoj sluzbi.

Podaci se koriste za poslovnu analizu i izvestavanje.