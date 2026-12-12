CREATE TABLE IF NOT EXISTS factory (
    factory_id INTEGER UNSIGNED AUTO_INCREMENT,
    factory VARCHAR(50) NOT NULL,
    latitude FLOAT,
    longitude FLOAT,
    PRIMARY KEY(factory_id),
    UNIQUE KEY unique_factory_name(factory)
);

CREATE TABLE IF NOT EXISTS customer (
    customer_id INTEGER UNSIGNED AUTO_INCREMENT,
    city VARCHAR(50) NOT NULL,
    state_province VARCHAR(50),
    country_region VARCHAR(50),
    region VARCHAR(50),
	postal_code VARCHAR(20),
    PRIMARY KEY(customer_id)
    
);

CREATE TABLE IF NOT EXISTS ordering (
    id_order INTEGER UNSIGNED AUTO_INCREMENT,
    order_date DATE,
    ship_date_adjusted DATE,
    ship_mode VARCHAR(50),
    order_unit INTEGER,
    customer_id INTEGER UNSIGNED,
    product_id INTEGER UNSIGNED,
    PRIMARY KEY(id_order),
    FOREIGN KEY(customer_id) REFERENCES customer(customer_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
	FOREIGN KEY(product_id) REFERENCES products(product_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS products (
	product_id INTEGER UNSIGNED AUTO_INCREMENT,
    product_name VARCHAR(50),
    unit_price DECIMAL,
    unit_gross_profit DECIMAL,
    unit_cost DECIMAL,
    division VARCHAR(50),
    factory_id INTEGER UNSIGNED,
    PRIMARY KEY(product_id),
	FOREIGN KEY(factory_id) REFERENCES factory(factory_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);