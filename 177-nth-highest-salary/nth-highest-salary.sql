CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT
BEGIN
  RETURN (
select salary
from(select salary, dense_rank() over(order by salary desc) as rnk
from employee) as ranked
where rnk = n
limit  1);
END
