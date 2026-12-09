CREATE TYPE order_status_enum AS ENUM (
    'Принят в работу',
    'Подтвержден',
    'В обработке',
    'Завершен',
    'Отменен'
);

CREATE TYPE delivery_type_enum AS ENUM (
    'Самовывоз',
    'Доставка'
);

CREATE TYPE delivery_status_enum AS ENUM (
    'Принят в работу',
    'Собран',
    'Отправлен',
    'В пути',
    'Доставлен'
);

CREATE TABLE users (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(255),
    phone_number VARCHAR(11),
    email VARCHAR(255)
);

CREATE TABLE job_titles (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(255)
);

CREATE TABLE employees (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id INT REFERENCES users(id),
    job_id INT REFERENCES job_titles(id)
);

CREATE TABLE orders (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_date DATE,
    status order_status_enum,
    client_id INT REFERENCES users(id),
    employee_id INT REFERENCES employees(id),
    delivery_type delivery_type_enum,
    payment_method VARCHAR(255),
    payment_status VARCHAR(255)
);

CREATE TABLE delivery_status (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INT REFERENCES orders(id),
    address VARCHAR(255),
    delivery_date DATE,
    delivery_status delivery_status_enum
);

CREATE TABLE categories (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(255)
);

CREATE TABLE suppliers (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(255),
    phone_number VARCHAR(11)
);


CREATE TABLE colors (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(255)
);


CREATE TABLE products (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(255),
    color_id INT REFERENCES colors(id),
    sp_code VARCHAR(255),
    price NUMERIC(10,2),
    remaining INT,
    category_id INT REFERENCES categories(id),
    supplier_id INT REFERENCES suppliers(id)
);


CREATE TABLE order_items (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INT REFERENCES orders(id),
    product_id INT REFERENCES products(id),
    quantity INT,
    price INT
);

CREATE TABLE materials (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(255)
);

CREATE TABLE product_materials (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id INT REFERENCES products(id),
    material_id INT REFERENCES materials(id)
);