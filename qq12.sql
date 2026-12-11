-- rank customers
select t.CUSTOMER_ID , t.FNAME ,t.LNAME ,case 
when t.no_oforders >= 5 then 'Gold'
when t.no_oforders > 3 then 'Sliver'
else 'Bronze' 
end as rank_category
from (select c.CUSTOMER_ID , c.FNAME , c.LNAME , count(*) as no_oforders
        from CUSTOMER c 
        join ORDERS o on c.CUSTOMER_ID = o.CUSTOMER_ID 
        group by CUSTOMER_ID ) as t;
        
   select c.CUSTOMER_ID , c.FNAME ,c.LNAME , coalesce(o.STATUS , 'no orders') as status
    from CUSTOMER c 
     left join ORDERS o on c.CUSTOMER_ID = o.CUSTOMER_ID 
     where  ORDER_ID is null;
     
     select PRODUCT_ID , PRODUCT_NAME , UNIT_PRICE 
     from  PRODUCTS 
     where  UNIT_PRICE > (select avg ( UNIT_PRICE )from  PRODUCTS);
     
select avg(t.item_count) as avg_item_pre_order 
from(select ORDER_ID , count(*) as item_count from ORDER_ITEMS group by  ORDER_ID ) as t;
     
     
SELECT p.PRODUCT_ID, p.PRODUCT_NAME, p.UNIT_PRICE 
FROM PRODUCTS AS p
WHERE NOT EXISTS (
 SELECT 1
 FROM ORDER_ITEMS AS oi
 WHERE oi.PRODUCT_ID = p.PRODUCT_ID
);

#each supplier's name and phone number
SELECT name AS supplier_name,phone FROM supplier;

#each customer's name along with its current status
SELECT c.CUSTOMER_ID  ,c.FNAME AS First_name,c.MINIT AS Middle_initial,c.LNAME AS Last_name,
c.CITY ,c. STREET,c.BUILDING_NO  AS Building_number,cp.PHONE AS phones
FROM CUSTOMER c
INNER JOIN  CUSTOMER_PHONE cp
    ON c.CUSTOMER_ID  = cp.CUSTOMER_ID 
ORDER BY c.CUSTOMER_ID;

#every order along with its current status
SELECT Order_ID,Status FROM orders;

#count how many orders exist for each status
SELECT status,COUNT(*) AS order_count
FROM orders
GROUP BY status;

#each employee along with all of their dependents
SELECT e.NID,e.Fname AS First_name ,e.Minit AS Middle_initial,e.Lname AS Last_name,d.name as name_dependent
FROM employee e
INNER JOIN Dependent d
    ON e.NID = d.NID;
