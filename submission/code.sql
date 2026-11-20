DELIMITER //

-- Task 6
CREATE PROCEDURE add_song_to_album(
    IN new_song_id INTEGER,
    IN new_album_id INTEGER
)
BEGIN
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
