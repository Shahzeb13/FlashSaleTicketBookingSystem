
-- //can create another table called Flashsale.timelimit and booking
-- // will reference that

-- Table FlashSale.bookings{
--   id integer [primary key , not null]
--   user_id integer [ref: > FlashSale.users.id]
--   concert_id integer [ref: > FlashSale.concerts.id]
--   ticket_id integer [ref: > FlashSale.tickets.id]
--   seat_id integer [ref: > FlashSale.seats.id]
--    created_at timestamp [default: `now()`]
--   updated_at timestamp [default: `now()`]


--   indexes {
--     (seat_id )  [unique]
--   }
-- } 



CREATE TABLE bookings (
  id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  user_id INTEGER REFERENCES users(id),
  concert_id INTEGER REFERENCES concerts(id),
  ticket_id INTEGER REFERENCES tickets(id),
  seat_id INTEGER REFERENCES seats(id),
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  UNIQUE (seat_id)
);