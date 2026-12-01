Create Table Flipkart(
Product_id SERIAL primary key,
name VARCHAR(100),
Sku_code char(8),
price INTEGER,
Stock_Quality Smallint check(Stock_Quality>0),
Avaiable Boolean DEFAULT true,
category Varchar(100) NOT NULL,
Added_on TIME,
Last_updated TIMESTAMP
);

select * from Flipkart;
