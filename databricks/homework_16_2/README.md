# Domaći zadatak 16.2 – Dimenziono modelovanje

## Zadatak 1 – Fitnes centar

### 1. Granularnost

Jedan red u tabeli činjenica `fact_prijave` predstavlja
jednu prijavu člana za određeni trening, uključujući
informaciju o prisustvu člana.

### 2. Dimenzije

- `dim_clan` – clan_key, clan_id, ime_clana
- `dim_datum` – datum_key, datum
- `dim_trening` – trening_key, trening_id, tip_treninga
- `dim_instruktor` – instruktor_key, instruktor_id,
ime_instruktora

### 3. Mere

- `broj_prijava` – vrednost 1 za svaku pojedinačnu prijavu.
- `clan_prisutan` – vrednost 1 ako je član prisustvovao
treningu, odnosno 0 ako nije.

### 4. Šema zvezde

![Fitnes centar](fitnes_centar.png)

---

## Zadatak 2 – Bioskop

### 1. Granularnost

Jedan red u tabeli činjenica `fact_prodaja_karata`
predstavlja jednu prodatu kartu za određenu
filmsku projekciju.

### 2. Dimenzije

- `dim_film` – film_key, naziv_filma, zanr
- `dim_datum` – datum_key, datum, mesec_godina
- `dim_bioskop` – bioskop_key, naziv_bioskopa, grad

### 3. Mere

- `broj_karata` – vrednost 1 za svaku pojedinačnu
prodatu kartu.
- `cena_karte` – cena pojedinačne prodate karte.

### 4. Šema zvezde

![Bioskop](bioskop.png)
