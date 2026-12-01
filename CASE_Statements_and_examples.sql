select * from Flipkart;
/*case*/
select name,price, 
CASE when (price>900) then 'expensive'
	 when (price between 600 and 900) then 'moderate'
	 Else 'cheap'
end as price_tag from Flipkart;

alter table Flipkart 
add column price_tag text;

update Flipkart 
set price_tag=
case 
	when (price>900) then 'expensive'
	 when (price between 600 and 900) then 'moderate'
	 Else 'cheap'
end;



select name,
case when avaiable then 'In stock'
	else 'out of stock'
end as availability_status
from Flipkart;


select name, stock_quality,
case 
	when stock_quality>55 then 'High stock'
	when stock_quality between 30 and 55 then 'medium stock'
	else 'low Stock'
end as Stock_lvl
from Flipkart;
