

--Q1) Who is the senior most employee based on job title ?

SELECT *
FROM employee
ORDER BY levels desc
limit 1;

--Q2) Which countries have most invoices?
SELECT COUNT(*) as c,billing_country
FROM invoice
GROUP BY billing_country
order by c desc;

--Q3) What are top 3 values of total invoices?
Select total
from invoice
order by total desc
limit 3;

--Q4) Which city has best customers? We would like to throw a musical fest in city. Write query that returns one city that has highest sum of invoice totals.Return both city name & sum of all invoice totals
Select SUM(total) as invoice_total,billing_city
from invoice
group by billing_city
order by invoice_total desc
limit 1;

--Q5)Who is best customer,who has spent more money
select customer.first_name,sum(invoice.total)as total
from customer join invoice
on customer.customer_id = invoice.customer_id
group by customer.customer_id
order by total desc
limit 1;

--Q6)Write query to return email,1st name,last name,& genre of all rock music listerners.Return your list ordered alphabetically by email starting with A
Select *
from genre;


Select distinct email,first_name,last_name
from customer join invoice 
on customer.customer_id = invoice.customer_id join invoice_line 
on invoice.invoice_id = invoice_line.invoice_id
WHERE track_id in(
			select track_id from track
			join genre on track.genre_id = genre.genre_id
			where genre.name like 'Rock'
)
order by email;

--Q6) Lets invite artist who have written the most rock music in our dataset.return artist name and total track count of the top 10 rock bands
Select artist.Name,Count(artist.artist_id) as number_of_songs
from track
join album on album.album_id = track.album_id
join artist on artist.artist_id = album.artist_id
join genre on genre.genre_id = track.genre_id
where genre.name like 'Rock'
group by artist.artist_id
order by number_of_songs desc
limit 10;
