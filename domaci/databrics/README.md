# Planiranje Medallion arhitekture

Medallion arhitektura podataka se sastoji iz tri sloja: bronze, silver i gold.
Cilj ovakve organizacije podataka je da se jasno razdvoje odgovornosti svakog sloja.

## Bronze sloj (raw)

Izvorni podaci se preuzimaju iz CSV i JSON fajlova sa Volume-a: workspace.raw.fajlovi.
Glavni izvori podataka su sledeci fajlovi: 
- kuriske_sluzbe.json
- zone_dostave.json
- zone_dostave_dodatak.csv
- dnevno/ folder sa dostavama po danima
- za_alert/dostave_2024-02-29.csv

Prilikom ucitavanja potrebno je sacuvati informacije o poreklu podataka i vremenu ucitavanja.
Dodaje se sledeca kolona:
- izvorni_fajl
Sada nismo dodavali vreme ucitavanja ali je praksa da se i ona dodaje: ucitano_u.

## Silver sloj (refined)

Cilj ovog sloja je da se izvorni podaci ociste, transformisu prema odredjenom planu i pripreme za dalju analizu.
Pravila ciscenja i transformacije su: 
- izbacivanje kolone izvorni_fajl
- izbacivanje duplikata
- izbacivanje redova gde je package_count 0, ali prazno ostaje
- izbacivanje redova sa negativnom ocenom
- izbacivanje redova gde je delivery_distance 0 ili manje, ili vece od 100
- izbacivanje redova gde je predaja pre preuzimanja
- dodavanje nove kolone trajanje_min: od preuzimanja do predaje u minutima

## Gold sloj (modeled)

Gold sloj sadrzi agregirane podatke za dalju analizu i izvestavanje.

Predlozene su dve gold tabele.

### Tabela dostave_po_danu

Ova tabela sadrzi kolone: dan, broj_dostava i ukupna vrednost porudzbina.
Poslovno pitanje: Kako se menja broj dostava i ukupna vrednost porudzbina tokom vremena?
Granularnost tabele je jedan kalendarski dan. Ovom granularnoscu se omogucuje pracenje promena u broju dostava i poredjenje razlicitih dana. Podaci se dalje mogu agregirati na nedeljni ili mesecni nivo. Podaci se mogu povezivati sa drugim tabelama koje imaju datum kao zajednicku dimenziju.

### Tabela kasnjenja

Ova tabela sadrzi kolone: region, kurirska_sluzba, broj dostava i procenat_kasnih.
Za dostavu se smatra da je zakasnela ako je sledeci uslov zadovoljen: trajanje_min > obecano_vreme_min.
Jedan red predstavlja jednu kombinaciju regiona preuzimanja i kurirske sluzbe. 
Poslovno pitanje: Koje kombinacije regiona preuzimanja i kurirskih sluzbi imaju najveci procenat zakasnelih dostava? 
Podaci se dalje mogu povezivati sa drugim tabelama koje sadrze podatke o regionima ili kurirskim sluzbama. Podaci se mogu agregirati na nivou regiona ili kurirskih sluzbi. 