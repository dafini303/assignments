-- Find categories where total sales are greater than 1000.   
select category, sum(sales) as total_sales from data1
group by category
having SUM(sales) > 1000;

-- Find locations where the total quantity sold is greater than 5.

select location, sum(quantity) as total_quantity from data1
group by location
having sum(quantity) > 5;


-- Display categories where the average sales are greater than 300.

select category, avg(sales) as average_sales
from data1
group by category
having avg(sales) > 300;


-- Find locations having more than 3 orders.

select location, count(orderid) as total_orders from data1
group by location
having count(orderid) > 3;


-- Display categories where the maximum unit price is greater than 250.
select category, max(unitprice) as maximum_price from data1
group by category
having max(unitprice) > 250;

-- Find locations where total sales are less than 1500.

select location, sum(sales) as total_sales from data1
group by location
having sum(sales) < 1500;


-- Display categories where the minimum sales are greater than 200.


select category, min(sales) as minimum_sales
from data1
group by category
having min(sales) > 200;

-- Find locations where total sales are greater than 1000 and the number of orders is greater than 3.

select location,
       sum(sales) as total_sales,
       count(orderid) as total_orders from data1
group by location
having sum(sales) > 1000
and count(orderid) > 3;

-- Find categories where the average unit price is greater than 150 and total quantity is greater than 5.
select category,
       avg(unitprice) as average_price,
       sum(quantity) as total_quantity from data1
group by category
having avg(unitprice) > 150
and sum(quantity) > 5;

-- Find locations where total sales are greater than 1000 and average sales are greater than 250.
select location,
       sum(sales) as total_sales,
	    avg (sales) as average_sales from data1
group by location
having sum(sales) > 1000
and avg(sales) > 250;

-- Find categories having more than 2 orders and total sales greater than 1000.
select category,
       count(orderid) as total_orders,
       sum(sales) as total_sales from data1
group by  category
having count(orderid) > 2
and sum(sales) > 1000;

-- Find locations where maximum sales are greater than 500 and minimum sales are less than 200.
select location,
       max(sales) as maximum_sales,
       min(sales) as minimum_sales from data1
group by location
having max(sales) > 500
and min(sales) < 200;


-- Find categories where total quantity is greater than 5, average sales are greater than 300, and number of orders is greater than 3.
select category,
       sum(quantity) as total_quantity,
       avg(sales) as average_sales,
       count(orderid) as total_orders from data1
group by category
having sum(quantity) > 5
and avg(sales) > 300
and count(orderid) > 3;

-- Find the maximum sales in each category.
select category, max(sales) as maximum_sales from data1
group by category;

-- Find the minimum unit price in each location.
select location, min(unitprice) as minimum_price from data1
group by location;

