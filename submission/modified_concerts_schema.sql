CREATE TABLE artists (
  artist_id INTEGER PRIMARY KEY,
  artist_name VARCHAR(128) NOT NULL,
  genre VARCHAR(64),
  debut_year YEAR
);

CREATE TABLE albums (
  album_id INTEGER PRIMARY KEY,
  album_title VARCHAR(256) NOT NULL,
  release_date DATE NOT NULL
);

CREATE TABLE songs (
  song_id INTEGER PRIMARY KEY,
  song_title VARCHAR(128) NOT NULL,
  length_seconds INTEGER NOT NULL CHECK (length_seconds > 0),  -- length in seconds
  release_date DATE NOT NULL
);

CREATE TABLE concerts (
  concert_id INTEGER PRIMARY KEY,
  concert_title VARCHAR(256) NOT NULL,
  location VARCHAR(256),
  date_of_concert DATE
);

CREATE TABLE tickets (
  ticket_id INTEGER PRIMARY KEY,
  concert_id INTEGER NOT NULL,
  purchase_date DATE NOT NULL,
  ticket_price DECIMAL(10,2) NOT NULL CHECK (ticket_price >= 0),
  FOREIGN KEY (concert_id) REFERENCES concerts(concert_id),
  UNIQUE (ticket_id, concert_id)
);

CREATE TABLE fans (
  fan_id INTEGER PRIMARY KEY,
  fan_name VARCHAR(128) NOT NULL,
  fan_email VARCHAR(128) UNIQUE,
  age TINYINT CHECK (age BETWEEN 0 AND 120)
);

CREATE TABLE album_artists (
  album_id INTEGER,
  artist_id INTEGER,
  PRIMARY KEY (album_id, artist_id),
  FOREIGN KEY (album_id) REFERENCES albums(album_id),
  FOREIGN KEY (artist_id) REFERENCES artists(artist_id)
);

CREATE TABLE song_artists (
  song_id INTEGER,
  artist_id INTEGER,
  PRIMARY KEY (song_id, artist_id),
  FOREIGN KEY (song_id) REFERENCES songs(song_id),
  FOREIGN KEY (artist_id) REFERENCES artists(artist_id)
);

CREATE TABLE song_albums (
  song_id INTEGER,
  album_id INTEGER,
  PRIMARY KEY (song_id, album_id),
  FOREIGN KEY (song_id) REFERENCES songs(song_id),
  FOREIGN KEY (album_id) REFERENCES albums(album_id)
);

CREATE TABLE concert_artists (
  concert_id INTEGER,
  artist_id INTEGER,
  PRIMARY KEY (concert_id, artist_id),
  FOREIGN KEY (concert_id) REFERENCES concerts(concert_id),
  FOREIGN KEY (artist_id) REFERENCES artists(artist_id)
);

CREATE TABLE concert_songs (
  concert_id INTEGER,
  song_id INTEGER,
  order_performance TINYINT NOT NULL,
  PRIMARY KEY (concert_id, song_id),
  UNIQUE (concert_id, order_performance),
  FOREIGN KEY (concert_id) REFERENCES concerts(concert_id),
  FOREIGN KEY (song_id) REFERENCES songs(song_id)
);

CREATE TABLE ticket_fans (
  ticket_id INTEGER,
  fan_id INTEGER,
  concert_id INTEGER NOT NULL,
  seat_zone VARCHAR(16) NOT NULL,
  seat_number VARCHAR(16) NOT NULL,
  PRIMARY KEY (ticket_id, fan_id),
  FOREIGN KEY (ticket_id, concert_id) REFERENCES tickets(ticket_id, concert_id),
  FOREIGN KEY (fan_id) REFERENCES fans(fan_id),
  UNIQUE (concert_id, seat_zone, seat_number)
);

CREATE TABLE fan_favourites (
  fan_id INTEGER,
  favourite_artist_id INTEGER,
  PRIMARY KEY (fan_id, favourite_artist_id),
  FOREIGN KEY (fan_id) REFERENCES fans(fan_id),
  FOREIGN KEY (favourite_artist_id) REFERENCES artists(artist_id)
);
