-- Treningsenter 
INSERT INTO Treningsenter VALUES ('Øya', 'Vangslundsgate 2');
INSERT INTO Treningsenter VALUES ('Dragvoll', 'Loholt allé 81');
INSERT INTO Treningsenter VALUES ('Gløshaugen', 'Ch.Fredriksgate 20');
INSERT INTO Treningsenter VALUES ('Moholt', 'Moholt allmenning 2');
INSERT INTO Treningsenter VALUES ('DMMH', 'Thrond Nergaards veg 7');
 
-- Fasiliteter
INSERT INTO Fasilitet VALUES ('Gardrober', 'Garderober med oppbevaringsskap for medlemmer');
INSERT INTO Fasilitet VALUES ('Gruppetrening', 'Sal for organiserte gruppetimer med instruktør');
INSERT INTO Fasilitet VALUES ('Egentrening', 'Treningsområde med apparater og frivekter for individuell trening');
INSERT INTO Fasilitet VALUES ('Utholdenhet', 'Kondisjonsområde med tredemøller, sykler og romaskiner');
INSERT INTO Fasilitet VALUES ('Yoga', 'Rolig treningssal tilrettelagt for yoga og bevegelighetstrening');
INSERT INTO Fasilitet VALUES ('Klatring', 'Innendørs klatrevegg for buldring og tauklatring');
INSERT INTO Fasilitet VALUES ('Spinning', 'Spinningsal med stasjonære sykler og instruktørbaserte timer');
INSERT INTO Fasilitet VALUES ('Hall', 'Flerbrukshall for ballidrett og annen fysisk aktivitet');
INSERT INTO Fasilitet VALUES ('Badstue', 'Oppvarmet badstue for restitusjon og velvære etter trening');
INSERT INTO Fasilitet VALUES ('Dusj', 'Dusjanlegg tilgjengelig i tilknytning til garderober');
INSERT INTO Fasilitet VALUES ('Ubemannet treningssenter', 'Treningssenter tilgjengelig med adgangskort uten bemanning');
INSERT INTO Fasilitet VALUES ('Squash', 'Squashbaner med vegger og markeringer for squashspill');
INSERT INTO Fasilitet VALUES ('Bemannet resepsjon', 'Resepsjonsområde med ansatte for service og medlemsoppfølging');

-- Legger til Fasiliteter
INSERT INTO Tilbyr VALUES ('Gardrober', 'Øya');
INSERT INTO Tilbyr VALUES ('Gruppetrening', 'Øya');
INSERT INTO Tilbyr VALUES ('Egentrening', 'Øya');
INSERT INTO Tilbyr VALUES ('Utholdenhet', 'Øya');
INSERT INTO Tilbyr VALUES ('Yoga', 'Øya');
INSERT INTO Tilbyr VALUES ('Klatring', 'Øya');
INSERT INTO Tilbyr VALUES ('Spinning', 'Øya');
INSERT INTO Tilbyr VALUES ('Hall', 'Øya');
INSERT INTO Tilbyr VALUES ('Badstue', 'Øya');
INSERT INTO Tilbyr VALUES ('Dusj', 'Øya');
INSERT INTO Tilbyr VALUES ('Ubemannet treningssenter', 'Øya');
INSERT INTO Tilbyr VALUES ('Gardrober', 'Dragvoll');
INSERT INTO Tilbyr VALUES ('Egentrening', 'Dragvoll');
INSERT INTO Tilbyr VALUES ('Spinning', 'Dragvoll');
INSERT INTO Tilbyr VALUES ('Yoga', 'Dragvoll');
INSERT INTO Tilbyr VALUES ('Squash', 'Dragvoll');
INSERT INTO Tilbyr VALUES ('Hall', 'Dragvoll');
INSERT INTO Tilbyr VALUES ('Badstue', 'Dragvoll');
INSERT INTO Tilbyr VALUES ('Dusj', 'Dragvoll');
INSERT INTO Tilbyr VALUES ('Bemannet resepsjon', 'Dragvoll');

-- Legger til Åpningstider og Bemanning
INSERT INTO Åpningstider VALUES ('Øya', 'Man', '05:00', '23:59');
INSERT INTO Åpningstider VALUES ('Øya', 'Tir', '05:00', '23:59');
INSERT INTO Åpningstider VALUES ('Øya', 'Ons', '05:00', '23:59');
INSERT INTO Åpningstider VALUES ('Dragvoll', 'Man', '05:00', '23:59');
INSERT INTO Åpningstider VALUES ('Dragvoll', 'Tir', '05:00', '23:59');
INSERT INTO Åpningstider VALUES ('Dragvoll', 'Ons', '05:00', '23:59');
INSERT INTO Bemanning VALUES ('Dragvoll', 'Man', '08:00', '12:00');
INSERT INTO Bemanning VALUES ('Dragvoll', 'Man', '15:00', '22:00');
INSERT INTO Bemanning VALUES ('Dragvoll', 'Tir', '15:00', '22:00');
INSERT INTO Bemanning VALUES ('Dragvoll', 'Ons', '08:00', '12:00');
INSERT INTO Bemanning VALUES ('Dragvoll', 'Ons', '15:00', '22:00');

