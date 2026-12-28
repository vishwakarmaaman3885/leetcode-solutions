with cte as(select user_id, count(*) as prompt_count,
round(avg(tokens),2) as avg_tokens,
max(tokens) as max_tokens
from prompts
group by user_id)
select  user_id , prompt_count, avg_tokens
from cte
where prompt_count>=3 and max_tokens>avg_tokens
order  by avg_tokens desc, user_id  asc;