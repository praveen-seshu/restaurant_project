create database project;
use project;


CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    phone VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(255)
);

insert into customers values
(1,'praveen',7093562536,'ambatpraveen222@gmail.com','hyderabad,telangana');

INSERT INTO customers (customer_id, name, phone, email, address) VALUES
(2, 'Priya Reddy', '9123456780', 'priya.reddy@example.com', 'Vijayawada, Andhra Pradesh'),
(3, 'Arjun Kumar', '9012345678', 'arjun.kumar@example.com', 'Bengaluru, Karnataka'),
(4, 'Sneha Patel', '9876012345', 'sneha.patel@example.com', 'Ahmedabad, Gujarat'),
(5, 'Ravi Teja', '9988776655', 'ravi.teja@example.com', 'Visakhapatnam, Andhra Pradesh'),
(6, 'Nikita Singh', '9090909090', 'nikita.singh@example.com', 'Mumbai, Maharashtra'),
(7, 'Suresh Kumar', '9812345678', 'suresh.kumar@example.com', 'Chennai, Tamil Nadu'),
(8, 'Ananya Das', '9900112233', 'ananya.das@example.com', 'Kolkata, West Bengal'),
(9, 'Vikram Joshi', '9786541230', 'vikram.joshi@example.com', 'Pune, Maharashtra'),
(10, 'Meera Nair', '9123459876', 'meera.nair@example.com', 'Kochi, Kerala');

select * from customers;


CREATE TABLE menu_items (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100),
    category VARCHAR(50), -- e.g., Starter, Main Course, Dessert
    price DECIMAL(10,2),
    availability_status VARCHAR(20) -- Available / Out of Stock
);



INSERT INTO menu_items (item_id, item_name, category, price, availability_status) VALUES
(1, 'Veg Manchurian', 'Starter', 120.00, 'Available'),
(2, 'Chicken 65', 'Starter', 150.00, 'Available'),
(3, 'Paneer Butter Masala', 'Main Course', 220.00, 'Available'),
(4, 'Chicken Biryani', 'Main Course', 250.00, 'Out of Stock'),
(5, 'Veg Biryani', 'Main Course', 180.00, 'Available'),
(6, 'Masala Dosa', 'Main Course', 90.00, 'Available'),
(7, 'Gulab Jamun', 'Dessert', 60.00, 'Available'),
(8, 'Ice Cream Sundae', 'Dessert', 80.00, 'Out of Stock'),
(9, 'French Fries', 'Starter', 100.00, 'Available'),
(10, 'Choco Lava Cake', 'Dessert', 110.00, 'Available');

select * from menu_items;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    status VARCHAR(20), -- Placed / Completed / Cancelled
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);


INSERT INTO orders (order_id, customer_id, order_date, total_amount, status) VALUES
(1, 1, '2025-01-10', 450.00, 'Completed'),
(2, 3, '2025-01-11', 320.00, 'Placed'),
(3, 5, '2025-01-12', 250.00, 'Completed'),
(4, 2, '2025-01-12', 580.00, 'Cancelled'),
(5, 7, '2025-01-13', 150.00, 'Completed'),
(6, 4, '2025-01-14', 720.00, 'Placed'),
(7, 10, '2025-01-14', 300.00, 'Completed'),
(8, 6, '2025-01-15', 200.00, 'Placed'),
(9, 9, '2025-01-15', 430.00, 'Completed'),
(10, 8, '2025-01-16', 500.00, 'Placed');

select * from orders;




CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    item_id INT,
    quantity INT,
    subtotal DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (item_id) REFERENCES Menu_Items(item_id)
);

INSERT INTO order_items (order_item_id, order_id, item_id, quantity, subtotal) VALUES
(1, 1, 3, 1, 220.00),   -- Paneer Butter Masala
(2, 1, 7, 2, 120.00),   -- Gulab Jamun
(3, 2, 9, 2, 200.00),   -- French Fries
(4, 3, 5, 1, 180.00),   -- Veg Biryani
(5, 4, 2, 2, 300.00),   -- Chicken 65
(6, 5, 1, 1, 120.00),   -- Veg Manchurian
(7, 6, 4, 1, 250.00),   -- Chicken Biryani
(8, 7, 10, 2, 220.00),  -- Choco Lava Cake
(9, 8, 6, 2, 180.00),   -- Masala Dosa
(10, 9, 8, 1, 80.00);   -- Ice Cream Sundae

