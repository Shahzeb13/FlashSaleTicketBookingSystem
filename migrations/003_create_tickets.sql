-- i didn't mention wheter primary key should be incremental or
-- some other form




-- Table FlashSale.tickets{
--   id integer [primary key , not null]
--   ticket_identifier varchar [not null , unique]
--    created_at timestamp [default: `now()`]
--   updated_at timestamp [default: `now()`]
-- }

CREATE TABLE tickets (
  id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  ticket_identifier VARCHAR NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now()
);
