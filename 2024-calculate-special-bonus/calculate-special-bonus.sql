select employee_id,
if(employee_id % 2!=0  and name not like "M%",salary, 0)  as bonus
from employees
group by employee_id
order by employee_id;