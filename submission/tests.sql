-- this cursed thing does colored printing
\! echo -e "\e[94m=== TESTS ===\e[0m";

-- task 5
\! echo -e "\n\e[93m=== task 5 ===\e[0m";
--  test 1: this should show every existing concert's seat count
--  expected: 5 3 3 0
\! echo -e "\e[92m> test 1\e[0m"
SELECT concert_id, count_concert_seats(concert_id) FROM concerts;

--  test 2: this shows a non-existants cncert's count
--  expected: NULL
\! echo -e "\e[92m> test 2\e[0m"
SELECT count_concert_seats(69420727);

-- task 6
\! echo -e "\n\e[93m=== task 6 ===\e[0m";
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
\! echo -e "\e[92m> test 1\e[0m"
CALL view_song_albums(9);
CALL add_song_to_album(9, 4);
CALL view_song_albums(9);
--  test 2: add song to later album
--  expected: song added, release_date UNchanged
\! echo -e "\e[92m> test 2\e[0m"
CALL view_song_albums(1);
CALL add_song_to_album(1, 3);
CALL view_song_albums(1);
--  test 3: add existing song
--  expected: no change
\! echo -e "\e[92m> test 3\e[0m"
CALL add_song_to_album(1, 1);
CALL view_song_albums(1);
--  test 4: add existant to non-existant
--  expected: error 45000 (needs -f to not crash!)
\! echo -e "\e[92m> test 4\e[0m"
CALL add_song_to_album(1, 42);
CALL view_song_albums(1);
--  test 5: add non-existant to existant
--  expected: error 45000 (needs -f to not crash!)
\! echo -e "\e[92m> test 5\e[0m"
CALL view_song_albums(727);
CALL add_song_to_album(727, 1);
CALL view_song_albums(727);
--  test 6: add non-existant to non-existant
--  expected: error 45000 (needs -f to not crash!)
\! echo -e "\e[92m> test 6\e[0m"
CALL add_song_to_album(727, 42);
CALL view_song_albums(727);
