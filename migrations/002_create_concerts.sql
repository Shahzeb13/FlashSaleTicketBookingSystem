-- Table FlashSale.concerts{
--   id integer [primary key, not null]
--   name varchar [not null]
--   venue varchar(255) [not null]
--   date date [not null]
--   seat_Limit Integer [not null]
--   created_at timestamp [default: `now()`]
--   updated_at timestamp [default: `now()`]
-- }

CREATE TABLE concerts (
  id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name VARCHAR NOT NULL,
  venue VARCHAR(255) NOT NULL,
  date DATE NOT NULL,
  seat_limit INTEGER NOT NULL,
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now()
);