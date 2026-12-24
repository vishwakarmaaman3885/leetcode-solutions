select activity_date as day, count(distinct user_id) as active_users
from activity
where datediff(activity_date ,"2019-06-28") between 0 and 29
group by activity_date;
