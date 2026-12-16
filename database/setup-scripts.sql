CREATE TABLE client(
  client_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(20),
  last_name VARCHAR(50),
  address VARCHAR(200),
  phone VARCHAR(10), 
  email VARCHAR(100),
  creditcard VARCHAR(23),
PRIMARY KEY (client_id)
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
  req_date DATETIME,
  rooms VARCHAR(50),
  square_footage INT,
  material VARCHAR(20),
  current_material VARCHAR(20),
  floor_removal BOOL,
  service_address VARCHAR(200),
  installation_date DATE,
  budget INT,
  optional_notes VARCHAR(500)
);






















