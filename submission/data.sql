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

-- Songs (length in seconds)
INSERT INTO songs (song_id, song_title, length, release_date) VALUES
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
                                                        (5, 'Ciara Byrne',    'ciara.byrne@example.com',    25);

-- Tickets
INSERT INTO tickets (ticket_id, concert_id, purchase_date, ticket_price, seat_zone) VALUES
                                                                                        (1, 1, '2026-01-10', 89.50,  'VIP'),
                                                                                        (2, 1, '2026-01-10', 89.50,  'VIP'),
                                                                                        (3, 1, '2026-02-01', 45.00,  'General'),
                                                                                        (4, 2, '2026-04-15', 55.00,  'Standard'),
                                                                                        (5, 2, '2026-04-20', 120.00, 'VIP'),
                                                                                        (6, 3, '2026-09-30', 65.00,  'Standard'),
                                                                                        (7, 3, '2026-10-05', 40.00,  'General'),
                                                                                        (8, 3, '2026-10-05', 40.00,  'General');

-- Ticket owners (each ticket belongs to one fan)
INSERT INTO ticket_fans (ticket_id, fan_id) VALUES
                                                (1, 1),
                                                (2, 2),
                                                (3, 3),
                                                (4, 1),
                                                (5, 4),
                                                (6, 2),
                                                (7, 3),
                                                (8, 3);

-- Seats (seat_number is the primary key, so each must be unique across all concerts)
INSERT INTO ticket_seats (seat_number, ticket_id) VALUES
                                                      ('VIP-A12',  1),
                                                      ('VIP-A13',  2),
                                                      ('GEN-C101', 3),
                                                      ('STD-B22',  4),
                                                      ('VIP-A01',  5),
                                                      ('STD-F10',  6),
                                                      ('GEN-D55',  7),
                                                      ('GEN-D56',  8);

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
                                                             (5, 4);