
CREATE DATABASE SalesDB;

CREATE SCHEMA sales;
-- a. Bảng Customers (khách hàng)
CREATE TABLE sales.Customers (
     customer_id SERIAL PRIMARY KEY,
     first_name VARCHAR(50) NOT NULL,
     last_name VARCHAR(50) NOT NULL,
     email VARCHAR(255) UNIQUE NOT NULL,
     phone VARCHAR(20)
);

-- b. Bảng Products (sản phẩm)
CREATE TABLE sales.Products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(12, 2) NOT NULL,
    stock_quantity INT NOT NULL
);

-- c. Bảng Orders (đơn hàng)
CREATE TABLE sales.Orders (
  order_id SERIAL PRIMARY KEY,
  customer_id INT NOT NULL,
  order_date DATE NOT NULL,
  CONSTRAINT fk_customer FOREIGN KEY (customer_id) REFERENCES sales.Customers(customer_id)
);

-- d. Bảng OrderItems (chi tiết đơn hàng)
CREATE TABLE sales.OrderItems (
  order_item_id SERIAL PRIMARY KEY,
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,

  CONSTRAINT fk_order FOREIGN KEY (order_id) REFERENCES sales.Orders(order_id),
  CONSTRAINT fk_product FOREIGN KEY (product_id) REFERENCES sales.Products(product_id),

  CONSTRAINT chk_quantity CHECK (quantity >= 1)
);