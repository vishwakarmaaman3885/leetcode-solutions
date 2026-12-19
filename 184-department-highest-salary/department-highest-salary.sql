with cte as (select d.name as department, e.name as employee, e.salary as salary
from employee as e
join department as d on e.departmentid =d.id),

a as(select *, dense_rank() over(partition by department order by salary desc) as rnk
from cte)

select Department, Employee, Salary
from a
where rnk = 1;