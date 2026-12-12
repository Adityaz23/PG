-- We have different columns of constants->
-- NOT NULL, UNIQUE, DEFAULT, CHECK.
-- These are very strong cause they make your database very secure and user will not be able to push wrong data to the database.
-- We can also do backend validation but database constants are always always stronger because that is directly connected to the data.
--
DROP TABLE IF EXISTS basics.accounts;
CREATE TABLE basics.accounts(
  id SERIAL PRIMARY KEY,
  full_name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  is_active BOOLEAN DEFAULT TRUE,
  age INTEGER CHECK (age>=18),
  created_at TIMESTAMP DEFAULT NOW()
);

INSERT INTO basics.accounts(full_name,email,age)
VALUES ('aditya soni','adi@gamil.com',23);

SELECT * FROM basics.accounts;
