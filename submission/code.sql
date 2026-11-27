-- Task 3: create new view
-- creates or replaces a saved query name
CREATE OR REPLACE VIEW v_concert_sales_summary AS
SELECT
    -- plain columns identifying each concert. c is the alias for concerts reads more clearly as -- concert details (c is the alias for concerts).
    c.concert_id,
    c.concert_title,
    c.location,
    c.date_of_concert,

    -- the ticket rows in each concert's group is missing a verb. Use -- counts the tickets sold per concert.
    COUNT(t.ticket_id) AS tickets_sold,

    -- adds up all ticket prices
    SUM(t.ticket_price) AS total_revenue,

    -- averages the prices to 2 decimal places
    ROUND(AVG(t.ticket_price), 2) AS avg_ticket_price,

    -- lowest and highest price in the group
    MIN(t.ticket_price) AS cheapest_ticket,
    MAX(t.ticket_price) AS priciest_ticket,

    -- earliest and latest purchase dates, which together give the sales window
    MIN(t.purchase_date) AS first_sale,
    MAX(t.purchase_date) AS last_sale

-- join each concert to its tickets (concerts with no tickets drop out)
FROM concerts c
INNER JOIN tickets t
    ON t.concert_id = c.concert_id

-- one row per concert
GROUP BY
    c.concert_id,
    c.concert_title,
    c.location,
    c.date_of_concert

-- keep only concerts with at least 2 tickets sold
HAVING COUNT(t.ticket_id) >= 2;

-- Task 4: audit table used by the AFTER trigger
CREATE TABLE IF NOT EXISTS ticket_price_audit (

-- Task 4: audit table used by the AFTER trigger
CREATE TABLE IF NOT EXISTS ticket_price_audit (
audit_id INTEGER AUTO_INCREMENT PRIMARY KEY,
ticket_id INTEGER NOT NULL,
old_price DECIMAL(10,2) NOT NULL,
new_price DECIMAL(10,2) NOT NULL,
changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
changed_by VARCHAR(128) NOT NULL
);
CREATE VIEW concert_sales_summary AS
SELECT c.concert_id,
       c.concert_title,
       c.location,
       c.date_of_concert,
       COUNT(t.ticket_id) AS tickets_sold,
       COALESCE(SUM(t.ticket_price), 0) AS revenue,
       (SELECT COUNT(*) FROM ticket_fans tf
        WHERE tf.concert_id = c.concert_id) AS seats_reserved
FROM concerts c
         LEFT JOIN tickets t ON t.concert_id = c.concert_id
GROUP BY c.concert_id, c.concert_title, c.location, c.date_of_concert;
DELIMITER //

-- Task 4 (BEFORE trigger)
CREATE TRIGGER trg_tickets_before_insert
    BEFORE INSERT ON tickets
    FOR EACH ROW
BEGIN
    DECLARE concert_date DATE;

    SELECT date_of_concert INTO concert_date
    FROM concerts
    WHERE concert_id = NEW.concert_id;

    IF concert_date IS NOT NULL AND NEW.purchase_date > concert_date THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Ticket purchase_date cannot be after the concert date';
    END IF;
END //

-- Task 4 (AFTER trigger)
CREATE TRIGGER trg_tickets_after_update_price
    AFTER UPDATE ON tickets
    FOR EACH ROW
BEGIN
    IF OLD.ticket_price <> NEW.ticket_price THEN
        INSERT INTO ticket_price_audit (ticket_id, old_price, new_price, changed_by)
        VALUES (NEW.ticket_id, OLD.ticket_price, NEW.ticket_price, CURRENT_USER());
    END IF;
END //

-- Task 5
CREATE FUNCTION count_concert_seats(in_concert_id INTEGER)
RETURNS INTEGER
READS SQL DATA
BEGIN
  IF (SELECT COUNT(*) FROM concerts WHERE concert_id = in_concert_id) = 0 THEN
    RETURN(NULL);
  END IF;
  RETURN (SELECT COUNT(ticket_fans.seat_number)
  FROM tickets
  INNER JOIN ticket_fans
  ON tickets.ticket_id=ticket_fans.ticket_id
  WHERE ticket_fans.concert_id=in_concert_id);
END //

-- Task 6
CREATE PROCEDURE add_song_to_album(
    IN new_song_id INTEGER,
    IN new_album_id INTEGER
)
BEGIN
    IF (SELECT COUNT(*) FROM songs WHERE song_id = new_song_id) = 0
    OR (SELECT COUNT(*) FROM albums WHERE album_id = new_album_id) = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Song or album does not exist';
    END IF;

    INSERT IGNORE INTO song_albums VALUES (new_song_id, new_album_id);

    UPDATE songs
    INNER JOIN song_albums
    ON songs.song_id = song_albums.song_id
    INNER JOIN albums
    ON song_albums.album_id = albums.album_id
    SET songs.release_date = albums.release_date
    WHERE songs.song_id = new_song_id and albums.album_id = new_album_id
    AND albums.release_date < songs.release_date;
END //

DELIMITER ;

-- Task 4 test statements
-- Should FAIL (purchase after concert 1 on 2026-03-14):
--   INSERT INTO tickets VALUES (9, 1, '2026-04-01', 50.00);
-- Should succeed and create an audit row:
--   UPDATE tickets SET ticket_price = 95.00 WHERE ticket_id = 1;
--   SELECT * FROM ticket_price_audit;
