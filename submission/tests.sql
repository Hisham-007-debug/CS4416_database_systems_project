-- task 1

-- test 1: Multiple artists per album
-- Expected: Album 3 ('Echo Chamber') shows two artists.

SELECT a.album_title, ar.artist_name
FROM albums a JOIN album_artists aa ON a.album_id = aa.album_id
         JOIN artists ar ON aa.artist_id = ar.artist_id
WHERE a.album_id = 3;

-- test 2: Multiple artists per concert
-- Expected: Concert 1 ('Neon Nights Tour') shows two acts.
SELECT c.concert_title, ar.artist_name
FROM concerts c
         JOIN concert_artists ca ON c.concert_id = ca.concert_id
         JOIN artists ar ON ca.artist_id = ar.artist_id
WHERE c.concert_id = 1;

-- test 3: Multiple favourite artists per fan
-- Expected: Fan 1 (Aoife Murphy) has 2 favourite artists.
SELECT f.fan_name, ar.artist_name AS favourite_artist
FROM fans f
         JOIN fan_favourites ff ON f.fan_id = ff.fan_id
         JOIN artists ar ON ff.favourite_artist_id = ar.artist_id
WHERE f.fan_id = 1;

-- test 4: Shared tickets (Multiple fans per ticket)
-- Expected: Ticket 1 has 3 fans (Aoife, Sean, Cora).
SELECT tf.ticket_id, COUNT(tf.fan_id) AS fans_on_ticket
FROM ticket_fans tf
GROUP BY tf.ticket_id
HAVING COUNT(tf.fan_id) > 1;

-- Test 5: Same recording on multiple albums
-- Expected: Song 10 (Paper Planes) appears on albums 2 and 3.
SELECT s.song_title, a.album_title
FROM songs s
         JOIN song_albums sa ON s.song_id = sa.song_id
         JOIN albums a ON sa.album_id = a.album_id
WHERE s.song_id = 10;

-- task 3: v_concert_sales_summary (HAVING COUNT(t.ticket_id) >= 2)

--  test 1: groups that satisfy HAVING
--  expected: concerts 1, 2, 3 (3, 2, 3 tickets). Concert 4 has no tickets, so no group.
SELECT * FROM v_concert_sales_summary ORDER BY concert_id;

--  test 2: group that FAILS HAVING (concert 4 with 1 ticket)
--  expected: concert 4 appears with 1 ticket in the raw count...
INSERT INTO tickets (ticket_id, concert_id, purchase_date, ticket_price)

VALUES (20, 4, '2026-11-01', 35.00);

SELECT concert_id, COUNT(*) AS tickets_sold FROM tickets GROUP BY concert_id;

--  ...but is filtered out of the view (still concerts 1, 2, 3)
SELECT * FROM v_concert_sales_summary ORDER BY concert_id;

--  test 3: same group now PASSES HAVING (concert 4 with 2 tickets)
--  expected: concerts 1, 2, 3, 4
INSERT INTO tickets (ticket_id, concert_id, purchase_date, ticket_price)
VALUES (21, 4, '2026-11-02', 35.00);
SELECT * FROM v_concert_sales_summary ORDER BY concert_id;

--  cleanup: restore original data
DELETE FROM tickets WHERE ticket_id IN (20, 21);

-- task 4

-- BEFORE trigger: trg_tickets_before_insert

--  test 1: buy a ticket AFTER the concert (concert 1 is 2026-03-14)
--  expected: error 45000 (needs -f to not crash!), then count = 0 (row not inserted)
INSERT INTO tickets (ticket_id, concert_id, purchase_date, ticket_price)
VALUES (9, 1, '2026-04-01', 50.00);
SELECT COUNT(*) AS rows_inserted FROM tickets WHERE ticket_id = 9;
--  test 2: buy a ticket BEFORE the concert
--  expected: success, ticket 9 shows up
INSERT INTO tickets (ticket_id, concert_id, purchase_date, ticket_price)
VALUES (9, 1, '2026-03-01', 50.00);
SELECT * FROM tickets WHERE ticket_id = 9;
--  test 3: buy a ticket ON the day of the concert (boundary case)
--  expected: success, ticket 10 shows up (rule only rejects dates strictly after)
INSERT INTO tickets (ticket_id, concert_id, purchase_date, ticket_price)
VALUES (10, 1, '2026-03-14', 50.00);
SELECT * FROM tickets WHERE ticket_id = 10;
--  test 4: buy a ticket for a non-existent concert
--  expected: error 1452 (foreign key), NOT 45000 (needs -f to not crash!)
--            trigger lets it through because the concert date is NULL
INSERT INTO tickets (ticket_id, concert_id, purchase_date, ticket_price)
VALUES (11, 999, '2026-01-01', 50.00);
SELECT COUNT(*) AS rows_inserted FROM tickets WHERE ticket_id = 11;

