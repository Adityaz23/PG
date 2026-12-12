-- NULL -> Unknown/missing value.
-- Empty String -> Known string value but it contains no characters.
-- Zero -> actual numeric value of 0.
--

DROP TABLE IF EXISTS basics.value_examples;
CREATE TABLE basics.value_examples(
  id SERIAL PRIMARY KEY,
  nickname TEXT,
  bio TEXT,
  score INTEGER
);
INSERT INTO basics.value_examples(nickname,bio,score) -- 0  is a value in this not a missing null.
VALUES(null,'learning react js',10),('','empty nickname',20),('Aditya',' ',0),('john',null,null);

-- Query the values from the table.
-- SELECT * FROM basics.value_examples;
-- Now give the records only in which only the nicknames are only null.

SELECT * FROM basics.value_examples WHERE nickname IS NULL;
SELECT * FROM basics.value_examples WHERE nickname = '';
SELECT * FROM basics.value_examples WHERE bio = ' ';
SELECT  * FROM basics.value_examples WHERE bio IS NULL;
SELECT * FROM basics.value_examples WHERE score IS NULL;
SELECT * FROM basics.value_examples WHERE score = 0;

-- Let's see the reverse result for the things which we have done above ->
SELECT * FROM basics.value_examples WHERE nickname IS NOT NULL;
-- id | nickname |      bio       | score
-- ----+----------+----------------+-------
--  2 |          | empty nickname |    20
--  3 | Aditya   |                |     0
--  4 | john     |                |
-- (3 rows)
