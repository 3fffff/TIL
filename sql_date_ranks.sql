--with  indexed_date as (select distinct * ,(extract(year from order_date)*12+extract(month from order_date)) as user_index from customer_strike),
-- date_strike as(select * ,(user_index - ROW_NUMBER()
-- over (Partition by customer_id order by user_index)) as strike from indexed_date),
--strikes as(select customer_id,customer_name,strike,MIN(order_date)as start_date,(ROW_NUMBER() over(partition by customer_id)) as rn ,MAX(order_date) as end_date,count(*) 
--from date_strike group by customer_id,customer_name,strike  having count(*)>=3 
-- order by customer_id)
-- select * from strikes where rn=1
--insert into date_avaibility(prod_date,avaible) values('2021-01-15',true),('2021-01-16',true),('2021-01-17',true),('2021-01-18',false),
--('2021-01-19',false),('2021-01-20',true),('2021-01-21',false),('2021-01-22',true),('2021-01-23',true)

WITH cte AS (
    SELECT *, ROW_NUMBER() OVER (ORDER BY prod_date) rn1,
              ROW_NUMBER() OVER (PARTITION BY avaible ORDER BY prod_date) rn2
    FROM date_avaibility
)

SELECT MIN(prod_date),MAX(prod_date),count(*) from cte where avaible = true group by rn1-rn2
