## Medallion arhitektura

Podaci su organizovani prema medallion arhitekturi na tri osnovne seme: raw, refined i modeled.

Podela na ove seme predstavlja separaciju odgovornosti gde svaki sloj/sema ima svoje zasebne karakteristike.

## Namena šema

#### Raw sema (bronze)

Sema raw preuzima sirove podatke iz fajlova koji se nalaze u databrics Volume. Nema nikakvih izmena i transformacija
podataka, podaci se preuzimaju u svom izvornom obliku.

Ocekivani podaci:
- podaci o dostavama.
- podaci o kurirskim službama.
- podaci o regionima i lokacijama dostave.

Podaci u ovoj semi mogu sadrzati duplikate, nedostajuce vrednosti i neispravne podatke.

#### Refined sema (silver)

Sema refined sadrzi ociscene podatke koji su prosli odredjenu validaciju.

Ocekivani podaci:
- podaci o dostavama bez duplikata
- standardizovani tipovi podataka - datumi, numericke vrednosti
- ocisceni numericki podaci - izbacene negativne vrednosti tamo gde moraju biti pozitivne

Cilj ove seme je da obezbedi pouzdane podatke koji se kasnije mogu koristiti u sledecem sloju za obradu i analizu.

#### Modeled sema (gold)

Sema modeled sadrzi agregirane i transformisane podatke koji se koriste za analizu.

Ocekivani podaci:
- broj dostava i ukupna vrednost porudzbina po danima
- broj dostava i procenat zakasnelih dostava po regionima i kurirskim sluzbama

Podaci u ovoj semi su agregirani tako da odgovaraju na poslovna pitanja.
 i analitički obrađenih podataka. Time se poboljšavaju kvalitet podataka, preglednost procesa i mogućnost ponovne upotrebe podataka u različitim analitičkim zadacima.