-- Legger til Saler
INSERT INTO Sal VALUES ('Øya', 1, 38, 'Sykkelsal');
INSERT INTO Sal VALUES ('Øya', 2, 20, 'Spinningsal');
INSERT INTO Sal VALUES ('Øya', 3, 50, 'Tredemøllesal');
INSERT INTO Sal VALUES ('Dragvoll', 1, 20, 'Spinningsal');
INSERT INTO Sal VALUES ('Dragvoll', 2, 30, 'Tredemøllesal');

-- Idrettslag
INSERT INTO Idrettslag VALUES ('L001', 'NTNUI Løping');
INSERT INTO Idrettslag VALUES ('L002', 'NTNUI Sykkel');
INSERT INTO Idrettslag VALUES ('L003', 'NTNUI Fotball');

-- Brukere
INSERT INTO Bruker VALUES ('B001', 'Johnny Hansen', 'johnny@stud.ntnu.no', '12345678', '2026-01-10');
INSERT INTO Bruker VALUES ('B002', 'Emma Olsen', 'emma@stud.ntnu.no', '87654321', '2026-01-12');
INSERT INTO Bruker VALUES ('B003', 'Noah Berg', 'noah@stud.ntnu.no', '93456781', '2026-01-14');

-- Instruktører
INSERT INTO Instruktør VALUES ('I001', 'Eirin');
INSERT INTO Instruktør VALUES ('I002', 'Siri');
INSERT INTO Instruktør VALUES ('I003', 'Jorunn');
INSERT INTO Instruktør VALUES ('I004', 'Ramona');
INSERT INTO Instruktør VALUES ('I005', 'Trine');
INSERT INTO Instruktør VALUES ('I006', 'Nora');
INSERT INTO Instruktør VALUES ('I007', 'Håkon');
INSERT INTO Instruktør VALUES ('I008', 'Hanne');
INSERT INTO Instruktør VALUES ('I009', 'Ada');
INSERT INTO Instruktør VALUES ('I010', 'Sindre');
INSERT INTO Instruktør VALUES ('I011', 'Kaja');
INSERT INTO Instruktør VALUES ('I012', 'Amalie');

-- Aktivitetstyper
INSERT INTO Aktivitetstype VALUES ('A001', 'Spin 4x4', 'Spinning', 'En forutsigbar intervalltime: 4 stående intervaller på 4 minutter hver, med ca 2 minutter aktiv pause mellom hvert drag. God oppvarming og nedsykling inkludert.');
INSERT INTO Aktivitetstype VALUES ('A002', 'Spin45', 'Spinning', 'En variert spinningtime med 2-3 arbeidsperioder som passer for alle. Perfekt for deg som er ny på spinning! Du styrer intensiteten selv, og vi bruker takta til å tråkke oss gjennom timen.');
INSERT INTO Aktivitetstype VALUES ('A003', 'Spin 8x3', 'Spinning', 'En forutsigbar intervalltime med 8 intervaller på 3 minutter hver, der du sitter og står annethvert drag. 90-120 sek pause mellom hvert intervall. God oppvarming og nedsykling inkludert.');
INSERT INTO Aktivitetstype VALUES ('A004', 'Spin60', 'Spinning', 'En variert spinningtime som er noe mer utfordrende enn Spin45 med lengre varighet og tidvis høyere tempo. Du styrer likevel intensiteten selv, og timen passer alle som liker å tråkke i takt! Timen inneholder 2-4 arbeidsperioder med variert løype');

