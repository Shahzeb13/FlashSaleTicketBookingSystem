-- enum curr_payment_status {
--   created [note: 'to tell about payment status']
--   pending
--   payment
--   cancelled
-- }

-- Table FlashSale.payments{
--   id integer [primary key , not null]
--   booking_id integer [ref: > FlashSale.bookings.id]
--   payment_status curr_payment_status [ not null] // should use somekind of enum here
--   payment_amount float [not null]
--    created_at timestamp [default: `now()`]
--   updated_at timestamp [default: `now()`]

  
-- }

CREATE TYPE curr_payment_status AS ENUM ('created', 'pending', 'payment', 'cancelled');

CREATE TABLE payments (
  id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  booking_id INTEGER REFERENCES bookings(id),
  payment_status curr_payment_status NOT NULL,
  payment_amount FLOAT NOT NULL,
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now()
);