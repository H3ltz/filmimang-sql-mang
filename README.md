# Viimane kaader

**Mängi:** https://filmimang.helenh.dev/  
**Andmebaas:** SQLite 3, käitab sql.js WebAssembly sinu brauseris.

## Lugu

Koidu filmifestivali esilinastuse eel kaob filmi ainus originaalrull. Mängija on festivali uus uurija. Ta uurib kataloogi, ligipääsulogisid, kaameratõendeid ja töötajate ülesandeid, teeb piiratud taastamisplaani ning muudab andmebaasis festivali toiminguid. Edukas uurimine toob filmi publikuni.

## Mängujuhend

1. Ava toimik ja loe iga ülesande eesmärki ning skeemi.
2. Kirjuta ise SQL-päring. `Ctrl`/`⌘` + `Enter` käivitab selle.
3. Uuri andmeid vabalt. Nõutud tabelite, veergude ja seoste kirjeldus on mängus.
4. Ülesanne kontrollib päringu tulemust või andmebaasi tegelikku muudatust; päringu teksti ei võrrelda näidisvastusega.
5. Kasuta vihjeid vajadusel, etapi õnnestumisel ava järgmine tõend.
6. Algseisu taastamiseks vali **Alusta uuesti**.

Mängija brauseris loodud andmebaasi ei saadeta serverisse. Mäng toetab SELECT-päringuid ja mängu jaoks vajalikke `INSERT`, `UPDATE` ning `DELETE` muudatusi.

## SQL-i võimaluste kaart

| # | Võimalus | Kasutus mängus |
|---|---|---|
| 1 | SELECT | Tõendite veergude valimine igas uurimisülesandes |
| 2 | FROM | Tõendite tabeli valimine |
| 3 | DISTINCT | Kordumatute ruumide ja ametite leidmine |
| 4 | WHERE | Kuupäeva, žanri, asukoha ja staatuse järgi filtreerimine |
| 5 | Võrdlused | Aastate, skooride ja ajavahemike piiritlemine |
| 6 | AND | Aja ja ukse samaaegne sobitamine |
| 7 | OR | Mitme ukse või kahtlusaluse võrdlemine |
| 8 | IN | Võimalike ruumide loendi kontrollimine |
| 9 | LIKE | Märkmetest rulli või montaaži vihje leidmine |
| 10 | ORDER BY | Logide ja kandidaatide järjestamine |
| 11 | LIMIT | Kolme kiireima taastamisvõimaluse valimine |
| 12 | INNER JOIN | Inimeste, kaartide, tõendite ja filmide ühendamine |
| 13 | COUNT | Ligipääsude ja tööülesannete loendamine |
| 14 | SUM | Taastamisplaani kütusekulu arvutamine |
| 15 | GROUP BY | Külastuste ja ülesannete kokkuvõtted |
| 16 | INSERT | Mängija lisab valitud taastamistegevuse tegevusplaani |
| 17 | UPDATE | Mängija muudab esilinastuse oleku päästetuks |
| 18 | DELETE | Mängija eemaldab tegevusplaanist kasutatud valevihje |

## Käivitamine

Ava `index.html` staatilise veebiserveriga. `filmifestival.sql` peab asuma samas kataloogis. SQL-mootor laetakse sql.js CDN-ist.

## Läbimängimise tõendid

Lisa `screenshots/` kataloogi alguse, SQL-i ja tagasisidega edenemise ning lõpetamise pildid. Iga pildi juurde lisa lühike eestikeelne selgitus ja number mängimise järjekorras.

## Ajalugu ja reeglid

Järgi projekti `AGENTS.md`-i. Esimene commit sisaldab ainult seda faili; iga sisuline etapp lisatakse eraldi commit'ina.