-- Gruppetimer
INSERT INTO Gruppetime VALUES ('G001', 'A001','2026-03-16 07:00', '2026-03-16 07:45', '2026-03-14 07:00', 'Øya', 1);
INSERT INTO Gruppetime VALUES ('G002', 'A001', '2026-03-16 16:30', '2026-03-16 17:15', '2026-03-14 16:30', 'Dragvoll', 1);
INSERT INTO Gruppetime VALUES ('G003', 'A002', '2026-03-16 16:30', '2026-03-16 17:15', '2026-03-14 16:30', 'Øya', 1);
INSERT INTO Gruppetime VALUES ('G004', 'A003', '2026-03-16 17:40', '2026-03-16 18:35', '2026-03-14 17:40', 'Øya', 1);
INSERT INTO Gruppetime VALUES ('G005', 'A004', '2026-03-16 19:00', '2026-03-16 20:00', '2026-03-14 19:00', 'Øya', 1);
INSERT INTO Gruppetime VALUES ('G006', 'A003', '2026-03-17 07:00', '2026-03-17 07:55', '2026-03-15 07:00', 'Øya', 1);
INSERT INTO Gruppetime VALUES ('G007', 'A004', '2026-03-17 18:30', '2026-03-17 19:30', '2026-03-15 18:30', 'Øya', 1);
INSERT INTO Gruppetime VALUES ('G008', 'A001', '2026-03-17 19:45', '2026-03-17 20:30', '2026-03-15 19:45', 'Øya', 1);
INSERT INTO Gruppetime VALUES ('G009', 'A004', '2026-03-18 16:15', '2026-03-18 17:15', '2026-03-16 16:15', 'Øya', 1);
INSERT INTO Gruppetime VALUES ('G010', 'A002', '2026-03-18 16:30', '2026-03-18 17:15', '2026-03-16 16:30', 'Dragvoll', 1);
INSERT INTO Gruppetime VALUES ('G011', 'A001', '2026-03-18 17:30', '2026-03-18 18:15', '2026-03-16 17:30', 'Øya', 1);
INSERT INTO Gruppetime VALUES ('G012', 'A002', '2026-03-18 18:30', '2026-03-18 19:15', '2026-03-16 18:30', 'Øya', 1);
INSERT INTO Gruppetime VALUES ('G013', 'A003', '2026-03-18 19:30', '2026-03-18 20:25', '2026-03-16 19:30', 'Dragvoll', 1);

-- Instruktører -> Gruppetimer
INSERT INTO LedesAv VALUES ('I001', 'G001');  
INSERT INTO LedesAv VALUES ('I002', 'G002');  
INSERT INTO LedesAv VALUES ('I003', 'G003');  
INSERT INTO LedesAv VALUES ('I004', 'G004');  
INSERT INTO LedesAv VALUES ('I005', 'G005');  
INSERT INTO LedesAv VALUES ('I006', 'G006');  
INSERT INTO LedesAv VALUES ('I007', 'G007');  
INSERT INTO LedesAv VALUES ('I008', 'G008');  
INSERT INTO LedesAv VALUES ('I006', 'G009');  
INSERT INTO LedesAv VALUES ('I009', 'G010');  
INSERT INTO LedesAv VALUES ('I010', 'G011'); 
INSERT INTO LedesAv VALUES ('I011', 'G012');  
INSERT INTO LedesAv VALUES ('I012', 'G013');

-- Booking
INSERT INTO Booking VALUES ('BK01', '2026-03-14 08:00', NULL, NULL, 'G001', 'B001');
INSERT INTO Booking VALUES ('BK02', '2026-03-14 16:40', NULL, NULL, 'G002', 'B001');
INSERT INTO Booking VALUES ('BK03', '2026-03-14 19:10', '2026-03-16 18:50', NULL, 'G005', 'B001');
INSERT INTO Booking VALUES ('BK04', '2026-03-15 07:10', NULL, NULL, 'G006', 'B001');
INSERT INTO Booking VALUES ('BK05', '2026-03-15 18:40', '2026-03-17 18:20', NULL, 'G007', 'B001');
INSERT INTO Booking VALUES ('BK06', '2026-03-14 16:45', '2026-03-16 16:22', NULL, 'G003', 'B002');
INSERT INTO Booking VALUES ('BK07', '2026-03-14 17:50', '2026-03-16 17:35', NULL, 'G004', 'B002');
INSERT INTO Booking VALUES ('BK08', '2026-03-15 18:45', '2026-03-17 18:18', NULL, 'G007', 'B002');
INSERT INTO Booking VALUES ('BK09', '2026-03-15 19:50', '2026-03-17 19:40', NULL, 'G008', 'B002');
INSERT INTO Booking VALUES ('BK10', '2026-03-16 16:20', '2026-03-18 16:05', NULL, 'G009', 'B002');
INSERT INTO Booking VALUES ('BK11', '2026-03-16 16:35', '2026-03-18 16:20', NULL, 'G010', 'B002');
INSERT INTO Booking VALUES ('BK12', '2026-03-16 19:35', '2026-03-18 19:20', NULL, 'G013', 'B002');
INSERT INTO Booking VALUES ('BK13', '2026-03-14 16:46', '2026-03-16 16:23', NULL, 'G003', 'B003');
INSERT INTO Booking VALUES ('BK14', '2026-03-14 17:51', '2026-03-16 17:36', NULL, 'G004', 'B003');
INSERT INTO Booking VALUES ('BK15', '2026-03-15 18:46', '2026-03-17 18:19', NULL, 'G007', 'B003');
INSERT INTO Booking VALUES ('BK16', '2026-03-15 19:51', '2026-03-17 19:41', NULL, 'G008', 'B003');
INSERT INTO Booking VALUES ('BK17', '2026-03-16 16:36', '2026-03-18 16:21', NULL, 'G010', 'B003');
INSERT INTO Booking VALUES ('BK18', '2026-03-16 19:36', '2026-03-18 19:21', NULL, 'G013', 'B003');

