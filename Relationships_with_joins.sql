CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100),
  category TEXT,
  price NUMERIC(10,2),
  stock_quantity INT,
  is_available BOOLEAN,
  added_on DATE
);


CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  product_id INT,
  quantity INT,
  order_date DATE,
  customer_name VARCHAR(50),
  payment_method VARCHAR(50),
  CONSTRAINT fk_product FOREIGN KEY (product_id)
  REFERENCES products(product_id) ON DELETE CASCADE
);

select * from orders;
select * from products;

select o.order_id,o.customer_name,p.product_name,p.price from 
orders o inner join products p on o.product_id =p.product_id;

select o.order_id,p.product_name from 
products p left join orders o on o.product_id =p.product_id;


select o.order_id,p.product_name,p.category from 
products p join orders o on o.product_id =p.product_id
where p.category='Electronics';

select o.order_id,p.product_name,p.price from 
products p join orders o on o.product_id =p.product_id
order by price Desc;

select p.product_name, count(o.order_id) as total_orders from 
products p left join orders o on o.product_id =p.product_id
group by p.product_name;

select p.product_name, sum(o.quantity *p.price) as total_revenue from 
products p left join orders o on o.product_id =p.product_id
group by p.product_name;

select p.product_name, sum(o.quantity *p.price) as total_revenue from 
products p join orders o on o.product_id =p.product_id
group by p.product_name
Having sum(o.quantity *p.price)>2000;


select distinct o.customer_name from orders o join products p on o.product_id=p.product_id 
where p.category='Fitness';
