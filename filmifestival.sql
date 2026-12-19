PRAGMA foreign_keys = ON;

CREATE TABLE films (
  id INTEGER PRIMARY KEY, title TEXT NOT NULL, release_year INTEGER NOT NULL,
  genre TEXT NOT NULL, duration_minutes INTEGER NOT NULL
);
CREATE TABLE people (
  id INTEGER PRIMARY KEY, name TEXT NOT NULL, role TEXT NOT NULL, department TEXT NOT NULL
);
CREATE TABLE screenings (
  id INTEGER PRIMARY KEY, film_id INTEGER NOT NULL REFERENCES films(id),
  room TEXT NOT NULL, starts_at TEXT NOT NULL, status TEXT NOT NULL
);
CREATE TABLE access_log (
  id INTEGER PRIMARY KEY, person_id INTEGER NOT NULL REFERENCES people(id),
  door TEXT NOT NULL, accessed_at TEXT NOT NULL
);
CREATE TABLE camera_clues (
  id INTEGER PRIMARY KEY, location TEXT NOT NULL, observed_at TEXT NOT NULL,
  badge_role TEXT NOT NULL, note TEXT NOT NULL
);
CREATE TABLE tasks (
  id INTEGER PRIMARY KEY, person_id INTEGER NOT NULL REFERENCES people(id),
  description TEXT NOT NULL, completed_at TEXT, completed INTEGER NOT NULL DEFAULT 0
);
CREATE TABLE routes (
  id INTEGER PRIMARY KEY, destination TEXT NOT NULL UNIQUE,
  fuel INTEGER NOT NULL, clue TEXT NOT NULL
);
CREATE TABLE fuel_ledger (
  route_id INTEGER PRIMARY KEY REFERENCES routes(id), fuel_used INTEGER NOT NULL
);
CREATE TABLE action_plan (
  id INTEGER PRIMARY KEY, action TEXT NOT NULL, target TEXT NOT NULL
);
CREATE TABLE plan_events (
  id INTEGER PRIMARY KEY, operation TEXT NOT NULL, target TEXT NOT NULL
);
CREATE TRIGGER record_false_clue_delete
AFTER DELETE ON action_plan
WHEN OLD.target = 'Valevihje: laoruum'
BEGIN
  INSERT INTO plan_events(operation, target) VALUES ('DELETE', OLD.target);
END;

INSERT INTO films VALUES
 (1,'Varjude linn',2026,'noir',92),(2,'Viimane rong',2024,'thriller',105),
 (3,'Kuu taga',2025,'ulme',98),(4,'Soolane tuul',2023,'draama',111),
 (5,'Klaasist meri',2026,'noir',87),(6,'Lõputu lõige',2025,'draama',85);
INSERT INTO people VALUES
 (1,'Nora Vaher','festivali juht','korraldus'),(2,'Karl Kask','projektorist','tehnika'),
 (3,'Sander Lepp','turvatöötaja','turve'),(4,'Mia Saar','monteerija','järeltöötlus'),
 (5,'Eliis Tamm','produtsent','tootmine'),(6,'Riko Pärn','helitehnik','tehnika');
INSERT INTO screenings VALUES
 (1,1,'Suur saal','2026-11-18 20:00:00','katkestatud'),
 (2,2,'Väike saal','2026-11-18 18:00:00','toimunud'),
 (3,3,'Suur saal','2026-11-19 18:30:00','kavas'),
 (4,5,'Väike saal','2026-11-19 20:00:00','kavas');
INSERT INTO access_log VALUES
 (1,3,'läänevärav','2026-11-18 18:05:00'),(2,2,'projektoriruum','2026-11-18 19:20:00'),
 (3,5,'filmikogu','2026-11-18 19:31:00'),(4,4,'filmikogu','2026-11-18 19:36:00'),
 (5,3,'laoruum','2026-11-18 19:39:00'),(6,4,'montaažiruum','2026-11-18 19:42:00'),
 (7,2,'projektoriruum','2026-11-18 19:47:00'),(8,1,'Suur saal','2026-11-18 19:52:00'),
 (9,6,'helipult','2026-11-18 19:54:00');
INSERT INTO camera_clues VALUES
 (1,'filmikogu','2026-11-18 19:37:00','monteerija','Märgil oli ametinimetus monteerija; filmi montaaž on pooleli.'),
 (2,'laoruum','2026-11-18 19:40:00','turvatöötaja','Valehäire: inimene viis vaid statiivi, mitte originaalrulli.');
INSERT INTO tasks VALUES
 (1,2,'Kontrolli projektori valguskaart','2026-11-18 19:10:00',1),
 (2,4,'Kontrolli montaažiruumi varuvõtit','2026-11-18 19:28:00',1),
 (3,3,'Vaata üle läänevärava lint','2026-11-18 18:30:00',1),
 (4,5,'Kontrolli rulli arhiivikarpi',NULL,0),
 (5,1,'Valmista ette esilinastus',NULL,0),
 (6,6,'Testi helipulti',NULL,0);
INSERT INTO routes VALUES
 (1,'Tagaladu',4,'Käruraja jäljed viivad tagalattu.'),
 (2,'Raudteejaam',7,'Jaamas nähti filmikasti.'),
 (3,'Vana kino',3,'Vana kino töötaja leidis metallkarbi.'),
 (4,'Jõekai',6,'Kailt leiti märg filmiriba.'),
 (5,'Lennujaam',11,'Lennujaama pagasiletil oli tühi ümbris.');
