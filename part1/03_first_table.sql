-- In this file we are going to write our first table->

-- Never do this in the porduction application ->

DROP TABLE IF EXISTS basics.students;
CREATE TABLE basics.students(
  id SERIAL PRIMARY KEY,       -- this (id) will be our unique id, SERIAL will be an auto incremental integer, PRIMARY KEY means that this column uniquely identifies each row.
  name TEXT NOT NULL,            -- text is going to represent the simple text and NOT NULL means this column is required you can leave it empty. Postgres will reject this name value if it is not present.
  email TEXT NOT NULL UNIQUE,   -- UNIQUE means that no two students will have the same email address.
  age INTEGER CHECK (age >= 18), -- INTEGER is for only the whole numbers, CHECK will check if the age is greater or equal to 18.
  created_at TIMESTAMP DEFAULT NOW()    -- TIMESTAMP is the date and time format.
);

-- insert some data ->

INSERT INTO basics.students(name, email, age)
VALUES ('Aditya', 'adi@gmail.com', 23), ('Raj', 'raj@gmail.com', 22);
SELECT * FROM basics.students; -- we will get the same output.


/* this is the output which we got from the terminal we can also run this command from this file as well.
aditya=# SELECT * FROM basics.students;
 id |  name  |     email     | age |         created_at
----+--------+---------------+-----+----------------------------
  1 | Aditya | adi@gmail.com |  23 | 2026-12-06 16:12:08.997075
  2 | Raj    | raj@gmail.com |  22 | 2026-12-06 16:12:08.997075
(2 rows)
*/
