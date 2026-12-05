CREATE TABLE year2009_2010(
    invoice       VARCHAR(20),
    stock_code    VARCHAR(20),
    description   varchar(20),
    quantity      INTEGER,
    invoice_date  TIMESTAMP,
    price         decimal(12,2),
    customer_id   INTEGER,
    country       VARCHAR(100)
);
select * from  year2009_2010; 

alter table public.year2009_2010
 alter column description type text;
 
 alter table public.year2009_2010
 alter column customer_id type numeric
 using customer_id::numeric;
 select count(*) from year2009_2010;
 
--creating table for 2010 to 2011
 
  CREATE TABLE data22010_2011 (
    invoice       VARCHAR(20),
     stock_code   VARCHAR(20),
    description   varchar(20),
    quantity      INTEGER,
    invoice_date  TIMESTAMP,
    price         decimal(12,2),
    customer_id   INTEGER,
    country       VARCHAR(100)
);
 alter table public.data22010_2011
 alter column description type text;
 
 alter table public.data22010_2011
 alter column customer_id type numeric
 using customer_id::numeric;
 select count(*) from data22010_2011;
 -- combine 2 tables
 select *  into cleandata from year2009_2010
 union all
 select * from data22010_2011;

select * from cleandata;
 -- data cleaning

 select count(*) as totalrows from cleandata;
 select count(*) as failed_dates from cleandata where invoice_date is null;
  select count(*) as failed_price from cleandata where price is null;

--missing customer_id
select count(*) as missing_customerid from cleandata
where customer_id is null;
-- negative or zero quantity
select count(*) as negative_quty
from cleandata where quantity <=0 ;
--missing discription
select count(*) as missing_des
from cleandata where description is null;
--exact duplicate
select description,stock_code,invoice,quantity,invoice_date,price,customer_id,country,
count(*)as exactduplicate
from cleandata
group by description,stock_code,invoice,quantity,invoice_date,price,customer_id,country
having count(*)>1;

-- clear duplicate 
with duplicate as(
			select *,
			row_number() over (
			partition by description,stock_code,invoice,quantity,invoice_date,price,customer_id,country
			order by (select null)
			) as rownum
			from cleandata
) 
select description,stock_code,invoice,quantity,invoice_date,price,customer_id,country
into cleanretail_data
from duplicate
where rownum=1;
select * from cleanretail_data;
select count(*) as totalrows from cleanretail_data;