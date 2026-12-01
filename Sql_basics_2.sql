Create Table Flipkart(
Product_id SERIAL primary key,
name VARCHAR(100) not null,
Sku_code char(8) check(char_length(Sku_code)=8),
price numeric(10,2) default 0 check (price>=0),
Stock_Quality Smallint check(Stock_Quality>0),
Avaiable Boolean DEFAULT true,
category text NOT NULL,
Added_on date default current_date,
Last_updated TIMESTAMP default now()
);

select * from Flipkart;

insert into Flipkart (name,Sku_code,price,Stock_Quality,Avaiable,category
) values 
('washing_machine','WHMDASMU',999.99,50,TRUE,'Home'),
('pc','HSCKMFHS',899.99,60,TRUE,'Electronics'),
('dumbell','MKSNGIHS',599.99,50,TRUE,'fitnesss'),
('soap','fHhSSSMU',999.99,50,TRUE,'Stationary');

/*CLAUSES*/

/*Group by and having clauses*/
select category, count(*) from Flipkart 
group by category 
Having count(*)>=1;

/*order by*/
select * from Flipkart order by price DESC;
select * from Flipkart order by price ;

/*LIMIT*/
select * from Flipkart limit 3;

/*AS*/
select name as Item_name , price as item_price from Flipkart;

/*DISTINCT*/

select distinct category from Flipkart;

/*Operators with clauses*/

select * from Flipkart where category!='Electronics';
select * from Flipkart where price>=700;
select * from Flipkart where price<=700;
select * from Flipkart where price>=700 and category='Electronics';
select * from Flipkart where price Between 400 and 800;
select * from Flipkart where category in('Electronics','fitnesss','Accessories');
select * from Flipkart where sku_code like 'H%';
select * from Flipkart where sku_code like '%U';
select * from Flipkart where sku_code like '%AS%';
select * from Flipkart where sku_code like '_H%';/*Second letter H and we can use
__ to 3rd letter and like wise*/
select * from Flipkart where not sku_code like 'H%';

/*Aggregate Functions */
select count(category) from Flipkart;
select sum(price) from Flipkart;
select sum(price) from Flipkart where category='Electronics';
select avg(price) from Flipkart;
select round(avg(price),2) from Flipkart;
select min(price) from Flipkart;
select max(price) from Flipkart;

/*TEST-2*/
/*1. Find the name and price of the product with the minimum price in the Flipkart table.

2. Calculate the average price of products belonging to the 'Home' and 'Fitness' categories.

3. Display the name and stock quantity of products that are available, have a stock quantity greater than or equal to 50, and have a price different from 299.

4. Display each category along with the maximum product price in that category.

5. Retrieve all unique product categories in uppercase and sort them in descending alphabetical order.*/

select name, price from Flipkart where price=(select min(price) from Flipkart);

select avg(price) from Flipkart where category in('Home','fitnesss');

select name,stock_quality from Flipkart where avaiable='TRUE' and stock_quality>=50 and price !=299;

select category,max(price) from Flipkart group by(category);

select Distinct UPPER(category) from Flipkart order by UPPER(category) DESC;

/*00:00:00 - 00:00:32 - intro
00:00:32 - 00:12:58 - SQL Basics 
00:12:58 - 00:17:27 - Windows Installation
00:17:27 - 00:25:09 - MAC Installation
00:25:09 - 00:31:18 - Important things in PgAdmin
00:31:18 - 00:56:38 - Basic CRUD operations
00:56:38 - 01:16:27 - Data Types in SQL
01:16:27 - 01:29:54 - Constraints in SQL
01:29:54 - 01:46:00 - Exercise 1 / Test 1 
01:46:00 - 01:54:13 - Some Problems 
01:54:13 - 02:11:20 - Clauses in SQL 
02:11:20 - 02:26:11 - Operators in SQL 
02:26:11 - 02:32:02 - Aggregation Function
02:32:02 - 02:45:03 - Exercise 2 / Test 2 
Complete SQL in 1 shot for Data analytics in 2025
Sheryians AI School
*/





















