# Viimane kaader

**Mängi:** https://filmimang.helenh.dev/  
**Andmebaas:** SQLite 3.54.1, sql.js 1.16.0 WebAssembly kaudu, mängija brauseris.

## Lugu ja juhend

Koidu filmifestivali esilinastuse eel kaob filmi ainus originaalrull. Mängija uurib kataloogi, ligipääsulogisid, kaameratõendeid ja töötajate ülesandeid. Seejärel kavandab piiratud kütusega otsingu ning muudab andmebaasis festivali toiminguid.

Ava toimik, loe ülesande eesmärki, kirjuta ise SQL ja käivita see nupust või klahvidega Ctrl/⌘ + Enter. Skeem kirjeldab tabeleid, veerge ja seoseid. Mäng kontrollib päringu tegelikke ridu, SQLite'i täitmisplaani ja andmebaasis tehtud muudatusi; päringuteksti ei võrrelda näidisvastusega. Nii peab ülesande lahendus kasutama päriselt vajalikku tabelit ja SQL-võtet, samal ajal kui eri sobivad päringud töötavad. SQL-i veateade kuvatakse mängus. **Taasta algseis** loob uue mänguandmebaasi. Mängija päringud ei lahku brauserist.

SQL-redaktor pakub süntaksi ja kursori asukoha järgi märksõnu, tabeleid ning veerge. Näiteks `SE` päringu alguses pakub `SELECT`-it ja `FR` valitud veeru järel pakub `FROM`-i. Liigu valikus nooltega ning sisesta soovitus Tab-i või Enter-iga.

## SQL-i võimaluste kaart

| # | SQL | Kasutus mänguülesandes |
|---|---|---|
| 1 | SELECT | Tõend 1: filmide veergude valimine |
| 2 | FROM | Tõend 1: andmete allika määramine |
| 3 | DISTINCT | Tõend 2: kordumatute žanrite leidmine |
| 4 | WHERE | Tõendid 3–5 ja 8: ridade filtreerimine |
| 5 | Võrdlused | Tõend 3: aasta ja kestuse piirid |
| 6 | AND | Tõend 3: aasta, žanri ja kestuse tingimused |
| 7 | OR | Tõend 5: kahe kaameravihje otsing |
| 8 | IN | Tõend 4: mitme ukse logide leidmine |
| 9 | LIKE | Tõend 5: montaaži või rulli mainivad märkmed |
| 10 | ORDER BY | Tõendid 1, 4 ja 6: filmide, logide ja marsruutide järjestamine |
| 11 | LIMIT | Tõend 6: kolme odavaima sihtkoha valik |
| 12 | INNER JOIN | Tõendid 7 ja 8: inimeste, logide ja ülesannete ühendamine |
| 13 | COUNT | Tõendid 7 ja 8: külastuste ning lõpetatud tööde loendamine |
| 14 | SUM | Tõend 10: otsinguplaani kütusekulu arvutamine |
| 15 | GROUP BY | Tõendid 7 ja 8: külastajate ja osakondade kokkuvõtted |
| 16 | INSERT | Tõend 9: otsingute lisamine tegevusplaani ja kütusearvestusse |
| 17 | UPDATE | Tõend 12: seansi päästmine ja ettevalmistuse lõpetamine |
| 18 | DELETE | Tõend 11: valevihje eemaldamine tegevusplaanist |

## Arendus ja käivitamine

Esimene commit sisaldab ainult `AGENTS.md`-i. Iga sisuline etapp lisatakse eraldi commit'ina. Ava `index.html` staatilise veebiserveriga; `filmifestival.sql` peab asuma samas kataloogis. sql.js laaditakse CDN-ist.

## Läbimängimise ekraanipildid

Lisa `screenshots/` kataloogi pildid algusest, vahepealsest ülesandest (nähtav ülesanne, kirjutatud SQL ja tagasiside) ning lõpust. Lisa pildi kõrvale lühike selgitus ja number mängimise järjekorras.
