# Domaći 18.1 – dbt

## 1.2 – Provera modela i testova

`dbt build --select fact_dnevni_pregled_po_nacinu_placanja` završio se sa `PASS 5`, `WARN 0`, `ERROR 0` i `SKIP 0`. Prošli su model i sva četiri testa.

![Uspešan build modela i četiri testa](screenshots/01_build_pass.webp.png)

## 1.3 – Razlika između WARN i ERROR

Privremeno sam uklonio `"3"` iz liste dozvoljenih vrednosti za `payment_type`.
Sa `severity: warn`, test `accepted_values` prijavio je upozorenje, a build se završio sa statusom `Success`. Rezultat je bio `PASS 4`, `WARN 1`, `ERROR 0` i `SKIP 0`.

![Build sa upozorenjem](screenshots/02_severity_warn.webp.png)

Sa istom listom `["1", "2"]` i uklonjenim `severity: warn`, isti test prijavio je grešku, a build je dobio status `Failed`. Rezultat je bio `PASS 4`, `WARN 0`, `ERROR 1` i `SKIP 0`.

![Build sa greškom](screenshots/03_severity_error.webp.png)

Konačna konfiguracija koristi listu `["1", "2", "3"]` i `severity: warn`.

## 2.3 – Projektna promenljiva

U `dbt_project.yml` je `minimalna_vrednost: 500`. Pokretanje modela `agg_dostave_po_trajanju` bez `--vars` uspešno je završeno sa tim pragom.

![Uspešno pokretanje sa pragom 500](screenshots/04_prag_500.webp.png)

Opcija `--vars '{minimalna_vrednost: 1000}'` postavlja prag od 1.000 RSD samo za to pokretanje. U `dbt_project.yml` ostaje vrednost `500`.

![Uspešno pokretanje sa pragom 1000](screenshots/05_prag_1000.webp.png)