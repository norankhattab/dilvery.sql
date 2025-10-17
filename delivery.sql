CREATE DATABASE FoodDeliveryDB;
USE FoodDeliveryDB;

CREATE TABLE Restaurants (
    restaurant_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    location VARCHAR(50),
    rating DECIMAL(2,1)
);

CREATE TABLE Menu (
  menu_id INT PRIMARY KEY,
  restaurant_id INT,
  item_name VARCHAR(50) NOT NULL,
  price DECIMAL(6,2),
  FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
);

CREATE TABLE Orders (
  order_id INT PRIMARY KEY,
  menu_id INT,
  customer_name VARCHAR(50),
  quantity INT,
  order_date DATE,
  FOREIGN KEY (menu_id) REFERENCES Menu(menu_id)
);

INSERT INTO Restaurants (restaurant_id, name, location, rating) VALUES
(1, 'Pizza Palace', 'Downtown', 4.5),
(2, 'Burger Hub', 'Uptown', 4.2),
(3, 'Sushi World', 'Midtown', 4.8);


INSERT INTO Menu (menu_id, restaurant_id, item_name, price) VALUES
(101, 1, 'Pepperoni Pizza', 12.99),
(102, 1, 'Veggie Pizza', 10.99),
(103, 2, 'Cheeseburger', 8.49),
(104, 2, 'Fries', 3.49),
(105, 3, 'California Roll', 9.99),
(106, 3, 'Tuna Sashimi', 14.99);

INSERT INTO Orders (order_id, menu_id, customer_name, quantity, order_date) VALUES
(201, 101, 'John Doe', 2, '2023-07-10'),
(202, 104, 'Alice Brown', 1, '2023-07-11'),
(203, 105, 'Michael Smith', 3, '2023-07-12'),
(204, 103, 'Sarah Lee', 1, '2023-07-13');

SELECT item_name, price 
FROM Menu;

SELECT COUNT(*) AS total_menu_items 
FROM Menu;

SELECT AVG(price) AS avg_price
FROM Menu;

SELECT item_name, price
FROM Menu
ORDER BY price DESC
;

SELECT SUM(quantity) AS total_quantity_ordered 
FROM Orders;