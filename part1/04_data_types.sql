DROP TABLE IF EXISTS basics.products_basics;
CREATE TABLE basics.products_basics(
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  description TEXT,
  stock INT DEFAULT 0,
  total_views BIGINT DEFAULT 0,
  price NUMERIC(10,2),    -- it is useful for exact decimal value
  is_active BOOLEAN DEFAULT TRUE
);

INSERT INTO basics.products_basics(id,name,description,stock,total_views,price,is_active)
VALUES (1,'ADITYA','He is a good guy',4,999999,323232232.3423,TRUE);
SELECT * FROM basics.products_basics;
SELECT id,name,price,is_active FROM basics.products_basics WHERE is_active;

-- Let's combine all the datatypes which we have learned ->
--
CREATE TABLE basics.users(
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  username VARCHAR(50) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,

  age SMALLINT,
  salary NUMERIC(10,2),

  is_active BOOLEAN DEFAULT TRUE,

  skills TEXT[],

  metadata JSONB,

  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

INSERT INTO basics.users(
  username,
  email,
  age,
  salary,
  is_active,
  skills,
  metadata
)
VALUES ('Aditya', 'adi@gmail.com', 23, 40_000_000, TRUE, ARRAY['PYTHON','REACT','NODEJS'],'{"city":"Ahmedabad","role":"Developer"}'),('Raj', 'raj@gmail.com', 24, 50_000_000, TRUE, ARRAY['Kotlin','Java','Spring boot'],'{"city":"Noida","role":"Engineer"}');

SELECT * FROM basics.users;
