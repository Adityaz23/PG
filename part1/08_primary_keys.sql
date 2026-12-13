-- Primary keys denotes that uniquely identifies each row in a table.
-- If you do not have a primary key it becomes harder to update, delate do any type of reference and it becomes difficult to connect with specific rows in other tables. All these things can be very tricky.

DROP TABLE IF EXISTS basics.courses;
CREATE TABLE basics.courses(
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  price NUMERIC(10,2) NOT NULL DEFAULT 0,
  created_at TIMESTAMP DEFAULT NOW()
);
INSERT INTO basics.courses(title,price)
VALUES('course1',200),('course1',200);
-- SELECT * FROM basics.courses WHERE id = 1;

INSERT INTO basics.courses(id,title,price)
VALUES('course1',200);
SELECT * FROM basics.courses;