-- AFTER trigger: trg_tickets_after_update_price

--  test 5: change a ticket's price
--  expected: 1 audit row: ticket 1, old 89.50, new 95.00
UPDATE tickets SET ticket_price = 95.00 WHERE ticket_id = 1;
SELECT ticket_id, old_price, new_price, changed_by FROM ticket_price_audit;
--  test 6: update a ticket to the SAME price
--  expected: no new audit row (still 1 row total)
UPDATE tickets SET ticket_price = 89.50 WHERE ticket_id = 2;
SELECT COUNT(*) AS audit_rows FROM ticket_price_audit;
--  test 7: update a different column (not the price)
--  expected: no new audit row (still 1 row total)
UPDATE tickets SET purchase_date = '2026-01-31' WHERE ticket_id = 3;
SELECT COUNT(*) AS audit_rows FROM ticket_price_audit;
--  test 8: update multiple rows at once (all tickets for concert 3)
--  expected: 3 new audit rows: ticket 6 (65 -> 70), ticket 7 (40 -> 45), ticket 8 (40 -> 45)
UPDATE tickets SET ticket_price = ticket_price + 5 WHERE concert_id = 3;
SELECT ticket_id, old_price, new_price FROM ticket_price_audit WHERE ticket_id IN (6, 7, 8);
--  test 9: update with an invalid price (violates CHECK ticket_price >= 0)
--  expected: error 3819 (needs -f to not crash!), price unchanged (45.00),
--            no new audit row (still 4 rows total)
UPDATE tickets SET ticket_price = -1 WHERE ticket_id = 3;
SELECT ticket_price FROM tickets WHERE ticket_id = 3;
SELECT COUNT(*) AS audit_rows FROM ticket_price_audit;

-- cleanup: restore original data
DELETE FROM tickets WHERE ticket_id IN (9, 10);
UPDATE tickets SET ticket_price = 89.50 WHERE ticket_id = 1;
UPDATE tickets SET ticket_price = ticket_price - 5 WHERE concert_id = 3;
UPDATE tickets SET purchase_date = '2026-02-01' WHERE ticket_id = 3;
DELETE FROM ticket_price_audit;

-- task 5

--  test 1: this should show every existing concert's seat count
--  expected: 5 3 3 0
SELECT concert_id, count_concert_seats(concert_id) FROM concerts;

--  test 2: this shows a non-existants concert's count
--  expected: NULL
SELECT count_concert_seats(69420727);

-- task 6
-- boilerplate
DELIMITER //
CREATE PROCEDURE view_song_albums(IN in_song_id INTEGER)
BEGIN
  SELECT songs.song_id, songs.release_date, albums.album_id, albums.release_date
  FROM songs
  INNER JOIN song_albums
  ON songs.song_id = song_albums.song_id
  INNER JOIN albums
  ON albums.album_id = song_albums.album_id
  WHERE songs.song_id = in_song_id;
END //
DELIMITER ;
--  test 1: add song to earlier album
--  expected: song added, release_date changed
CALL view_song_albums(9);
CALL add_song_to_album(9, 4);
CALL view_song_albums(9);
--  test 2: add song to later album
--  expected: song added, release_date UNchanged
CALL view_song_albums(1);
CALL add_song_to_album(1, 3);
CALL view_song_albums(1);
--  test 3: add existing song
--  expected: no change
CALL add_song_to_album(1, 1);
CALL view_song_albums(1);
--  test 4: add existant to non-existant
--  expected: error 45000 (needs -f to not crash!)
CALL add_song_to_album(1, 42);
CALL view_song_albums(1);
--  test 5: add non-existant to existant
--  expected: error 45000 (needs -f to not crash!)
CALL view_song_albums(727);
CALL add_song_to_album(727, 1);
CALL view_song_albums(727);
--  test 6: add non-existant to non-existant
--  expected: error 45000 (needs -f to not crash!)
CALL add_song_to_album(727, 42);
CALL view_song_albums(727);