select * from order_items;

CREATE TABLE inventory (
    item_code INT PRIMARY KEY,
    ingredient_name VARCHAR(100),
    quantity_in_stock INT,
    unit VARCHAR(20), -- e.g., kg, liters, pieces
    reorder_level INT
);

INSERT INTO inventory (item_code, ingredient_name, quantity_in_stock, unit, reorder_level) VALUES
(1, 'Rice', 50, 'kg', 20),
(2, 'Wheat Flour', 30, 'kg', 10),
(3, 'Sugar', 25, 'kg', 10),
(4, 'Milk', 40, 'liters', 15),
(5, 'Cooking Oil', 20, 'liters', 5),
(6, 'Potatoes', 60, 'kg', 20),
(7, 'Tomatoes', 45, 'kg', 15),
(8, 'Chicken', 25, 'kg', 10),
(9, 'Paneer', 15, 'kg', 5),
(10, 'Eggs', 200, 'pieces', 50);

select * from inventory;

CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100),
    phone VARCHAR(15),
    email VARCHAR(100)
);

INSERT INTO suppliers (supplier_id, supplier_name, phone, email) VALUES
(1, 'Fresh Farms Ltd.', '9876543210', 'contact@freshfarms.com'),
(2, 'Daily Dairy Supply', '9123456780', 'support@dailydairy.com'),
(3, 'Green Leaf Vegetables', '9012345678', 'sales@greenleaf.com'),
(4, 'Golden Grains Traders', '9876012345', 'info@goldengrains.com'),
(5, 'Spice World Distributors', '9988776655', 'orders@spiceworld.com'),
(6, 'Prime Poultry Suppliers', '9090909090', 'service@primepoultry.com'),
(7, 'Ocean Fresh Seafood', '9812345678', 'inquiry@oceanfresh.com'),
(8, 'Bakers Choice Flour Mills', '9900112233', 'contact@bakerschoice.com'),
(9, 'Healthy Oils & More', '9786541230', 'support@healthyoils.com'),
(10, 'Egg Valley Farms', '9123459876', 'orders@eggvalley.com');

select * from suppliers;



CREATE TABLE purchases (
    purchase_id INT PRIMARY KEY,
    supplier_id INT,
    item_code INT,
    purchase_date DATE,
    quantity INT,
    total_cost DECIMAL(10,2),
    FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id),
    FOREIGN KEY (item_code) REFERENCES Inventory(item_code)
);


INSERT INTO purchases (purchase_id, supplier_id, item_code, purchase_date, quantity, total_cost) VALUES
(1, 1, 1, '2025-01-05', 100, 4000.00),   -- Rice from Fresh Farms Ltd.
(2, 8, 2, '2025-01-06', 50, 2500.00),    -- Wheat Flour from Bakers Choice
(3, 5, 3, '2025-01-07', 30, 1500.00),    -- Sugar from Spice World
(4, 2, 4, '2025-01-07', 60, 3000.00),    -- Milk from Daily Dairy
(5, 9, 5, '2025-01-08', 40, 3600.00),    -- Cooking Oil from Healthy Oils
(6, 3, 6, '2025-01-08', 80, 1600.00),    -- Potatoes from Green Leaf Vegetables
(7, 3, 7, '2025-01-09', 70, 2100.00),    -- Tomatoes from Green Leaf Vegetables
(8, 6, 8, '2025-01-10', 40, 4800.00),    -- Chicken from Prime Poultry
(9, 1, 9, '2025-01-11', 20, 2000.00),    -- Paneer from Fresh Farms
(10, 10, 10, '2025-01-12', 300, 1500.00); -- Eggs from Egg Valley Farms

select * from purchases;

-- basic querries
-- Display all menu items with price greater than 300.
select * from menu_items where price > 300;

