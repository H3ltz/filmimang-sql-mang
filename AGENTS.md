# Projekti tööreeglid

- Enne töö alustamist vaata GitHubi issue'idest, kas sama muudatuse jaoks on juba issue olemas. Ära loo duplikaati.
- Iga muudatus algab issue'ga, kus on eesmärk ja kontrollitavad vastuvõtukriteeriumid.
- Kirjuta issue pealkirjad Connextra vormis: `As a <role>, I want <change>, so that <benefit>.`
- Sõnasta kasutajale kuvatavad veateated Connextra vormis: ütle, kes vajab mida ja miks, näiteks `Mängijana tahan näha SQL-i veateadet, et saaksin päringu parandada.`
- Tee iga issue jaoks eraldi tööharu. Ära arenda muudatust otse `main`-harus.
- Hoia issue muudatused haru sees üheks commit'iks. Enne ühendamist näita muudatust kasutajale ja oota tema kinnitust.
- Pärast kinnitust ühenda haru muudatused ühe commit'ina `main`-i, push'i `main`, sulge seotud issue ning kustuta tööharu.
- Kui kasutaja pole muudatust kinnitanud, ära ühenda, push'i `main`-i, sulge issue't ega kustuta tööharu.

- Loo omanäoline SQL-mäng, mille eesmärk ja edenemine on mängijale selged.
- Mängija kirjutab SQL-i ise. Päring käivitub SQLite'is ning mäng kontrollib tulemust või andmebaasi muutust.
- Võimalda andmeid uurida ja algseis taastada. Kuva tabelid, veerud ja nende seosed.
- Kata mänguülesannetega kõik 18 nõutud SQL-i võimalust.
- Lisa sisulised muudatused issue'ga seotud ühe commit'ina pärast kinnitust.
- Hoia README-s käivitusjuhend, mängujuhend, avalik aadress ja SQL-i võimaluste kaart.
- Lisa läbimängimise ekraanipildid koos selgitustega mängimise järjekorras.
