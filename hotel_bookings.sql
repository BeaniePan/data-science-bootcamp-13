-- SQL practice on a small hotel bookings database (SQLite)
-- bookings: booking_id, user_id, hotel_id, channel, booking_date, revenue
-- hotels: hotel_id, hotel_name, city, star_rating

-- Drill 1: channels with more than 400 in revenue, counting only bookings over 100
SELECT channel,
       SUM(revenue) AS total_revenue,
       COUNT(*) AS num_bookings
FROM bookings
WHERE revenue > 100
GROUP BY channel
HAVING SUM(revenue) > 400
ORDER BY total_revenue DESC;

-- Drill 2: cities with 3 or more bookings, and their average revenue
SELECT 
		city,
		COUNT(*) as num_bookings, 
		AVG(revenue) as avg_revenue
	FROM bookings
	JOIN hotels ON bookings.hotel_id = hotels.hotel_id
	GROUP BY city
	HAVING count(*) >= 3
	order by num_bookings desc;

-- Drill 3: each user's latest booking
WITH ranked AS (
  SELECT 
	user_id, 
	booking_id, 
	booking_date, 
	revenue, 
  ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY booking_date DESC) AS rn
  FROM bookings
)
SELECT user_id, booking_id, booking_date, revenue
FROM ranked 
WHERE rn = 1;

-- Drill 4: the user who spent the most in each channel
WITH totals AS (
	SELECT channel, user_id, SUM(revenue) AS total_revenue
	FROM bookings
	GROUP BY channel, user_id
	),
ranked AS (
	SELECT channel, user_id, total_revenue,
		ROW_NUMBER() OVER (PARTITION BY channel ORDER BY total_revenue DESC) AS rn 
		FROM totals
		)
		SELECT channel, user_id, total_revenue
		FROM ranked
		WHERE rn = 1;

-- Drill 5: create, use and remove a view
Create VIEW patong_bay AS
	Select * From hotels
	WHERE hotel_name = "Patong Bay";

Select * FROM patong_bay;

select * from hotels;

Drop view patong_bay;
