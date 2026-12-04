select name as employee
from employee as e1
where salary>(select salary
from employee as e2
where e2.id = e1.managerid);


