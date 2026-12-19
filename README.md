# Viimane kaader

**Mängi:** https://filmimang.helenh.dev/  
**Andmebaas:** SQLite 3 sql.js WebAssembly kaudu, mängija brauseris.

## Lugu ja juhend

Koidu filmifestivali esilinastuse eel kaob filmi ainus originaalrull. Mängija uurib kataloogi, ligipääsulogisid, kaameratõendeid ja töötajate ülesandeid. Seejärel kavandab piiratud kütusega otsingu ning muudab andmebaasis festivali toiminguid.

Ava toimik, loe ülesande eesmärki, kirjuta ise SQL ja käivita see nupust või klahvidega Ctrl/⌘ + Enter. Skeem kirjeldab tabeleid, veerge ja seoseid. Päringu teksti ei võrrelda näidisvastusega: mäng kontrollib tulemusi või andmebaasi tegelikku seisu. SQL-i veateade kuvatakse mängus. **Taasta algseis** loob uue mänguandmebaasi. Mängija päringud ei lahku brauserist.

SQL-redaktor pakub süntaksi ja kursori asukoha järgi märksõnu, tabeleid ning veerge. Näiteks `SE` päringu alguses pakub `SELECT`-it ja `FR` valitud veeru järel pakub `FROM`-i. Liigu valikus nooltega ning sisesta soovitus Tab-i või Enter-iga.

## SQL-i võimaluste kaart

| # | SQL | Kasutus mänguülesandes |
|---|---|---|
| 1 | SELECT | Tõendite veergude valimine |
| 2 | FROM | Andmete allika valimine |
| 3 | DISTINCT | Kordumatute žanrite leidmine |
| 4 | WHERE | Filmide, logide ja ülesannete filtreerimine |
| 5 | Võrdlused | Aasta, kestuse ja kütuse piirid |
| 6 | AND | Aasta, žanri ja kestuse samaaegne sobitamine |
| 7 | OR | Kaameramärkmetest kahe vihjeotsingu tegemine |
| 8 | IN | Mitme ukse logide leidmine |
| 9 | LIKE | Montaaži/rulli mainivate märkmete otsing |
| 10 | ORDER BY | Filmide, logide ja marsruutide järjestus |
| 11 | LIMIT | Kolme odavaima sihtkoha valik |
| 12 | INNER JOIN | Inimeste, kaartide ja ülesannete ühendamine |
| 13 | COUNT | Külastuste ja lõpetatud tööde loendamine |
| 14 | SUM | Otsinguplaani kütusekulu arvutamine |
| 15 | GROUP BY | Külastuste ja tööde kokkuvõte |
| 16 | INSERT | Otsingute lisamine tegevusplaani ja kütusearvestusse |
| 17 | UPDATE | Seansi päästmine ja ettevalmistuse lõpetamine |
| 18 | DELETE | Tõendatud valevihje eemaldamine tegevusplaanist |

## Arendus ja käivitamine

Esimene commit sisaldab ainult `AGENTS.md`-i. Iga sisuline etapp lisatakse eraldi commit'ina. Ava `index.html` staatilise veebiserveriga; `filmifestival.sql` peab asuma samas kataloogis. sql.js laaditakse CDN-ist.

## Läbimängimise ekraanipildid

Lisa `screenshots/` kataloogi pildid algusest, vahepealsest ülesandest (nähtav ülesanne, kirjutatud SQL ja tagasiside) ning lõpust. Lisa pildi kõrvale lühike selgitus ja number mängimise järjekorras.
