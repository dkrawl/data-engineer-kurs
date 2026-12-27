## Zadatak 1.3 – Severity

1. Da li je test prosao ili dobio WARN?

Test nije prosao, vec je dobio status WARN. Test je pronasao vrednost payment_type koja nije bila navedena u listi dozvoljenih vrednosti. dbt je problem prijavio kao upozorenje.

2. Da li je dbt nastavio izvrsavanje?

dbt je nastavio izvrsavanje jer WARN status ne predstavlja blokirajucu gresku. Model je uspesno napravljen, a upozorenje je prikazano u rezultatima testiranja.

3. Koja je razlika u ponasanju kada se ukloni severity: warn?

Kada se ukloni severity: warn, podrazumevani nivo je error. U tom slucaju, isti problem dovodi do FAIL statusa testa. dbt prijavljuje neuspesno izvrsavanje i vraca gresku. Takodje, neuspesan test sprecava izvrsavanje zavisnih modela.
