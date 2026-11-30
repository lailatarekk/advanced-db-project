CREATE TABLE cup_matches (
    mid         integer,
    round       text,
    year        integer,
    num_ratings integer,
    rating      numeric(3,1)
);

CREATE TABLE played_in (
    mid      integer,
    name     text,
    year     integer,
    position integer
); 