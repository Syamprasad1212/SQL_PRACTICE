/*String functions*/
select * from Flipkart;
select upper(name) from Flipkart;
select lower(name) from Flipkart;
select length(name) from Flipkart;

/*Substring*/

select substring('Syam Prasad',1,4);
select substring('Syam Prasad',6,6);
select name, substring(sku_code,1,4) from Flipkart;

/*Left & Right*/
select left('Syam Prasad',4);
select right('Syam Prasad',6);
select name,left(category,4) from Flipkart;
select name,right(category,4) from Flipkart;

/*Concat and concat_ws*/
select concat(name,':',category,' ',sku_code)from Flipkart;
select concat_ws('  ',name,category,sku_code)from Flipkart;

/*Trim and Replace*/
select trim('    Syam prasad   ');

select replace(sku_code,left(sku_code,2),'SS')from Flipkart;






