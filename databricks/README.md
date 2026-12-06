# BrzaKorpa – Planiranje Medallion arhitekture

Medallion arhitektura predstavlja organizaciju podataka kroz tri sloja: Bronze, Silver i Gold. Cilj je razdvajanje sirovih, očišćenih i agregiranih podataka namenjenih poslovnoj analizi.

## Bronze sloj (Raw)

Izvorni podaci preuzimaju se iz CSV i JSON fajlova koji se nalaze u Databricks Volume-u `workspace.raw.fajlovi`.

Izvorni podaci obuhvataju:

- `dnevno/` – dnevni CSV fajlovi sa podacima o dostavama
- `kurirske_sluzbe.json` – podaci o kurirskim službama
- `zone_dostave.json` – podaci o zonama dostave
- `zone_dostave_dodatak.csv` – dodatne zone dostave

Podaci se učitavaju u Delta tabele u okviru šeme `workspace.raw`.

Prilikom učitavanja potrebno je dodati sledeće kolone:

- `izvorni_fajl` – naziv izvornog fajla
- `ucitano_u` – datum i vreme učitavanja podataka

U ovom sloju podaci se ne čiste niti se uklanjaju greške i duplikati. Na taj način čuvaju se originalni podaci i omogućava njihova ponovna obrada.

## Silver sloj (Refined)

Podaci iz Bronze sloja čiste se, standardizuju i transformišu, a zatim se čuvaju u okviru šeme `workspace.refined`.

Pravila čišćenja i transformacije:

- Uklanjanje kolone `izvorni_fajl` iz tabele dostava.
- Uklanjanje duplikata.
- Uklanjanje redova gde je `package_count` jednak nuli, uz zadržavanje NULL vrednosti.
- Uklanjanje redova sa negativnom vrednošću `delivery_fee`.
- Uklanjanje redova gde je `delivery_distance` manji ili jednak nuli ili veći od 100 km.
- Uklanjanje redova gde je vreme predaje pre vremena preuzimanja dostave.
- Zamena decimalnog zareza decimalnom tačkom u koloni `delivery_fee`.
- Konverzija kolona u odgovarajuće tipove podataka.
- Dodavanje kolone `trajanje_min`, koja predstavlja trajanje dostave u minutima.
- Objedinjavanje podataka o zonama dostave u jednu tabelu.

Cilj Silver sloja je dobijanje kvalitetnih i konzistentnih podataka za dalju analizu.

## Gold sloj (Modeled)

Gold sloj sadrži agregirane podatke namenjene poslovnoj analizi i izveštavanju. Tabele se kreiraju na osnovu podataka iz Silver sloja i čuvaju u okviru šeme `workspace.modeled`.

### 1. Tabela dostave_po_danu

Predložene kolone:

- `dan` – datum preuzimanja dostave
- `broj_dostava` – ukupan broj dostava
- `ukupna_vrednost` – ukupna vrednost porudžbina

**Poslovno pitanje:** Kako se broj dostava i ukupna vrednost porudžbina menjaju tokom vremena i koji dani ostvaruju najveći promet?

**Granularnost:** Jedan red predstavlja jedan kalendarski dan.

Ova granularnost je odabrana jer omogućava praćenje dnevnih promena i poređenje obima poslovanja između različitih dana.

Podaci se mogu dodatno agregirati na nedeljnom ili mesečnom nivou i povezivati sa drugim tabelama preko datuma. Analiza pojedinačnih dostava zahteva korišćenje Silver sloja.

### 2. Tabela kasnjenja

Predložene kolone:

- `region` – region preuzimanja dostave
- `courier_id` – identifikator kurirske službe
- `naziv_sluzbe` – naziv kurirske službe
- `broj_dostava` – ukupan broj dostava
- `broj_sa_poznatim_rokom` – broj dostava sa poznatim obećanim vremenom
- `broj_kasnih` – broj zakasnelih dostava
- `procenat_kasnih` – procenat zakasnelih dostava među dostavama sa poznatim rokom

Dostava se smatra zakasnelom kada je `trajanje_min` veće od `obecano_vreme_min`.

Dostave čija služba nije pronađena u šifarniku zadržavaju se, a služba se označava kao Nepoznata. Ukoliko obećano vreme nije poznato, procenat kašnjenja za takvu grupu ostaje NULL.

**Poslovno pitanje:** Koje kurirske službe najčešće kasne i u kojim regionima?

**Granularnost:** Jedan red predstavlja jednu kombinaciju regiona i kurirske službe za posmatrani period.

Ova granularnost omogućava poređenje kurirskih službi unutar istog regiona, kao i poređenje iste službe između različitih regiona.

Podaci se mogu dodatno agregirati po regionu ili kurirskoj službi. Ukupan procenat kašnjenja računa se na osnovu ukupnog broja zakasnelih dostava i ukupnog broja dostava sa poznatim rokom.

Tabela se može povezati sa šifarnikom kurirskih službi preko kolone `courier_id`.