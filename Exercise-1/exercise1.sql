
CREATE TABLE products (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sku VARCHAR(30) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL
        CHECK (unit_price >= 0),
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO products (sku, name, unit_price)
VALUES
    ('SKU-008', 'Storage Rack', 350.00),
    ('SKU-009', 'Packing Tape', 8.50)
RETURNING *;
