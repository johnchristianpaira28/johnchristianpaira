CREATE DATABASE IF NOT EXISTS pretail_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE pretail_db;

CREATE TABLE IF NOT EXISTS users (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(120) NOT NULL,
  email VARCHAR(160) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role ENUM('admin','customer','sales','inventory') NOT NULL DEFAULT 'customer',
  status ENUM('active','inactive') NOT NULL DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS categories (
  category_id INT AUTO_INCREMENT PRIMARY KEY,
  category_name VARCHAR(80) NOT NULL UNIQUE
);
CREATE TABLE IF NOT EXISTS products (
  product_id INT AUTO_INCREMENT PRIMARY KEY,
  category_id INT NULL,
  product_name VARCHAR(150) NOT NULL,
  description TEXT,
  price DECIMAL(10,2) NOT NULL DEFAULT 0,
  stock_quantity INT NOT NULL DEFAULT 0,
  reorder_level INT NOT NULL DEFAULT 5,
  image_url VARCHAR(500),
  status ENUM('active','inactive') NOT NULL DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE SET NULL
);
CREATE TABLE IF NOT EXISTS customers (
  customer_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL UNIQUE,
  contact_number VARCHAR(40),
  address TEXT,
  FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);
CREATE TABLE IF NOT EXISTS orders (
  order_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT NOT NULL,
  order_number VARCHAR(40) NOT NULL UNIQUE,
  order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  total_amount DECIMAL(10,2) NOT NULL,
  payment_method VARCHAR(40) NOT NULL,
  payment_status ENUM('pending','paid','failed','refunded') DEFAULT 'pending',
  order_status ENUM('pending','confirmed','processing','shipped','delivered','cancelled') DEFAULT 'pending',
  delivery_address TEXT NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE IF NOT EXISTS order_items (
  order_item_id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  unit_price DECIMAL(10,2) NOT NULL,
  subtotal DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);
CREATE TABLE IF NOT EXISTS inventory_movements (
  movement_id INT AUTO_INCREMENT PRIMARY KEY,
  product_id INT NOT NULL,
  movement_type ENUM('stock_in','stock_out','adjustment') NOT NULL,
  quantity INT NOT NULL,
  previous_quantity INT NOT NULL,
  new_quantity INT NOT NULL,
  movement_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  remarks VARCHAR(255),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT IGNORE INTO categories(category_name) VALUES ('Tables'),('Sofas'),('Storage'),('Chairs');
INSERT INTO products(category_id,product_name,description,price,stock_quantity,reorder_level,image_url)
SELECT category_id,'Oak Dining Table','Durable oak dining table for family dining.',18500,14,5,'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c'
FROM categories WHERE category_name='Tables' AND NOT EXISTS(SELECT 1 FROM products WHERE product_name='Oak Dining Table');
INSERT INTO products(category_id,product_name,description,price,stock_quantity,reorder_level,image_url)
SELECT category_id,'Linen Sofa 3-Seater','Comfortable three-seater linen sofa.',32000,3,5,'https://images.unsplash.com/photo-1555041469-a586c61ea9bc'
FROM categories WHERE category_name='Sofas' AND NOT EXISTS(SELECT 1 FROM products WHERE product_name='Linen Sofa 3-Seater');
INSERT INTO products(category_id,product_name,description,price,stock_quantity,reorder_level,image_url)
SELECT category_id,'Walnut Bookshelf','Walnut finish bookshelf for home storage.',9800,0,5,'https://images.unsplash.com/photo-1594620302200-9a762244a156'
FROM categories WHERE category_name='Storage' AND NOT EXISTS(SELECT 1 FROM products WHERE product_name='Walnut Bookshelf');
INSERT INTO products(category_id,product_name,description,price,stock_quantity,reorder_level,image_url)
SELECT category_id,'Rattan Armchair','Classic rattan armchair with a comfortable seat.',6200,26,5,'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85'
FROM categories WHERE category_name='Chairs' AND NOT EXISTS(SELECT 1 FROM products WHERE product_name='Rattan Armchair');
INSERT INTO products(category_id,product_name,description,price,stock_quantity,reorder_level,image_url)
SELECT category_id,'Bamboo Coffee Table','Minimal bamboo coffee table.',12400,8,5,'https://images.unsplash.com/photo-1499933374294-4584851497cc'
FROM categories WHERE category_name='Tables' AND NOT EXISTS(SELECT 1 FROM products WHERE product_name='Bamboo Coffee Table');
INSERT INTO products(category_id,product_name,description,price,stock_quantity,reorder_level,image_url)
SELECT category_id,'Velvet Accent Chair','Soft velvet accent chair for modern interiors.',8900,11,5,'https://images.unsplash.com/photo-1598300053653-3a5c5e6b1b4f'
FROM categories WHERE category_name='Chairs' AND NOT EXISTS(SELECT 1 FROM products WHERE product_name='Velvet Accent Chair');
