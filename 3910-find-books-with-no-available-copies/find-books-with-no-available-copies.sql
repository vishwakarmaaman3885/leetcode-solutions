with borrower_count as(select book_id,count(*) as current_borrowers
from  borrowing_records 
where return_date is null
group by book_id)
select l.book_id ,l.title,l.author,l.genre, l.publication_year,b.current_borrowers
from library_books as l
join borrower_count  as b on l.book_id = b.book_id
where b.current_borrowers  = l.total_copies
group by l.book_id ,l.title,l.author,l.genre, l.publication_year,b.current_borrowers 
order by b.current_borrowers  desc, l.title asc;