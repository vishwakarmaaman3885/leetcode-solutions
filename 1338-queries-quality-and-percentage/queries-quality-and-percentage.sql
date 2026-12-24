select query_name,
round(avg(rating/position),2) as quality,
round(count(if(rating <3, 1,Null))*100.00/count(rating),2) as  poor_query_percentage
from queries
group by query_name;


