CREATE DATABASE flooring;
USE flooring;

CREATE TABLE client(
  client_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(20),
  last_name VARCHAR(50),
  address VARCHAR(200),
  phone VARCHAR(10), 
  email VARCHAR(100),
  creditcard VARCHAR(23)
);


CREATE TABLE flooring(
  product_name VARCHAR(100) PRIMARY KEY,
  category VARCHAR(50),
  manufacturer VARCHAR(50),
  material VARCHAR(50),
  color VARCHAR(20),
  unit_price FLOAT,
  pricing_unit VARCHAR(100),
  dimensions VARCHAR (10)
);


CREATE TABLE request(
  req_id INT AUTO_INCREMENT PRIMARY KEY,
  client_id INT NOT NULL,
  req_date DATETIME Default CURRENT_TIMESTAMP,
  rooms VARCHAR(50),
  square_footage INT,
  material VARCHAR(20),
  current_material VARCHAR(20),
  floor_removal BOOL,
  service_address VARCHAR(200),
  installation_date DATE,
  budget INT,
  optional_notes VARCHAR(500),
  status ENUM('pending','quoted','accepted','rejected','canceled') NOT NULL DEFAULT 'pending',
  FOREIGN KEY (client_id) REFERENCES client(client_id)
);

CREATE TABLE quote (
  quote_id INT AUTO_INCREMENT PRIMARY KEY,
  quote_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  material_cost DECIMAL(10,2) NOT NULL,
  labor_cost DECIMAL(10,2) NOT NULL,
  other_charges DECIMAL(10,2) NOT NULL DEFAULT 0,
  discount DECIMAL(10,2) NOT NULL DEFAULT 0,
  total_price DECIMAL(10,2) NOT NULL,
  installation_start DATE,
  installation_end DATE,
  note TEXT,

  req_id INT NOT NULL,
  version_no INT NOT NULL,
  status ENUM('accepted','rejected','renegotiate'),

  FOREIGN KEY (req_id) REFERENCES request(req_id),
  UNIQUE (req_id, version_no)
);

CREATE TABLE quote_item (
  item_id INT AUTO_INCREMENT PRIMARY KEY,
  quote_id INT NOT NULL,
  product_name VARCHAR(100) NULL,
  item_type ENUM('material','removal','labor','underlayment','trim','stairs','delivery','other','discount') NOT NULL,
  quantity DECIMAL(10,2),
  waste_percent DECIMAL(5,2) DEFAULT 0,
  unit_price DECIMAL(10,2),
  line_total DECIMAL(10,2) NOT NULL,

  FOREIGN KEY (quote_id) REFERENCES quote(quote_id),
  FOREIGN KEY (product_name) REFERENCES flooring(product_name)
);



CREATE TABLE orders (
  order_id INT AUTO_INCREMENT PRIMARY KEY,
  client_id INT NOT NULL,
  service_address VARCHAR(255) NOT NULL,
  quote_id INT NOT NULL UNIQUE,
  agreed_price DECIMAL(10,2) NOT NULL,
  scheduled_start DATE,
  scheduled_end DATE,
  actual_installation_date DATE,
  completed_date DATE,
  completed_notes TEXT,
  status ENUM('scheduled','in progress','completed','canceled')
         NOT NULL DEFAULT 'scheduled',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

  FOREIGN KEY (client_id) REFERENCES client(client_id),
  FOREIGN KEY (quote_id) REFERENCES quote(quote_id)
);

CREATE TABLE order_item (
  order_item_id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  product_name VARCHAR(100) NOT NULL,
  area_id INT NOT NULL,
  expected_material_quantity DECIMAL(10,2) NOT NULL,
  actual_material_quantity DECIMAL(10,2),

  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_name) REFERENCES flooring(product_name),
  FOREIGN KEY (area_id) REFERENCES req_room(room_id)
);


CREATE TABLE bill (
  bill_id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  quoted_amount DECIMAL(10,2) NOT NULL,
  extra_material DECIMAL(10,2) NOT NULL DEFAULT 0,
  extra_labor DECIMAL(10,2) NOT NULL DEFAULT 0,
  subfloor_repairs DECIMAL(10,2) NOT NULL DEFAULT 0,
  upgrades DECIMAL(10,2) NOT NULL DEFAULT 0,
  discount DECIMAL(10,2) NOT NULL DEFAULT 0,
  total DECIMAL(10,2) NOT NULL,
  note TEXT,
  status ENUM('unpaid','disputed','superseded','paid')
         NOT NULL DEFAULT 'unpaid',
  version_no INT NOT NULL,

  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  UNIQUE (order_id, version_no)
);

CREATE TABLE bill_explanation (
  bill_id INT NOT NULL,
  note_id INT AUTO_INCREMENT PRIMARY KEY,
  sender ENUM('client','anna') NOT NULL,
  note_type ENUM('dispute','explanation','adjustment') NOT NULL,
  note_text TEXT NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

  FOREIGN KEY (bill_id) REFERENCES bill(bill_id)
);

CREATE TABLE payment (
  bill_id INT NOT NULL UNIQUE,
  payment_id INT AUTO_INCREMENT PRIMARY KEY,
  client_id INT NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  payment_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

  FOREIGN KEY (bill_id) REFERENCES bill(bill_id),
  FOREIGN KEY (client_id) REFERENCES client(client_id)
);



















