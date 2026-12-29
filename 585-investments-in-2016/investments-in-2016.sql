select round(sum(tiv_2016),2) as tiv_2016
from insurance as i
where (select count(*)
from insurance as i1
where i.tiv_2015=i1.tiv_2015)>1
and(select count(*)
from insurance as i2
where i.lat = i2.lat and i.lon = i2.lon)=1;