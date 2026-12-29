with cte as(select tiv_2015
from insurance
group by tiv_2015
having count(*)>1),
unique_loc as(select lon,lat
from insurance
group by lon,lat
having count(*)=1)
select round(sum(i.tiv_2016),2) as tiv_2016
from insurance as i
join cte as c on i.tiv_2015=c.tiv_2015
join unique_loc as u on i.lat = u.lat and i.lon = u.lon;