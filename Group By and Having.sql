-- Step 1: Create the database
Drop database if exists having_groupby;
create database having_groupby;
use having_groupby;

CREATE TABLE sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(50),
    sale_date DATE,
    quantity INT,
    price_per_unit DECIMAL(10, 2)
);

INSERT INTO sales (product_name, sale_date, quantity, price_per_unit) VALUES
('Product A', '2023-09-01', 10, 15.50),
('Product B', '2023-09-01', 5, 22.75),
('Product A', '2023-09-02', 7, 15.50),
('Product C', '2023-09-03', 3, 12.40),
('Product B', '2023-09-03', 8, 22.75),
('Product A', '2023-09-04', 12, 15.50),
('Product C', '2023-09-04', 9, 12.40);

select * from sales;

select product_name, sum(quantity)
from sales
group by product_name;

select product_name, sum(quantity) as total_quantity
from sales
where product_name = "Product A" or  product_name = "Product B"
group by product_name
having total_quantity > 14;

select product_name, sum(quantity) as total_quantity
from sales
where product_name in("product a","product b","product c")
group by product_name
having total_quantity > 10
order by total_quantity desc
limit 2;

select product_name, count(sale_id)
from sales
group by product_name
having count(sale_id) > 2;

select product_name, max(sale_id) as maxsales
from sales
group by product_name;

select product_name, max(quantity) as maxquantity
from sales
group by product_name;

select product_name, sum(quantity * price_per_unit) as total_revenue
from sales
group by product_name
having total_revenue > 200;

select product_name,
					sum(quantity) as total_quantity,
                    avg(price_per_unit) as avg_price,
                    sum(quantity * price_per_unit) as revenue
from sales
group by product_name;

select product_name,
					sum(quantity) as total_quantity,
                    avg(price_per_unit) as avg_price,
                    sum(quantity * price_per_unit) as revenue
from sales
group by product_name
having total_quantity > 5 and avg_price > 10 and revenue > 200
order by total_quantity desc
limit 2;
                    