-- Prikker
INSERT INTO Prikk VALUES ('P001', '2026-03-16', 'Møtte ikke opp', 'BK01', 'B001');
INSERT INTO Prikk VALUES ('P002', '2026-03-16', 'Møtte ikke opp', 'BK02', 'B001');
-- INSERT INTO Prikk VALUES ('P003', '2026-03-17', 'Møtte ikke opp', 'BK04', 'B001');

-- Sykler
INSERT INTO Sykkel VALUES (1, 1, 'Øya', 1);
INSERT INTO Sykkel VALUES (2, 0, 'Øya', 1);
INSERT INTO Sykkel VALUES (3, 1, 'Øya', 1);
INSERT INTO Sykkel VALUES (4, 0, 'Øya', 1);
INSERT INTO Sykkel VALUES (5, 1, 'Øya', 1);
INSERT INTO Sykkel VALUES (1, 1, 'Øya', 2);
INSERT INTO Sykkel VALUES (2, 0, 'Øya', 2);
INSERT INTO Sykkel VALUES (3, 1, 'Øya', 2);
INSERT INTO Sykkel VALUES (4, 0, 'Øya', 2);
INSERT INTO Sykkel VALUES (5, 1, 'Øya', 2);
INSERT INTO Sykkel VALUES (1, 0, 'Dragvoll', 1);
INSERT INTO Sykkel VALUES (2, 1, 'Dragvoll', 1);
INSERT INTO Sykkel VALUES (3, 0, 'Dragvoll', 1);
INSERT INTO Sykkel VALUES (4, 1, 'Dragvoll', 1);
INSERT INTO Sykkel VALUES (5, 0, 'Dragvoll', 1);

-- Møller
INSERT INTO Tredemølle VALUES (1, 'Øya', 3, 'Technogym', 20, 15);
INSERT INTO Tredemølle VALUES (2, 'Øya', 3, 'Life Fitness', 18, 12);
INSERT INTO Tredemølle VALUES (3, 'Øya', 3, 'Technogym', 20, 15);
INSERT INTO Tredemølle VALUES (4, 'Øya', 3, 'Matrix', 19, 15);
INSERT INTO Tredemølle VALUES (5, 'Øya', 3, 'Life Fitness', 18, 12);
INSERT INTO Tredemølle VALUES (6, 'Øya', 3, 'Technogym', 21, 15);
INSERT INTO Tredemølle VALUES (7, 'Øya', 3, 'Matrix', 20, 14);
INSERT INTO Tredemølle VALUES (8, 'Øya', 3, 'Technogym', 20, 15);
INSERT INTO Tredemølle VALUES (1, 'Dragvoll', 2, 'Technogym', 20, 15);
INSERT INTO Tredemølle VALUES (2, 'Dragvoll', 2, 'Life Fitness', 18, 12);
INSERT INTO Tredemølle VALUES (3, 'Dragvoll', 2, 'Matrix', 19, 14);
INSERT INTO Tredemølle VALUES (4, 'Dragvoll', 2, 'Technogym', 20, 15);
INSERT INTO Tredemølle VALUES (5, 'Dragvoll', 2, 'Life Fitness', 18, 12);

-- Sentertilgang
INSERT INTO TilgangTilSenter VALUES ('Øya', 'B001', '2026-03-17 18:10');
INSERT INTO TilgangTilSenter VALUES ('Dragvoll', 'B002', '2026-03-16 16:50');

-- Medlemsskap
INSERT INTO MedlemAv VALUES ('B001', 'L001');
INSERT INTO MedlemAv VALUES ('B002', 'L002');
INSERT INTO MedlemAv VALUES ('B003', 'L003');

-- Reservasjoner
INSERT INTO Reservasjon VALUES ('R001', 'L001', '2026-03-17 20:00', '2026-03-17 21:30', 'Øya', 2);
INSERT INTO Reservasjon VALUES ('R002', 'L002', '2026-03-18 18:00', '2026-03-18 19:00', 'Dragvoll', 2);
INSERT INTO Reservasjon VALUES ('R003', 'L003', '2026-03-16 20:00', '2026-03-16 21:30', 'Øya', 2);