-- List all customers who placed orders in October 2025.
select customers.name from customers left join orders on customers.customer_id = orders.customer_id where orders.order_date between '2025-10-1' and '2025-10-31';

-- •List all customers who placed orders in October 2025.
select customers.name from customers inner join orders on customers.customer_id = orders.customer_id where order_date between  '2025-10-1' and '2025-10-31';

-- Find all menu items marked as “Out of Stock.
select * from menu_items where  availability_status = 'out of stock';

-- Show details of all completed orders.
select * from orders where status='compleated';

-- joints
-- •List customer names with their ordered item names.
select * from customers;
select * from orders;
select * from order_items;
select * from menu_items;

select customers.name ,orders.order_id,menu_items.item_name from customers 
inner join orders on customers.customer_id = orders.customer_id
join  order_items on order_items.order_id = orders.order_id
join  menu_items on order_items.item_id = menu_items.item_id;

-- •Display order details with item name and quantity.
select * from orders;
select * from order_items;
select * from menu_items;

select orders.order_id,order_items.item_id,order_items.quantity,menu_items.item_name 
from orders 
join order_items on orders.order_id= order_items.order_id
join menu_items on order_items.item_id = menu_items.item_id; 


-- •Show all orders with total amount and customer details.
select * from orders;
select * from customers;
select * from order_items;


select orders.order_id,orders.total_amount,customers.name,customers.phone,customers.email,customers.address
from orders
join customers on orders.customer_id = customers.customer_id;


-- 	List suppliers with ingredients they supply.
use project;
select * from suppliers;
select * from purchases;
select * from inventory;

select suppliers.supplier_name,suppliers.supplier_id,inventory.ingredient_name
from suppliers
inner join purchases on suppliers.supplier_id = purchases.supplier_id
inner join inventory on purchases.item_code = inventory.item_code;

-- •	Get details of menu items used in orders along with their category.
select * from menu_items;
select * from order_items;

select menu_items.item_name ,order_items.order_id,menu_items.category
from menu_items 
inner join order_items on menu_items.item_id = order_items.item_id;

-- aggrigate
-- •Count total number of orders placed in a month.
select * from orders;
select extract(year from order_date ) as year,extract(month from order_date ) as month,count(*) as No_Of_Orders from orders group by year,month;

-- •Find total revenue earned.
select sum(total_amount) as total_revenue from orders;

-- •Get the average order amount.
select avg(total_amount ) as avg_amount from orders;

-- •Show the most expensive dish on the menu.
select item_name from menu_items where price = (select max(price) as expensive_cost from menu_items) ; 

-- •Find the total quantity of each ingredient in stock.
select * from inventory;
select ingredient_name,quantity_in_stock from inventory;
-- or
SELECT ingredient_name, quantity_in_stock
FROM inventory
ORDER BY quantity_in_stock DESC;

-- Subqueries
-- •Find customers who haven’t placed any orders.
select * from customers;
select * from orders;
select customer_id from customers where customer_id not in (select customer_id from orders );

-- •Retrieve menu items that were never ordered.
select * from menu_items;
select * from order_items;
select menu_items.item_name,order_items.order_id
from menu_items
left join order_items on menu_items.item_id=order_items.item_id where order_id is NULL;

-- or by sub querry
select item_name from menu_items where item_id in (select item_id from menu_items where item_id not in (select item_id from order_items));

-- •Get ingredients below reorder level.
select * from inventory;
select ingredient_name from inventory where quantity_in_stock < reorder_level;

-- •Find suppliers who haven’t made any recent deliveries.
select * from suppliers;
select * from purchases;

select supplier_name from suppliers where supplier_id not in (select supplier_id from purchases);

-- Get orders whose total amount is above average.
select * from orders;

select order_id  from orders where total_amount > (select avg(total_amount) as avg_total from orders );

-- Updates & Deletes
-- •Update menu item availability after an order is completed.
select * from menu_items;
select * from order_items;
UPDATE menu_items 
SET availability_status= 'No'
WHERE item_id IN (SELECT item_id FROM order_items WHERE order_id = 101 );

-- •Change supplier contact details.
select * from suppliers;
update suppliers set phone='7093562536' where supplier_id =1;

