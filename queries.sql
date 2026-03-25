--name: hent_aktivitetsnavn
SELECT Navn FROM Aktivitetstype
WHERE AktivitetstypeId = :aktivitetstype_id;

--name: book_gruppetime
INSERT INTO Booking(BookingId, TidBooket, TidMøtt, TidAvbestilt, GruppetimeId, BrukerId)
SELECT :booking_id, datetime('now'), NULL, NULL, g.GruppetimeId, b.BrukerId
FROM Gruppetime g
JOIN Bruker b ON b.BrukerId = :bruker_id
    --sjekker at gruppetimen finnes 
    WHERE g.GruppetimeId = :gruppetime_id
    --sjekker at det ikke allerde er en aktiv booking for brukeren
    AND NOT EXISTS (SELECT 1 FROM Booking
                    WHERE BrukerId = :bruker_id 
                    AND GruppetimeId = :gruppetime_id
                    AND TidAvbestilt IS NULL)
    --sjekker at det er ledige plasser i gruppetimen
    AND (SELECT count(*) FROM Booking
        WHERE GruppetimeId = :gruppetime_id
        AND TidAvbestilt IS NULL)
    < (SELECT Kapasitet FROM Sal
        WHERE TreningsenterNavn = g.TreningsenterNavn
        AND SalNr = g.SalNr);

--name: hent_gruppetimer
SELECT StartTid, SluttTid, TreningsenterNavn, GruppetimeId
FROM Gruppetime
WHERE AktivitetstypeId = :aktivitetstype_id

--name: slett_utløpte_prikker
DELETE FROM Prikk
WHERE Dato < DATE('now', '-30 days') AND BrukerId = :bruker_id;

--name: prikk_sjekk
SELECT count(*)
FROM Prikk p
WHERE p.BrukerId = :bruker_id;

--name: prikk_sjekk(utensletting)
SELECT count(*)
FROM Prikk
WHERE BrukerId = :bruker_id AND Dato >= DATE('now', '-30 days');

--name: registrer_oppmøtet
UPDATE Booking
SET TidMøtt = datetime(:tid_møtt)
WHERE BrukerId = :bruker_id
  AND GruppetimeId = :gruppetime_id
  AND TidAvbestilt IS NULL
  AND TidMøtt IS NULL;

--name: er_for_sendt
SELECT CASE WHEN datetime(:tid_møtt) > datetime(StartTid, '-5 minutes') THEN 1 ELSE 0 END AS ForSendt
FROM Gruppetime
WHERE GruppetimeId = :gruppetime_id;

--name: hent_booking_tidmøtt
SELECT TidMøtt
FROM Booking
WHERE BrukerId = :bruker_id
  AND GruppetimeId = :gruppetime_id
  AND TidAvbestilt IS NULL;

--name: opprett_prikk
INSERT INTO Prikk(PrikkId, Dato, Begrunnelse, BookingId, BrukerId)
SELECT :prikk_id, DATE('now'), :begrunnelse, bk.BookingId, b.BrukerId
FROM Bruker b
JOIN Booking bk ON bk.BrukerId = b.BrukerId
WHERE b.BrukerId = :bruker_id
  AND bk.GruppetimeId = :gruppetime_id
  AND bk.TidAvbestilt IS NULL
  AND bk.BookingId NOT IN (SELECT BookingId FROM Prikk);

--name: hent_treninger
SELECT GruppetimeId, a.Navn, StartTid
FROM Gruppetime g
JOIN Aktivitetstype a ON a.AktivitetstypeId = g.AktivitetstypeId
WHERE :starttid <= StartTid AND StartTid < :sluttid;

--name: besøkshistorie
SELECT DISTINCT a.Navn, g.TreningsenterNavn, DATE(g.StartTid)
FROM Bruker b
JOIN Booking bk on bk.BrukerId = b.BrukerId
JOIN Gruppetime g ON g.GruppetimeId = bk.GruppetimeId
JOIN Aktivitetstype a ON a.AktivitetstypeId = g.AktivitetstypeId
  --sjekker at det finnes et besøk under brukeren
WHERE b.BrukerId = :bruker_id AND bk.TidMøtt IS NOT NULL
ORDER BY g.StartTid;

--name: flest_fellestreninger
SELECT bk.BrukerId, b.Navn, COUNT(*) AS AntallTreninger
FROM Booking bk
JOIN Bruker b ON b.BrukerId = bk.BrukerId
WHERE bk.TidMøtt IS NOT NULL
  AND strftime('%m', bk.TidMøtt) = :måned
GROUP BY bk.BrukerId
HAVING COUNT(*) = (
    SELECT MAX(AntallPerBruker)
    FROM (
        SELECT COUNT(*) AS AntallPerBruker
        FROM Booking
        WHERE TidMøtt IS NOT NULL
          AND strftime('%m', TidMøtt) = :måned
        GROUP BY BrukerId
    )
);

--name: trent_sammen
SELECT br1.Epost AS Epost1, br2.Epost AS Epost2, COUNT(*) AS AntallFellesTreninger
FROM Booking b1
JOIN Booking b2 ON b1.GruppetimeId = b2.GruppetimeId AND b1.BrukerId < b2.BrukerId
JOIN Bruker br1 ON b1.BrukerId = br1.BrukerId
JOIN Bruker br2 ON b2.BrukerId = br2.BrukerId
WHERE b1.TidMøtt IS NOT NULL AND b2.TidMøtt IS NOT NULL
GROUP BY br1.Epost, br2.Epost
ORDER BY AntallFellesTreninger DESC