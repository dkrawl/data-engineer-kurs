# Domaći 17.1

## 2. Pitanja i odgovori

Kojim redom je dbt pokrenuo modele u koraku 4A2? Zašto baš tim?
Ocekivani redosled je: refined_dostave i refined_kurirske_sluzbe -> fact_dostave (zavisi od prethodna dva modela) -> fact_dnevne_dostave_po_sluzbi (zavisi od fact_dostave)
dbt model primenjue DAG zavisnosti i time obezbedjuje da se zavisni modeli izvrse tek nakon sto su njihovi ulazni modeli dostupni.

Šta je drugacije u Details za fact_dnevne_dostave_po_sluzbi u prvom i drugom
run-u?

Prilikom prvog run-a dbt kreira ciljnu tabelu i obradjuje sve dostupne podatke.
Prilikom narednih run-ova dbt prepoznaje da ciljna tabela vec postoji i primenjuje inkrementalni filter definisan pomocu is_incremental().
U nasem slucaju obradjuju se podaci od poslednjeg datuma koji vec postoji u ciljnoj tabeli, ukljucujuci i taj datum.


3. Zašto >=, a ne >? Šta bi se desilo bez unique_key?

Koristimo >= kako bismo ponovo obradili poslednji datum koji postoji u ciljnoj tabeli.
unique_key definiše kombinaciju kolona koja jedinstveno identifikuje agregirani red.
Bez unique_key dbt bi dodavao nove rezultate na postojece podatke. Pošto koristimo >=, agregirani redovi za poslednji datum mogli bi biti duplirani umesto azurirani.


4. Zašto je agg_kasnjenje_po_regionu view, iako dbt_project.yml kaže table?

Na vrhu SQL modela definisali smo: {{ config(materialized='view') }}. Ove definicija ima prednost u odnosu na dbt_project.yml.
I zato kreira view.


5. Koliko puta ste napisali / 60 ? Od sutra sati na dve decimale: na koliko mesta
menjate?

Konverzija minuta u sate se pojavljuje u 3 modela: fact_dnevne_dostave_po_sluzbi.sql, agg_kasnjenje_po_regionu.sql, dim_kurirska_sluzba.sql.
Zato menjamo na 3 mesta.


6. Stigne nov način placanja, '4'. Šta sve dopisujete u agg_kasnjenje_po_regionu?

Potrebno je dodati novu kolonu u selectu modela:

sum(case
    when f.payment_type = '4' then 1
    else 0
end) as placanje_4


7. Prag postane 30 minuta umesto 60: koliko mesta u modelu menjate?

Menjamo jedan uslov u modelu agg_kasnjenje_po_regionu.sql:
when f.trajanje_min > 30 then 1

Moramo da promenimo i naziv kolone: duze_od_30_min.
