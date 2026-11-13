CREATE TABLE artists (
  artist_id INTEGER(10) PRIMARY KEY,
  artist_name VARCHAR(128),
  genre VARCHAR(64),
  debut_year YEAR
);

CREATE TABLE albums (
  album_id INTEGER(10) PRIMARY KEY,
  album_title VARCHAR(256),
  release_date DATE
);

CREATE TABLE songs (
  song_id INTEGER(10) PRIMARY KEY,
  song_title VARCHAR(128),
  length REAL,
  release_date DATE
);

CREATE TABLE concerts (
  concert_id INTEGER(10) PRIMARY KEY,
  concert_title VARCHAR(256),
  location VARCHAR(256),
  date_of_concert DATE
);

CREATE TABLE tickets (
  ticket_id INTEGER(10) PRIMARY KEY,
  concert_id INTEGER(10),
  purchase_date DATE,
  ticket_price DOUBLE,
  seat_zone VARCHAR(16),
  FOREIGN KEY(concert_id) REFERENCES concerts(concert_id)
);

CREATE TABLE fans (
  fan_id INTEGER(10) PRIMARY KEY,
  fan_name VARCHAR(128),
  fan_email VARCHAR(128),
  age TINYINT(3)
);

-- many-to-many relationships

CREATE TABLE album_artists (
  album_id INTEGER(10),
  artist_id INTEGER(10),
  PRIMARY KEY(album_id, artist_id),
  FOREIGN KEY(album_id) REFERENCES albums(album_id),
  FOREIGN KEY(artist_id) REFERENCES artists(artist_id)
);

CREATE TABLE song_artists (
  song_id INTEGER(10),
  artist_id INTEGER(10),
  PRIMARY KEY(song_id, artist_id),
  FOREIGN KEY(song_id) REFERENCES songs(song_id),
  FOREIGN KEY(artist_id) REFERENCES artists(artist_id)
);

CREATE TABLE song_albums (
  song_id INTEGER(10),
  album_id INTEGER(10),
  PRIMARY KEY(song_id, album_id),
  FOREIGN KEY(song_id) REFERENCES songs(song_id),
  FOREIGN KEY(album_id) REFERENCES albums(album_id)
);

CREATE TABLE concert_artists (
  concert_id INTEGER(10),
  artist_id INTEGER(10),
  PRIMARY KEY(concert_id, artist_id),
  FOREIGN KEY(concert_id) REFERENCES concerts(concert_id),
  FOREIGN KEY(artist_id) REFERENCES artists(artist_id)
);

CREATE TABLE concert_songs (
  concert_id INTEGER(10),
  song_id INTEGER(10),
  order_performance TINYINT(4),
  PRIMARY KEY(concert_id, song_id),
  FOREIGN KEY(concert_id) REFERENCES concerts(concert_id),
  FOREIGN KEY(song_id) REFERENCES songs(song_id)
);

CREATE TABLE ticket_fans (
  ticket_id INTEGER(10),
  fan_id INTEGER(10),
  PRIMARY KEY(fan_id, ticket_id),
  FOREIGN KEY(fan_id) REFERENCES fans(fan_id),
  FOREIGN KEY(ticket_id) REFERENCES tickets(ticket_id)
);

CREATE TABLE ticket_seats (
  seat_number VARCHAR(16),
  ticket_id INTEGER(10),
  PRIMARY KEY(seat_number, ticket_id), -- it's not *perfect* but it's better than before
  FOREIGN KEY(ticket_id) REFERENCES tickets(ticket_id)
);

CREATE TABLE fan_favourites (
  fan_id INTEGER(10),
  favourite_artist_id INTEGER(10),
  PRIMARY KEY(fan_id, favourite_artist_id),
  FOREIGN KEY(fan_id) REFERENCES fans(fan_id),
  FOREIGN KEY(favourite_artist_id) REFERENCES artists(artist_id)
);
