USE concerts_db;

-- Artists
INSERT INTO artists (artist_id, artist_name, genre, debut_year) VALUES
  (1, 'Luna Reyes',        'Pop',         2015),
  (2, 'The Midnight Owls', 'Indie Rock',  2010),
  (3, 'Kai Nakamura',      'Electronic',  2018),
  (4, 'Ember & Ash',       'Folk',        2005);

-- Albums
INSERT INTO albums (album_id, album_title, release_date) VALUES
  (1, 'Neon Skies',   '2019-03-15'),
  (2, 'After Hours',  '2021-09-10'),
  (3, 'Echo Chamber', '2022-06-24'),
  (4, 'Harvest Moon', '2017-10-06');

-- Songs
INSERT INTO songs (song_id, song_title, length_seconds, release_date) VALUES
  (1,  'Neon Skies',        214, '2019-03-15'),
  (2,  'City Lights',       198, '2019-03-15'),
  (3,  'Midnight Drive',    243, '2021-09-10'),
  (4,  'Static',            187, '2021-09-10'),
  (5,  'Echo Chamber',      265, '2022-06-24'),
  (6,  'Glass Houses',      232, '2022-06-24'),
  (7,  'Harvest Moon',      301, '2017-10-06'),
  (8,  'Winter Fields',     276, '2017-10-06'),
  (9,  'Afterglow',         219, '2022-05-01'),
  (10, 'Paper Planes',      205, '2021-09-10');

-- Concerts
INSERT INTO concerts (concert_id, concert_title, location, date_of_concert) VALUES
  (1, 'Neon Nights Tour',   'Dublin, 3Arena',              '2026-03-14'),
  (2, 'Summer Sessions',    'Cork, Marquee',               '2026-06-20'),
  (3, 'Winter Echoes',      'Limerick, University Arena',  '2026-12-12'),
  (4, 'Folk in the Fields', 'Galway, Salthill Park',       '2027-02-20');

-- Fans
INSERT INTO fans (fan_id, fan_name, fan_email, age) VALUES
  (1, 'Aoife Murphy',   'aoife.murphy@example.com',   22),
  (2, 'Conor Walsh',    'conor.walsh@example.com',    27),
  (3, 'Niamh O''Brien', 'niamh.obrien@example.com',   19),
  (4, 'Sean Kelly',     'sean.kelly@example.com',     34),
  (5, 'Ciara Byrne',    'ciara.byrne@example.com',    25),
  (6, 'Cora Conwell',   'cora.conwell@example.com',   36);

-- Tickets
INSERT INTO tickets (ticket_id, concert_id, purchase_date, ticket_price) VALUES
  (1, 1, '2026-01-10', 89.50),
  (2, 1, '2026-01-10', 89.50),
  (3, 1, '2026-02-01', 45.00),
  (4, 2, '2026-04-15', 55.00),
  (5, 2, '2026-04-20', 120.00),
  (6, 3, '2026-09-30', 65.00),
  (7, 3, '2026-10-05', 40.00),
  (8, 3, '2026-10-05', 40.00);

-- Ticket owners and their seats
-- Each row = one fan on a ticket = one reserved seat.
-- Tickets 1 and 5 are shared (multiple fans per ticket_id).
INSERT INTO ticket_fans (ticket_id, fan_id, concert_id, seat_zone, seat_number) VALUES
  (1, 1, 1, 'VIP',      'A2'),
  (1, 4, 1, 'VIP',      'A4'),
  (1, 6, 1, 'VIP',      'A3'),
  (2, 2, 1, 'VIP',      'A7'),
  (3, 3, 1, 'General',  'C1'),
  (4, 1, 2, 'Standard', 'B2'),
  (5, 4, 2, 'VIP',      'A1'),
  (5, 6, 2, 'VIP',      'A2'),
  (6, 2, 3, 'Standard', 'F10'),
  (7, 3, 3, 'General',  'D5'),
  (8, 5, 3, 'General',  'D6');

-- Album <-> Artist (album 3 is a collaboration)
INSERT INTO album_artists (album_id, artist_id) VALUES
  (1, 1),
  (2, 2),
  (3, 1),
  (3, 3),
  (4, 4);

-- Song <-> Artist (song 9 is a collaboration)
INSERT INTO song_artists (song_id, artist_id) VALUES
  (1, 1),
  (2, 1),
  (3, 2),
  (4, 2),
  (5, 1),
  (5, 3),
  (6, 3),
  (7, 4),
  (8, 4),
  (9, 1),
  (9, 3),
  (10, 2);

-- Song <-> Album (song 9 is also on album 3, song 10 appears on two albums)
INSERT INTO song_albums (song_id, album_id) VALUES
  (1, 1),
  (2, 1),
  (3, 2),
  (4, 2),
  (5, 3),
  (6, 3),
  (7, 4),
  (8, 4),
  (9, 3),
  (10, 2),
  (10, 3);

-- Concert <-> Artist (concerts 1 and 3 have multiple acts)
INSERT INTO concert_artists (concert_id, artist_id) VALUES
  (1, 1),
  (1, 3),
  (2, 2),
  (3, 1),
  (3, 2),
  (4, 4);

-- Concert <-> Song (setlists with performance order)
INSERT INTO concert_songs (concert_id, song_id, order_performance) VALUES
  (1, 1, 1),
  (1, 2, 2),
  (1, 6, 3),
  (1, 5, 4),
  (2, 3, 1),
  (2, 4, 2),
  (2, 10, 3),
  (3, 1, 1),
  (3, 3, 2),
  (3, 9, 3),
  (3, 5, 4),
  (4, 7, 1),
  (4, 8, 2);

-- Fan favourite artists
INSERT INTO fan_favourites (fan_id, favourite_artist_id) VALUES
  (1, 1),
  (1, 3),
  (2, 2),
  (3, 1),
  (3, 4),
  (4, 2),
  (5, 4),
  (6, 2),
  (6, 3);