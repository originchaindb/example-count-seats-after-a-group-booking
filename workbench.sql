-- Count seats after a group booking
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.shows (id TEXT PRIMARY KEY, seats BIGINT, booked BIGINT);

INSERT INTO unishop.shows VALUES ('Stars', 60, 49), ('Moon', 40, 30), ('Orbit', 35, 33);

SELECT id, seats, booked
FROM unishop.shows
ORDER BY id;

SELECT id, seats - booked AS spare
FROM unishop.shows
WHERE id = 'Moon';
