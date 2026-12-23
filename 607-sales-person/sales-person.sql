select s.name
from salesperson as s
left join orders as o on s.sales_id = o.sales_id
left join company as c on c.com_id = o.com_id
group by s.sales_id, s.name
having sum(case when c.name = "RED" then 1 else 0 end)=0;