-- •Delete cancelled orders.
set sql_safe_updates=0;
select * from orders;
select * from order_items;
delete from orders where status='Cancelled';
-- since orders is a parent tables we need to delete the child ones first 
delete from order_items where order_id in (select order_id from orders where status='cancelled');
delete from orders where status='cancelled';

-- •Update ingredient stock after new purchase.
select * from purchases;
select * from inventory;

update inventory i
join purchases p on i.item_code=p.item_code set i.quantity_in_stock =i.quantity_in_stock + p.quantity;

-- •Delete customers with no order history.
select * from customers;
delete c
from customers c left join orders o on c.customer_id=o.customer_id where o.order_id is NULL; 

-- Advanced ( Views, Procedures,Transactions)

-- •View: Show combined order report (Customer, Items, Total Amount).
use project;
select * from customers;
select * from orders;
select * from order_items;
select * from menu_items;

create view combined_order_report as select customers.name,menu_items.item_name,orders.total_amount
from customers
inner join orders on customers.customer_id  = orders.customer_id
inner join order_items on orders.order_id = order_items.order_id
inner join menu_items on order_items.item_id = menu_items.item_id; 

select * from combined_order_report;

-- •Procedure: Generate daily sales summary.
select * from customers;
select * from orders;
select * from order_items;

use project;

delimiter $$
create procedure daily_salse_summary (in p_date date)
begin
select customers.name,orders.order_id,orders.total_amount,orders.status
from customers 
inner join orders on customers.customer_id = orders.customer_id where orders.order_date = p_date;
end $$
delimiter ;

SHOW PROCEDURE STATUS WHERE Db = 'project';
call daily_salse_summary('2025-01-10');

-- •Transaction: Add order and order items only if all items are available.
-- Assume:
-- You want to create an order for customer_id =110
-- Order contains item_id 1, 3, 5

start transaction;

select * from menu_items;

select item_id,availability_status
from menu_items where item_id in (1,3,5) and availability_status = 'out of stock';

-- If this SELECT returns 0 rows, all items are available if not run roll back
select * from customers;
select * from orders;

insert into  customers (customer_id, name, email, phone)
VALUES (101, 'Test User', 'test@example.com', '9999999999');

insert into orders (order_id, customer_id, order_date, total_amount, status)
VALUES (501, 101, CURDATE(), 650.00, 'Placed');

INSERT INTO order_items (order_item_id, order_id, item_id, quantity, subtotal)
VALUES 
    (11, 501, 1, 2, 200.00),
    (12, 501, 3, 1, 150.00),
    (13, 501, 5, 1, 300.00);
commit;



-- Reports / Analysis

-- •Top 5 selling dishes by quantity.
select * from order_items;
select * from menu_items;
select menu_items.item_name,sum(order_items.quantity) as total_quantity from menu_items
inner join order_items on order_items.item_id = menu_items.item_id group by menu_items.item_name order by total_quantity desc limit 5; 


-- •Monthly revenue report for 2025.
select * from orders;
select extract(month from order_date) as month ,sum(total_amount) as total_revenue from orders group by month order by total_revenue desc; 

-- •Most frequent customers and their total spending.
select * from customers;
select * from orders;
select c.name,extract(month from o.order_date) as month1 ,o.total_amount from customers c
join orders o on c.customer_id = o.customer_id where  extract(month from o.order_date)  = 1 order by o.total_amount;

-- •Ingredients most frequently restocked.
select * from purchases;
select p.item_code,p.quantity,extract(month from purchase_date) as month_2025 from purchases p where  extract(month from purchase_date) = 1;

-- •Supplier who provides the highest quantity of items.
select * from suppliers;
select * from purchases;
select s.supplier_name,p.quantity from suppliers s inner join purchases p on s.supplier_id = p.supplier_id order by p.quantity desc; 

-- •Category of dishes generating the highest revenue.
select * from menu_items;
select * from order_items;

select m.category,sum(o.subtotal) as total_revenue  from menu_items m
inner join order_items o on m.item_id = o.item_id group by m.category order by total_revenue desc limit 1; 


