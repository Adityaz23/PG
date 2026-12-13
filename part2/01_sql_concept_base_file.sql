CREATE EXTENSION IF NOT EXISTS pgcrypto;
DROP TABLE IF EXISTS products;
CREATE TABLE products(
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  category TEXT NOT NULL,
  price NUMERIC(10,2) NOT NULL CHECK(price>=0),
  stock INTEGER NOT NULL DEFAULT 0 CHECK(stock>=0),
  is_Active BOOLEAN NOT NULL DEFAULT TRUE,
  sku TEXT UNIQUE,
  description TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);
INSERT INTO products(name,category,price,stock,is_Active,sku,description)
VALUES (
        'MacBook Air M3',
        'Electronics',
        114999.00,
        15,
        TRUE,
        'ELEC-MAC-001',
        'Apple laptop with M3 chip and 13-inch display'
    ),
    (
        'Samsung Galaxy S24',
        'Electronics',
        74999.00,
        25,
        TRUE,
        'ELEC-SAM-002',
        'Samsung flagship smartphone with AMOLED display'
    ),
    (
        'Nike Air Max 270',
        'Footwear',
        12999.00,
        40,
        TRUE,
        'SHOE-NIK-003',
        'Comfortable running shoes with Air cushioning'
    ),
    (
        'Levi Slim Fit Jeans',
        'Clothing',
        2499.00,
        50,
        TRUE,
        'CLO-LEV-004',
        'Blue slim fit denim jeans for men'
    ),
    (
        'Sony WH-1000XM5',
        'Accessories',
        29999.00,
        12,
        TRUE,
        'ACC-SON-005',
        'Wireless headphones with active noise cancellation'
    ),
    (
        'Philips Air Fryer',
        'Home Appliances',
        8999.00,
        0,
        FALSE,
        'HOME-PHI-006',
        'Digital air fryer with adjustable temperature control'
    ),
    (
        'Logitech MX Master 3S',
        'Accessories',
        8995.00,
        30,
        TRUE,
        'ACC-LOG-007',
        'Wireless ergonomic mouse for productivity'
    );
SELECT * FROM products;
