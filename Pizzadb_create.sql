USE pizza_db;

SHOW TABLES;

DESC orders;
DESC address;
DESC inventory;

CREATE TABLE `pizza_db`.`shift` (
  `row_id` VARCHAR(20) NOT NULL PRIMARY KEY,
  `rota_id` VARCHAR(10) NULL ,
  `date` DATE NULL,
  `shift_id` VARCHAR(10) NULL,
  `staff_id` VARCHAR(10) NULL
  );
  select*from shift;
  -- Dashboard for following data
  -- total orders
  -- total sales
  -- total items
  -- Average order value
  -- Sales by category
  -- top selling items
  -- orders by hour
  -- sales by hour
  -- orders by address
  -- orders by delivery/pick up
  
SELECT
o.order_id,
i.item_price,
o.quantity,
i.item_cat,
i.item_name,
o.created_at,  
a.delivery_address1,
a.delivery_address2,
a.delivery_city,
a.delivery_zipcode,
o.delivery
FROM orders o
LEFT JOIN item i ON o.item_id = i.item_id
LEFT JOIN address a ON o.add_id = a.add_id;
  
-- Dashboard 2 Inventory Management
-- total quantity by ingredient
-- total cost of ingredients
-- calculated cost of pizza
-- percentage stock remaining by ingredient
-- list of ingredients to re-order based on remaining inventory

CREATE VIEW Stock1 AS
SELECT 
s1.item_name,
s1.ing_id,
s1.ing_name,
s1.ing_weight,
s1.ing_price,
s1.order_quantity,
s1.recipe_quantity,
s1.order_quantity * s1.recipe_quantity as ordered_weight,
s1.ing_price/s1.ing_weight as unit_cost,
(s1.order_quantity = s1.recipe_quantity)*(s1.ing_weight/s1.ing_weight) as ingredient_cost
FROM (SELECT 
o.item_id,
i.sku,
i.item_name,
r.ing_id,
ing.ing_name,
r.quantity AS recipe_quantity,
SUM(o.quantity) AS order_quantity,
ing.ing_weight,
ing.ing_price
FROM
orders o
	LEFT JOIN item i ON o.item_id = i.item_id
	LEFT JOIN recipe r ON i.sku = r.recipe_id
    LEFT JOIN ingredient ing ON ing.ing_id = r.ing_id
GROUP BY
	o.item_id,
    i.sku,
    i.item_name,
    r.ing_id,
    r.quantity,
    ing.ing_name,
    ing.ing_weight,
    ing.ing_price) s1;
 
 SELECT * FROM Stock1;
 
 -- Calculate total weight ordered
 -- amount of inventory
 -- inventory remaining per ingredient
 
 SELECT 
 s2.ing_name,
 s2.ordered_weight,
 ing.ing_weight * inv.quantity AS total_inv_weight,
 (ing.ing_weight * inv.quantity) - s2.ordered_weight AS remaining_weight
 FROM(
 SELECT
 ing_id,
 ing_name,
 SUM(stock1.ordered_weight) AS ordered_weight
 FROM stock1
 GROUP BY ing_name, ing_id) s2
 LEFT JOIN inventory inv ON inv.item_id = s2.ing_id
 LEFT JOIN ingredient ing ON ing.ing_id = s2.ing_id;
    
-- 

SELECT
r.`date`,
s.first_name,
s.last_name,
s.hourly_rate,
sh.start_time,
sh.end_time
FROM rota r
LEFT JOIN staff s ON r.staff_id= s.staff_id
LEFT JOIN shift sh ON r.shift_id=sh.shift_id
 
-- Making Dashboard using BI Tool
  
  
  
  
  