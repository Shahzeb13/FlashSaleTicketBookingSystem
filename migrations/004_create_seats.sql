-- num seat_status {
--   created [note: 'this tells the status of seat']
--   free
--   sold 
--   reserved
-- }
-- Table FlashSale.seats{
--   id integer [primary key , not null ]
--   concert_id integer [ref : > FlashSale.concerts.id]
--   seat_no integer [not null ]
--   sold_status  seat_status [not null]
--    created_at timestamp [default: `now()`]
--   updated_at timestamp [default: `now()`]

-- indexes {
--     (seat_no , concert_id) [unique]
--   }

-- }


CREATE TYPE seat_status AS ENUM ('created', 'free', 'sold', 'reserved');

CREATE TABLE seats (
  id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  concert_id INTEGER REFERENCES concerts(id),
  seat_no INTEGER NOT NULL,
  sold_status seat_status NOT NULL,
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  UNIQUE (seat_no, concert_id)
);